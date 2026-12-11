# Prompt #247 - capstone memory
# Run: python p247_memory.py, send a message, restart the server, and continue the same conversation

import sqlite3

import uvicorn
from pydantic_ai import ModelMessage, ModelMessagesTypeAdapter

from p243_architecture import Settings
from p244_tools import create_db
from p246_api import create_app


class SQLiteStore:
    """Chat history per session in the same SQLite database: it survives restarts (lecture 60)."""

    def __init__(self, db: sqlite3.Connection) -> None:
        self.db = db
        db.execute("CREATE TABLE IF NOT EXISTS chats (session_id TEXT PRIMARY KEY, messages TEXT)")

    def load(self, session_id: str) -> list[ModelMessage]:
        row = self.db.execute("SELECT messages FROM chats WHERE session_id = ?", (session_id,)).fetchone()
        return ModelMessagesTypeAdapter.validate_json(row[0]) if row else []

    def save(self, session_id: str, messages: list[ModelMessage]) -> None:
        self.db.execute("INSERT OR REPLACE INTO chats VALUES (?, ?)",
                        (session_id, ModelMessagesTypeAdapter.dump_json(messages).decode()))
        self.db.commit()


if __name__ == "__main__":
    settings = Settings()
    db = create_db(settings.db_path)
    app = create_app(settings, db, SQLiteStore(db))  # the same app, another store
    uvicorn.run(app, host=settings.host, port=settings.port)
