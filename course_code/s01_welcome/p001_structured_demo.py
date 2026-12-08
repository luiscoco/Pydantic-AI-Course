# Prompt #1 - Demo: an agent that answers with structured data
# Run prompt: "Tell me about Madrid."

from dotenv import load_dotenv
from pydantic import BaseModel
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


# 1. Describe the shape of the answer you want.
class City(BaseModel):
    name: str
    country: str
    population: int
    famous_for: list[str]


# 2. Tell the agent to answer with that shape.
agent = Agent("anthropic:claude-haiku-5-5", output_type=City)

# 3. Run it.
result = agent.run_sync("Tell me about Madrid.")
city = result.output  # a City object, not text

print(city)
print(f"{city.name} has {city.population:,} people.")
print("Top sight:", city.famous_for[0])
