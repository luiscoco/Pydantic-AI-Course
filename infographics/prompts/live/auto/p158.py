from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5")
histories: dict[str, list] = {}     # session_id -> messages

def chat(session_id: str, text: str) -> str:
    history = histories.get(session_id, [])
    result = agent.run_sync(text, message_history=history)
    histories[session_id] = result.all_messages()
    return result.output

chat("ana", "My name is Ana.")
chat("bob", "My name is Bob.")
print(chat("ana", "What is my name?"))

