# Prompt #70 - a function as output_type
# Run prompt: "How much is 250 dollars in euros?"

from typing import Literal

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

RATES = {"USD": 1.0, "EUR": 0.92, "GBP": 0.79}  # fixed rates keep the example short


def convert(amount: float, source: Literal["USD", "EUR", "GBP"],
            target: Literal["USD", "EUR", "GBP"]) -> str:
    """Convert an amount between currencies."""
    print(f"  convert({amount}, {source!r}, {target!r})")
    value = amount / RATES[source] * RATES[target]
    return f"{amount:.2f} {source} = {value:.2f} {target}"


# The model only picks the arguments; your function computes the final output
agent = Agent("anthropic:claude-haiku-5-5", output_type=convert)
print(agent.run_sync("How much is 250 dollars in euros?").output)
print(agent.run_sync("Convert 80 quid to US money").output)
