# Prompt #74 - validating invoice totals
# Run prompt: invoice.txt, then the same invoice with a wrong total.

from decimal import Decimal
from pathlib import Path

from dotenv import load_dotenv
from pydantic import BaseModel
from pydantic_ai import Agent, ModelRetry
from pydantic_ai.exceptions import UnexpectedModelBehavior

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class LineItem(BaseModel):
    description: str
    quantity: int
    unit_price: Decimal
    amount: Decimal


class Invoice(BaseModel):
    number: str
    items: list[LineItem]
    subtotal: Decimal
    tax: Decimal
    total: Decimal


agent = Agent("anthropic:claude-haiku-5-5", output_type=Invoice, retries=1,
              instructions="Extract the invoice exactly as printed.")


@agent.output_validator
def totals_add_up(inv: Invoice) -> Invoice:
    if sum(i.amount for i in inv.items) != inv.subtotal:
        raise ModelRetry("The line amounts do not add up to the subtotal. Re-read them.")
    if inv.subtotal + inv.tax != inv.total:
        raise ModelRetry("subtotal + tax is not the total. Re-read the totals.")
    return inv


good = Path(__file__).with_name("invoice.txt").read_text(encoding="utf-8")
bad = good.replace("2,518.86", "2,581.86")  # a typo on the printed total

for name, text in [("good", good), ("bad", bad)]:
    try:
        inv = agent.run_sync(text).output
        print(f"{name}: {inv.number} checked, total {inv.total}")
    except UnexpectedModelBehavior:
        print(f"{name}: totals do not add up -> send to a person for review")
