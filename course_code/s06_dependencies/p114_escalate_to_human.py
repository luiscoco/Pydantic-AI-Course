# Prompt #114 - escalating to a human
# Run prompt: two customer messages; only one needs a person

import sqlite3
from dataclasses import dataclass
from typing import Literal

from dotenv import load_dotenv
from pydantic import BaseModel
from pydantic_ai import Agent, ModelRetry, RunContext

from support_db import create_db

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


@dataclass
class SupportDeps:
    db: sqlite3.Connection
    customer_id: int | None = None  # filled in by find_customer during the run


class SupportReply(BaseModel):
    reply: str
    escalated: bool


agent = Agent(
    "anthropic:claude-haiku-5-5", deps_type=SupportDeps, output_type=SupportReply,
    instructions="You are the support agent of an office furniture shop. Look the customer up "
                 "first. Escalate to a human for refunds over 100 EUR, legal threats, or when "
                 "you cannot solve the problem. Otherwise answer yourself. At most 2 sentences.",
)


@agent.tool
def find_customer(ctx: RunContext[SupportDeps], email: str) -> dict:
    """Find a customer by email, with all their orders."""
    db = ctx.deps.db
    customer = db.execute("SELECT * FROM customers WHERE email = ?", [email]).fetchone()
    if customer is None:
        raise ModelRetry(f"No customer with email {email!r}. Ask the user to check it.")
    ctx.deps.customer_id = customer["id"]  # remember who we are talking to
    orders = db.execute("SELECT id, product, total, status, eta FROM orders WHERE customer_id = ?",
                        [customer["id"]]).fetchall()
    return {**dict(customer), "orders": [dict(o) for o in orders]}


@agent.tool
def escalate(ctx: RunContext[SupportDeps], priority: Literal["normal", "urgent"], reason: str) -> str:
    """Open a ticket so a human agent takes over this conversation."""
    if ctx.deps.customer_id is None:
        raise ModelRetry("Look the customer up with find_customer before escalating.")
    cur = ctx.deps.db.execute("INSERT INTO tickets (customer_id, priority, reason) VALUES (?, ?, ?)",
                              [ctx.deps.customer_id, priority, reason])
    return f"Ticket #{cur.lastrowid} opened; a human will reply within 4 hours."


db = create_db()
messages = [
    "tom@example.com: when will my office chair arrive?",
    "tom@example.com: the chair is late again. I want my 189 EUR back or I call my lawyer.",
]
for msg in messages:
    out = agent.run_sync(msg, deps=SupportDeps(db=db)).output
    print(f"{'ESCALATED' if out.escalated else 'answered '} | {out.reply}")

print("tickets:", [dict(t) for t in db.execute("SELECT * FROM tickets")])
