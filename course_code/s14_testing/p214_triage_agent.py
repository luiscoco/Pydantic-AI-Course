# Prompt #214 - non-deterministic output: what to test
# Run prompt: "My order RC-1002 still hasn't arrived and I need the bike for a race on Saturday!" three times

from dataclasses import dataclass
from typing import Literal

from dotenv import load_dotenv
from pydantic import BaseModel, Field
from pydantic_ai import Agent, RunContext

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

ORDERS = {"RC-1001": "delivered on 2 December", "RC-1002": "delayed at the warehouse, new delivery date 18 December"}
POLICIES = {
    "returns": "Returns are accepted within 30 days of delivery, with fewer than 50 km on the bike.",
    "repairs": "The workshop repairs any brand of bike; a standard service costs 65 GBP.",
    "delivery": "Bikes arrive in 3 to 5 working days; delayed orders can be cancelled for a full refund.",
}


@dataclass
class Deps:
    orders: dict[str, str]  # the order database, injected so that tests can use their own


class Triage(BaseModel):
    category: Literal["refund", "delivery", "repair", "other"]
    urgent: bool = Field(description="True if the customer is angry or needs the bike within a few days")
    reply: str = Field(description="A short, polite reply to the customer")


triage_agent = Agent("anthropic:claude-haiku-5-5", deps_type=Deps, output_type=Triage, instructions=(
    "You triage customer emails for Ridgeway Cycles, a bike shop. If the email mentions an order number, "
    "look it up with order_status before you reply. Use shop_policy when a rule of the shop applies. "
    "The reply has at most two sentences."))


@triage_agent.tool
def order_status(ctx: RunContext[Deps], order_id: str) -> str:
    """Get the status of an order, such as RC-1001."""
    return ctx.deps.orders.get(order_id.upper(), f"There is no order {order_id}.")


@triage_agent.tool_plain
def shop_policy(topic: Literal["returns", "repairs", "delivery"]) -> str:
    """Get the shop's rules about returns, repairs or delivery."""
    return POLICIES[topic]


def tool_calls(messages) -> list[str]:
    """The tool calls in a run, as text such as order_status(order_id='RC-1002')."""
    return [f"{p.tool_name}({', '.join(f'{k}={v!r}' for k, v in p.args_as_dict().items())})"
            for m in messages for p in m.parts if p.part_kind == "tool-call" and p.tool_name != "final_result"]


if __name__ == "__main__":
    email = "My order RC-1002 still hasn't arrived and I need the bike for a race on Saturday!"
    for i in range(3):  # the same email, three runs
        result = triage_agent.run_sync(email, deps=Deps(ORDERS))
        t = result.output
        print(f"Run {i + 1}: category={t.category} urgent={t.urgent} tools={tool_calls(result.all_messages())}")
        print(f"  {t.reply}")
