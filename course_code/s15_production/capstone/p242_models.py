# Prompt #242 - capstone requirements as Pydantic models
# Run: the models of the workshop booking assistant, with two valid and two invalid requests

from datetime import datetime
from typing import Literal

from pydantic import BaseModel, Field, ValidationError

Workshop = Literal["Leeds", "York"]
Service = Literal["standard service", "e-bike service", "brake repair", "puncture repair"]
PRICES: dict[str, int] = {"standard service": 65, "e-bike service": 149, "brake repair": 35, "puncture repair": 15}


class Slot(BaseModel):
    id: int
    workshop: Workshop
    start: datetime


class Booking(BaseModel):
    id: str = Field(pattern=r"^BK-\d{4}$")
    customer_name: str = Field(min_length=2, max_length=80)
    bike: str = Field(min_length=2, max_length=80)
    service: Service
    slot: Slot
    price_gbp: int


class ChatRequest(BaseModel):  # what a client sends to the API
    session_id: str = Field(pattern=r"^[A-Za-z0-9-]{8,64}$", description="One id per conversation")
    message: str = Field(min_length=1, max_length=1000)


class ChatReply(BaseModel):  # what the agent returns
    reply: str = Field(description="The message for the customer, at most three sentences")
    booking_id: str | None = Field(default=None, description="The id of a booking made in this turn")
    handoff: bool = Field(default=False, description="True if a person must take over")


class ChatResponse(BaseModel):  # what the API returns: the booking comes from the database, not from the model
    reply: str
    booking: Booking | None = None
    handoff: bool = False


if __name__ == "__main__":
    for model in (ChatRequest, ChatReply, ChatResponse, Booking):
        print(f"{model.__name__:<13} {', '.join(model.model_fields)}")
    print()
    for data in [{"session_id": "web-7f3a9c21", "message": "Can I book a service?"},
                 {"session_id": "web-7f3a9c21", "message": "x" * 1001},
                 {"session_id": "x", "message": "Hi"},
                 {"session_id": "web-7f3a9c21", "message": ""}]:
        try:
            ChatRequest.model_validate(data)
            print(f"valid    {str(data)[:60]}")
        except ValidationError as e:
            error = e.errors()[0]
            print(f"invalid  {error['loc'][0]}: {error['msg']}")
