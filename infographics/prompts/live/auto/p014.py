from enum import StrEnum
from typing import Literal
from pydantic import BaseModel

class Status(StrEnum):
    PENDING = "pending"
    SHIPPED = "shipped"

class Order(BaseModel):
    status: Status
    size: Literal["S", "M", "L"]

o = Order(status="shipped", size="M")
print(o.status, o.status is Status.SHIPPED)
print(o.size)

