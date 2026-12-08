from pydantic import BaseModel
from pydantic_ai import Agent
from pydantic_ai.models.test import TestModel

class City(BaseModel):
    name: str
    population: int

agent = Agent(TestModel(), output_type=City)
result = agent.run_sync("Biggest city in Spain?")
print(result.output)

