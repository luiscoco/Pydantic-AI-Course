from pydantic_ai import Agent, capture_run_messages

agent = Agent("anthropic:claude-haiku-5-5",
              instructions="Be brief.")
with capture_run_messages() as messages:
    agent.run_sync("Hello!")

print(messages[0].instructions)
for m in messages:
    for part in m.parts:
        print(m.kind, part.part_kind, part.content)

