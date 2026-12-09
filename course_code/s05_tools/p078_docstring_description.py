# Prompt #78 - docstrings as tool descriptions
# Run prompt: "Is flight IB3170 on time?"

from dotenv import load_dotenv
from pydantic_ai import Agent, Tool

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


def check(code: str) -> str:
    print(f"  [tool] check({code!r})")
    return "IB3170: delayed 45 min, new departure 10:35, gate K82"


def check_documented(code: str) -> str:
    """Get the live departure status of a flight from its flight number, for example IB3170."""
    return check(code)


for fn in (check, check_documented):
    tool = Tool(fn, name="check")  # same name, only the description differs
    print(f"description: {tool.tool_def.description!r}")
    agent = Agent("anthropic:claude-haiku-5-5", tools=[tool],
                  instructions="Answer in one sentence.")
    print("  ->", agent.run_sync("Is flight IB3170 on time?").output)
