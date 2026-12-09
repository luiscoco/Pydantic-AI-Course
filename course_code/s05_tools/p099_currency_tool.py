# Prompt #99 - a currency API tool
# Run prompt: "I have 250 euros. How many Japanese yen and how many US dollars is that?"

import httpx
from dotenv import load_dotenv
from pydantic_ai import Agent, ModelRetry

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


def convert(amount: float, source: str, target: str) -> dict:
    """Convert money with today's rate. source and target are ISO codes like EUR or JPY."""
    print(f"  [api] convert({amount}, {source!r}, {target!r})")
    # Frankfurter publishes the European Central Bank rates, free and with no key
    r = httpx.get("https://api.frankfurter.dev/v1/latest", timeout=10,
                  params={"base": source.upper(), "symbols": target.upper()})
    if r.status_code != 200:
        raise ModelRetry(f"Unknown currency in {source}/{target}. Use ISO codes like EUR or JPY.")
    data = r.json()
    rate = data["rates"][target.upper()]
    return {"rate": rate, "result": round(amount * rate, 2), "date": data["date"]}


if __name__ == "__main__":
    agent = Agent("anthropic:claude-haiku-5-5", tools=[convert], instructions="Be brief.")
    print(agent.run_sync("I have 250 euros. How many Japanese yen and how many US dollars is that?").output)
