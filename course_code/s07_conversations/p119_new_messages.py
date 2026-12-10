# Prompt #119 - new_messages()
# Run prompt: the same three turns, keeping only each run's new messages

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", instructions="Reply with one word.")

saved = []  # imagine this is a database table: we only ever append
for question in ["Capital of France?", "And of Italy?", "And of Spain?"]:
    result = agent.run_sync(question, message_history=saved)
    new = result.new_messages()  # only what THIS run added: the question and the answer
    saved.extend(new)
    print(f"{question:<20} -> {result.output:<8} new: {len(new)}  all: {len(result.all_messages())}  saved: {len(saved)}")

print(result.new_messages_json()[:120], "...")  # the same, ready to store as JSON
