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
    try:
        return await fetch_weather(city)     # your API call
    except CityNotFound:
        return {"error": f"City {city!r} not found."}
    except httpx.TimeoutException:
        return {"error": "Service is slow. Try later."}
print(agent.run_sync("What's the weather in Hogsmeade?").output)
