from pydantic_ai import Agent
agent = Agent("anthropic:claude-haiku-5-5")
import httpx
class CityNotFound(Exception): pass
async def fetch_weather(city: str) -> dict:
    async with httpx.AsyncClient(timeout=20) as h:
        g = (await h.get("https://geocoding-api.open-meteo.com/v1/search",
                         params={"name": city, "count": 1})).json().get("results")
        if not g:
            raise CityNotFound(city)
        w = (await h.get("https://api.open-meteo.com/v1/forecast", params={
            "latitude": g[0]["latitude"], "longitude": g[0]["longitude"],
            "current": "temperature_2m,weather_code"})).json()["current"]
    return {"city": g[0]["name"], "temp_c": w["temperature_2m"], "wmo_code": w["weather_code"]}
@agent.tool_plain
async def weather(city: str) -> dict:
    """Current weather for a city."""
    return await fetch_weather(city)
result = agent.run_sync("Weather in Rome?")

for msg in result.all_messages():
    print(type(msg).__name__)
    for part in msg.parts:
        print("   ", type(part).__name__)

