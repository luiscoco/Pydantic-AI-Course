from pydantic import BaseModel

class User(BaseModel):
    name: str
    age: int
    email: str

u = User(name="Ana", age=31, email="ana@example.com")
print(u.name, u.age)
print(u)

