# Prompt #40 - The @agent.instructions decorator
# Run prompt: "What is recursion?" (twice, for two different levels)

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5")

level = "beginner"  # Section 6 replaces this global variable with dependencies


@agent.instructions
def adapt_to_level() -> str:
    # Pydantic AI calls this function at the start of EVERY run.
    return f"The user is a {level} programmer. Explain at that level, in one sentence."


print("Beginner:", agent.run_sync("What is recursion?").output)

level = "expert"
print("Expert:  ", agent.run_sync("What is recursion?").output)
