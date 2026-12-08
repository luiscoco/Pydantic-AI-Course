import asyncio
from pydantic_ai import Agent, CancellationToken, RunCancelled

agent = Agent("anthropic:claude-haiku-5-5")

async def main():
    token = CancellationToken()
    asyncio.get_running_loop().call_later(2, token.cancel)
    try:
        await agent.run("Write a long essay",
                        cancellation_token=token)
    except RunCancelled as e:
        print("Stopped. Used so far:", e.usage)
        history = e.all_messages()   # can resume from here
asyncio.run(main())
