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
import sys, httpx
async def weather(city: str) -> str:
    """Current weather in a city."""
    async with httpx.AsyncClient(timeout=20, follow_redirects=True) as h:
        g = (await h.get("https://geocoding-api.open-meteo.com/v1/search",
                         params={"name": city, "count": 1})).json()["results"][0]
        w = (await h.get("https://api.open-meteo.com/v1/forecast", params={
            "latitude": g["latitude"], "longitude": g["longitude"],
            "current": "temperature_2m,weather_code"})).json()["current"]
    return f"{w['temperature_2m']} °C, WMO weather code {w['weather_code']}"
async def exchange_rate(currency: str) -> float:
    """How many units of `currency` one euro buys today."""
    async with httpx.AsyncClient(timeout=20, follow_redirects=True) as h:
        r = await h.get("https://api.frankfurter.app/latest", params={"from": "EUR", "to": currency})
    return r.json()["rates"][currency]
async def local_time(timezone: str) -> str:
    """Current local time (HH:MM) in an IANA timezone like Asia/Tokyo."""
    async with httpx.AsyncClient(timeout=20, follow_redirects=True) as h:
        r = await h.get("https://timeapi.io/api/time/current/zone", params={"timeZone": timezone})
    return r.json()["time"]
with agent.override(tools=[weather, exchange_rate, local_time]):
    print(agent.run_sync(sys.argv[1]).output)
