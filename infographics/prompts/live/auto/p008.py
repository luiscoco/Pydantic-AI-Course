from pydantic import BaseModel, ConfigDict, ValidationError

class Lax(BaseModel):
    age: int

class Strict(BaseModel):
    model_config = ConfigDict(strict=True)
    age: int

print(Lax(age="42").age + 1)
try:
    Strict(age="42")
except ValidationError as e:
    print(e.errors()[0]["msg"])

