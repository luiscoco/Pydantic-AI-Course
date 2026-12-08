from typing import Literal
from pydantic_evals import Case, Dataset
from pydantic_evals.evaluators import EqualsExpected
from pydantic_ai import Agent
agent = Agent("anthropic:claude-haiku-5-5", output_type=Literal["positive", "negative"])
async def answer(text: str) -> str:
    return (await agent.run(text)).output
dataset = Dataset(name="sentiment", cases=[
    Case(name="happy", inputs="I love it!", expected_output="positive"),
    Case(name="not_bad", inputs="Not bad at all.", expected_output="positive"),
    Case(name="sarcasm", inputs="Great, it broke again.", expected_output="negative")],
    evaluators=[EqualsExpected()])
free = Agent("anthropic:claude-haiku-5-5")   # v1: free text, which rarely equals "positive"
async def answer_v1(text: str) -> str:
    return (await free.run(f"Sentiment of: {text}")).output
answer_v2 = answer   # v2: output_type=Literal["positive", "negative"]
r1 = dataset.evaluate_sync(answer_v1, name="v1")
r2 = dataset.evaluate_sync(answer_v2, name="v2")

# show v2, with the changes against v1
r2.print(baseline=r1)

for case in r2.cases:            # dig into one case
    print(case.name, case.assertions)

