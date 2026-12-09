# Prompt #111 - agent.override(deps=...)
# Run prompt: "Do I need a coat in Madrid right now?" with the real weather, then with a fake

import httpx
from dotenv import load_dotenv
from pydantic_ai import Agent, RunContext

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class WeatherService:
    """The real service: calls the Open-Meteo API."""

    def temperature(self, lat: float, lon: float) -> float:
        r = httpx.get("https://api.open-meteo.com/v1/forecast", timeout=10,
                      params={"latitude": lat, "longitude": lon, "current": "temperature_2m"})
        r.raise_for_status()
        return r.json()["current"]["temperature_2m"]


class FakeWeather:
    """A stand-in for tests: no network, always the same answer."""

    def temperature(self, lat: float, lon: float) -> float:
        return 41.0


agent = Agent("anthropic:claude-haiku-5-5", deps_type=WeatherService,
              instructions="Answer in one sentence and give the temperature.")


@agent.tool
def temperature(ctx: RunContext[WeatherService], lat: float, lon: float) -> float:
    """Current temperature in °C at a location."""
    value = ctx.deps.temperature(lat, lon)
    print(f"  [tool] {type(ctx.deps).__name__} -> {value} °C")
    return value


def ask(question: str) -> str:
    """Application code: it always passes the real service."""
    return agent.run_sync(question, deps=WeatherService()).output


print("real:", ask("Do I need a coat in Madrid right now?"))

with agent.override(deps=FakeWeather()):  # replaces the deps without touching ask()
    print("fake:", ask("Do I need a coat in Madrid right now?"))
