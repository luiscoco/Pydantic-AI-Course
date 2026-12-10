# Prompt #188 - MCP servers, clients and tools
# Run prompt: "Is it a good day for a picnic in Valencia?"

import asyncio

from dotenv import load_dotenv
from fastmcp import Client, FastMCP
from pydantic_ai import Agent
from pydantic_ai.mcp import MCPToolset

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

# 1. The SERVER offers tools (lecture 93 shows how to write one; here it runs inside this script)
server = FastMCP("weather")


@server.tool
def get_forecast(city: str) -> str:
    """Get today's weather forecast for a city."""
    return f"{city}: sunny, 24 °C, light wind, 0% chance of rain"


async def main():
    # 2. A CLIENT speaks the protocol: it lists the tools and calls one, with no model involved
    async with Client(server) as client:
        for tool in await client.list_tools():
            print(f"tool: {tool.name}  {tool.description!r}  params: {list(tool.input_schema['properties'])}")
        result = await client.call_tool("get_forecast", {"city": "Valencia"})
        print("call:", result.data)

    # 3. An AGENT uses the same server: MCPToolset is the MCP client, and the model decides when to call
    agent = Agent("anthropic:claude-haiku-5-5", toolsets=[MCPToolset(server)],
                  instructions="Answer in one sentence.")
    result = await agent.run("Is it a good day for a picnic in Valencia?")
    print("agent:", result.output)


asyncio.run(main())
