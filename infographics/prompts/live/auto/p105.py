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

for q in ["Roll a d20", "Heads or tails?", "Peru capital?"]:
    print(q, "→", agent.run_sync(q).output)

