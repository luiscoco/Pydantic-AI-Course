# Prompt #177 - a router agent that returns a route
# Run prompt: four customer messages, each given a route

from typing import Literal

from dotenv import load_dotenv
from pydantic import BaseModel
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class Route(BaseModel):
    team: Literal["billing", "technical", "sales", "human"]
    reason: str


router = Agent("anthropic:claude-haiku-5-5", output_type=Route,
               instructions="Choose the team for a customer message. Use 'human' for complaints, "
                            "threats or anything you are unsure about. Keep the reason under 10 words.")

MESSAGES = [
    "I was charged twice for my subscription this month.",
    "The app crashes when I upload a photo larger than 10 MB.",
    "Do you offer a discount for 50 licences?",
    "This is the third time I write. I'm calling my lawyer.",
]

for message in MESSAGES:
    route = router.run_sync(message).output
    print(f"{route.team:<10} {message}\n           ({route.reason})")
