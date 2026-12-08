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
@agent.tool
def list_notes(ctx: RunContext[Deps]) -> list[str]:
    """List the current user's notes."""
    return ctx.deps.store.get(ctx.deps.user, [])

store = {}
r = agent.run_sync('Save "dentist on Friday". One short sentence.', deps=Deps("ana", store))
print('[ana] save "dentist on Friday" →', r.output)
r = agent.run_sync("Show Ana's notes. One short sentence.", deps=Deps("bo", store))
print("[bo] show Ana's notes →", r.output)
