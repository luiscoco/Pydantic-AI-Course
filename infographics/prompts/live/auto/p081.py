from pydantic import BaseModel, Field
from pydantic_ai import Agent

class Plain(BaseModel):
    date: str
    amount: float

class Described(BaseModel):
    date: str = Field(description="ISO format YYYY-MM-DD")
    amount: float = Field(description="EUR, before VAT")

text = "Paid on 3rd Dec 2026: 12,40 EUR + 2,60 EUR VAT"
for cls in (Plain, Described):
    a = Agent("anthropic:claude-haiku-5-5", output_type=cls)
    print(cls.__name__, a.run_sync(text).output)

