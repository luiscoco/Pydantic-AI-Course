from pydantic import BaseModel
from pydantic_ai import Agent
from pydantic_ai.models.test import TestModel

class City(BaseModel):
    name: str
    population: int

agent = Agent("test", output_type=City)
print(agent.run_sync("Paris?").output)

tm = TestModel(custom_output_args={"name": "Paris",
                                   "population": 2100000})
print(agent.run_sync("Paris?", model=tm).output)

