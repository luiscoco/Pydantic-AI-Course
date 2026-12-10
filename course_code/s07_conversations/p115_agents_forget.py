# Prompt #115 - agents forget between runs
# Run prompt: "My name is Lucía and I love sailing.", then "What is my name, and what do I love?"

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one short sentence.")

first = agent.run_sync("My name is Lucía and I love sailing.")
print("run 1:", first.output)

second = agent.run_sync("What is my name, and what do I love?")  # a new run, no history
print("run 2:", second.output)
print("messages the model saw in run 2:", len(second.all_messages()) - 1)  # minus its own reply
