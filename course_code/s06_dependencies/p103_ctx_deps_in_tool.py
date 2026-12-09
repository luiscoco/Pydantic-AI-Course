# Prompt #103 - ctx.deps inside a tool
# Run prompt: "Do you have any books about Python I can borrow today?"

from dotenv import load_dotenv
from pydantic_ai import Agent, RunContext

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class Library:
    """A small service object: in a real app it would wrap a database."""

    def __init__(self, books: list[dict]):
        self.books = books

    def search(self, word: str) -> list[dict]:
        return [b for b in self.books if word.lower() in b["title"].lower()]


agent = Agent("anthropic:claude-haiku-5-5", deps_type=Library, instructions="Be brief.")


@agent.tool
def find_books(ctx: RunContext[Library], word: str) -> list[dict]:
    """Search the library catalogue by a word in the title."""
    print(f"  [tool] find_books({word!r})")
    return ctx.deps.search(word)  # ctx.deps is the Library object passed to the run


library = Library([
    {"title": "Python Crash Course", "available": False, "back_on": "2027-05-02"},
    {"title": "Fluent Python", "available": True},
    {"title": "The Pragmatic Programmer", "available": True},
])
print(agent.run_sync("Do you have any books about Python I can borrow today?", deps=library).output)
