# Prompt #175 - agent A, then agent B, in code
# Run prompt: a customer email, first extracted into a Ticket, then answered by a writer agent

from typing import Literal

from dotenv import load_dotenv
from pydantic import BaseModel
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class Ticket(BaseModel):
    customer: str
    product: str
    problem: str
    mood: Literal["calm", "annoyed", "angry"]
    wants_refund: bool


extractor = Agent("anthropic:claude-haiku-5-5", output_type=Ticket)  # agent A: reads
writer = Agent("anthropic:claude-haiku-5-5",  # agent B: writes
               instructions="Write a short, kind reply (max 60 words). Match the tone to the customer's mood.")

email = """Hi, this is Jonas Weber. The coffee grinder I bought last month (GrindMaster 200)
stopped working after two weeks. Honestly I'm fed up, I want my money back. Jonas"""

ticket = extractor.run_sync(email).output
print("Ticket:", ticket)

# Your code decides what happens next: here, a rule instead of a model
if ticket.wants_refund and ticket.mood != "calm":
    task = f"Apologise and confirm a full refund. Ticket: {ticket.model_dump_json()}"
else:
    task = f"Offer troubleshooting help. Ticket: {ticket.model_dump_json()}"

print("\nReply:", writer.run_sync(task).output)
