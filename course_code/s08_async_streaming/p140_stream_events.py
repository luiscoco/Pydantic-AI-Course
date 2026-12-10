# Prompt #140 - streaming run events
# Run prompt: "Roll a 6-sided die twice and tell me the total."

import asyncio
import random

from dotenv import load_dotenv
from pydantic_ai import Agent, AgentRunResultEvent, PartDeltaEvent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one sentence.")


@agent.tool_plain
def roll_die(sides: int) -> int:
    """Roll one die with the given number of sides."""
    return random.randint(1, sides)


async def main() -> None:
    deltas = 0
    async with agent.run_stream_events("Roll a 6-sided die twice and tell me the total.") as events:
        async for event in events:  # the run starts on the first iteration
            if isinstance(event, PartDeltaEvent):  # many small text/argument pieces: just count them
                deltas += 1
                continue
            if deltas:
                print(f"   ... {deltas} PartDeltaEvent")
                deltas = 0
            if isinstance(event, AgentRunResultEvent):  # always the last event
                print(f"{type(event).__name__}: {event.result.output}")
            else:
                print(type(event).__name__)


asyncio.run(main())
