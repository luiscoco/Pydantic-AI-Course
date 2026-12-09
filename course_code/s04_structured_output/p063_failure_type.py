# Prompt #63 - a failure type for "I cannot answer"
# Run prompt: one question the agent can answer, one it cannot.

from dotenv import load_dotenv
from pydantic import BaseModel
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class Answer(BaseModel):
    answer: str
    confidence: float  # 0 to 1


class CannotAnswer(BaseModel):
    """Use this when the question cannot be answered reliably."""

    reason: str


agent = Agent("anthropic:claude-haiku-5-5", output_type=[Answer, CannotAnswer])

for q in ["What is the capital of Australia?", "What did my neighbour eat for breakfast?"]:
    out = agent.run_sync(q).output
    if isinstance(out, CannotAnswer):
        print(f"{q}\n  -> cannot answer: {out.reason}")
    else:
        print(f"{q}\n  -> {out.answer} (confidence {out.confidence})")
