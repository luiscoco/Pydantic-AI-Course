# Prompt #174 - passing dependencies to a delegate agent
# Run prompt: "Where should we eat tonight?" for two different users

from dataclasses import dataclass

from dotenv import load_dotenv
from pydantic_ai import Agent, RunContext

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


@dataclass
class User:
    name: str
    city: str
    diet: str
    budget_eur: int


food_expert = Agent("anthropic:claude-haiku-5-5", deps_type=User,
                    instructions="Recommend exactly one real restaurant, in one sentence.")


@food_expert.instructions
def user_profile(ctx: RunContext[User]) -> str:  # the delegate reads the same deps
    u = ctx.deps
    return f"The diner is in {u.city}, eats {u.diet} food, and spends at most {u.budget_eur} EUR per person."


planner = Agent("anthropic:claude-haiku-5-5", deps_type=User,
                instructions="Answer in two sentences. Use the food expert for restaurants; "
                         "it already knows the diner's city, diet and budget.")


@planner.tool
async def ask_food_expert(ctx: RunContext[User], wishes: str) -> str:
    """Ask a local food expert for one restaurant."""
    result = await food_expert.run(wishes, deps=ctx.deps, usage=ctx.usage)  # same user, same usage
    return result.output


for user in [User("Ana", "Seville", "vegan", 25), User("Ben", "Edinburgh", "any", 80)]:
    result = planner.run_sync("Where should we eat tonight?", deps=user)
    print(f"{user.name}: {result.output}\n")
