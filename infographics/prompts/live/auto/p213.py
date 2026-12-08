from typing import Literal
from pydantic_evals import Case, Dataset
from pydantic_evals.evaluators import EqualsExpected
from pydantic_ai import Agent
agent = Agent("anthropic:claude-haiku-5-5", output_type=Literal["positive", "negative"])
async def answer(text: str) -> str:
    return (await agent.run(text)).output
cases = [Case(name="happy", inputs="I love it!", expected_output="positive"),
         Case(name="sarcasm", inputs="Great, it broke again.", expected_output="negative")]
from pydantic_evals.evaluators import (
    EqualsExpected, IsInstance, MaxDuration)

dataset = Dataset(
    name="sentiment",
    cases=cases,
    evaluators=[EqualsExpected(),
                IsInstance(type_name="str"),
                MaxDuration(seconds=2)],
)
dataset.evaluate_sync(answer).print()
