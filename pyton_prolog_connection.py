from swiplserver import PrologMQI


# Resets the diagnostic session
def reset_session(prolog):
    result = prolog.query("api_reset")
    return bool(result)


# Records user answer to a user's symptoms question
def answer_question(prolog, symptom, answer):
    if answer not in ("yes", "no"):
        raise ValueError("Answer must be 'yes' or 'no'.")

    result = prolog.query(f"api_answer({symptom}, {answer})")
    return bool(result)


# Gets the next question from Prolog
def get_next_question(prolog):
    result = prolog.query("api_next_question(Symptom)")

    if not result:
        return None

    symptom = result[0]["Symptom"]

    if symptom == "none":
        return None

    description = prolog.query(f"api_symptom_description({symptom}, Description)")

    if not description:
        return None

    return {
        "symptom_id": symptom,
        "question": description[0]["Description"],
    }


# Retrieves confirmed diagnoses from Prolog
def get_confirmed_diagnoses(prolog):
    result = prolog.query("api_confirmed(Issues)")

    if not result:
        return []

    return result[0]["Issues"]


# Retrieves recommended actions for a diagnosis
def get_recommended_actions(prolog, issue):
    result = prolog.query(f"api_actions({issue}, Actions)")

    if not result:
        return []

    return result[0]["Actions"]


# Retrieves observed symptoms from Prolog
def get_observed_symptoms(prolog):
    result = prolog.query("api_observed(Symptoms)")

    if not result:
        return []

    return result[0]["Symptoms"]


# Retrieves denied symptoms from Prolog
def get_denied_symptoms(prolog):
    result = prolog.query("api_denied(Symptoms)")

    if not result:
        return []

    return result[0]["Symptoms"]


# Retrieves the reason for asking a symptom question
def get_question_reason(prolog, symptom):
    result = prolog.query(f"api_why_ask({symptom}, Reason)")

    if not result:
        return None

    return result[0]["Reason"]


# Adds a known symptom directly to the session
def add_symptom(prolog, symptom):
    result = prolog.query(f"api_add_symptom({symptom})")
    return bool(result)


# Gives explanation of the diagnosis
def get_explanation(prolog, issue):
    result = prolog.query(f"api_explain({issue}, Explanation)")

    if not result:
        return None

    data = result[0]["Explanation"]

    return {
        "description": data["args"][0],
        "matched": data["args"][1],
        "missing": data["args"][2],
        "percentage": data["args"][3],
    }


# Retrieves all symptom IDs and descriptions
def get_all_symptoms(prolog):
    symptoms = prolog.query("api_symptom_description(Symptom, Description)")

    if not isinstance(symptoms, list):
        return []

    return symptoms


# Retrieves opposite symptom pairs from the knowledge base
def get_opposite_pairs(prolog):
    return prolog.query("opposite(A, B)")


# Sends confirmed observations to Prolog
def submit_observations(prolog, observations):
    submitted = []
    rejected = []

    for observation in observations:
        if observation.certainty != "confirmed":
            continue

        answer = "yes" if observation.polarity == "positive" else "no"

        accepted = answer_question(
            prolog,
            observation.symptom_id,
            answer,
        )

        record = {
            "symptom_id": observation.symptom_id,
            "answer": answer,
        }

        if accepted:
            submitted.append(record)
        else:
            rejected.append(record)

    return {
        "submitted": submitted,
        "rejected": rejected,
    }


# Retrieves confirmed diagnoses with explanations and recommended actions
def get_diagnosis_details(prolog):
    issues = get_confirmed_diagnoses(prolog)
    diagnoses = []

    for issue in issues:
        explanation = get_explanation(prolog, issue)

        if explanation is None:
            continue

        actions = get_recommended_actions(prolog, issue)

        diagnoses.append(
            {
                "issue": issue,
                "explanation": explanation["description"],
                "matched_symptoms": explanation["matched"],
                "missing_symptoms": explanation["missing"],
                "match_percentage": explanation["percentage"],
                "recommended_actions": actions,
            }
        )

    return diagnoses


# Connection of Python to Prolog
if __name__ == "__main__":
    with PrologMQI() as mqi, mqi.create_thread() as prolog:
        prolog.query("consult('engine.pl')")

        reset_session(prolog)

        symptoms = get_all_symptoms(prolog)

        print(f"All symptoms: {len(symptoms)}")
