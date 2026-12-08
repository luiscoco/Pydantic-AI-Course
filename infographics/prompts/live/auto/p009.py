from pydantic import BaseModel

class Profile(BaseModel):
    name: str
    country: str = "ES"
    nickname: str | None = None
    tags: list[str] = []

p = Profile(name="Ana")
print(p)

