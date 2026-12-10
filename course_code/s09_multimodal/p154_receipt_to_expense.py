# Prompt #154 - receipt photo to an Expense model
# Run prompt: files/receipts/receipt_2.png (a London taxi receipt) into a validated Expense

from datetime import date
from pathlib import Path
from typing import Literal

from dotenv import load_dotenv
from pydantic import BaseModel, Field
from pydantic_ai import Agent, BinaryContent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class Expense(BaseModel):
    merchant: str
    date: date
    total: float = Field(gt=0, description="The amount actually paid, tip included")
    currency: str = Field(pattern=r"^[A-Z]{3}$", description="ISO 4217 code, e.g. EUR")
    category: Literal["meals", "transport", "lodging", "other"]
    note: str = Field(description="Anything an expense reviewer should know, in a few words")


agent = Agent("anthropic:claude-haiku-5-5", output_type=Expense,
              instructions="Extract the expense from the receipt photo.")

receipt = BinaryContent.from_path(Path(__file__).parent / "files" / "receipts" / "receipt_2.png")
expense = agent.run_sync(["Here is my receipt.", receipt]).output

print(repr(expense))
print(f"\n{expense.date:%d %b %Y}  {expense.merchant}: {expense.total:.2f} {expense.currency} ({expense.category})")
