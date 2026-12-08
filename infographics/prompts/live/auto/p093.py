from pathlib import Path
from pydantic import BaseModel, Field
from pydantic_ai import Agent

class Person(BaseModel):
    name: str
    role: str = Field(description="job or role in the text")

agent = Agent("anthropic:claude-haiku-5-5",
              output_type=list[Person],
              instructions="List EVERY person, once each.")
text = Path("article.txt").read_text(encoding="utf-8")
people = agent.run_sync(text).output
print(len(people), "people")
for p in people:
    print("-", p.name, "|", p.role)

