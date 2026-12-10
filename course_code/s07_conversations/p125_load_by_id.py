# Prompt #125 - loading a conversation by ID
# Run: python p125_load_by_id.py [conversation_id]   (run p124 first)
# Run prompt: "Remind me what we talked about, in one sentence."

import sqlite3
import sys
from pathlib import Path

from dotenv import load_dotenv
from pydantic_ai import Agent, ModelMessagesTypeAdapter

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

db = sqlite3.connect(Path(__file__).with_name("chats.db"))
ids = [row[0] for row in db.execute("SELECT DISTINCT conversation_id FROM messages")]
print("stored conversations:", [i[-8:] for i in ids])

conversation_id = sys.argv[1] if len(sys.argv) > 1 else ids[0]  # the id from the command line
rows = db.execute("SELECT message_json FROM messages WHERE conversation_id = ? ORDER BY position",
                  [conversation_id]).fetchall()
if not rows:
    sys.exit(f"No conversation with id {conversation_id!r}")
history = ModelMessagesTypeAdapter.validate_json("[" + ",".join(r[0] for r in rows) + "]")

agent = Agent("anthropic:claude-haiku-5-5")
result = agent.run_sync("Remind me what we talked about, in one sentence.", message_history=history)
print(f"[{conversation_id[-8:]}] loaded {len(history)} messages")
print("bot:", result.output)
print("same conversation id:", result.conversation_id == conversation_id)
