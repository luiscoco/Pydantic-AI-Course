from pydantic_ai import Agent, RunContext
agent = Agent("anthropic:claude-haiku-5-5", deps_type=str)

@agent.tool
def peek(ctx: RunContext[str]) -> str:
    print("deps    :", ctx.deps)
    print("model   :", ctx.model.model_name)
    print("requests:", ctx.usage.requests)
    print("messages:", len(ctx.messages))
    print("retry   :", ctx.retry, "of", ctx.max_retries)
    print("tool    :", ctx.tool_name)
    return "ok"

agent.run_sync("Call the peek tool.", deps="ana")

