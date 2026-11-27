import re

import streamlit as st

from diagnostic_service import DiagnosticSession


# -------------------------------------------------
# 1. Page configuration
# -------------------------------------------------

st.set_page_config(
    page_title="WinDiag - Windows Troubleshooter",
    page_icon="🖥️",
    layout="centered",
)


# -------------------------------------------------
# 2. Visual styling
# -------------------------------------------------

st.markdown(
    """
    <style>
    /* Main layout */
    .block-container {
        padding-top: 2rem;
        padding-bottom: 3rem;
    }

    /* Header */
    .windig-header {
        padding: 1.3rem 1.5rem;
        border-radius: 14px;
        background: var(--secondary-background-color);
        border: 1px solid rgba(128, 128, 128, 0.18);
        margin-bottom: 1.5rem;
    }

    .windig-header h1 {
        margin: 0;
        font-size: 2rem;
        font-weight: 700;
    }

    .windig-header p {
        margin: 0.4rem 0 0 0;
        color: var(--text-color);
        opacity: 0.7;
    }

    /* Panels and cards */
    [data-testid="stVerticalBlockBorderWrapper"] {
        border: 1px solid rgba(128, 128, 128, 0.30) !important;
        border-radius: 14px !important;
        overflow: hidden;
    }

    /* Buttons */
    .stButton > button,
    .stFormSubmitButton > button {
        border-radius: 9px;
        min-height: 2.7rem;
        font-weight: 600;
        transition: border-color 0.2s ease;
    }

    /* Text areas */
    .stTextArea textarea {
        border-radius: 9px;
    }

    /* Metrics */
    [data-testid="stMetric"] {
        background: var(--secondary-background-color);
        padding: 0.8rem 1rem;
        border-radius: 10px;
        border: 1px solid rgba(128, 128, 128, 0.15);
    }

    /* Progress bar */
    [data-testid="stProgressBar"] {
        border-radius: 20px;
    }

    /* Sidebar */
    [data-testid="stSidebar"] {
        border-right: 1px solid rgba(128, 128, 128, 0.15);
    }

    /* Small labels */
    .windig-muted {
        opacity: 0.65;
        font-size: 0.85rem;
    }
    </style>
    """,
    unsafe_allow_html=True,
)


# -------------------------------------------------
# 3. Helper functions
# -------------------------------------------------


def format_label(value):
    """Convert internal IDs into readable names."""

    value = str(value).replace("_", " ").replace("-", " ")
    value = value.title()

    acronyms = {
        "Vpn": "VPN",
        "Dns": "DNS",
        "Wifi": "Wi-Fi",
        "Ip": "IP",
        "Usb": "USB",
        "Cpu": "CPU",
        "Gpu": "GPU",
        "Ram": "RAM",
        "Hdmi": "HDMI",
        "Tcp": "TCP",
        "Udp": "UDP",
        "Http": "HTTP",
        "Https": "HTTPS",
        "Ssd": "SSD",
        "Hdd": "HDD",
        "Windows": "Windows",
    }

    for original, replacement in acronyms.items():
        value = re.sub(
            rf"\b{original}\b",
            replacement,
            value,
        )

    return value


def process_result(result):
    """Handle the transition from follow-up questions to results."""

    if result["status"] == "results_ready":
        return session.get_results()

    if result["status"] == "followup" and result["question"] is None:
        return session.get_results()

    return result


def render_symptom_list(symptoms, marker="✓"):
    """Display a readable list of symptoms."""

    for symptom in symptoms:
        st.write(f"{marker} {format_label(symptom)}")


# -------------------------------------------------
# 4. Application header
# -------------------------------------------------

st.markdown(
    """
    <div class="windig-header">
        <h1>🖥️ WinDiag</h1>
        <p>Your intelligent Windows troubleshooting assistant</p>
    </div>
    """,
    unsafe_allow_html=True,
)


# -------------------------------------------------
# 5. Initialize diagnostic session
# -------------------------------------------------

if "diagnostic_session" not in st.session_state:
    session = DiagnosticSession()

    try:
        session.start()
        st.session_state.diagnostic_session = session
        st.session_state.workflow_result = None

    except Exception as error:
        session.close()
        st.error(f"Could not start WinDiag: {error}")
        st.stop()


session = st.session_state.diagnostic_session


# -------------------------------------------------
# 6. Initial problem form
# -------------------------------------------------

