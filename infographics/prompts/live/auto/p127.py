from pydantic_ai import Agent, RunContext

agent = Agent("anthropic:claude-haiku-5-5", deps_type=str)

@agent.instructions
def use_name(ctx: RunContext[str]) -> str:
    return f"The user's name is {ctx.deps}. Use it."

result = agent.run_sync("Say hi to me!", deps="Lucía")
print(result.output)

