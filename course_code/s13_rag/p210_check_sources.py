# Prompt #210 - checking that the sources exist
# Run prompt: "My e-bike battery is 18 months old and only holds half its charge. Is that covered, and how do I claim?"

import re
import sqlite3
from dataclasses import dataclass, field

from dotenv import load_dotenv
from pydantic import BaseModel, Field
from pydantic_ai import Agent, ModelRetry, RunContext

from p205_vector_store import connect
from p206_nearest_chunks import search

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class Citation(BaseModel):
    chunk_id: int
    quote: str = Field(description="One sentence copied word for word from that chunk")


class Answer(BaseModel):
    answer: str
    citations: list[Citation]


@dataclass
class Deps:
    db: sqlite3.Connection
    retrieved: dict[int, str] = field(default_factory=dict)  # every chunk this run has seen, by id


agent = Agent("anthropic:claude-haiku-5-5", deps_type=Deps, output_type=Answer, instructions=(
    "You are the customer assistant of Ridgeway Cycles. Use retrieve, answer only from what it returns, "
    "in at most three sentences, and support the answer with citations."))


@agent.tool
async def retrieve(ctx: RunContext[Deps], query: str) -> str:
    """Find the parts of the shop's documents that are most relevant to a search query."""
    hits = await search(ctx.deps.db, query, k=3)
    ctx.deps.retrieved.update({h.id: h.text for h in hits})
    return "\n\n".join(f"[chunk #{h.id}] {h.text}" for h in hits)


def normalize(text: str) -> str:
    return re.sub(r"\s+", " ", text).strip().lower()


def find_problem(answer: Answer, retrieved: dict[int, str]) -> str | None:
    """Return what is wrong with the citations, or None if every citation is real."""
    for c in answer.citations:
        if c.chunk_id not in retrieved:  # an id the model never received: invented
            return f"Chunk #{c.chunk_id} was never retrieved. Cite only chunks returned by retrieve."
        if normalize(c.quote) not in normalize(retrieved[c.chunk_id]):  # not really in the chunk
            return f"The quote {c.quote!r} is not in chunk #{c.chunk_id}. Copy the sentence exactly."
    return None


@agent.output_validator
def check_citations(ctx: RunContext[Deps], output: Answer) -> Answer:
    if problem := find_problem(output, ctx.deps.retrieved):
        print("  rejected:", problem)
        raise ModelRetry(problem)  # the model gets the problem and tries again (lecture 32)
    return output


if __name__ == "__main__":
    question = ("My e-bike battery is 18 months old and only holds half its charge. "
                "Is that covered, and how do I claim?")
    deps = Deps(connect())
    result = agent.run_sync(question, deps=deps)
    print(result.output.answer)
    for c in result.output.citations:
        print(f"  #{c.chunk_id}: \"{c.quote}\"")

    # The check, tested on two bad answers (no model needed)
    for bad in [Citation(chunk_id=3, quote="Batteries have a 5-year warranty."),
                Citation(chunk_id=20, quote="Batteries under 60% capacity are replaced.")]:
        print("check:", find_problem(Answer(answer="...", citations=[bad]), deps.retrieved))
