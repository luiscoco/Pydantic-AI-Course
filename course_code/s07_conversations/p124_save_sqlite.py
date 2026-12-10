# Prompt #124 - saving a conversation in SQLite
# Run prompt: two conversations of two turns each, stored in chats.db

import sqlite3
from pathlib import Path

from dotenv import load_dotenv
from pydantic_ai import Agent, ModelMessagesTypeAdapter

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

db = sqlite3.connect(Path(__file__).with_name("chats.db"))
db.execute("""CREATE TABLE IF NOT EXISTS messages (
    conversation_id TEXT, position INTEGER, message_json TEXT)""")

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one short sentence.")


def load(conversation_id: str) -> list:
    rows = db.execute("SELECT message_json FROM messages WHERE conversation_id = ? ORDER BY position",
                      [conversation_id]).fetchall()
    return ModelMessagesTypeAdapter.validate_json("[" + ",".join(r[0] for r in rows) + "]")


def chat(question: str, conversation_id: str | None = None) -> str:
    history = load(conversation_id) if conversation_id else []
    result = agent.run_sync(question, message_history=history)
    start = len(history)
    for i, msg in enumerate(result.new_messages()):  # store only what this run added
        json_text = ModelMessagesTypeAdapter.dump_json([msg]).decode()[1:-1]  # one message, no [ ]
        db.execute("INSERT INTO messages VALUES (?, ?, ?)", [result.conversation_id, start + i, json_text])
    db.commit()
    print(f"[{result.conversation_id[-8:]}] {question} -> {result.output}")
    return result.conversation_id  # every run reports the id of its conversation (a UUIDv7: it starts with a timestamp)


a = chat("My dog is called Rufus.")
b = chat("I'm learning to play the cello.")
chat("What's my dog's name?", a)
chat("Which instrument am I learning?", b)

for cid, n in db.execute("SELECT conversation_id, COUNT(*) FROM messages GROUP BY conversation_id"):
    print(f"conversation {cid[-8:]}: {n} messages")
