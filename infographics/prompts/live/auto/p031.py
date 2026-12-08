from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5")
result = agent.run_sync("Say hello in five words.")

print(result.output)
u = result.usage
print(u.requests, u.input_tokens, u.output_tokens)
print(len(result.all_messages()))
print([m.kind for m in result.new_messages()])

