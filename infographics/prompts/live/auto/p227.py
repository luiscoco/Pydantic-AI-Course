from pydantic_ai import Agent, RunContext

joke_writer = Agent("anthropic:claude-haiku-5-5",
                    output_type=list[str])
host = Agent("anthropic:claude-sonnet-5-5",
             instructions="Use get_jokes, pick the best.")

@host.tool
async def get_jokes(ctx: RunContext, topic: str,
                    n: int) -> list[str]:
    r = await joke_writer.run(f"Write {n} jokes about {topic}.",
                              usage=ctx.usage)
    return r.output

result = host.run_sync("Tell me a joke about cats.")
print(result.output)
print("requests:", result.usage.requests)

