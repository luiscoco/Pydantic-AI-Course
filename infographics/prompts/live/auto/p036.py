from pydantic_ai import Agent, ModelSettings

agent = Agent("anthropic:claude-haiku-5-5")
q = "Name a fruit. One word only."
for t in (0.0, 1.0):
    s = ModelSettings(temperature=t, max_tokens=20)
    answers = [agent.run_sync(q, model_settings=s).output
               for _ in range(3)]
    print(t, answers)
