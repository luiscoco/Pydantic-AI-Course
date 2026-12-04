# Prompt #17 - Automatic type conversion
# No API key needed.

from pydantic import BaseModel


class Product(BaseModel):
    name: str
    price: float
    stock: int
    available: bool


# Data often arrives as text: web forms, CSV files, AI answers...
laptop = Product(name="Laptop", price="999.99", stock="5", available="yes")

print(laptop)
print(type(laptop.price), type(laptop.stock), type(laptop.available))
print("Stock value:", laptop.stock * laptop.price)  # real numbers now
