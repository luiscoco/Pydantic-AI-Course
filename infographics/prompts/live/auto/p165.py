from pydantic_ai import Agent

CHEAP = "anthropic:claude-haiku-5-5"
STRONG = "anthropic:claude-sonnet-5-5"
agent = Agent(CHEAP)
history, model = [], CHEAP
while (text := input("you> ")) != "quit":
    if text in ("/cheap", "/strong"):
        model = CHEAP if text == "/cheap" else STRONG
        continue
    r = agent.run_sync(text, message_history=history,
                       model=model)
    history = r.all_messages()
    print(f"[{model.split(':')[1]}]", r.output)

