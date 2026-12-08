from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5")

r1 = agent.run_sync("Hi! My name is Ana.")
r2 = agent.run_sync(
    "What is my name?",
    message_history=r1.new_messages(),
)
print(r2.output)

