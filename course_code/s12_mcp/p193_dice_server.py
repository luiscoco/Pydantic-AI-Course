# Prompt #193 - a FastMCP server with one tool
# Run it in its own terminal, then run p193_use_dice.py in a second terminal.

import random

from fastmcp import FastMCP
from pydantic import BaseModel, Field

mcp = FastMCP("dice", instructions="Fair dice for board games and role-playing games.")


class DiceRoll(BaseModel):
    rolls: list[int]
    total: int


@mcp.tool  # the name, docstring and type hints become the tool definition, as in Pydantic AI
def roll_dice(sides: int = Field(6, ge=2, le=100, description="Number of sides of each die"),
              count: int = Field(1, ge=1, le=10, description="How many dice to roll")) -> DiceRoll:
    """Roll fair dice and return the result of each die."""
    rolls = [random.randint(1, sides) for _ in range(count)]
    print(f"roll_dice(sides={sides}, count={count}) -> {rolls}")  # appears in the server terminal
    return DiceRoll(rolls=rolls, total=sum(rolls))


if __name__ == "__main__":
    mcp.run(transport="http", port=8000)  # serves MCP at http://localhost:8000/mcp
