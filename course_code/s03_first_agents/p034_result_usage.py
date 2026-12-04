# Prompt #34 - result.usage
# Run prompt: "Explain what a Python list is in one sentence."

from pydantic_ai import Agent

agent = Agent("anthropic:claude-sonnet-5-5")
result = agent.run_sync("Explain what a Python list is in one sentence.")

print(result.output)
print(result.usage)  # a property: no parentheses

usage = result.usage
print("Input tokens: ", usage.input_tokens)   # what you sent
print("Output tokens:", usage.output_tokens)  # what the model wrote
print("Total tokens: ", usage.total_tokens)
print("Requests:     ", usage.requests)       # calls to the model in this run
