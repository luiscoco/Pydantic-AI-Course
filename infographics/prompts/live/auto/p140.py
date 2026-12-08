from dataclasses import dataclass
from pydantic_ai import Agent, RunContext

@dataclass
class Deps:
    user: str
    store: dict[str, list[str]]

agent = Agent("anthropic:claude-haiku-5-5", deps_type=Deps)

@agent.tool
def add_note(ctx: RunContext[Deps], text: str) -> str:
    """Save a note for the current user."""
    ctx.deps.store.setdefault(ctx.deps.user, []).append(text)
    return "saved"
# list_notes(): return this user's notes only
