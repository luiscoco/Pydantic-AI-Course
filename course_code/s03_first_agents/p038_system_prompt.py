# Prompt #38 - The system_prompt parameter
# Run prompt: "What is the capital of France?"

from pydantic_ai import Agent

agent = Agent(
    "anthropic:claude-sonnet-5-5",
    system_prompt="Answer every question with one word, in capital letters.",
)
result = agent.run_sync("What is the capital of France?")
print(result.output)

# A system prompt is stored as a PART of the first request message.
first_request = result.all_messages()[0]
for part in first_request.parts:
    print(f"{part.part_kind}: {part.content}")
