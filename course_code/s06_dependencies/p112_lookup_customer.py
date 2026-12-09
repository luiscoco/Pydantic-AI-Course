# Prompt #112 - looking up a customer
# Run prompt: "Hi, this is maria@example.com. Where is my standing desk?"

import sqlite3
from dataclasses import dataclass

from dotenv import load_dotenv
from pydantic_ai import Agent, ModelRetry, RunContext

from support_db import create_db

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


@dataclass
class SupportDeps:
    db: sqlite3.Connection


agent = Agent("anthropic:claude-haiku-5-5", deps_type=SupportDeps,
              instructions="You are the support agent of an office furniture shop. "
                           "Look the customer up before answering. Be brief and friendly.")


@agent.tool
def find_customer(ctx: RunContext[SupportDeps], email: str) -> dict:
    """Find a customer by email, with all their orders."""
    print(f"  [db] find_customer({email!r})")
    db = ctx.deps.db
    customer = db.execute("SELECT * FROM customers WHERE email = ?", [email]).fetchone()
    if customer is None:
        raise ModelRetry(f"No customer with email {email!r}. Ask the user to check it.")
    orders = db.execute("SELECT id, product, total, status, eta FROM orders WHERE customer_id = ?",
                        [customer["id"]]).fetchall()
    return {**dict(customer), "orders": [dict(o) for o in orders]}


deps = SupportDeps(db=create_db())
print(agent.run_sync("Hi, this is maria@example.com. Where is my standing desk?", deps=deps).output)
