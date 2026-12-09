# Prompt #85 - passing tools=[...] to the Agent
# Run prompt: "It's 30°C and I just ran 10 km. Give me both in US units."

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


# Plain functions, no decorator: they could live in any module of your project
def celsius_to_fahrenheit(celsius: float) -> float:
    """Convert a temperature from Celsius to Fahrenheit."""
    print(f"  [tool] celsius_to_fahrenheit({celsius})")
    return round(celsius * 9 / 5 + 32, 1)


def km_to_miles(km: float) -> float:
    """Convert a distance from kilometres to miles."""
    print(f"  [tool] km_to_miles({km})")
    return round(km * 0.621371, 2)


agent = Agent("anthropic:claude-haiku-5-5", tools=[celsius_to_fahrenheit, km_to_miles],
              instructions="Use the tools for every conversion. Be brief.")
print(agent.run_sync("It's 30°C and I just ran 10 km. Give me both in US units.").output)
