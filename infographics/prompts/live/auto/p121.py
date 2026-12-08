from pydantic import BaseModel
from pydantic_ai import Agent
class PackingList(BaseModel):
    city: str
    temp_c: float
    items: list[str]

agent = Agent("anthropic:claude-haiku-5-5",
              output_type=PackingList)

@agent.tool_plain
def weather(city: str) -> dict:
    """Forecast for a city."""
    return {"temp_c": 21.0, "rain": True}

print(agent.run_sync("Pack for Lisbon").output)

