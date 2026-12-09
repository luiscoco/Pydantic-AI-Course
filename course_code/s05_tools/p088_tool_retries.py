# Prompt #88 - the retries setting for tools
# Run prompt: "What is the weather in Oslo?" while the weather service is down

from dotenv import load_dotenv
from pydantic_ai import Agent, ModelRetry, RunContext, Tool
from pydantic_ai.exceptions import UnexpectedModelBehavior

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


def weather(ctx: RunContext, city: str) -> str:
    """Current weather in a city."""
    print(f"  [tool] weather({city!r}), ctx.retry={ctx.retry}")
    raise ModelRetry("The weather service is not responding. Try again.")


for retries in (1, 3):
    print(f"max_retries={retries}")
    agent = Agent("anthropic:claude-haiku-5-5", tools=[Tool(weather, max_retries=retries)],
                  instructions="If a tool fails, call it again. Answer in one sentence.")
    try:
        print("  answer:", agent.run_sync("What is the weather in Oslo?").output)
    except UnexpectedModelBehavior as e:
        print("  error: ", e)
