from pydantic_ai import Agent

q = "What is a Python list?"
plain = Agent("anthropic:claude-haiku-5-5")
tutor = Agent(
    "anthropic:claude-haiku-5-5",
    instructions="You teach kids. Answer in one short "
                 "sentence with an everyday example.",
)
print(plain.run_sync(q).output[:40], "...")
print(tutor.run_sync(q).output)

