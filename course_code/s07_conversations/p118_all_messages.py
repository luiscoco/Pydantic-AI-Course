# Prompt #118 - all_messages()
# Run prompt: three short turns, counting the messages after each one

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", instructions="Reply with one word.")

history = []
for question in ["Capital of France?", "And of Italy?", "And of Spain?"]:
    result = agent.run_sync(question, message_history=history)
    history = result.all_messages()  # every message so far: earlier turns + this one
    kinds = " ".join(m.kind[:3] for m in history)
    print(f"{question:<20} -> {result.output:<8} all_messages: {len(history)}  [{kinds}]")
