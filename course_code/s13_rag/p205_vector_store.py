# Prompt #205 - storing vectors in a database
# Needs: Ollama running with nomic-embed-text (Prompt #202)

import sqlite3
from array import array
from pathlib import Path

from p202_create_embeddings import embedder
from p204_chunking import DOCS, chunk_markdown

DB = Path(__file__).with_name("rag.db")


def connect() -> sqlite3.Connection:
    db = sqlite3.connect(DB, check_same_thread=False)  # tools may run in another thread (lecture 52)
    db.execute("""CREATE TABLE IF NOT EXISTS chunks (
        id INTEGER PRIMARY KEY, source TEXT, heading TEXT, text TEXT, embedding BLOB)""")
    return db


def index_docs(db: sqlite3.Connection) -> int:
    chunks = [c for file in sorted(DOCS.glob("*.md")) for c in chunk_markdown(file)]
    vectors = embedder.embed_documents_sync([c.text for c in chunks]).embeddings  # one call for all chunks
    db.execute("DELETE FROM chunks")  # simple: rebuild the whole index
    db.executemany("INSERT INTO chunks (source, heading, text, embedding) VALUES (?, ?, ?, ?)",
                   [(c.source, c.heading, c.text, array("f", v).tobytes())  # 768 floats -> 3072 bytes
                    for c, v in zip(chunks, vectors)])
    db.commit()
    return len(chunks)


if __name__ == "__main__":
    db = connect()
    print("indexed chunks:", index_docs(db))
    for row in db.execute("SELECT id, source, heading, length(text), length(embedding) FROM chunks LIMIT 3"):
        print(" ", row)
    print(f"{DB.name}: {DB.stat().st_size / 1024:.0f} KB")
