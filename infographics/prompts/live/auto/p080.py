from pydantic import BaseModel
from pydantic_ai import Agent

class Person(BaseModel):
    name: str
    age: int
    city: str

agent = Agent("anthropic:claude-haiku-5-5",
              output_type=Person,
              instructions="Extract the person in the text.")
text = "Lucia turned 34 in May; she lives in Valencia."
p = agent.run_sync(text).output
print(p)
print(p.age + 1, "next year")

