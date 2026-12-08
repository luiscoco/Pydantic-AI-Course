# Prompt #32 - Creating an Agent with a model string
# Run prompt: "What is the capital of Spain?"

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

# "provider:model" says which company and which model to use.
agent = Agent("anthropic:claude-haiku-5-5")

result = agent.run_sync("What is the capital of Spain?")
print(result.output)
