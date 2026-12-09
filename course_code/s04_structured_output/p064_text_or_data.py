# Prompt #64 - text or data: a union with str
# Run prompt: a booking request, then small talk.

from dotenv import load_dotenv
from pydantic import BaseModel
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class Booking(BaseModel):
    destination: str
    date: str  # YYYY-MM-DD
    passengers: int


# str in the list lets the model answer in plain text when no booking is asked for
agent = Agent("anthropic:claude-haiku-5-5", output_type=[Booking, str],
              instructions="You are a travel desk. Today is 2027-04-20.")

for msg in ["Two seats to Rome on 3 May, please.", "Hi! What can you help me with?"]:
    out = agent.run_sync(msg).output
    if isinstance(out, Booking):
        print("BOOK:", out)
    else:
        print("TEXT:", out[:90])
