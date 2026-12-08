from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5",
              instructions="You are helpful.")

@agent.instructions
def today() -> str:
    return "Today is 2026-12-03."

@agent.instructions
def language() -> str:
    return "Answer in English."

r = agent.run_sync("hi")
print(r.all_messages()[0].instructions)

