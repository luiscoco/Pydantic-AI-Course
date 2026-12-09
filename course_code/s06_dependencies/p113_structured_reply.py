# Prompt #113 - a support answer as structured output
# Run prompt: two customer messages, answered as SupportReply objects

import sqlite3
from dataclasses import dataclass
from typing import Literal

from dotenv import load_dotenv
from pydantic import BaseModel, Field
from pydantic_ai import Agent, ModelRetry, RunContext

from support_db import create_db

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


@dataclass
class SupportDeps:
    db: sqlite3.Connection


class SupportReply(BaseModel):
    reply: str = Field(description="The message to send to the customer, at most 2 sentences")
    category: Literal["delivery", "billing", "product", "other"]
    order_id: str | None = Field(description="The order the message is about, if any")
    sentiment: Literal["happy", "neutral", "upset"]


agent = Agent("anthropic:claude-haiku-5-5", deps_type=SupportDeps, output_type=SupportReply,
              instructions="You are the support agent of an office furniture shop. "
                           "Look the customer up before answering.")


@agent.tool
def find_customer(ctx: RunContext[SupportDeps], email: str) -> dict:
    """Find a customer by email, with all their orders."""
    db = ctx.deps.db
    customer = db.execute("SELECT * FROM customers WHERE email = ?", [email]).fetchone()
    if customer is None:
        raise ModelRetry(f"No customer with email {email!r}. Ask the user to check it.")
    orders = db.execute("SELECT id, product, total, status, eta FROM orders WHERE customer_id = ?",
                        [customer["id"]]).fetchall()
    return {**dict(customer), "orders": [dict(o) for o in orders]}


deps = SupportDeps(db=create_db())
messages = [
    "maria@example.com here. Thanks, the desk lamp is lovely! Could I get an invoice for it?",
    "This is tom@example.com. My chair is STILL not here. This is ridiculous.",
]
for msg in messages:
    out = agent.run_sync(msg, deps=deps).output
    print(f"[{out.category} | {out.sentiment} | {out.order_id}] {out.reply}")
