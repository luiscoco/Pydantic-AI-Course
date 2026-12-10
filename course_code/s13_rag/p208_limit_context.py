# Prompt #208 - limiting the retrieved context
# Run prompts: "How much is an e-bike service?" / "What is the capital of Australia?"

import sqlite3
from dataclasses import dataclass

from dotenv import load_dotenv
from pydantic_ai import Agent, RunContext

from p205_vector_store import connect
from p206_nearest_chunks import search

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


@dataclass
class Deps:
    db: sqlite3.Connection
    k: int = 3              # at most k chunks...
    min_score: float = 0.0  # ...and only chunks at least this similar to the query


agent = Agent("anthropic:claude-haiku-5-5", deps_type=Deps, instructions=(
    "You are the customer assistant of Ridgeway Cycles. Use retrieve to find information, and answer "
    "only from what it returns. If it does not answer the question, say you don't know. One sentence."))


@agent.tool
async def retrieve(ctx: RunContext[Deps], query: str) -> str:
    """Find the parts of the shop's documents that are most relevant to a search query."""
    hits = [h for h in await search(ctx.deps.db, query, k=ctx.deps.k) if h.score >= ctx.deps.min_score]
    print(f"  retrieve({query!r}) -> {[f'#{h.id} {h.score:.2f}' for h in hits]}")
    return "\n\n".join(h.text for h in hits) or "No relevant documents found."


if __name__ == "__main__":
    db = connect()
    for deps in [Deps(db, k=20), Deps(db, k=3), Deps(db, k=3, min_score=0.6)]:
        print(f"--- k={deps.k}, min_score={deps.min_score}")
        for question in ["How much is an e-bike service?", "What is the capital of Australia?"]:
            result = agent.run_sync(question, deps=deps)
            print(f"  {result.output}  [input tokens: {result.usage.input_tokens}]")
