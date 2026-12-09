# Prompt #76 - @agent.tool_plain
# Run prompt: "What day of the week is it today?", then "What is the capital of Japan?"

from datetime import date

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one short sentence.")


@agent.tool_plain
def today() -> str:
    """Return today's date in ISO format (YYYY-MM-DD)."""
    print("  [tool] today() was called")
    return date.today().isoformat()


for question in ["What day of the week is it today?", "What is the capital of Japan?"]:
    print(question)
    print("  ->", agent.run_sync(question).output)
