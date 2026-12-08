from pydantic import BaseModel

class M(BaseModel):
    n: int
    tag: str | None = None

print(M(n="7"))

