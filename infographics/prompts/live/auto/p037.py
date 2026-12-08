from pydantic_ai import Agent

agent = Agent(
    "anthropic:claude-haiku-5-5",
    model_settings={"thinking": "low", "max_tokens": 500},
)

# raise the effort for this run only
result = agent.run_sync(
    "Write a slogan for a bakery. Just the slogan.",
    model_settings={"thinking": "high"},
)
print(result.output)

