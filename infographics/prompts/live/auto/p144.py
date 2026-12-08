from pydantic_ai import Agent, RunContext
agent = Agent("anthropic:claude-haiku-5-5", deps_type=str)

@agent.tool
def shout(ctx: RunContext[str]) -> str:
    return ctx.deps.upper()

agent.run_sync("Use the shout tool.")  # forgot deps=