if st.session_state.workflow_result is None:
    st.subheader("Let's diagnose your PC")

    st.caption(
        "Describe what's happening with your Windows computer. "
        "Include error messages or unusual behavior if possible."
    )

    with st.container(border=True):
        st.markdown("### Describe your problem")

        with st.form("problem_form"):
            user_input = st.text_area(
                "What is happening with your computer?",
                placeholder=(
                    "Example: My laptop keeps showing blue screens "
                    "after installing a driver."
                ),
                height=140,
                key="problem_input",
            )

            submitted = st.form_submit_button(
                "🔍  Analyze problem",
                type="primary",
                use_container_width=True,
            )

        if submitted:
            if not user_input.strip():
                st.warning("Please describe your Windows problem first.")

            else:
                with st.spinner("WinDiag is analyzing your problem..."):
                    result = session.analyze_problem(user_input)

                    st.session_state.workflow_result = process_result(result)

                st.rerun()


# -------------------------------------------------
# 7. Diagnostic workflow
# -------------------------------------------------

else:
    result = st.session_state.workflow_result
    status = result["status"]

    # ---------------------------------------------
    # A. Clarification
    # ---------------------------------------------

    if status == "clarification":
        st.subheader("A little more information is needed")

        with st.container(border=True):
            st.markdown("### Help us understand the problem")

            st.info(result["question"])

            with st.form("clarification_form"):
                clarification = st.text_area(
                    "Your clarification",
                    placeholder="Describe what happens...",
                    height=110,
                )

                submitted = st.form_submit_button(
                    "Continue",
                    type="primary",
                    use_container_width=True,
                )

            if submitted:
                if not clarification.strip():
                    st.warning("Please provide a clarification.")

                else:
                    with st.spinner("Analyzing your clarification..."):
                        next_result = session.answer_clarification(clarification)

                        st.session_state.workflow_result = process_result(next_result)

                    st.rerun()

    # ---------------------------------------------
    # B. Confirm uncertain symptoms
    # ---------------------------------------------

    elif status == "confirmation":
        st.subheader("Review detected symptoms")

        st.caption(
            "WinDiag identified possible symptoms. "
            "Confirm whether each one applies to your computer."
        )

        with st.form("confirmation_form"):
            decisions = {}

            for observation in result["observations"]:
                symptom_id = observation["symptom_id"]

                with st.container(border=True):
                    st.markdown(f"### {format_label(symptom_id)}")

                    st.caption(f"Evidence: {observation['evidence']}")

                    polarity = observation["polarity"].title()

                    st.caption(f"Detected polarity: {polarity}")

                    answer = st.radio(
                        "Does this symptom apply to your computer?",
                        options=["Yes", "No"],
                        index=None,
                        horizontal=True,
                        key=f"confirm_{symptom_id}",
                    )

                    decisions[symptom_id] = answer

            st.divider()

            submitted = st.form_submit_button(
                "Submit confirmations",
                type="primary",
                use_container_width=True,
            )

        if submitted:
            if any(answer is None for answer in decisions.values()):
                st.warning("Please answer every symptom confirmation.")

            else:
                decisions = {
                    symptom: answer == "Yes" for symptom, answer in decisions.items()
                }

                next_result = session.confirm_pending_observations(decisions)

                st.session_state.workflow_result = process_result(next_result)

                st.rerun()

    # ---------------------------------------------
    # C. Prolog follow-up questions
    # ---------------------------------------------

    elif status == "followup":
        st.subheader("Additional diagnostic question")

        question = result["question"]

        with st.container(border=True):
            st.markdown("### Help narrow down the cause")

            st.info(question["question"])

            with st.form("followup_form"):
                answer = st.radio(
                    "Your answer:",
                    options=["Yes", "No"],
                    index=None,
                    horizontal=True,
                )

                submitted = st.form_submit_button(
                    "Submit answer",
                    type="primary",
                    use_container_width=True,
                )

            if submitted:
                if answer is None:
                    st.warning("Please select Yes or No.")

                else:
                    next_result = session.answer_followup(
                        question["symptom_id"],
                        answer.lower(),
                    )

                    st.session_state.workflow_result = process_result(next_result)

                    st.rerun()

    # ---------------------------------------------
    # D. Final diagnoses
    # ---------------------------------------------

    elif status == "completed":
        st.success("Diagnosis completed!")

        st.subheader("Your diagnostic results")

        diagnoses = result["diagnoses"]

        if not diagnoses:
            st.info("No confirmed diagnoses are available.")

        for index, diagnosis in enumerate(diagnoses, start=1):
            issue_name = format_label(diagnosis["issue"])

            match = diagnosis["match_percentage"]

            matched = diagnosis["matched_symptoms"]
            missing = diagnosis["missing_symptoms"]
            actions = diagnosis["recommended_actions"]

            with st.container(border=True):
                # Diagnosis header
                st.caption(f"DIAGNOSIS {index}")

                st.markdown(f"## {issue_name}")

                st.write(diagnosis["explanation"])

                st.divider()

                # Knowledge-base match
                st.markdown("**Knowledge-base rule match**")

                st.caption(
                    "Shows how closely the confirmed symptoms match "
                    "the conditions defined in the knowledge base. "
                    "It is not a guarantee of diagnostic accuracy."
                )

                match_col1, match_col2 = st.columns([3, 1])

                with match_col1:
                    # Keep the progress value within Streamlit's range.
                    progress = max(0, min(float(match) / 100, 1))

                    st.progress(progress)

                with match_col2:
                    st.metric(
                        "Match",
                        f"{match}%",
                    )

                st.divider()

                # Symptom comparison
                col1, col2 = st.columns(2)

                with col1:
                    st.markdown("**:green[✓ Matched symptoms]**")

                    if matched:
                        render_symptom_list(matched)

                    else:
                        st.caption("No matched symptoms.")

                with col2:
                    st.markdown("**Missing symptoms**")

                    if missing:
                        for symptom in missing:
                            st.write(f"• {format_label(symptom)}")

                    else:
                        st.success("No missing symptoms.")

                st.divider()

                # Recommended actions
                st.markdown("### 🛠️ Recommended actions")

                if actions:
                    for action_index, action in enumerate(
                        actions,
                        start=1,
                    ):
                        with st.container(border=True):
                            st.markdown(f"**Step {action_index}**")

                            st.write(action)

                else:
                    st.caption("No recommended actions available.")

        # Observed and denied symptoms
        with st.expander("📋  View observed and denied symptoms"):
            col1, col2 = st.columns(2)

            with col1:
                st.markdown("**:green[Observed symptoms]**")

                if result["observed_symptoms"]:
                    render_symptom_list(result["observed_symptoms"])

                else:
                    st.caption("No observed symptoms.")

            with col2:
                st.markdown("**:red[Denied symptoms]**")

                if result["denied_symptoms"]:
                    render_symptom_list(
                        result["denied_symptoms"],
                        marker="✗",
                    )

                else:
                    st.caption("No denied symptoms.")

    # ---------------------------------------------
    # E. Other diagnostic outcomes
    # ---------------------------------------------

    elif status == "unsupported":
        st.warning(result["message"])

    elif status == "no_diagnosis":
        st.subheader("Diagnostic results")

        with st.container(border=True):
            st.markdown("## 🔎 No confirmed diagnosis")

            st.info(
                "WinDiag couldn't find a sufficiently supported "
                "diagnosis in its knowledge base."
            )

            st.write(
                "Your symptoms may still indicate a problem that "
                "isn't currently covered by the available diagnostic rules."
            )

            st.markdown("### What can you do next?")

            st.markdown(
                """
                - **Describe additional symptoms:** Include any new
                  error messages or unusual computer behavior.
                - **Review your answers:** Make sure the symptoms and
                  follow-up answers accurately describe your PC.
                - **Try another diagnosis:** Start a new session if
                  you want to investigate a different problem.
                """
            )

            st.caption(
                "A diagnosis is only presented when the available "
                "evidence sufficiently supports a knowledge-base rule."
            )

        with st.expander("📋 View observed and denied symptoms"):
            observed = result.get("observed_symptoms", [])
            denied = result.get("denied_symptoms", [])

            col1, col2 = st.columns(2)

        with col1:
            st.markdown("**:green[Observed symptoms]**")

            if observed:
                render_symptom_list(observed)
            else:
                st.caption("No observed symptoms were recorded.")

        with col2:
            st.markdown("**:red[Denied symptoms]**")

            if denied:
                render_symptom_list(denied, marker="✗")
            else:
                st.caption("No denied symptoms were recorded.")

    elif status in (
        "unclear",
        "no_observations",
        "no_confirmed_observations",
        "submission_failed",
        "clarification_limit",
    ):
        st.info(result["message"])

    elif status == "error":
        st.error(result["message"])

    else:
        st.error(f"Unexpected workflow status: {status}")

    # ---------------------------------------------
    # F. New diagnosis
    # ---------------------------------------------

    st.divider()

    if st.button(
        "🔄  Start a new diagnosis",
        type="primary",
        use_container_width=True,
    ):
        session.reset()

        st.session_state.workflow_result = None
        st.session_state.problem_input = ""

        # Clear previous symptom confirmations.
        for key in list(st.session_state.keys()):
            if isinstance(key, str) and key.startswith("confirm_"):
                del st.session_state[key]

        st.rerun()


# -------------------------------------------------
# 8. Sidebar
# -------------------------------------------------

with st.sidebar:
    st.title("🖥️ WinDiag")

    st.caption("Windows Troubleshooting Expert System")

    st.divider()

    st.markdown("### Diagnostic engine")

    st.success("System active")

    st.divider()

    st.markdown("### Powered by")

    st.write("✨ Gemini AI")

    st.write("🐍 Python + Pydantic")

    st.write("⚙️ SWI-Prolog")

    st.divider()

    st.caption(
        "WinDiag combines natural-language symptom extraction "
        "with rule-based diagnostic reasoning."
    )
