# Prompt #79 - parameter descriptions in docstrings
# Run prompt: "How much does it cost to ship a 2.5 kg parcel 300 miles?"

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one sentence.")


@agent.tool_plain
def shipping_cost(weight: float, distance: float) -> str:
    """Price of shipping one parcel.

    Args:
        weight: Parcel weight in grams.
        distance: Distance in kilometres.
    """
    print(f"  [tool] shipping_cost(weight={weight}, distance={distance})")
    return f"{2.0 + weight / 1000 * 0.8 + distance * 0.01:.2f} EUR"


print(agent.run_sync("How much does it cost to ship a 2.5 kg parcel 300 miles?").output)
