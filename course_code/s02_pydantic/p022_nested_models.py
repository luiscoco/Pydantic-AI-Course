# Prompt #22 - Nested models

from pydantic import BaseModel, ValidationError


class Address(BaseModel):
    street: str
    city: str
    country: str


class Customer(BaseModel):
    name: str
    address: Address  # a model inside a model


# Nested data, like the JSON you get from an API (or from an AI).
data = {
    "name": "Ana Garcia",
    "address": {"street": "Gran Via 1", "city": "Madrid", "country": "Spain"},
}
customer = Customer(**data)

print(type(customer.address).__name__)  # the inner dict became an Address
print(customer.address.city)            # dot, dot: read nested fields

# Errors in nested data say exactly where they are.
try:
    Customer(name="Luis", address={"street": "Main St 5", "country": "USA"})
except ValidationError as error:
    problem = error.errors()[0]
    print(problem["loc"], "->", problem["msg"])
