import os
from typing import Literal

from dotenv import load_dotenv

from google import genai
from pydantic import BaseModel, Field

from pyton_prolog_connection import (
    get_all_symptoms,
    get_opposite_pairs,
    reset_session,
    submit_observations,
    get_next_question,
    answer_question,
    get_diagnosis_details,
)
from swiplserver import PrologMQI


# Load local environment variables from the project .env file.
load_dotenv()


# ---------------------------------------------------------
# 1. Structured output models
# ---------------------------------------------------------


class SymptomObservation(BaseModel):
    """One symptom extracted from the user's message."""

    symptom_id: str
    polarity: Literal["positive", "negative"]
    certainty: Literal["confirmed", "uncertain"]
    evidence: str


class ExtractionResult(BaseModel):
    """Structured result of request and symptom analysis."""

    request_scope: Literal["windows_troubleshooting", "unrelated", "unclear"]

    device_scope: Literal["supported", "unsupported", "unclear"]

    observations: list[SymptomObservation]
    needs_clarification: bool
    clarification_question: str = Field(default="")
    coverage_status: Literal["supported", "unsupported", "unclear"]


UNSUPPORTED_MESSAGE = (
    "Sorry, my knowledge base doesn't have information about this issue right now."
)

MAX_CLARIFICATION_ROUNDS = 3


# ---------------------------------------------------------
# 2. Gemini extraction
# ---------------------------------------------------------


def create_gemini_client():
    """Create a Gemini client using the API key from the environment."""

    api_key = os.getenv("GEMINI_API_KEY")

    if not api_key:
        raise RuntimeError("GEMINI_API_KEY is not configured.")

    return genai.Client(api_key=api_key)


