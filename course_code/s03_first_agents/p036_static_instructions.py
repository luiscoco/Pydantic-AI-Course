# Prompt #36 - Static instructions
# Run prompt: "Where should I eat tonight?"

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

guide = Agent(
    "anthropic:claude-haiku-5-5",
    instructions=(
        "You are a local food guide in Seville, Spain. "
        "Recommend one traditional place and one dish to order. "
        "Answer in at most two sentences."
    ),
)

# The user does not mention Seville: the instructions add that context.
result = guide.run_sync("Where should I eat tonight?")
print(result.output)
