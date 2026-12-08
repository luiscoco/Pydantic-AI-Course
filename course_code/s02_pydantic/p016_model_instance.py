# Prompt #16 - Creating and reading a model instance
# Run prompt: "Who wrote 1984, and when?"

from dotenv import load_dotenv
from pydantic import BaseModel
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class Book(BaseModel):
    title: str
    author: str
    year: int


# 1. You create an instance with keyword arguments.
book = Book(title="Don Quixote", author="Miguel de Cervantes", year=1605)
print(book)
print(book.title, "-", book.year)

# 2. You create an instance from a dict (for example, data from an API).
data = {"title": "Hamlet", "author": "William Shakespeare", "year": 1603}
hamlet = Book(**data)
print(hamlet.author)

# 3. An agent creates the instance for you. You read it the same way.
agent = Agent("anthropic:claude-haiku-5-5", output_type=Book)
answer = agent.run_sync("Who wrote 1984, and when?").output
print(type(answer).__name__)  # a Book, like the ones above
print(f"{answer.title} by {answer.author} ({answer.year})")
