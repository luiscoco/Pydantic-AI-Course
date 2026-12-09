# Prompt #72 - extracting invoice header data
# Run prompt: the text of invoice.txt

from datetime import date
from pathlib import Path

from dotenv import load_dotenv
from pydantic import BaseModel, Field
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class InvoiceHeader(BaseModel):
    number: str
    issued: date  # Pydantic turns "2027-04-19" into a real date
    seller: str
    buyer: str
    currency: str = Field(description="ISO 4217 code, for example EUR")
    due_days: int = Field(description="Days allowed for payment")


agent = Agent("anthropic:claude-haiku-5-5", output_type=InvoiceHeader,
              instructions="Extract data from the invoice. Copy names exactly.")

text = Path(__file__).with_name("invoice.txt").read_text(encoding="utf-8")
header = agent.run_sync(text).output
for name, value in header:
    print(f"{name:<9} {value!r}")
