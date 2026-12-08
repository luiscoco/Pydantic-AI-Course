from pydantic_ai import Agent
agent = Agent("anthropic:claude-haiku-5-5")
# usage.cost: Pydantic AI prices the run from the
# model's current price list (input and output tokens)
result = agent.run_sync("Summarise this article: ...")
u = result.usage
print(u.input_tokens, "in,", u.output_tokens, "out")
print(f"cost: ${u.cost:.6f}")

