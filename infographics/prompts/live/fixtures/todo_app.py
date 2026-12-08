"""The to-do agent that page 207's test imports (a small stand-in for the app built in module 5)."""
from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5", instructions="Manage the user's to-do list.")
todos: list[str] = []


@agent.tool_plain
def add_todo(text: str) -> str:
    """Add an item to the to-do list."""
    todos.append(text)
    return f"Added #{len(todos)}: {text}"
