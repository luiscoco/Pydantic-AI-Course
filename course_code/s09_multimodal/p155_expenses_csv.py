# Prompt #155 - saving expenses to CSV
# Run prompt: every receipt in files/receipts/, read at the same time and appended to expenses.csv

import asyncio
import csv
from datetime import date
from pathlib import Path
from typing import Literal

from dotenv import load_dotenv
from pydantic import BaseModel, Field
from pydantic_ai import Agent, BinaryContent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

HERE = Path(__file__).parent
CSV_FILE = HERE / "expenses.csv"


class Expense(BaseModel):
    merchant: str
    date: date
    total: float = Field(gt=0, description="The amount actually paid, tip included")
    currency: str = Field(pattern=r"^[A-Z]{3}$", description="ISO 4217 code, e.g. EUR")
    category: Literal["meals", "transport", "lodging", "other"]
    note: str = Field(description="Anything an expense reviewer should know, in a few words")


agent = Agent("anthropic:claude-haiku-5-5", output_type=Expense,
              instructions="Extract the expense from the receipt photo.")


async def read_receipt(path: Path) -> dict:
    result = await agent.run(["Here is my receipt.", BinaryContent.from_path(path)])
    return {"file": path.name, **result.output.model_dump()}  # a flat dict: one CSV row


async def main() -> None:
    files = sorted((HERE / "files" / "receipts").glob("*.png"))
    rows = await asyncio.gather(*(read_receipt(f) for f in files))  # all receipts at once

    new_file = not CSV_FILE.exists()
    with CSV_FILE.open("a", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=rows[0].keys())
        if new_file:
            writer.writeheader()  # the header only once, when the file is created
        writer.writerows(rows)

    for r in rows:
        print(f"{r['file']:<14} {r['date']}  {r['merchant'][:18]:<18} {r['total']:>8.2f} {r['currency']}"
              f"  {r['category']:<9} {r['note']}")
    print(f"\n{len(rows)} rows appended to {CSV_FILE.name}")


asyncio.run(main())
