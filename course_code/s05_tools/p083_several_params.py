# Prompt #83 - tools with several parameters
# Run prompt: "Book Cosmos next Tuesday at 3pm for two hours, we are six people."

from typing import Literal

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5",
              instructions="You book meeting rooms. Today is Wednesday 2027-04-21. Be brief.")


@agent.tool_plain
def book_room(room: Literal["Atlas", "Borealis", "Cosmos"], day: str, start: str,
              hours: int = 1, people: int = 2) -> str:
    """Book a meeting room.

    Args:
        room: Room name.
        day: Date in YYYY-MM-DD format.
        start: Start time in 24-hour HH:MM format.
        hours: Length of the booking in hours.
        people: Number of attendees.
    """
    print(f"  [tool] book_room({room!r}, {day!r}, {start!r}, hours={hours}, people={people})")
    return f"Booked {room} on {day} at {start} for {hours} h, {people} people. Ref R-5521."


print(agent.run_sync("Book Cosmos next Tuesday at 3pm for two hours, we are six people.").output)