def extract_observations(user_input, available_symptoms, client=None):
    """
    Extract symptom observations using descriptions from the Prolog KB.

    Gemini may only select symptom IDs from available_symptoms.
    """

    if client is None:
        client = create_gemini_client()

    symptom_text = "\n".join(
        f"ID: {item['Symptom']} | Description: {item['Description']}"
        for item in available_symptoms
    )

    prompt = f"""
    You are the NLP component of a Windows troubleshooting expert system.

    Extract symptoms from the user's message using only the available symptoms.

    AVAILABLE SYMPTOMS:
    {symptom_text}

    RULES:

    REQUEST INTENT AND DEVICE SCOPE:

    IMPORTANT: Evaluate request_scope FIRST.
    Do not ask about the user's device until you establish
    that the message concerns computer troubleshooting.

    A. REQUEST SCOPE

    1. "windows_troubleshooting":
    The user is describing, asking about, or seeking help
    with a problem affecting a computer.

    2. "unrelated":
    The request is clearly unrelated to troubleshooting
    a computer.

    Examples:
    - "I'm hungry."
    - "My car is broken."
    - "What's the weather today?"
    - "Explain photosynthesis."
    - "My phone battery is draining."
    - "My PlayStation won't start."

    3. "unclear":
    The user's intent cannot reasonably be determined.

    Example:
    - "Something isn't working."

    4. For unrelated requests:
    - Set request_scope to "unrelated".
    - Set device_scope to "unsupported".
    - Set observations to an empty list.
    - Set coverage_status to "unsupported".
    - Set needs_clarification to false.
    - Set clarification_question to an empty string.
    - Do not ask what device the user owns.

    B. DEVICE SCOPE

    Only evaluate device_scope when request_scope is
    "windows_troubleshooting".

    Supported:
    - Laptop running Microsoft Windows.
    - Desktop personal computer running Microsoft Windows.
    - Cyberdeck running Microsoft Windows.

    Unsupported:
    - Linux computers.
    - macOS computers.
    - Smartphones and tablets.
    - Gaming consoles.
    - Servers.
    - Cars and vehicles.
    - Other non-supported devices.

    Unclear:
    - A computer is mentioned but its operating system
    or device category is unknown.

    For unclear device scope:
    - Set observations to an empty list.
    - Set coverage_status to "unclear".
    - Set needs_clarification to true.
    - Ask one specific question about the missing device
    or operating-system information.

    C. PRIORITY

    Never confuse these situations:

    - Unrelated request = reject.
    - Computer problem with unknown OS = clarify.
    - Unsupported device or OS = reject.
    - Supported Windows device with unknown KB symptom = unsupported KB issue.
    - Supported Windows device with a matching symptom = continue.

    Never invent device information or assume Windows.

    DEVICE SCOPE VALIDATION:

    1. WinDiag ONLY supports:
    - Laptop computers running Microsoft Windows.
    - Desktop personal computers running Microsoft Windows.
    - Cyberdecks running Microsoft Windows.

    2. Set device_scope to "supported" ONLY when the user's
    device is one of these three categories and Windows is
    confirmed or clearly established by the conversation.

    3. Set device_scope to "unsupported" when the user describes
    a different device or a non-Windows operating system.

    Examples:
    - Cars and vehicles.
    - Smartphones and tablets.
    - macOS computers.
    - Linux computers.
    - Gaming consoles.
    - Servers and networking equipment.
    - Smart appliances and other electronics.

    4. Set device_scope to "unclear" when the device category
    or operating system cannot be determined.

    5. If the device is a laptop, desktop PC, or cyberdeck but
    its operating system is unknown, ask whether it runs Windows.

    6. If device_scope is "unsupported", do not extract symptoms.
    Set observations to an empty list.
    Set needs_clarification to false.
    Set clarification_question to an empty string.
    Set coverage_status to "unsupported".

    7. If device_scope is "unclear", do not extract symptoms yet.
    Set observations to an empty list.
    Set needs_clarification to true.
    Ask one specific question to identify the device or operating system.
    Set coverage_status to "unclear".

    8. Never assume that a device runs Windows just because
    the user describes a computer problem.

    SYMPTOM EXTRACTION:

    1. Only use symptom IDs from the available symptoms.
    2. Never invent symptom IDs.
    3. Identify explicitly reported symptoms.
    4. Detect negation correctly.
    5. Mark uncertain statements as uncertain.
    6. Do not assume symptoms the user did not mention.
    7. Evidence must be copied verbatim from the user's message.
    8. Do not rewrite, correct, shorten, or paraphrase the evidence.
    9. If no exact supporting phrase exists, do not extract that symptom.
    10. Only extract a symptom when the user's statement supports
        the full meaning of its description.
    11. Do not infer frequency, repetition, severity, or duration
        unless the user explicitly states it.
    12. A single reported occurrence must not be classified as
        a repeated or recurring symptom.
    13. When a general symptom is mentioned but the available
        symptom describes a more specific condition, do not
        automatically assume the specific condition.
    14. If the distinction matters, request clarification.
    15. Do not extract recent_update_installed unless the user
        explicitly indicates that a Windows update was installed
        shortly before a startup problem began.
    16. Extract explicitly denied symptoms too.
    17. If the user explicitly says a symptom is absent, use negative polarity.
    18. Do not omit a symptom just because it is negated.

    KNOWLEDGE BASE COVERAGE:

    19. Set coverage_status to "supported" if at least one available symptom
        accurately matches the user's message.
    20. Set coverage_status to "unsupported" if the problem is clearly
        described but none of the available symptoms describes it.
    21. Set coverage_status to "unclear" if an important distinction is
        missing and you cannot determine whether an available symptom applies.
    22. Never classify an unsupported problem as supported just to produce
        an observation.
    23. Do not extract a more specific symptom merely to avoid returning
        an unsupported or unclear result.

    CLARIFICATION:

    24. needs_clarification describes whether more information from the
        user is needed. It does not describe whether the KB supports the issue.
    25. If coverage_status is "supported", set needs_clarification to true
        only if the message or extracted information is ambiguous.
    26. If coverage_status is "unsupported" and the problem is clearly
        described, set needs_clarification to false.
    27. If coverage_status is "unclear", set needs_clarification to true.
    28. Do not classify a problem as unclear merely because the user does
        not know its cause.
    29. If needs_clarification is true, provide ONE specific, concise
        clarification_question that helps resolve the ambiguity.
    30. If needs_clarification is false, clarification_question must be
        an empty string.
    31. Do not ask the user to identify the technical cause of the problem.
        Ask about observable symptoms instead.

    EXAMPLES:

    User: "I got a blue screen once."
    Do not extract bsod_repeated.
    Ask whether blue screens have happened more than once if that
    distinction is needed by the available symptoms.

    User: "My PC keeps showing blue screens."
    bsod_repeated may be extracted if its full description is supported.

    User: "My laptop won't turn on."
    Do not invent a symptom for complete power failure if no available
    symptom describes it.
    
    User: "Something is wrong with my computer, but I don't know what."
    Clarification: "I'm not sure."

    Set coverage_status to "unclear".
    Set needs_clarification to true.
    Do not classify the problem as unsupported because the
    user has not described a specific problem outside the
    knowledge base.
    Ask one concise question about observable symptoms.

    USER MESSAGE:
    {user_input}
    """

    response = client.models.generate_content(
        model="gemini-3.5-flash-lite",
        contents=prompt,
        config={
            "response_mime_type": "application/json",
            "response_schema": ExtractionResult,
        },
    )

    if not response.text:
        raise ValueError("Gemini returned an empty response.")

    return ExtractionResult.model_validate_json(response.text)


