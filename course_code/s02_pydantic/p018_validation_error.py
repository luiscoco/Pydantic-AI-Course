# Prompt #18 - Catching ValidationError
# No API key needed.

from pydantic import BaseModel, ValidationError


class Product(BaseModel):
    name: str
    price: float
    stock: int


bad_data = {"price": "cheap", "stock": 5.5}  # name is missing

try:
    Product(**bad_data)
except ValidationError as error:
    print(error.error_count(), "problems found:")
    for problem in error.errors():
        print(" -", problem["loc"][0], "->", problem["msg"])
