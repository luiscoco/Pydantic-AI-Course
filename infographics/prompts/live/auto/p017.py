from datetime import date
from pydantic import BaseModel, ValidationError
from pydantic import model_validator

class Trip(BaseModel):
    start: date
    end: date

    @model_validator(mode="after")
    def check_dates(self):
        if self.start >= self.end:
            raise ValueError("start must be before end")
        return self

try: Trip(start="2026-05-10", end="2026-05-01")
except ValidationError as e: print(e.errors()[0]["msg"])

