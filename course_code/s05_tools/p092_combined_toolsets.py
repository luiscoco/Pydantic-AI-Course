# Prompt #92 - combining toolsets
# Run prompt: "Do I have anything outdoors tomorrow, and will it rain?"

from dotenv import load_dotenv
from pydantic_ai import Agent, FunctionToolset

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


def get_events(day: str) -> list[str]:
    """List the calendar events for a day (YYYY-MM-DD)."""
    print(f"  [calendar] get_events({day!r})")
    return ["09:00 Team stand-up (office)", "18:30 Football with friends (outdoor pitch)"]


def rain_chance(day: str) -> int:
    """Chance of rain in percent for a day (YYYY-MM-DD) in the user's town."""
    print(f"  [weather] rain_chance({day!r})")
    return 70


calendar = FunctionToolset([get_events])
weather = FunctionToolset([rain_chance])

# Each toolset can come from a different module; the agent gets all of them
agent = Agent("anthropic:claude-haiku-5-5", toolsets=[calendar, weather],
              instructions="Today is 2027-04-21. Be brief.")
print(agent.run_sync("Do I have anything outdoors tomorrow, and will it rain?").output)
