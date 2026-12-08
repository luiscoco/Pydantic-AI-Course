from datetime import date
from pydantic import BaseModel, model_validator
from pydantic_ai import Agent

class DateRange(BaseModel):
    start: date          # "2026-12-07" -> date(2026, 12, 7)
    end: date
    @model_validator(mode="after")
    def check(self):
        if self.end < self.start:
            raise ValueError("end must not be before start")
        return self

agent = Agent("anthropic:claude-haiku-5-5",
              output_type=DateRange, retries=3,
              instructions=f"Today is {date.today()}.")
import sys
r = agent.run_sync(sys.argv[1]).output
print(r.start, "->", r.end)
