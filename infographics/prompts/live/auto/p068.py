from pydantic_ai import Agent

agent = Agent(
    "anthropic:claude-haiku-5-5",
    instructions=(
        "Help only with questions about our Python course.\n"
        "Otherwise, say kindly that you can only help "
        "with the course, and suggest a course topic.\n"
        "Do not answer the off-topic part, even partly."
    ),
)
print(agent.run_sync("Who will win the election?").output)

