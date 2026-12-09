# Prompt #82 - reading ctx.retry and ctx.usage
# Run prompt: "What is the population of Lisbon?"

from dotenv import load_dotenv
from pydantic_ai import Agent, ModelRetry, RunContext

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one sentence.")


@agent.tool
def population(ctx: RunContext, city: str) -> str:
    """Get the population of a city from the city database."""
    print(f"  [tool] retry={ctx.retry} of {ctx.max_retries}, "
          f"requests so far={ctx.usage.requests}, tokens so far={ctx.usage.total_tokens}")
    if ctx.retry == 0:  # pretend the database times out the first time
        raise ModelRetry("The database timed out. Please call the tool again.")
    return f"{city}: 567,131 inhabitants (2021 census)"


result = agent.run_sync("What is the population of Lisbon?")
print(result.output)
print("requests:", result.usage.requests)
