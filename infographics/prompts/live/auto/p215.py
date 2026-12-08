from pydantic_evals import Case, Dataset
from pydantic_ai import Agent
agent = Agent("anthropic:claude-haiku-5-5")
async def answer(question: str) -> str:
    return (await agent.run(question)).output
cases = [Case(name="short_q", inputs="What is 2 + 2?"),
         Case(name="explain", inputs="Explain how a rainbow forms.")]
from dataclasses import dataclass
from pydantic_evals.evaluators import (
    Evaluator, EvaluatorContext)

@dataclass
class UnderWords(Evaluator):
    limit: int = 50

    def evaluate(self, ctx: EvaluatorContext) -> bool:
        return len(ctx.output.split()) <= self.limit

dataset = Dataset(name="length", cases=cases,
                  evaluators=[UnderWords(limit=50)])
dataset.evaluate_sync(answer).print()

