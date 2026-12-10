# Prompt #213 - answers with page numbers
# Run prompts: "My display shows E07 halfway up a long hill. What should I do?" /
#              "How often does my Volt 500 need a service, and what does it cost?"

import sqlite3
from dataclasses import dataclass

from dotenv import load_dotenv
from pydantic import BaseModel, Field
from pydantic_ai import Agent, RunContext

from p211_index_folder import connect, search

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class Answer(BaseModel):
    answer: str
    sources: list[int] = Field(description="The ids of the chunks that support the answer")


@dataclass
class Deps:
    db: sqlite3.Connection


agent = Agent("anthropic:claude-haiku-5-5", deps_type=Deps, output_type=Answer, instructions=(
    "You are the assistant of Ridgeway Cycles. Use retrieve once for each part of the question, answer only "
    "from what it returns, in at most three sentences, and list the chunk ids you used."))


@agent.tool
async def retrieve(ctx: RunContext[Deps], query: str) -> str:
    """Search the shop's documents and the e-bike manual."""
    hits = await search(ctx.deps.db, query, k=4)
    return "\n\n".join(f"[chunk #{h.id}] {h.text}" for h in hits)


def cite(db: sqlite3.Connection, chunk_id: int) -> str:
    """Your code, not the model, turns an id into a citation: the page numbers are always right."""
    source, page, heading = db.execute("SELECT source, page, heading FROM chunks WHERE id = ?",
                                       (chunk_id,)).fetchone()
    return f"{source}, page {page} ({heading})" if page else f"{source} ({heading})"


if __name__ == "__main__":
    deps = Deps(connect())
    for question in ["My display shows E07 halfway up a long hill. What should I do?",
                     "How often does my Volt 500 need a service, and what does it cost?"]:
        result = agent.run_sync(question, deps=deps)
        print(f"> {question}\n{result.output.answer}")
        for chunk_id in sorted(set(result.output.sources)):
            print(f"  [{chunk_id}] {cite(deps.db, chunk_id)}")
        print()
