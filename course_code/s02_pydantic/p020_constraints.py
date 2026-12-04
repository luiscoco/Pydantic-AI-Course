# Prompt #20 - Constraints: gt, le and max_length

from pydantic import BaseModel, Field, ValidationError


class Review(BaseModel):
    title: str = Field(max_length=30)  # at most 30 characters
    rating: int = Field(ge=1, le=5)    # from 1 to 5 (ge = >=, le = <=)
    price: float = Field(gt=0)         # more than 0 (gt = >)


good = Review(title="Great keyboard", rating=5, price=49.90)
print(good)

try:
    Review(title="The best keyboard I have ever bought", rating=7, price=0)
except ValidationError as error:
    for problem in error.errors():
        print(" -", problem["loc"][0], "->", problem["msg"])
