from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5",
              instructions="You are a poet.")

@agent.instructions
def style() -> str:
    return "Write in haiku form."

r = agent.run_sync("Describe rain")
for m in r.all_messages():
    print(m.kind, "|", getattr(m, "instructions", None))
print(r.output)

