from pydantic import BaseModel

class Item(BaseModel):
    name: str
    qty: int
    price: float

class Order(BaseModel):
    items: list[Item]

order = Order(items=[
    {"name": "Tea", "qty": 2, "price": 3.5},
    {"name": "Cake", "qty": 1, "price": 4.0},
])
print(type(order.items[0]).__name__)
print(sum(i.qty * i.price for i in order.items))

