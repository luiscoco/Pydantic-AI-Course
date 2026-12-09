# Prompt #60 - list[Model] as output
# Run prompt: "Extract every meeting: 'Standup Mon 9:30, design review Wed 14:00 (1 h), 1:1 with Sam Fri 11:00'"

from dotenv import load_dotenv
from pydantic import BaseModel
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class Meeting(BaseModel):
    title: str
    day: str
    time: str
    minutes: int | None = None  # only when the text says how long


agent = Agent("anthropic:claude-haiku-5-5", output_type=list[Meeting])
notes = "Standup Mon 9:30, design review Wed 14:00 (1 h), 1:1 with Sam Fri 11:00"
for m in agent.run_sync(f"Extract every meeting: {notes!r}").output:
    print(m)
