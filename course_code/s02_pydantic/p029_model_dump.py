# Prompt #29 - model_dump and model_dump_json

from datetime import date

from pydantic import BaseModel


class Invoice(BaseModel):
    number: str
    customer: str
    total: float
    issued: date
    notes: str | None = None


invoice = Invoice(number="F-001", customer="ACME", total=1210.0, issued="2027-01-15")

print(invoice.model_dump())                     # a Python dict
print(invoice.model_dump(exclude={"notes"}))    # leave fields out
print(invoice.model_dump_json())                # a JSON string
print(invoice.model_dump_json(exclude_none=True, indent=2))
