from pydantic_ai import Agent, ModelSettings

agent = Agent("anthropic:claude-haiku-5-5")
q = "Smallest n where n! ends in exactly 6 zeros? Number only."
for level in ("low", "high"):
    s = ModelSettings(thinking=level, max_tokens=4000)
    r = agent.run_sync(q, model_settings=s)
    last = r.output.strip().splitlines()[-1]   # final line
    print(f"{level:<4} {r.usage.output_tokens:>3} tokens -> {last}")

