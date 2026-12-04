# Prompt #28 - model_validator

from datetime import date

from pydantic import BaseModel, ValidationError, model_validator


class Booking(BaseModel):
    guest: str
    check_in: date
    check_out: date

    @model_validator(mode="after")  # runs after every field is valid
    def check_dates(self) -> "Booking":
        if self.check_out <= self.check_in:
            raise ValueError("check_out must be after check_in")
        return self


trip = Booking(guest="Ana", check_in="2027-05-01", check_out="2027-05-04")
print(trip.guest, (trip.check_out - trip.check_in).days, "nights")

try:
    Booking(guest="Luis", check_in="2027-05-04", check_out="2027-05-01")
except ValidationError as error:
    print(error.errors()[0]["msg"])
