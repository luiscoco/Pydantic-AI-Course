# Prompt #75 - what a tool call looks like in the messages
# Run prompt: "Roll a 20-sided die for me."

import random

from dotenv import load_dotenv
from pydantic_ai import Agent
from pydantic_ai.messages import ToolCallPart, ToolReturnPart

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5")


@agent.tool_plain
def roll_die(sides: int) -> int:
    """Roll one die with the given number of sides."""
    return random.randint(1, sides)


result = agent.run_sync("Roll a 20-sided die for me.")

for msg in result.all_messages():
    for part in msg.parts:
        if isinstance(part, ToolCallPart):
            print(f"{msg.kind:<8} tool call   -> {part.tool_name}({part.args_as_dict()})")
        elif isinstance(part, ToolReturnPart):
            print(f"{msg.kind:<8} tool return -> {part.content}")
        else:
            print(f"{msg.kind:<8} {type(part).__name__}")
print("answer:", result.output)
print("requests:", result.usage.requests)
