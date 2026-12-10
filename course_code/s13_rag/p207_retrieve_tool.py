# Prompt #207 - a retrieve tool
# Run prompts: "Can I get my money back if I don't like my bike?" / "Do you fix bikes from other brands?"

import sqlite3
from dataclasses import dataclass

from dotenv import load_dotenv
from pydantic_ai import Agent, RunContext

from p205_vector_store import connect
from p206_nearest_chunks import search

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


@dataclass
class Deps:
    db: sqlite3.Connection  # the vector store, injected like any dependency (lecture 49)


agent = Agent("anthropic:claude-haiku-5-5", deps_type=Deps, instructions=(
    "You are the customer assistant of Ridgeway Cycles. Use retrieve to find information, and answer "
    "only from what it returns. If it does not answer the question, say you don't know. Two sentences."))


@agent.tool
async def retrieve(ctx: RunContext[Deps], query: str) -> str:
    """Find the parts of the shop's documents that are most relevant to a search query."""
    hits = await search(ctx.deps.db, query, k=3)
    print(f"  retrieve({query!r}) -> {[f'#{h.id}' for h in hits]}")
    return "\n\n".join(h.text for h in hits)


if __name__ == "__main__":
    deps = Deps(db=connect())
    for question in ["Can I get my money back if I don't like my bike?", "Do you fix bikes from other brands?"]:
        print(question)
        print(agent.run_sync(question, deps=deps).output, "\n")
