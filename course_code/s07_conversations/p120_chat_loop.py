# Prompt #120 - a chat loop with input()
# Run it and type your messages; press Ctrl+C to stop

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5",
              instructions="You are a friendly cooking assistant. Answer in at most 2 sentences.")

history = []
while True:
    question = input("you> ")
    result = agent.run_sync(question, message_history=history)
    history = result.all_messages()
    print("bot>", result.output)
