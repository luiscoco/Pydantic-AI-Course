from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5",
              instructions="You are a travel guide.")

r = agent.run_sync("Tell me about Rome",
                   instructions="Answer for a 7-year-old.")
print(r.all_messages()[0].instructions)
r = agent.run_sync("Tell me about Rome")
print(r.all_messages()[0].instructions)

