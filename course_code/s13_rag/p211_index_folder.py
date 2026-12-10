# Prompt #211 - indexing a folder of documents
# Needs: pip install pypdf, and Ollama running with nomic-embed-text (Prompt #202)

import asyncio
import hashlib
import sqlite3
from array import array
from dataclasses import dataclass
from pathlib import Path

from pypdf import PdfReader

from p202_create_embeddings import embedder
from p203_cosine_similarity import cosine
from p204_chunking import DOCS, chunk_markdown

LIBRARY = Path(__file__).with_name("library.db")


def connect() -> sqlite3.Connection:
    db = sqlite3.connect(LIBRARY, check_same_thread=False)
    db.executescript("""
        CREATE TABLE IF NOT EXISTS files (name TEXT PRIMARY KEY, sha256 TEXT);
        CREATE TABLE IF NOT EXISTS chunks (id INTEGER PRIMARY KEY, source TEXT, page INTEGER,
                                           heading TEXT, text TEXT, embedding BLOB);""")
    return db


def read_chunks(path: Path) -> list[tuple[int | None, str, str]]:
    """(page, heading, text) for each chunk. PDFs: one chunk per page, so every chunk knows its page."""
    if path.suffix == ".md":
        return [(None, c.heading, c.text) for c in chunk_markdown(path)]
    chunks = []
    for number, page in enumerate(PdfReader(path).pages, start=1):
        text = page.extract_text().strip()
        chunks.append((number, text.splitlines()[0], f"{path.name}, page {number}\n{text}"))
    return chunks


async def index_folder(db: sqlite3.Connection, folder: Path = DOCS) -> None:
    for path in sorted(p for p in folder.iterdir() if p.suffix in (".md", ".pdf")):
        sha = hashlib.sha256(path.read_bytes()).hexdigest()
        if db.execute("SELECT 1 FROM files WHERE name = ? AND sha256 = ?", (path.name, sha)).fetchone():
            print(f"  {path.name:<16} unchanged, skipped")  # no need to pay for embeddings again
            continue
        chunks = read_chunks(path)
        vectors = (await embedder.embed_documents([text for _, _, text in chunks])).embeddings
        db.execute("DELETE FROM chunks WHERE source = ?", (path.name,))  # replace the old version
        db.executemany("INSERT INTO chunks (source, page, heading, text, embedding) VALUES (?, ?, ?, ?, ?)",
                       [(path.name, page, heading, text, array("f", v).tobytes())
                        for (page, heading, text), v in zip(chunks, vectors)])
        db.execute("INSERT OR REPLACE INTO files VALUES (?, ?)", (path.name, sha))
        db.commit()
        print(f"  {path.name:<16} {len(chunks)} chunks indexed")


@dataclass
class Hit:
    id: int
    source: str
    page: int | None
    text: str
    score: float


async def search(db: sqlite3.Connection, query: str, k: int = 3) -> list[Hit]:
    q = (await embedder.embed_query(query)).embeddings[0]
    hits = [Hit(id, source, page, text, cosine(q, array("f", blob)))
            for id, source, page, text, blob in db.execute("SELECT id, source, page, text, embedding FROM chunks")]
    return sorted(hits, key=lambda h: h.score, reverse=True)[:k]


if __name__ == "__main__":
    db = connect()
    asyncio.run(index_folder(db))
    files, chunks = db.execute("SELECT (SELECT count(*) FROM files), (SELECT count(*) FROM chunks)").fetchone()
    print(f"library: {files} files, {chunks} chunks")
