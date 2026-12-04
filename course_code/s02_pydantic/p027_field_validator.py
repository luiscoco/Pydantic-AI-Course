# Prompt #27 - field_validator

from pydantic import BaseModel, ValidationError, field_validator


class Signup(BaseModel):
    username: str
    email: str

    @field_validator("username")
    @classmethod
    def clean_username(cls, value: str) -> str:
        return value.strip().lower()  # whatever you return is stored

    @field_validator("email")
    @classmethod
    def check_email(cls, value: str) -> str:
        if "@" not in value:
            raise ValueError("an email address needs an @")
        return value


print(Signup(username="  Ana_Dev ", email="ana@example.com"))

try:
    Signup(username="luis", email="luis.example.com")
except ValidationError as error:
    problem = error.errors()[0]
    print(problem["loc"][0], "->", problem["msg"])
