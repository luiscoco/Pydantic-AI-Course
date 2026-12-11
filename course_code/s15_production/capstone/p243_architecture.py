# Prompt #243 - capstone agent architecture
# Run: the agent skeleton (settings, deps, instructions, output) checked with TestModel, before any tool exists

import sqlite3
from collections.abc import Sequence
from dataclasses import dataclass, field
from datetime import date

from pydantic_ai import Agent, RunContext
from pydantic_ai.toolsets import AbstractToolset
from pydantic_settings import BaseSettings, SettingsConfigDict

from p242_models import ChatReply


class Settings(BaseSettings):  # every setting can be changed with an APP_ environment variable (lecture 116)
    model_config = SettingsConfigDict(env_prefix="APP_", env_file=".env", extra="ignore")
    model: str = "anthropic:claude-haiku-5-5"
    db_path: str = "workshop.db"
    host: str = "127.0.0.1"  # 0.0.0.0 in a container
    port: int = 8000


@dataclass
class Deps:
    db: sqlite3.Connection  # slots, bookings and chat history
    today: date = field(default_factory=date.today)  # injected, so tests and evals can fix the date


def instructions(ctx: RunContext[Deps]) -> str:
    return (
        f"You are the workshop assistant of Ridgeway Cycles, with workshops in Leeds and York. "
        f"Today is {ctx.deps.today:%A %d %B %Y}. You help customers book a workshop service. "
        "Before booking you need the service, the workshop, a free slot, the customer's name and the bike. "
        "Only offer slots that find_slots returns, without their ids. Tell the price and ask for confirmation before you book. "
        "If the customer complains, asks for a refund, or reports an accident or an injury, do not book: "
        "set handoff to true and say that a colleague will contact them today. "
        "Replies have at most three sentences."
    )


def build_agent(model: str, toolsets: Sequence[AbstractToolset[Deps]] = ()) -> Agent[Deps, ChatReply]:
    return Agent(model, name="workshop_agent", deps_type=Deps, output_type=ChatReply,
                 instructions=instructions, toolsets=list(toolsets))


if __name__ == "__main__":
    agent = build_agent("test")  # TestModel: no key, no tools yet; does the design hold together?
    deps = Deps(db=sqlite3.connect(":memory:"), today=date(2026, 12, 11))
    result = agent.run_sync("Can I book a service?", deps=deps)
    print(f"agent:        {agent.name}, deps {Deps.__name__}, output {agent.output_type.__name__}")
    print(f"output:       {result.output!r}")
    print(f"instructions: {result.all_messages()[0].instructions[:160]}...")
    print(f"settings:     {Settings()!r}")
