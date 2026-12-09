# Prompt #86 - Tool() with a custom name and description
# Run prompt: "How many euros do I get for 300 Swiss francs?"

from dotenv import load_dotenv
from pydantic_ai import Agent, Tool

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


def _fx_v2(c: str) -> float:  # an existing helper with an unhelpful name and no docstring
    print(f"  [tool] _fx_v2({c!r})")
    return {"USD": 1.087, "GBP": 0.858, "CHF": 0.941}[c]


rate_tool = Tool(
    _fx_v2,
    name="euro_exchange_rate",
    description="How many units of currency c one euro buys. c is a code: USD, GBP or CHF.",
)
print("the model sees:", rate_tool.tool_def.name, "-", rate_tool.tool_def.description)

agent = Agent("anthropic:claude-haiku-5-5", tools=[rate_tool], instructions="Be brief.")
print(agent.run_sync("How many euros do I get for 300 Swiss francs?").output)
