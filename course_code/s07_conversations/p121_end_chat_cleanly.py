# Prompt #121 - ending the chat cleanly
# Run it and type your messages; type "quit" (or press Ctrl+C) to stop

from dotenv import load_dotenv
from pydantic_ai import Agent
from pydantic_ai.usage import RunUsage

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5",
              instructions="You are a friendly cooking assistant. Answer in at most 2 sentences.")

history = []
total = RunUsage()
try:
    while True:
        question = input("you> ").strip()
        if not question:  # empty line: ask again, don't pay for a request
            continue
        if question.lower() in {"quit", "exit", "bye"}:
            break
        result = agent.run_sync(question, message_history=history)
        history = result.all_messages()
        total = total + result.usage  # add up the whole chat
        print("bot>", result.output)
except (KeyboardInterrupt, EOFError):  # Ctrl+C, or the input ran out
    print()

print(f"Chat ended: {total.requests} requests, {total.total_tokens} tokens, ${total.cost:.5f}")
