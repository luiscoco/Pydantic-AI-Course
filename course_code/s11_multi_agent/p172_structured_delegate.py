# Prompt #172 - structured output from the delegate agent
# Run prompt: "Three vegetarian restaurants for a group of 8 in Lisbon, please."

from dotenv import load_dotenv
from pydantic import BaseModel
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class Restaurant(BaseModel):
    name: str
    neighbourhood: str
    price_level: int  # 1 (cheap) to 4 (expensive)
    good_for_groups: bool


food_expert = Agent("anthropic:claude-haiku-5-5", output_type=list[Restaurant],
                    instructions="You are a Lisbon food critic. Suggest real places.")
planner = Agent("anthropic:claude-haiku-5-5",
                instructions="Help plan group dinners. Answer in at most four sentences.")


@planner.tool_plain
async def find_restaurants(request: str) -> list[Restaurant]:
    """Find restaurants that match a request."""
    restaurants = (await food_expert.run(request)).output  # validated Restaurant objects
    for r in restaurants:
        print(f"  {r.name:<28} {r.neighbourhood:<14} {'€' * r.price_level:<4} groups: {r.good_for_groups}")
    return restaurants  # the parent receives them as JSON


result = planner.run_sync("Three vegetarian restaurants for a group of 8 in Lisbon, please.")
print(result.output)
