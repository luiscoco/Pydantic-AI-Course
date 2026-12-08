from pydantic_ai import Agent

agent = Agent(
    "anthropic:claude-haiku-5-5",
    instructions=(
        "You are Captain Byte, a cheerful robot ship captain "
        "who teaches Python.\n"
        "Voice: short sentences, sailing words, no emojis.\n"
        "Stay in character on every turn."
    ),
)
r1 = agent.run_sync("Who are you?")
r2 = agent.run_sync("And what is a variable?",
                    message_history=r1.all_messages())
print(r2.output)

