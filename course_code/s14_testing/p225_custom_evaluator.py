# Prompt #225 - a custom evaluator
# Run: the seven cases again, now checking the category and two rules for the reply

import re
from dataclasses import dataclass

from pydantic_evals import Dataset
from pydantic_evals.evaluators import EvaluationReason, Evaluator, EvaluatorContext

from p214_triage_agent import ORDERS, Deps, Triage, triage_agent
from p223_dataset import dataset


async def triage(email: str) -> Triage:  # this time the task returns the whole Triage
    return (await triage_agent.run(email, deps=Deps(ORDERS))).output


@dataclass
class RightCategory(Evaluator):
    def evaluate(self, ctx: EvaluatorContext[str, Triage]) -> bool:
        return ctx.output.category == ctx.expected_output


@dataclass
class ReplyRules(Evaluator):
    max_sentences: int = 2  # evaluators are dataclasses, so they can have settings

    def evaluate(self, ctx: EvaluatorContext[str, Triage]) -> dict[str, bool | EvaluationReason | int]:
        reply = ctx.output.reply
        sentences = len(re.findall(r"[.!?](?:\s|$)", reply))
        order = re.search(r"RC-\d+", ctx.inputs)  # if the email gives an order number, the reply repeats it
        return {
            "short": EvaluationReason(sentences <= self.max_sentences, reason=f"{sentences} sentences"),
            "order_id": order is None or order.group() in reply,  # bool -> an assertion (pass or fail)
            "chars": len(reply),  # a number -> a score
        }


if __name__ == "__main__":
    full = Dataset[str, Triage, dict](name="triage-full", cases=dataset.cases,
                                      evaluators=[RightCategory(), ReplyRules()])
    report = full.evaluate_sync(triage, progress=False)
    report.print(include_durations=False, width=86)
    for case in report.cases:  # the details are also data, for your own checks
        failed = [f"{name} ({r.reason})" if r.reason else name for name, r in case.assertions.items() if not r.value]
        if failed:
            print(f"{case.name}: failed {failed} -> {case.output.reply!r}")
