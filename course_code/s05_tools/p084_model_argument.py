# Prompt #84 - a Pydantic model as a tool argument
# Run prompt: "The checkout page crashes for every customer since this morning! Please open a ticket."

from typing import Literal

from dotenv import load_dotenv
from pydantic import BaseModel, Field
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class Ticket(BaseModel):
    title: str = Field(description="Short summary, at most 8 words")
    priority: Literal["low", "medium", "high"]
    component: str
    tags: list[str]


agent = Agent("anthropic:claude-haiku-5-5", instructions="You are a helpdesk bot. Be brief.")


@agent.tool_plain
def create_ticket(ticket: Ticket) -> str:
    """Open a ticket in the issue tracker."""
    print("  [tool] got", repr(ticket))  # already validated by Pydantic
    return "Created ticket #4812"


print(agent.run_sync(
    "The checkout page crashes for every customer since this morning! Please open a ticket."
).output)
