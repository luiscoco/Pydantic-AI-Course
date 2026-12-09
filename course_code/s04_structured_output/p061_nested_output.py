# Prompt #61 - nested model output
# Run prompt: "Create a recipe card for pancakes for 2 people."

from dotenv import load_dotenv
from pydantic import BaseModel
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class Ingredient(BaseModel):
    name: str
    amount: float
    unit: str


class Recipe(BaseModel):
    title: str
    servings: int
    ingredients: list[Ingredient]  # a list of models inside a model
    steps: list[str]


agent = Agent("anthropic:claude-haiku-5-5", output_type=Recipe)
recipe = agent.run_sync("Create a recipe card for pancakes for 2 people.").output

print(f"{recipe.title} (serves {recipe.servings})")
for ing in recipe.ingredients:
    print(f"  {ing.amount:g} {ing.unit} {ing.name}")
print(f"{len(recipe.steps)} steps, first: {recipe.steps[0]}")
