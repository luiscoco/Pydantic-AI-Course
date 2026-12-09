# Prompt #110 - injecting a database connection
# Run prompt: "How much have I spent on orders that have not been delivered yet?"

import sqlite3
from dataclasses import dataclass

from dotenv import load_dotenv
from pydantic_ai import Agent, RunContext

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

# check_same_thread=False: sync tools run in a worker thread, not the thread that opened the db
db = sqlite3.connect(":memory:", check_same_thread=False)
db.row_factory = sqlite3.Row
db.executescript("""
CREATE TABLE orders (id TEXT, customer TEXT, product TEXT, total REAL, status TEXT);
INSERT INTO orders VALUES
  ('A-1001', 'ana', 'Desk lamp',     39.90, 'delivered'),
  ('A-1007', 'ana', 'Office chair', 189.00, 'shipped'),
  ('A-1012', 'ana', 'Monitor arm',   64.50, 'pending'),
  ('B-2003', 'ben', 'Standing desk',420.00, 'pending');
""")


@dataclass
class Deps:
    db: sqlite3.Connection
    customer: str  # set by your login code, never by the model


agent = Agent("anthropic:claude-haiku-5-5", deps_type=Deps, instructions="Be brief.")


@agent.tool
def my_orders(ctx: RunContext[Deps], status: str | None = None) -> list[dict]:
    """The current customer's orders. status filters them: pending, shipped or delivered."""
    sql, params = "SELECT id, product, total, status FROM orders WHERE customer = ?", [ctx.deps.customer]
    if status:
        sql += " AND status = ?"
        params.append(status)
    print(f"  [sql] {sql}  {params}")
    return [dict(row) for row in ctx.deps.db.execute(sql, params)]  # ? placeholders: no SQL injection


result = agent.run_sync("How much have I spent on orders that have not been delivered yet?",
                        deps=Deps(db=db, customer="ana"))
print(result.output)
