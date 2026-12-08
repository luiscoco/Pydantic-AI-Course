from pydantic import BaseModel
from pydantic_ai import Agent

class CityLocation(BaseModel):
    city: str
    country: str

agent = Agent("anthropic:claude-haiku-5-5",
              output_type=CityLocation)
r = agent.run_sync("Where were the 2012 Olympics held?")
print(type(r.output).__name__)
print(r.output)
print(r.output.city)

