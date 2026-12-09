# Prompt #73 - extracting invoice line items
# Run prompt: the text of invoice.txt

from decimal import Decimal
from pathlib import Path

from dotenv import load_dotenv
from pydantic import BaseModel
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class LineItem(BaseModel):
    description: str
    quantity: int
    unit_price: Decimal  # Decimal, not float: money must add up exactly
    amount: Decimal


agent = Agent("anthropic:claude-haiku-5-5", output_type=list[LineItem],
              instructions="Extract every line item from the invoice.")

text = Path(__file__).with_name("invoice.txt").read_text(encoding="utf-8")
items = agent.run_sync(text).output
for it in items:
    ok = "ok" if it.quantity * it.unit_price == it.amount else "MISMATCH"
    print(f"{it.description:<26} {it.quantity:>2} x {it.unit_price:>6.2f} = {it.amount:>6.2f}  {ok}")
print(f"sum of amounts: {sum(it.amount for it in items):.2f}")
