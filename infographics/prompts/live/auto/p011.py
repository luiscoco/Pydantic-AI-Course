from pydantic import BaseModel, Field, ValidationError

class Product(BaseModel):
    name: str = Field(min_length=2, max_length=40)
    price: float = Field(gt=0, description="Price in EUR")
    stock: int = Field(default=0, ge=0)
    rating: float = Field(default=3, ge=1, le=5)

try:
    Product(name="X", price=-5)
except ValidationError as e:
    for err in e.errors():
        print(err["loc"][0], "->", err["type"])

