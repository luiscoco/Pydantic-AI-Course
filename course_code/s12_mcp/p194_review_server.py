# Prompt #194 - a Pydantic AI agent inside an MCP tool
# MCP clients start this server themselves over stdio (see p194_use_review.py).

from typing import Literal

from dotenv import load_dotenv
from fastmcp import FastMCP
from pydantic import BaseModel
from pydantic_ai import Agent

load_dotenv()  # the server runs the agent, so the server needs the API key


class Review(BaseModel):
    sentiment: Literal["positive", "mixed", "negative"]
    summary: str
    action: str  # what the shop should do next


reviewer = Agent("anthropic:claude-haiku-5-5", output_type=Review,
                 instructions="You analyse customer reviews for a small online shop.")

mcp = FastMCP("reviews")


@mcp.tool
async def analyse_review(review: str) -> Review:
    """Analyse a customer review: sentiment, a one-line summary and the next action for the shop."""
    result = await reviewer.run(review)  # an agent with its own model, instructions and output type
    return result.output  # FastMCP sends the Pydantic model as structured content


if __name__ == "__main__":
    mcp.run(show_banner=False)
