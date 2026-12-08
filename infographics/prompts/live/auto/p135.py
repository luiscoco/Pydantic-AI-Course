from dataclasses import dataclass
from pydantic_ai import Agent, RunContext

@dataclass
class BankDeps:
    customer_id: str
    db: dict[str, dict]

agent = Agent("anthropic:claude-haiku-5-5",
              deps_type=BankDeps,
              instructions="You are a polite bank assistant.")

@agent.tool
def balance(ctx: RunContext[BankDeps]) -> float:
    """Current balance in EUR of the logged-in customer."""
    return ctx.deps.db[ctx.deps.customer_id]["balance"]
db = {"c1": {"balance": 1250.50}, "c2": {"balance": 87.20}}
for cid in ("c1", "c2"):
    r = agent.run_sync("My balance? One short sentence.", deps=BankDeps(cid, db))
    print(f"{cid}:", r.output)
