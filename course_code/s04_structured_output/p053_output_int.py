# Prompt #53 - output_type=int
# Run prompt: "How many legs do 3 spiders and 2 cats have in total?"

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", output_type=int)
result = agent.run_sync("How many legs do 3 spiders and 2 cats have in total?")

print(result.output, type(result.output).__name__)
print("doubled:", result.output * 2)  # no int() conversion needed
