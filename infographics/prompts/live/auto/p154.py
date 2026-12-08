from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5")
r1 = agent.run_sync("Hi")
r2 = agent.run_sync("Bye", message_history=r1.all_messages())

print("all:", len(r2.all_messages()))
print("new:", len(r2.new_messages()))

