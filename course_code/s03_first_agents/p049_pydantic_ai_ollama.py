# Prompt #49 - connecting Pydantic AI to Ollama
# Run prompt: "Lisbon", with a City output model
# Needs: Ollama running with llama3.2 (Prompt #48)

import time

from pydantic import BaseModel
from pydantic_ai import Agent
from pydantic_ai.models.openai import OpenAIChatModel
from pydantic_ai.providers.ollama import OllamaProvider

# Ollama speaks the OpenAI API format at /v1, so we use OpenAIChatModel with an Ollama provider
local = OpenAIChatModel("llama3.2", provider=OllamaProvider(base_url="http://localhost:11434/v1"))


class City(BaseModel):
    name: str
    country: str
    population_millions: float


agent = Agent(local, output_type=City)  # structured output works locally too

start = time.perf_counter()
result = agent.run_sync("Lisbon")
print(result.output)
print(f"{time.perf_counter() - start:.1f} s, {result.usage.requests} request(s), "
      f"{result.usage.total_tokens} tokens, cost: {result.usage.cost}")
