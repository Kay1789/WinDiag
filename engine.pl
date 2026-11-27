% to load our knowledge base
:- ensure_loaded('winDiag_knowledge_base.pl').

:- dynamic denied_symptom/1.
:- dynamic observed_symptom/1.

% Extract symptoms we require by a diagnosis
inspect_rule_symptoms(Issue, Symptoms):-
    clause(possible_diagnosis(Issue), Body),
    body_symptoms(Body, Symptoms).

% our single symptom
body_symptoms(observed_symptom(S), [S]).

% our two or more symptoms
body_symptoms((Left, Right), Symptoms):-
    body_symptoms(Left, LeftSymptoms),
    body_symptoms(Right, RightSymptoms),
    append(LeftSymptoms, RightSymptoms, Symptoms).

% Comparing our required symptoms with observed symptoms
compare_symptoms([], _, [], []).

compare_symptoms([Symptom | Rest], Observed, Matched, Missing):-
    (
        member(Symptom, Observed)
    ->  Matched = [Symptom | OtherMatched],
        compare_symptoms(Rest, Observed, OtherMatched, Missing)
    ;   Missing = [Symptom | OtherMissing],
        compare_symptoms(Rest, Observed, Matched, OtherMissing)
    ).

% Calculate how well our diagnosis matches the observation
score_em(Issue, Observed, Matched, Missing, Percent):-
    inspect_rule_symptoms(Issue, Required),

    compare_symptoms(Required, Observed, Matched, Missing),

    length(Required, Total),
    length(Matched, MatchedCount),

    Total > 0,

    Percent is round(MatchedCount / Total * 100).

% Check whether a diagnosis requires a symptom the user denied,
% or one whose opposite was already observed
ruled_out(Issue):-
    inspect_rule_symptoms(Issue, Required),
    member(Symptom, Required),
    (
        denied_symptom(Symptom)
    ;   conflicting_observation(Symptom)
    ), !.

% Rank all diagnoses by their match percentages
% (diagnoses with no match or ruled out by the user are left out)
ranked(Ranked):-
    findall(
        Percent-Issue,
        (
            clause(possible_diagnosis(Issue), _),
            findall(S, observed_symptom(S), Observed),
            score_em(Issue, Observed, _, _, Percent),
            Percent > 0,
            \+ ruled_out(Issue)
        ),
        Scores
    ),
    keysort(Scores, Ascending),
    reverse(Ascending, Ranked).

% Find diagnoses whose required symptoms are all present
confirmed(Confirmed):-
    findall(
        Issue,
        (
            clause(possible_diagnosis(Issue), _),
            \+ ruled_out(Issue),
            findall(S, observed_symptom(S), Observed),
            score_em(Issue, Observed, _, [], _)
        ),
        Confirmed
    ).

% to get top partial diagnosis matches
partial_matches(Limit, Partials):-
    ranked(Ranked),
    findall(
        Percent-Issue,
        (
            member(Percent-Issue, Ranked),
            Percent >= 50,
            Percent < 100
        ),
        Candidates
    ),
    take(Limit, Candidates, Partials).

% Take only the requested number of results
take(0, _, []):- !.
take(_, [], []).

take(N, [Head | Tail], [Head | Rest]):-
    N > 0,
    Next is N - 1,
    take(Next, Tail, Rest).

% Explain why a diagnosis matches the user's symptoms
explain(Issue, explanation(Description, Matched, Missing, Percent)):-
    issue_description(Issue, _, Description),
    findall(S, observed_symptom(S), Observed),
    score_em(Issue, Observed, Matched, Missing, Percent).

% Select the next missing symptom to investigate
% (goes through the top candidates until one still has an unanswered symptom)
next_question_for(Issue, Symptom):-
    partial_matches(3, Candidates),
    member(_-Issue, Candidates),
    findall(S, observed_symptom(S), Observed),
    score_em(Issue, Observed, _, Missing, _),
    first_unanswered(Missing, Symptom).

% Returns only symptoms to ask about
next_question(none):-
    confirmed(Issues),
    Issues \= [],
    !.

next_question(Symptom):-
    next_question_for(_, Symptom), !.

% Fallback clause if there's no question to ask
next_question(none).

% Explain why the engine selected a certain symptom
why_ask(Symptom, Reason):-
    next_question_for(Issue, Symptom),
    issue_description(Issue, _, Reason).

% Record a positive answer
record_answer(Symptom, yes):-
    symptom_description(Symptom, _),
    \+ conflicting_observation(Symptom),
    retractall(denied_symptom(Symptom)),
    add_observation(Symptom).

% Record a negative answer
% (a "no" is allowed even if the opposite symptom exists, only an observed symptom cannot be denied)
record_answer(Symptom, no):-
    symptom_description(Symptom, _),
    \+ observed_symptom(Symptom),
    (
        denied_symptom(Symptom)
    ->  true
    ;   assertz(denied_symptom(Symptom))
    ).

% Find the first symptom that hasn't been answered
first_unanswered([Symptom | _], Symptom):-
    \+ observed_symptom(Symptom),
    \+ denied_symptom(Symptom).

first_unanswered([_ | Rest], Symptom):-
    first_unanswered(Rest, Symptom).

% Reset the current troubleshooting session
clear_session:-
    clear_observations,
    retractall(denied_symptom(_)).

% ==========================================
% Python API
% ==========================================

% Python API: reset troubleshooting session
api_reset:-
    clear_session.

% Python API: submit a user's answer
api_answer(Symptom, Answer):-
    record_answer(Symptom, Answer).

% Python API: add a recognized symptom
api_add_symptom(Symptom):-
    record_answer(Symptom, yes).

% Python API: retrieve ranked diagnosis results
api_results(Results):-
    confirmed(Issues),
    Issues \= [],
    !,
    findall(100-Issue, member(Issue, Issues), Results).

api_results(Results):-
    ranked(Results).

% Python API: retrieve confirmed diagnoses
api_confirmed(Issues):-
    confirmed(Issues).

% Retrieve the next symptom question
api_next_question(Symptom):-
    next_question(Symptom).

% Explain why a symptom question was selected
api_why_ask(Symptom, Reason):-
    why_ask(Symptom, Reason).

% Retrieve an explanation for a diagnosis
api_explain(Issue, Explanation):-
    explain(Issue, Explanation).

% Retrieve recommended actions for a diagnosis
api_actions(Issue, Actions):-
    findall(Action, diagnosis_action(Issue, Action), Actions).

% Retrieve confirmed symptoms
api_observed(Symptoms):-
    current_observations(Symptoms).

% Retrieve denied symptoms
api_denied(Symptoms):-
    findall(S, denied_symptom(S), Symptoms).

% Retrieve symptom IDs and their descriptions for Python NLP
api_symptom_description(Symptom, Description):-
    symptom_description(Symptom, Description).
