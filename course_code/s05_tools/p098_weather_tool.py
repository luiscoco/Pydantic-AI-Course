# Prompt #98 - a weather API tool
# Run prompt: "Should I take an umbrella in Porto right now?"

import httpx
from dotenv import load_dotenv
from pydantic_ai import Agent, ModelRetry

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


def weather(city: str) -> dict:
    """Current temperature (°C), rain (mm) and wind (km/h) in a city."""
    print(f"  [api] weather({city!r})")
    # Open-Meteo is free and needs no key: first find the city, then its weather
    found = httpx.get("https://geocoding-api.open-meteo.com/v1/search",
                      params={"name": city, "count": 1}, timeout=10).json().get("results")
    if not found:
        raise ModelRetry(f"City {city!r} not found. Use the plain English city name.")
    place = found[0]
    current = httpx.get("https://api.open-meteo.com/v1/forecast", timeout=10, params={
        "latitude": place["latitude"], "longitude": place["longitude"],
        "current": "temperature_2m,precipitation,wind_speed_10m",
    }).json()["current"]
    return {"city": place["name"], "country": place["country"], **current}


if __name__ == "__main__":
    agent = Agent("anthropic:claude-haiku-5-5", tools=[weather], instructions="Be brief.")
    print(agent.run_sync("Should I take an umbrella in Porto right now?").output)
