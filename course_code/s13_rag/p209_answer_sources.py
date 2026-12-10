# Prompt #209 - an answer model with sources
# Run prompt: "I ordered a bike for 29 GBP delivery and want to send it back. What do I get back?"

import sqlite3
from dataclasses import dataclass

from dotenv import load_dotenv
from pydantic import BaseModel, Field
from pydantic_ai import Agent, RunContext

from p205_vector_store import connect
from p206_nearest_chunks import search

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class Answer(BaseModel):
    answer: str
    sources: list[int] = Field(description="The ids of the chunks that support the answer, such as [11]")


@dataclass
class Deps:
    db: sqlite3.Connection


agent = Agent("anthropic:claude-haiku-5-5", deps_type=Deps, output_type=Answer, instructions=(
    "You are the customer assistant of Ridgeway Cycles. Use retrieve, answer only from what it returns, "
    "in at most three sentences, and list the chunk ids you used."))


@agent.tool
async def retrieve(ctx: RunContext[Deps], query: str) -> str:
    """Find the parts of the shop's documents that are most relevant to a search query."""
    hits = await search(ctx.deps.db, query, k=3)
    return "\n\n".join(f"[chunk #{h.id}] {h.text}" for h in hits)  # each chunk carries its id


if __name__ == "__main__":
    db = connect()
    question = "I ordered a bike for 29 GBP delivery and want to send it back. What do I get back?"
    result = agent.run_sync(question, deps=Deps(db))
    print(result.output.answer)
    for chunk_id in result.output.sources:  # turn ids into readable sources
        source, heading = db.execute("SELECT source, heading FROM chunks WHERE id = ?", (chunk_id,)).fetchone()
        print(f"  source #{chunk_id}: {source} > {heading}")
