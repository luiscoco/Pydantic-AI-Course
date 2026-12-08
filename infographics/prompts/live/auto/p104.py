from typing import Literal
from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5")

@agent.tool_plain
def calculate(a: float, b: float,
              op: Literal["+", "-", "*", "/"],
              decimals: int = 2) -> float:
    """Apply op to a and b, e.g. a / b."""
    res = {"+": a + b, "-": a - b, "*": a * b}
    value = a / b if op == "/" else res[op]
    return round(value, decimals)

print(agent.run_sync("What is 12.5 times 8?").output)

