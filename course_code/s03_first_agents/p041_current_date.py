# Prompt #41 - Instructions with the current date
# Run prompt: "What day is it today, and how many days are left until New Year's Eve?"

from datetime import date

from pydantic_ai import Agent

agent = Agent(
    "anthropic:claude-sonnet-5-5",
    instructions="You are a helpful assistant. Be brief.",  # static part
)


@agent.instructions
def add_today() -> str:  # dynamic part, added to the static one
    return f"Today is {date.today():%A, %d %B %Y}."


result = agent.run_sync(
    "What day is it today, and how many days are left until New Year's Eve?"
)
print(result.output)
print("Instructions sent:", result.all_messages()[0].instructions)
