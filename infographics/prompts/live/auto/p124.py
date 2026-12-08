from pydantic import BaseModel
from pydantic_ai import Agent
class TripPlan(BaseModel):
    city: str
    weather: str
    eur_to_local: float
    local_time: str
    tips: list[str]

agent = Agent("anthropic:claude-haiku-5-5",
              output_type=TripPlan,
              instructions="Use the tools for every fact.")

@agent.tool_plain
async def weather(city: str) -> str: ...
# + exchange_rate(currency) and local_time(timezone)
