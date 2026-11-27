from contextlib import ExitStack

from swiplserver import PrologMQI

from llm_extractor import (
    MAX_CLARIFICATION_ROUNDS,
    UNSUPPORTED_MESSAGE,
    create_gemini_client,
    extract_observations,
    validate_observations,
    confirm_observations,
)

from pyton_prolog_connection import (
    reset_session,
    get_all_symptoms,
    get_opposite_pairs,
    submit_observations,
    answer_question,
    get_next_question,
    get_diagnosis_details,
    get_observed_symptoms,
    get_denied_symptoms,
)


class DiagnosticSession:
    """Manages one complete WinDiag diagnostic session."""

    def __init__(self, client=None):
        self.client = client or create_gemini_client()

        self._stack = None
        self.prolog = None

        self.available_symptoms = []
        self.valid_symptoms = set()
        self.opposite_pairs = []

        self.user_input = ""
        self.clarification_attempts = 0

        self.extraction_result = None
        self.decisions = {}

        self.submission = None
        self.started = False

    # -------------------------------------------------
    # 1. Start and close the Prolog connection
    # -------------------------------------------------

    def start(self):
        """Start Prolog and load the knowledge base."""

        if self.started:
            return True

        self._stack = ExitStack()

        try:
            mqi = self._stack.enter_context(PrologMQI())
            self.prolog = self._stack.enter_context(mqi.create_thread())

            self.prolog.query("consult('engine.pl')")

            if not reset_session(self.prolog):
                raise RuntimeError("Could not reset the Prolog session.")

            self.available_symptoms = get_all_symptoms(self.prolog)

            self.valid_symptoms = {item["Symptom"] for item in self.available_symptoms}

            self.opposite_pairs = get_opposite_pairs(self.prolog)

            self.started = True

            return True

        except Exception:
            self.close()
            raise

    def close(self):
        """Safely close the Prolog connection."""

        if self._stack is not None:
            self._stack.close()

        self._stack = None
        self.prolog = None
        self.started = False

    def _require_started(self):
        if not self.started or self.prolog is None:
            raise RuntimeError("Diagnostic session has not been started.")

    # -------------------------------------------------
    # 2. Reset diagnostic state
    # -------------------------------------------------

    def reset(self):
        """Start a fresh diagnosis without restarting Prolog."""

        self._require_started()

        if not reset_session(self.prolog):
            raise RuntimeError("Could not reset the diagnostic session.")

        self.user_input = ""
        self.clarification_attempts = 0
        self.extraction_result = None
        self.decisions = {}
        self.submission = None

        return {"status": "ready"}

    # -------------------------------------------------
    # 3. Extract and validate symptoms
    # -------------------------------------------------

    def analyze_problem(self, user_input):
        """Analyze the user's initial problem description."""

        self._require_started()

        user_input = user_input.strip()

        if not user_input:
            return {
                "status": "error",
                "message": "Please describe your Windows problem first.",
            }

        self.user_input = user_input
        self.clarification_attempts = 1

        return self._extract_and_evaluate()

    def answer_clarification(self, clarification):
        """Add clarification and repeat symptom extraction."""

        self._require_started()

        clarification = clarification.strip()

        if not clarification:
            return {
                "status": "error",
                "message": "Please provide some clarification.",
            }

        if self.extraction_result is None:
            raise RuntimeError("There is no pending clarification.")

        if not self.extraction_result.needs_clarification:
            raise RuntimeError("Clarification is not currently required.")

        self.user_input += "\nAdditional clarification from the user: " + clarification

        self.clarification_attempts += 1

        return self._extract_and_evaluate()

    def _extract_and_evaluate(self):
        """Run Gemini extraction and Python validation."""

        result = extract_observations(
            self.user_input,
            self.available_symptoms,
            self.client,
        )

        result = validate_observations(
            result,
            self.user_input,
            self.valid_symptoms,
            self.opposite_pairs,
        )

        self.extraction_result = result

        if result.needs_clarification:
            if self.clarification_attempts >= MAX_CLARIFICATION_ROUNDS:
                return {
                    "status": "clarification_limit",
                    "message": (
                        "The problem still needs clarification. "
                        "Please try again with more details."
                    ),
                }

            return {
                "status": "clarification",
                "question": (
                    result.clarification_question
                    or "Could you describe what happened in more detail?"
                ),
            }

        if result.coverage_status == "unsupported":
            return {
                "status": "unsupported",
                "message": UNSUPPORTED_MESSAGE,
            }

        if result.coverage_status == "unclear":
            return {
                "status": "unclear",
                "message": (
                    "The problem is still unclear. Please provide more information."
                ),
            }

        if not result.observations:
            return {
                "status": "no_observations",
                "message": (
                    "No valid symptoms were extracted. No diagnosis can be made."
                ),
            }

        self.decisions = {}

        return self._process_confirmations({})

    # -------------------------------------------------
    # 4. Confirm uncertain observations
    # -------------------------------------------------

    def confirm_pending_observations(self, decisions):
        """Process the user's confirmation decisions."""

        self._require_started()

        if self.extraction_result is None:
            raise RuntimeError("There are no observations to confirm.")

        self.decisions.update(decisions)

        return self._process_confirmations(self.decisions)

    def _process_confirmations(self, decisions):
        confirmed_observations, pending = confirm_observations(
            self.extraction_result,
            decisions,
        )

        if pending:
            return {
                "status": "confirmation",
                "observations": [observation.model_dump() for observation in pending],
            }

        if not confirmed_observations:
            return {
                "status": "no_confirmed_observations",
                "message": ("No symptoms were confirmed. No diagnosis can be made."),
            }

        return self._submit_to_prolog(confirmed_observations)

    # -------------------------------------------------
    # 5. Submit observations to Prolog
    # -------------------------------------------------

    def _submit_to_prolog(self, observations):

        submission = submit_observations(
            self.prolog,
            observations,
        )

        self.submission = submission

        if not submission["submitted"]:
            return {
                "status": "submission_failed",
                "submitted": [],
                "rejected": submission["rejected"],
                "message": (
                    "Prolog did not accept any observations. No diagnosis can be made."
                ),
            }

        return {
            "status": "followup",
            "submitted": submission["submitted"],
            "rejected": submission["rejected"],
            "question": get_next_question(self.prolog),
        }

    # -------------------------------------------------
    # 6. Handle Prolog follow-up questions
    # -------------------------------------------------

    def get_followup_question(self):
        """Retrieve the next unanswered Prolog question."""

        self._require_started()

        return get_next_question(self.prolog)

    def answer_followup(self, symptom_id, answer):
        """Submit a yes/no answer to a Prolog question."""

        self._require_started()

        answer = answer.strip().lower()

        if answer not in ("yes", "no"):
            raise ValueError("Answer must be 'yes' or 'no'.")

        accepted = answer_question(
            self.prolog,
            symptom_id,
            answer,
        )

        if not accepted:
            return {
                "status": "error",
                "message": "Prolog could not record that answer.",
            }

        next_question = get_next_question(self.prolog)

        if next_question is None:
            return {
                "status": "results_ready",
            }

        return {
            "status": "followup",
            "question": next_question,
        }

    # -------------------------------------------------
    # 7. Retrieve final diagnoses
    # -------------------------------------------------

    def get_results(self):
        """Return diagnoses, symptoms and recommended actions."""

        self._require_started()

        diagnoses = get_diagnosis_details(self.prolog)

        observed_symptoms = get_observed_symptoms(self.prolog)
        denied_symptoms = get_denied_symptoms(self.prolog)

        if not diagnoses:
            return {
                "status": "no_diagnosis",
                "message": "No diagnosis was confirmed.",
                "observed_symptoms": observed_symptoms,
                "denied_symptoms": denied_symptoms,
            }

        return {
            "status": "completed",
            "diagnoses": diagnoses,
            "observed_symptoms": observed_symptoms,
            "denied_symptoms": denied_symptoms,
        }
