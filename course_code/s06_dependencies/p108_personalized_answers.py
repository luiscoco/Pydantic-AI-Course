# Prompt #108 - personalized answers with user data
# Run prompt: "Can I export my workouts to Excel, and how many can I still log this month?"

from dataclasses import dataclass
from typing import Literal

from dotenv import load_dotenv
from pydantic_ai import Agent, RunContext

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

PLANS = {
    "free": {"workouts_per_month": 20, "export": False},
    "pro": {"workouts_per_month": None, "export": True},  # None = unlimited
}


@dataclass
class Member:
    name: str
    plan: Literal["free", "pro"]
    workouts_this_month: int


agent = Agent("anthropic:claude-haiku-5-5", deps_type=Member,
              instructions="You are the support bot of a fitness app. Answer in at most 2 sentences.")


@agent.instructions
def member_facts(ctx: RunContext[Member]) -> str:
    m = ctx.deps
    return (f"Member: {m.name}, plan {m.plan!r} with features {PLANS[m.plan]} "
            f"(None means unlimited). Workouts logged this month: {m.workouts_this_month}.")


question = "Can I export my workouts to Excel, and how many can I still log this month?"
for member in [Member("Ana", "free", 17), Member("Ben", "pro", 42)]:
    print(f"{member.name} ({member.plan}): {agent.run_sync(question, deps=member).output}")
