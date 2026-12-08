from pydantic_ai import Agent

sales = Agent("anthropic:claude-haiku-5-5",
              instructions="You are a sales assistant.")
support = Agent("anthropic:claude-sonnet-5-5",
                instructions="You are a tech support expert.")

r1 = sales.run_sync("I bought the X200 router last week.")
r2 = support.run_sync("It keeps dropping Wi-Fi. Help?",
                      message_history=r1.all_messages())
print(r2.output)

