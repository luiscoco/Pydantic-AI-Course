from pydantic_ai import Agent, ModelRetry

agent = Agent("anthropic:claude-haiku-5-5", retries=3)
calls = 0

@agent.tool_plain
def flaky(city: str) -> str:
    global calls
    calls += 1
    if calls < 3:
        raise ModelRetry(f"Timeout (attempt {calls}), retry")
    return "sunny"
for m in agent.run_sync("Weather in Rome?").all_messages():
    for p in m.parts:
        print(type(p).__name__, getattr(p, "outcome", ""))

