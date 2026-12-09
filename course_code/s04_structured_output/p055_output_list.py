# Prompt #55 - output_type=list[str]
# Run prompt: "Give me 4 names for a coffee shop run by cats."

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", output_type=list[str])
names = agent.run_sync("Give me 4 names for a coffee shop run by cats.").output

print(type(names).__name__, len(names))
for i, name in enumerate(names, 1):
    print(i, name)
