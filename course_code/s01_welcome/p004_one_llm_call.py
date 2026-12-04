# Prompt #4 - What one LLM call is: prompt in, text out
# Run prompt: "Complete the sentence: The sky is"

from pydantic_ai import Agent

agent = Agent("anthropic:claude-sonnet-5-5")

result = agent.run_sync("Complete the sentence: The sky is")

print("Answer:", result.output)
print("Requests to the model:", result.usage.requests)

# Look inside: one message went in, one message came back.
for message in result.all_messages():
    print(f"{message.kind:<9} -> {[part.part_kind for part in message.parts]}")