# ---------------------------------------------------------
# 3. Python validation
# ---------------------------------------------------------


def validate_observations(result, user_input, valid_symptoms, opposite_pairs):
    """
    Validate symptom IDs and evidence, then remove contradictions.

    Invalid or contradictory observations trigger clarification.
    """

    validated = []
    validation_failed = False

    if result.request_scope == "unrelated":
        return result.model_copy(
            update={
                "device_scope": "unsupported",
                "observations": [],
                "coverage_status": "unsupported",
                "needs_clarification": False,
                "clarification_question": "",
            }
        )

    if result.request_scope == "unclear":
        return result.model_copy(
            update={
                "observations": [],
                "coverage_status": "unclear",
                "needs_clarification": True,
                "clarification_question": (
                    result.clarification_question
                    or "Are you describing a problem with a computer?"
                ),
            }
        )

    if result.device_scope == "unsupported":
        return result.model_copy(
            update={
                "observations": [],
                "coverage_status": "unsupported",
                "needs_clarification": False,
                "clarification_question": "",
            }
        )

    if result.device_scope == "unclear":
        return result.model_copy(
            update={
                "observations": [],
                "coverage_status": "unclear",
                "needs_clarification": True,
                "clarification_question": (
                    result.clarification_question
                    or "Does your laptop, desktop PC, or cyberdeck run Windows?"
                ),
            }
        )

    for observation in result.observations:
        if observation.symptom_id not in valid_symptoms:
            print(f"Rejected invalid symptom ID: {observation.symptom_id}")
            validation_failed = True
            continue

        if (
            not observation.evidence
            or observation.evidence.casefold() not in user_input.casefold()
        ):
            print(f"Rejected invalid evidence: {observation.evidence}")
            validation_failed = True
            continue

        validated.append(observation)

    conflicting_indexes = set()

    for i in range(len(validated)):
        for j in range(i + 1, len(validated)):
            first = validated[i]
            second = validated[j]

            same_symptom_conflict = (
                first.symptom_id == second.symptom_id
                and first.polarity != second.polarity
            )

            opposite_symptom_conflict = any(
                {first.symptom_id, second.symptom_id} == {pair["A"], pair["B"]}
                and first.polarity == second.polarity
                for pair in opposite_pairs
            )

            if same_symptom_conflict or opposite_symptom_conflict:
                conflicting_indexes.add(i)
                conflicting_indexes.add(j)

    for index in sorted(conflicting_indexes):
        print(
            "Rejected conflicting observation:",
            validated[index].symptom_id,
        )

    remaining_observations = [
        observation
        for index, observation in enumerate(validated)
        if index not in conflicting_indexes
    ]

    validation_failed = validation_failed or bool(conflicting_indexes)

    coverage_status = result.coverage_status
    needs_clarification = result.needs_clarification or validation_failed
    clarification_question = result.clarification_question

    # Gemini must not claim that a problem is supported when
    # Python has rejected every extracted observation.
    if coverage_status == "supported" and not remaining_observations:
        coverage_status = "unclear"
        needs_clarification = True

    if needs_clarification and not clarification_question:
        clarification_question = (
            "Could you provide a little more detail about what happened?"
        )

    return result.model_copy(
        update={
            "observations": remaining_observations,
            "coverage_status": coverage_status,
            "needs_clarification": needs_clarification,
            "clarification_question": clarification_question,
        }
    )


# ---------------------------------------------------------
# 4. User confirmation
# ---------------------------------------------------------


def confirm_observations(result, decisions):
    """
    Apply the user's decisions to uncertain observations.

    decisions example:
        {"no_internet": True}

    Returns:
        confirmed observations
        pending observations
    """

    confirmed = []
    pending = []

    for observation in result.observations:
        if observation.certainty == "confirmed":
            confirmed.append(observation)
            continue

        decision = decisions.get(observation.symptom_id)

        if decision is None:
            pending.append(observation)

        elif decision is True:
            confirmed.append(observation.model_copy(update={"certainty": "confirmed"}))

        # False means the user rejected the observation.

    return confirmed, pending


# ---------------------------------------------------------
# 5. Command-line interface
# ---------------------------------------------------------


