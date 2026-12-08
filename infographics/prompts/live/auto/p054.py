from pydantic_ai import Agent

agent = Agent(
    "anthropic:claude-haiku-5-5",
    instructions=(
        "Answer with exactly 3 bullet points.\n"
        "Each bullet starts with '- ' and has max 12 words.\n"
        "No intro, no conclusion."
    ),
)
print(agent.run_sync("Why learn Python?").output)

