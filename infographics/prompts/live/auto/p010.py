from pydantic import BaseModel

class Book(BaseModel):
    title: str
    author: str
    year: int
    isbn: str | None = None
    genres: list[str] = []
    in_stock: bool = True

book = Book(title="Dune", author="Frank Herbert", year=1965)
print(book.in_stock, book.genres)

