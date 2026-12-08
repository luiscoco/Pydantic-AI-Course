from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5")
result = agent.run_sync("Hi")
print(type(result.output).__name__)
print(result.usage.requests)

