from pydantic_ai import Agent

agent = Agent(
    "anthropic:claude-haiku-5-5",
    instructions=(
        "Answer only with facts you are sure about.\n"
        "If you are not sure, reply with only: I don't know.\n"
        "Never invent names, numbers, dates or links."
    ),
)
r = agent.run_sync("Who won the 2031 Chess Olympiad?")
print(r.output)
print(r.output == "I don't know.")

