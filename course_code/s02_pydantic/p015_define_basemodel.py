# Prompt #15 - Defining a BaseModel
# No API key needed.

from pydantic import BaseModel


class Book(BaseModel):
    """A book in our library."""

    title: str
    author: str
    year: int
    pages: int = 0  # a default value makes the field optional (more in Lecture 12)


# Pydantic turned every type hint into a field:
for name, field in Book.model_fields.items():
    kind = field.annotation.__name__
    print(f"{name:<7} {kind:<4} required={field.is_required()}")
