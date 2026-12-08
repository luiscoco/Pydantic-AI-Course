from pydantic_ai import Agent
agent = Agent("anthropic:claude-haiku-5-5")
# example prices in $ per million tokens: check yours
PRICE_IN, PRICE_OUT = 3.00, 15.00

result = agent.run_sync("Summarise this article: ...")
u = result.usage
cost = (u.input_tokens * PRICE_IN
        + u.output_tokens * PRICE_OUT) / 1_000_000
print(u.input_tokens, "in,", u.output_tokens, "out")
print(f"about ${cost:.4f}")

