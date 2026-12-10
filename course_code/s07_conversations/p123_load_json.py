# Prompt #123 - loading messages with ModelMessagesTypeAdapter
# Run prompt: "What's my budget, and is there anything I don't eat?" (run p122 first)

from pathlib import Path

from dotenv import load_dotenv
from pydantic_ai import Agent, ModelMessagesTypeAdapter

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one short sentence.")

# JSON -> a list of real message objects (ModelRequest, ModelResponse), validated by Pydantic
history = ModelMessagesTypeAdapter.validate_json(Path(__file__).with_name("chat.json").read_bytes())
print("loaded:", [type(m).__name__ for m in history])

result = agent.run_sync("What's my budget, and is there anything I don't eat?", message_history=history)
print("bot:", result.output)
