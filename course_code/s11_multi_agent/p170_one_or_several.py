# Prompt #170 - one agent or several: a decision checklist
# Run prompt: three app ideas, each checked against the checklist by an advisor agent

from typing import Literal

from dotenv import load_dotenv
from pydantic import BaseModel, Field
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

CHECKLIST = """Split into several agents only if at least one of these is true:
1. The jobs need very different instructions or personalities.
2. The jobs need different models (a cheap one for easy steps, a strong one for hard ones).
3. One agent would need more than about 10 tools.
4. Parts of the work can run in parallel.
5. Each part must be tested or improved on its own.
Otherwise, keep one agent: it is simpler, faster and cheaper."""


class Advice(BaseModel):
    verdict: Literal["one agent", "several agents"]
    checklist_items: list[int] = Field(description="Numbers of the checklist items that apply")
    agents: list[str] = Field(description="Name of each agent you suggest, with its job in a few words")


advisor = Agent("anthropic:claude-haiku-5-5", output_type=Advice, instructions=CHECKLIST)

IDEAS = [
    "A bot that answers questions about our 20-page employee handbook.",
    "A support desk that must handle billing, technical problems and sales questions, each with its own tools.",
    "A tool that researches a topic on the web from several angles and writes a long report.",
]

for idea in IDEAS:
    advice = advisor.run_sync(idea).output
    print(f"> {idea}\n  {advice.verdict}  (checklist items: {advice.checklist_items or 'none'})")
    for agent in advice.agents:
        print(f"    - {agent}")
