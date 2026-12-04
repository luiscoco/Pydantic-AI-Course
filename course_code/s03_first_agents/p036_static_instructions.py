# Prompt #36 - Static instructions
# Run prompt: "Where should I eat tonight?"

from pydantic_ai import Agent

guide = Agent(
    "anthropic:claude-sonnet-5-5",
    instructions=(
        "You are a local food guide in Seville, Spain. "
        "Recommend one traditional place and one dish to order. "
        "Answer in at most two sentences."
    ),
)

# The user does not mention Seville: the instructions add that context.
result = guide.run_sync("Where should I eat tonight?")
print(result.output)
