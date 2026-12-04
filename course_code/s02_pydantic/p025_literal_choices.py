# Prompt #25 - Literal choices
# Run prompt: "My laptop screen is completely black and I have a demo in one hour!"

from typing import Literal

from pydantic import BaseModel, ValidationError
from pydantic_ai import Agent


class Ticket(BaseModel):
    summary: str
    priority: Literal["low", "medium", "high"]  # only these three values


try:
    Ticket(summary="Printer is slow", priority="urgent")
except ValidationError as error:
    print(error.errors()[0]["msg"])

# The model can only choose one of the allowed values.
agent = Agent("anthropic:claude-sonnet-5-5", output_type=Ticket)
ticket = agent.run_sync(
    "My laptop screen is completely black and I have a demo in one hour!"
).output
print(ticket.priority, "-", ticket.summary)
