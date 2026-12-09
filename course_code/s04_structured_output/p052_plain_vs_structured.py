# Prompt #52 - plain text vs structured output
# Run prompt: "Extract the name, age and city: 'Hi, I'm Lena, 34, and I live in Porto.'"

from dotenv import load_dotenv
from pydantic import BaseModel
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

text = "Hi, I'm Lena, 34, and I live in Porto."
question = f"Extract the name, age and city: {text!r}"

# 1. Plain text: you get a string and must parse it yourself
plain = Agent("anthropic:claude-haiku-5-5")
answer = plain.run_sync(question).output
print("plain :", repr(answer))


# 2. Structured: you get a validated Python object
class Person(BaseModel):
    name: str
    age: int
    city: str


structured = Agent("anthropic:claude-haiku-5-5", output_type=Person)
person = structured.run_sync(question).output
print("typed :", repr(person))
print("next birthday:", person.age + 1)  # a real int, ready to use
