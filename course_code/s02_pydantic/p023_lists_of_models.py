# Prompt #23 - Lists of models
# Run prompt: "I need 2 kilos of apples, a dozen eggs and 3 cartons of milk."

from dotenv import load_dotenv
from pydantic import BaseModel
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class Item(BaseModel):
    name: str
    quantity: int
    unit: str


class ShoppingList(BaseModel):
    items: list[Item]  # a list where every element is an Item


# By hand: each dict in the list becomes an Item.
weekend = ShoppingList(items=[
    {"name": "bread", "quantity": 1, "unit": "loaf"},
    {"name": "coffee", "quantity": 2, "unit": "bags"},
])
print(len(weekend.items), "items, first one:", weekend.items[0].name)

# With an agent: one sentence in, a list of Items out.
agent = Agent("anthropic:claude-haiku-5-5", output_type=ShoppingList)
result = agent.run_sync("I need 2 kilos of apples, a dozen eggs and 3 cartons of milk.")

for item in result.output.items:
    print(f"- {item.quantity} {item.unit} of {item.name}")
