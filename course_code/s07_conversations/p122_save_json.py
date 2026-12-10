# Prompt #122 - saving messages as JSON
# Run prompt: two turns about a trip, then the conversation is saved to chat.json

from pathlib import Path

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one short sentence.")

first = agent.run_sync("I'm planning 10 days in Japan in April, with a budget of 3000 euros.")
second = agent.run_sync("I'm vegetarian, keep that in mind.", message_history=first.all_messages())
print("bot:", second.output)

path = Path(__file__).with_name("chat.json")
path.write_bytes(second.all_messages_json())  # bytes of JSON: every message, every part
print(f"saved {len(second.all_messages())} messages to {path.name} ({path.stat().st_size} bytes)")
print(path.read_text(encoding="utf-8")[:150], "...")
