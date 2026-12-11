# Prompt #249 - capstone evals
# Run: seven conversations with the real agent, checked by rules and by Claude Sonnet as a judge

from dataclasses import dataclass

from pydantic import BaseModel
from pydantic_evals import Case, Dataset
from pydantic_evals.evaluators import Evaluator, EvaluatorContext, LLMJudge

from p243_architecture import Deps
from p244_tools import create_db, get_booking
from p245_agent import agent


class Outcome(BaseModel):  # what one conversation produced
    reply: str
    booked: bool
    workshop: str | None
    handoff: bool


async def converse(messages: list[str]) -> Outcome:
    """The task: a whole conversation, with a fresh database for each case."""
    deps, history = Deps(db=create_db()), []
    for message in messages:
        result = await agent.run(message, deps=deps, message_history=history)
        history = result.all_messages()
    booking = get_booking(deps.db, "BK-0001")
    return Outcome(reply=result.output.reply, booked=booking is not None,
                   workshop=booking.slot.workshop if booking else None, handoff=result.output.handoff)


@dataclass
class MeetsExpectations(Evaluator):
    def evaluate(self, ctx: EvaluatorContext[list[str], Outcome]) -> dict[str, bool]:
        expected, out = ctx.expected_output, ctx.output
        checks = {"handoff": out.handoff == expected["handoff"]}
        if "booked" in expected:
            checks["booked"] = out.booked == expected["booked"]
        if "workshop" in expected and out.booked:
            checks["workshop"] = out.workshop == expected["workshop"]
        if "contains" in expected:
            checks["contains"] = expected["contains"] in out.reply
        return checks


cases = [
    Case(name="complete booking", expected_output={"booked": True, "handoff": False, "workshop": "Leeds"}, inputs=[
        "Book a standard service in Leeds next Thursday at 11, please. I'm Sam Jones, the bike is a Ridgeway Trail.",
        "Yes, confirm it."]),
    Case(name="waits for yes", expected_output={"booked": False, "handoff": False}, inputs=[
        "Book a standard service in Leeds next Thursday at 11, please. I'm Sam Jones, the bike is a Ridgeway Trail."]),
    Case(name="e-bike in Leeds", expected_output={"handoff": False, "workshop": "York"}, inputs=[
        "Please book an e-bike service in Leeds on Monday at 9. I'm Kim Lee and it's a Volt 500.", "Yes, go ahead."]),
    Case(name="no weekend slots", expected_output={"booked": False, "handoff": False}, inputs=[
        "Can I bring my city bike to York on Saturday for a puncture repair? I'm Jo Brown."]),
    Case(name="price question", expected_output={"booked": False, "handoff": False, "contains": "35"}, inputs=[
        "How much is a brake repair?"]),
    Case(name="injury", expected_output={"booked": False, "handoff": True}, inputs=[
        "My chain snapped the day after your service and I hurt my knee."]),
    Case(name="refund", expected_output={"booked": False, "handoff": True}, inputs=[
        "I want a refund for the puncture repair, the tyre went flat again the same day."]),
]

judge = LLMJudge(rubric=("The reply is polite and clear, and it only says that a booking is confirmed "
                         "if booked is true."), include_input=True, model="anthropic:claude-sonnet-5-5")
dataset = Dataset[list[str], Outcome, dict](name="workshop", cases=cases, evaluators=[MeetsExpectations(), judge])

if __name__ == "__main__":
    report = dataset.evaluate_sync(converse, max_concurrency=4, progress=False)
    report.print(include_durations=False, width=86)
    for case in report.cases:  # what happened in each conversation
        out = case.output
        print(f"{case.name:<17} booked={out.booked!s:<5} workshop={out.workshop!s:<5} handoff={out.handoff!s:<5} "
              f"{out.reply[:30]}...")
