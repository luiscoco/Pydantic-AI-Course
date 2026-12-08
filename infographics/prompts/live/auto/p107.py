import random
from pydantic_ai import Agent
agent = Agent("anthropic:claude-haiku-5-5")
@agent.tool_plain
def roll_die(sides: int = 6) -> int:
    """Roll one die with the given number of sides."""
    return random.randint(1, sides)
@agent.tool_plain
def flip_coin() -> str:
    """Flip a coin. Returns heads or tails."""
    return random.choice(["heads", "tails"])
from pydantic_ai.messages import ToolCallPart, ToolReturnPart

result = agent.run_sync("Roll a d20 and flip a coin")
for msg in result.all_messages():
    for part in msg.parts:
        if isinstance(part, ToolCallPart):
            print("CALL  ", part.tool_name,
                  part.args_as_dict())
        elif isinstance(part, ToolReturnPart):
            print("RETURN", part.tool_name,
                  part.content)

