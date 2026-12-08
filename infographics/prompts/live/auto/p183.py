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
async def main():
    async with agent.iter("Rome weather?") as run:
        async for node in run:
            if Agent.is_model_request_node(node):
                print("-> asking the model")
            elif Agent.is_call_tools_node(node):
                parts = node.model_response.parts
                print("<-", [type(p).__name__ for p in parts])
            elif Agent.is_end_node(node):
                print("done:", node.data.output)
    print(run.usage)
import asyncio
asyncio.run(main())
