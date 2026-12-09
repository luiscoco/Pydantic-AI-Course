# Prompt #56 - a BaseModel as output_type
# Run prompt: "Recommend one classic science-fiction book."

from dotenv import load_dotenv
from pydantic import BaseModel
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class Book(BaseModel):
    title: str
    author: str
    year: int
    pages: int


agent = Agent("anthropic:claude-haiku-5-5", output_type=Book)
book = agent.run_sync("Recommend one classic science-fiction book.").output

print(book)
print(book.model_dump_json(indent=2))
