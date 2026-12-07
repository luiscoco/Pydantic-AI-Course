# Prompt #2 - Pydantic AI in one example: model, instructions and output
# Run prompt: "Good morning, how are you?"

from dotenv import load_dotenv
from pydantic import BaseModel
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class Translation(BaseModel):
    original: str
    spanish: str


agent = Agent(
    "anthropic:claude-haiku-5-5",                       # 1. MODEL
    instructions="You translate English into Spanish.",  # 2. INSTRUCTIONS
    output_type=Translation,                             # 3. OUTPUT
)

result = agent.run_sync("Good morning, how are you?")

print("Original:", result.output.original)
print("Spanish: ", result.output.spanish)
