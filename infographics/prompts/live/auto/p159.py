from pydantic_ai import Agent
agent = Agent("anthropic:claude-haiku-5-5")
history = []
for q in ["Hi", "Tell me a story", "Make it longer", "Again"]:
    r = agent.run_sync(q, message_history=history)
    history = r.all_messages()
    print(len(history), "msgs ->", r.usage.input_tokens, "in")

