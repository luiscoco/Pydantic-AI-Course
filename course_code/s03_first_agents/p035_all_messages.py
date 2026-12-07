# Prompt #35 - result.all_messages()
# Run prompt: "Give me one tip to learn Python faster."

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent(
    "anthropic:claude-haiku-5-5",
    instructions="You are a friendly Python teacher. Answer in one sentence.",
)
result = agent.run_sync("Give me one tip to learn Python faster.")

messages = result.all_messages()  # a method: with parentheses
print(len(messages), "messages")

for message in messages:
    print(f"\n{message.kind.upper()}")  # 'request' (to the model) or 'response' (from it)
    if message.kind == "request" and message.instructions:
        print("  instructions:", message.instructions)
    for part in message.parts:
        print(f"  {part.part_kind}: {part.content}")
