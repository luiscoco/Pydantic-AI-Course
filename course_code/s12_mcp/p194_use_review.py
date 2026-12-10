# Prompt #194 - calling the review server from a plain MCP client (no model on this side)
# Run prompt: "The mug arrived quickly and looks great, but the handle came off after two weeks."

import asyncio
from pathlib import Path

from fastmcp import Client

REVIEW = "The mug arrived quickly and looks great, but the handle came off after two weeks."


async def main():
    # Any MCP client works: Claude Desktop, an IDE, another agent... or these few lines
    async with Client(Path(__file__).with_name("p194_review_server.py"), init_timeout=30) as client:
        result = await client.call_tool("analyse_review", {"review": REVIEW})
        print("structured content:", result.structured_content)
        print("as text:", result.content[0].text)


asyncio.run(main())
