from pydantic_ai import (Agent, AgentRunResultEvent,
    FunctionToolCallEvent, FunctionToolResultEvent)

agent = Agent("anthropic:claude-haiku-5-5")

@agent.tool_plain
def get_weather(city: str) -> str:
    return "sunny, 22°C"

async def main():
    async with agent.run_stream_events("Rome weather?") as ev:
        async for e in ev:
            if isinstance(e, FunctionToolCallEvent):
                print("call:", e.part.tool_name, e.part.args)
            elif isinstance(e, FunctionToolResultEvent):
                print("result:", e.part.content)
import asyncio
asyncio.run(main())
