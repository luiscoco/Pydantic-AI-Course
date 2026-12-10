# Prompt #206 - finding the nearest chunks
# Run prompts: "How do I get my money back?" / "Who can fix my old bike from another brand?"

import asyncio
import sqlite3
from array import array
from dataclasses import dataclass

from p202_create_embeddings import embedder
from p203_cosine_similarity import cosine
from p205_vector_store import connect


@dataclass
class Hit:
    id: int
    source: str
    heading: str
    text: str
    score: float


async def search(db: sqlite3.Connection, query: str, k: int = 3) -> list[Hit]:
    """Embed the query, compare it with every stored chunk, return the k most similar."""
    q = (await embedder.embed_query(query)).embeddings[0]  # async: agents call it from inside their run
    hits = [Hit(id, source, heading, text, cosine(q, array("f", blob)))
            for id, source, heading, text, blob in db.execute("SELECT id, source, heading, text, embedding FROM chunks")]
    return sorted(hits, key=lambda h: h.score, reverse=True)[:k]


async def main():
    db = connect()  # the index built by Prompt #205
    for question in ["How do I get my money back?", "Who can fix my old bike from another brand?"]:
        print(question)
        for hit in await search(db, question):
            print(f"  {hit.score:.3f}  #{hit.id:<3} {hit.source} > {hit.heading}")


if __name__ == "__main__":
    asyncio.run(main())  # one event loop for all searches
