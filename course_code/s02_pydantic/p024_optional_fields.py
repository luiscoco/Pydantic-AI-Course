# Prompt #24 - Optional fields

from pydantic import BaseModel, ValidationError


class Contact(BaseModel):
    name: str
    email: str | None = None  # optional: can be missing, then it is None
    phone: str | None         # can be None, but you MUST pass it!


ana = Contact(name="Ana", phone=None)
print(ana)

if ana.email is None:
    print("No email for", ana.name)

try:
    Contact(name="Luis")  # phone is missing
except ValidationError as error:
    problem = error.errors()[0]
    print(problem["loc"][0], "->", problem["msg"])
