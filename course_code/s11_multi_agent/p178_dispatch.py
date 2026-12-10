# Prompt #178 - dispatching to specialist agents
# Run prompt: three customer messages, routed and then answered by the right specialist

from typing import Literal

from dotenv import load_dotenv
from pydantic import BaseModel
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class Route(BaseModel):
    team: Literal["billing", "technical", "sales"]


router = Agent("anthropic:claude-haiku-5-5", output_type=Route,
               instructions="Choose the team for a customer message.")

SPECIALISTS = {  # each specialist: its own instructions (and could have its own tools and model)
    "billing": Agent("anthropic:claude-haiku-5-5", instructions=(
        "You are in billing. Refunds take 5 working days. Answer in two sentences.")),
    "technical": Agent("anthropic:claude-haiku-5-5", instructions=(
        "You are in tech support. Ask for the app version if it is missing. Answer in two sentences.")),
    "sales": Agent("anthropic:claude-haiku-5-5", instructions=(
        "You are in sales. Volume discounts: 10% from 20 licences, 20% from 50. Answer in two sentences.")),
}


def handle(message: str) -> str:
    team = router.run_sync(message).output.team  # 1. decide
    answer = SPECIALISTS[team].run_sync(message).output  # 2. dispatch
    return f"[{team}] {answer}"


for message in ["I was charged twice for my subscription this month.",
                "The app crashes when I upload a big photo.",
                "Do you offer a discount for 50 licences?"]:
    print(f"> {message}\n  {handle(message)}\n")
