# Prompt #224 - running an evaluation
# Run: the triage agent on the seven cases of Prompt #223, compared with the expected category

from pydantic_evals.evaluators import EqualsExpected

from p214_triage_agent import ORDERS, Deps, triage_agent
from p223_dataset import dataset


async def triage_category(email: str) -> str:
    """The task under evaluation: one input in, one output out."""
    result = await triage_agent.run(email, deps=Deps(ORDERS))
    return result.output.category


dataset.add_evaluator(EqualsExpected())  # passes when the output equals expected_output
report = dataset.evaluate_sync(triage_category, progress=False)  # runs the cases concurrently
report.print(include_output=True, include_expected_output=True, width=86)
