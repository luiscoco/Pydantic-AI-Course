from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5")

agent.run_sync("Hi! My name is Ana.")
result = agent.run_sync("What is my name?")
print(result.output)

