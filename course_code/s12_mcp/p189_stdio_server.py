# Prompt #189 - MCPToolset with a local server (stdio)
# Run prompt: "I'm going to Bilbao tomorrow. Do I need an umbrella?"

import asyncio
from pathlib import Path

from dotenv import load_dotenv
from pydantic_ai import Agent, ToolCallPart
from pydantic_ai.mcp import MCPToolset

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

# A path to a .py file means: start "python weather_server.py" and talk to it over stdio
weather = MCPToolset(Path(__file__).with_name("weather_server.py"),
                     init_timeout=30)  # Python servers can take a few seconds to start

agent = Agent("anthropic:claude-haiku-5-5", toolsets=[weather],
              instructions="You help people plan trips. Answer in two sentences.")


async def main():
    async with agent:  # starts the server process; it stops when the block ends
        print("connected to:", weather.server_info.name)
        print("tools:", [tool.name for tool in await weather.list_tools()])

        result = await agent.run("I'm going to Bilbao tomorrow. Do I need an umbrella?")
        for message in result.new_messages():
            for part in message.parts:
                if isinstance(part, ToolCallPart):
                    print(f"  tool call: {part.tool_name}({part.args})")
        print(result.output)


asyncio.run(main())
