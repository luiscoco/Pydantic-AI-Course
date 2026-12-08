import httpx
from pydantic_ai import Agent
agent = Agent("anthropic:claude-haiku-5-5")
URL = "https://api.open-meteo.com/v1/forecast"

@agent.tool_plain
async def weather(lat: float, lon: float) -> dict:
    """Current temperature (°C) and wind at a place."""
    params = {"latitude": lat, "longitude": lon,
              "current": "temperature_2m,wind_speed_10m"}
    async with httpx.AsyncClient(timeout=10) as client:
        r = await client.get(URL, params=params)
        r.raise_for_status()
        return r.json()["current"]

print(agent.run_sync("Weather in Madrid now?").output)

