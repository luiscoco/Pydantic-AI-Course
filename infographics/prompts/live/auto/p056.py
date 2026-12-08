from datetime import date
from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5",
              instructions="You are a helpful planner.")

@agent.instructions
def add_today() -> str:
    return f"Today is {date.today():%A %d %B %Y}."

r = agent.run_sync("How many days until New Year?")
print(r.output)

