from dataclasses import dataclass
from pydantic_ai import Agent, RunContext

@dataclass
class Deps:
    db: dict[str, int]

agent = Agent("anthropic:claude-haiku-5-5", deps_type=Deps)

@agent.tool
def balance(ctx: RunContext[Deps], user: str) -> int:
    return ctx.deps.db.get(user, 0)

with agent.override(deps=Deps({"ana": 250})):
    r = agent.run_sync("Balance of user 'ana'? Number only.",
                       deps=Deps({}))
    print(r.output)

