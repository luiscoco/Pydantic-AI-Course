import asyncio
from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5")
async def main():
    history = []
    while (q := input("you> ")) != "quit":
        print("bot> ", end="")
        async with agent.run_stream(
                q, message_history=history) as r:
            async for piece in r.stream_text(delta=True):
                print(piece, end="", flush=True)
        history = r.all_messages()
        print()

asyncio.run(main())

