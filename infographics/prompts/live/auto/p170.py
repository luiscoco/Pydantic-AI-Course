import sys
from pydantic_ai import Agent, BinaryContent

agent = Agent("anthropic:claude-haiku-5-5",
              instructions="Describe images briefly.")
image = BinaryContent.from_path(sys.argv[1])

r = agent.run_sync(["Describe this image.", image])
print("bot>", r.output)
history = r.all_messages()          # image is in here
while (q := input("you> ")) != "quit":
    r = agent.run_sync(q, message_history=history)
    history = r.all_messages()
    print("bot>", r.output)

