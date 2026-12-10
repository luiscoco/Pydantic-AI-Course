# Prompt #200 - an agent that uses the notes server
# Run prompts: two chats; the second finds the notes saved in the first

import asyncio
from pathlib import Path

from dotenv import load_dotenv
from pydantic_ai import Agent, ToolCallPart
from pydantic_ai.mcp import MCPToolset

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

notes = MCPToolset(Path(__file__).with_name("p199_notes_server.py"), init_timeout=30,
                   include_instructions=True)  # add the server's own instructions (a server you trust)

agent = Agent("anthropic:claude-haiku-5-5", toolsets=[notes],
              instructions="You are a personal notes assistant. Answer in one or two short sentences.")

CHATS = [
    ["Note this: the plumber comes on Monday at 9, his number is 600 123 456. Tag it home.",
     "Also save my packing list for Lisbon: passport, charger, sunglasses. Tag it travel."],
    ["When does the plumber come, and what was his number?",  # a new chat: the history is empty
     "The plumber came. Delete that note and tell me which notes are left."],
]


async def main():
    async with agent:  # one server process for both chats
        for number, chat in enumerate(CHATS, start=1):
            print(f"--- chat {number} (starts with an empty history)")
            history = []
            for turn in chat:
                result = await agent.run(turn, message_history=history)
                history = result.all_messages()
                calls = [p.tool_name for m in result.new_messages() for p in m.parts if isinstance(p, ToolCallPart)]
                print(f"> {turn}\n  tools: {calls}\n  {result.output}\n")


asyncio.run(main())