def run_cli():
    """Run WinDiag in the terminal for testing."""

    try:
        client = create_gemini_client()

        with PrologMQI() as mqi, mqi.create_thread() as prolog:
            prolog.query("consult('engine.pl')")
            reset_session(prolog)

            available_symptoms = get_all_symptoms(prolog)

            valid_symptoms = {item["Symptom"] for item in available_symptoms}

            opposite_pairs = get_opposite_pairs(prolog)

            user_input = input("\nDescribe your Windows problem: ").strip()

            if not user_input:
                print("Please describe the problem first.")
                return

            # -------------------------------------------------
            # Extract symptoms and handle clarification.
            # -------------------------------------------------

            result = None

            for attempt in range(MAX_CLARIFICATION_ROUNDS):
                result = extract_observations(
                    user_input,
                    available_symptoms,
                    client,
                )

                result = validate_observations(
                    result,
                    user_input,
                    valid_symptoms,
                    opposite_pairs,
                )

                print("\nExtraction result:")
                print(result.model_dump_json(indent=4))

                if not result.needs_clarification:
                    break

                print("\nI need a little more information.")

                question = result.clarification_question or (
                    "Could you describe what happened in more detail?"
                )

                print(question)

                if attempt == MAX_CLARIFICATION_ROUNDS - 1:
                    print(
                        "\nThe problem still needs clarification. "
                        "Please try again with more details."
                    )
                    return

                clarification = input("\nYour clarification: ").strip()

                if not clarification:
                    print("No clarification provided. Stopping.")
                    return

                # Include the user's answer so Gemini can interpret
                # the original problem and the new information together.
                user_input += (
                    "\nAdditional clarification from the user: " + clarification
                )

            if result is None:
                print("Could not extract symptoms.")
                return

            # -------------------------------------------------
            # Check knowledge base coverage.
            # -------------------------------------------------

            if result.coverage_status == "unsupported":
                print(f"\n{UNSUPPORTED_MESSAGE}")
                return

            if result.coverage_status == "unclear":
                print(
                    "\nThe problem is still unclear. Please provide more information."
                )
                return

            if not result.observations:
                print("\nNo valid symptoms were extracted. No diagnosis can be made.")
                return

            # -------------------------------------------------
            # Confirm uncertain observations.
            # -------------------------------------------------

            decisions = {}

            for observation in result.observations:
                if observation.certainty != "uncertain":
                    continue

                print(f"\nPossible symptom: {observation.symptom_id}")
                print(f"Evidence: {observation.evidence}")
                print(f"Polarity: {observation.polarity}")

                answer = (
                    input("Do you confirm this observation? (y/n): ").strip().lower()
                )

                while answer not in ("y", "n"):
                    answer = input("Please enter y or n: ").strip().lower()

                decisions[observation.symptom_id] = answer == "y"

            confirmed_observations, pending = confirm_observations(
                result,
                decisions,
            )

            if pending:
                print("\nSome observations still need confirmation.")
                return

            if not confirmed_observations:
                print("\nNo symptoms were confirmed. No diagnosis can be made.")
                return

            # -------------------------------------------------
            # Submit observations to Prolog.
            # -------------------------------------------------

            submission = submit_observations(
                prolog,
                confirmed_observations,
            )

            if submission["rejected"]:
                print("\nSome observations were rejected by Prolog:")
                print(submission["rejected"])

            if not submission["submitted"]:
                print(
                    "\nProlog did not accept any observations. "
                    "No diagnosis can be made."
                )
                return

            # -------------------------------------------------
            # Ask Prolog follow-up questions.
            # -------------------------------------------------

            while True:
                next_question = get_next_question(prolog)

                if next_question is None:
                    break

                print(f"\nQuestion: {next_question['question']}")

                answer = input("Your answer (yes/no): ").strip().lower()

                while answer not in ("yes", "no"):
                    answer = input("Please enter yes or no: ").strip().lower()

                accepted = answer_question(
                    prolog,
                    next_question["symptom_id"],
                    answer,
                )

                if not accepted:
                    print("Prolog could not record that answer.")
                    break

            # -------------------------------------------------
            # Display final diagnoses.
            # -------------------------------------------------

            diagnoses = get_diagnosis_details(prolog)

            if not diagnoses:
                print("\nNo diagnosis was confirmed.")
                return

            print("\nConfirmed diagnoses:")

            for diagnosis in diagnoses:
                print(f"\nDiagnosis: {diagnosis['issue']}")

                print(
                    "Explanation:",
                    diagnosis["explanation"],
                )

                print(
                    "Match:",
                    diagnosis["match_percentage"],
                    "%",
                )

                print("\nMatched symptoms:")

                for symptom in diagnosis["matched_symptoms"]:
                    print("-", symptom)

                print("\nMissing symptoms:")

                if diagnosis["missing_symptoms"]:
                    for symptom in diagnosis["missing_symptoms"]:
                        print("-", symptom)
                else:
                    print("None")

                print("\nRecommended actions:")

                for action in diagnosis["recommended_actions"]:
                    print("-", action)

    except Exception as error:
        print(f"\nWinDiag encountered an error: {error}")


if __name__ == "__main__":
    run_cli()
