from pydantic import BaseModel
from pydantic_ai import Agent

class LineItem(BaseModel):
    name: str
    qty: int
    price: float

class Invoice(BaseModel):
    number: str
    items: list[LineItem]
text = "Invoice A-17: 2 mugs at 6.50 each, 1 teapot at 24.00"
inv = Agent("anthropic:claude-haiku-5-5",
            output_type=Invoice).run_sync(text).output
for it in inv.items:
    print(f"  {it.qty} x {it.name} = {it.qty * it.price:.2f}")

