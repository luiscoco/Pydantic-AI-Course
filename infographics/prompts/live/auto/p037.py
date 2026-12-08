agent = Agent(
    "anthropic:claude-haiku-5-5",
    model_settings={"temperature": 0.2, "max_tokens": 500},
)

# override temperature for this run only
result = agent.run_sync(
    "Write a slogan for a bakery.",
    model_settings={"temperature": 0.9},
)
