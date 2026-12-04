# Prompt #32 - Creating an Agent with a model string
# Run prompt: "What is the capital of Spain?"

from pydantic_ai import Agent

# "provider:model" says which company and which model to use.
agent = Agent("anthropic:claude-sonnet-5-5")

result = agent.run_sync("What is the capital of Spain?")
print(result.output)
