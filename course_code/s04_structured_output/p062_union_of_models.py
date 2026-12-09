# Prompt #62 - a union of two output models
# Run prompt: two support messages, one about money and one about a bug.

from dotenv import load_dotenv
from pydantic import BaseModel
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class Refund(BaseModel):
    order_id: str
    reason: str


class BugReport(BaseModel):
    feature: str
    steps: list[str]


# A list of types: the model picks the one that fits each message
agent = Agent("anthropic:claude-haiku-5-5", output_type=[Refund, BugReport])

messages = [
    "Order A-1042 arrived broken, I want my money back.",
    "When I click Export, then pick PDF, the app freezes.",
]
for msg in messages:
    out = agent.run_sync(msg).output
    print(type(out).__name__, "->", out)
