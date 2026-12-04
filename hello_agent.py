from pydantic_ai import Agent

agent = Agent("anthropic:claude-sonnet-5-5")

result = agent.run_sync("Say hello to a new Pydantic AI student in one sentence.")
print(result.output)
