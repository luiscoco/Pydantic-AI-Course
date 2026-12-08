# Prompt #5 - The agent loop: model, tools, repeat
# Run prompt: "Roll the dice and tell me the result."

from dotenv import load_dotenv
import random

from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5")


@agent.tool_plain
def roll_dice() -> int:
    """Roll a six-sided die."""
    return random.randint(1, 6)


result = agent.run_sync("Roll the dice and tell me the result.")

print("Answer:", result.output)
print("Requests to the model:", result.usage.requests)

# Look inside: the model asked for the tool, got the result, then answered.
for message in result.all_messages():
    print(f"{message.kind:<9} -> {[part.part_kind for part in message.parts]}")
