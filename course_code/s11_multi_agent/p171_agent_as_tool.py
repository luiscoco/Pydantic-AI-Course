# Prompt #171 - calling an agent inside a tool
# Run prompt: "Plan an evening in Porto: one sight and where to eat."

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

# The delegate: a specialist with its own instructions
food_expert = Agent("anthropic:claude-haiku-5-5",
                    instructions="You are a local food critic. Recommend exactly one restaurant, in one sentence.")

# The parent: plans the evening and asks the specialist when it needs food advice
planner = Agent("anthropic:claude-haiku-5-5",
                instructions="Plan short evenings out in three sentences. Use the food expert for restaurants.")


@planner.tool_plain
async def ask_food_expert(city: str, wishes: str) -> str:
    """Ask a local food expert for one restaurant in a city."""
    print(f"  [planner -> food_expert] {city}: {wishes}")
    result = await food_expert.run(f"A restaurant in {city}. Wishes: {wishes}")  # always await inside tools
    print(f"  [food_expert -> planner] {result.output}")
    return result.output


result = planner.run_sync("Plan an evening in Porto: one sight and where to eat. I love seafood.")
print(result.output)
print("planner requests:", result.usage.requests)  # the expert's request is not counted here (lecture 84)
