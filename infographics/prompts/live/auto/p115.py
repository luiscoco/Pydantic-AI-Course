from pydantic_ai import Agent, ModelRetry

todos: list[dict] = []
agent = Agent("anthropic:claude-haiku-5-5")

@agent.tool_plain
def add_todo(text: str) -> str:
    """Add a to-do item."""
    todos.append({"text": text, "done": False})
    return f"Added #{len(todos)}"

@agent.tool_plain
def complete_todo(n: int) -> str:
    """Mark to-do number n (1-based) as done."""
    if not 1 <= n <= len(todos):
        raise ModelRetry(f"No #{n}; only {len(todos)} items.")
    todos[n - 1]["done"] = True
    return f"Done #{n}"

history = []
while (q := input("you> ")) != "quit":
    r = agent.run_sync(q, message_history=history)
    history = r.all_messages()
    print(r.output)
