from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5",
              instructions="You are a friendly helper.")
history = []
while True:
    text = input("you> ")
    if text.strip().lower() == "quit":
        break
    result = agent.run_sync(text, message_history=history)
    history = result.all_messages()
    print("bot>", result.output)

