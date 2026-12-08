from pydantic import BaseModel, ValidationError
from pydantic import field_validator

class Signup(BaseModel):
    email: str

    @field_validator("email")
    @classmethod
    def check_email(cls, v: str) -> str:
        if "@" not in v or "." not in v.split("@")[-1]:
            raise ValueError("not a valid email")
        return v.strip().lower()

print(Signup(email=" Ana@Example.com").email)
try: Signup(email="ana.example.com")
except ValidationError as e: print(e.errors()[0]["msg"])

