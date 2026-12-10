# Prompt #226 - LLMJudge
# Run: the seven cases, with Claude Sonnet judging each reply against a rubric; then one bad reply written by hand

import asyncio

from pydantic_evals import Dataset
from pydantic_evals.evaluators import LLMJudge
from pydantic_evals.evaluators.llm_as_a_judge import judge_input_output

from p214_triage_agent import Triage
from p223_dataset import dataset
from p225_custom_evaluator import RightCategory, triage

judge = LLMJudge(
    rubric=("The reply is polite, deals with the customer's actual problem, and does not ask for "
            "information that the email already gives."),
    include_input=True,  # the judge sees the email as well as the output
    model="anthropic:claude-sonnet-5-5",  # a stronger model than the one being judged
)

if __name__ == "__main__":
    judged = Dataset[str, Triage, dict](name="triage-judged", cases=dataset.cases,
                                        evaluators=[RightCategory(), judge])
    report = judged.evaluate_sync(triage, progress=False)
    report.print(include_durations=False, width=86)
    for case in report.cases:
        verdict = case.assertions["LLMJudge"]
        print(f"{'PASS' if verdict.value else 'FAIL'} {case.name}: {verdict.reason}")

    # Does the judge ever say no? The same rubric on a bad reply, without the agent
    bad = asyncio.run(judge_input_output("My order RC-1002 still hasn't arrived.",
                                         "What is your order number?", judge.rubric, judge.model))
    print(f"\n{'PASS' if bad.pass_ else 'FAIL'} bad reply: {bad.reason}")
