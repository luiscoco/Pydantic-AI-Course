# Prompt #57 - using the typed result in your code
# Run prompt: "Plan a 3-day trip to Kyoto on a budget."

from dotenv import load_dotenv
from pydantic import BaseModel
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class DayPlan(BaseModel):
    day: int
    activity: str
    cost_eur: float


class Trip(BaseModel):
    city: str
    days: list[DayPlan]


agent = Agent("anthropic:claude-haiku-5-5", output_type=Trip)
trip = agent.run_sync("Plan a 3-day trip to Kyoto on a budget.").output

# Plain Python from here on: no parsing, and your editor knows every field
total = sum(d.cost_eur for d in trip.days)
cheapest = min(trip.days, key=lambda d: d.cost_eur)
print(f"{trip.city}: {len(trip.days)} days, about {total:.0f} EUR")
print(f"cheapest: day {cheapest.day}, {cheapest.cost_eur:.0f} EUR")
print("activity:", cheapest.activity[:60])
