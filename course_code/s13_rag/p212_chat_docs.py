# Prompt #212 - chatting with your documents
# Run prompts: four chat turns about charging an e-bike; the follow-ups only make sense with the history

import sqlite3
from dataclasses import dataclass

from dotenv import load_dotenv
from pydantic_ai import Agent, RunContext

from p211_index_folder import connect, search

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


@dataclass
class Deps:
    db: sqlite3.Connection


agent = Agent("anthropic:claude-haiku-5-5", deps_type=Deps, instructions=(
    "You are the assistant of Ridgeway Cycles. For every question, call retrieve with a complete search query "
    "(not 'and that?'), and answer only from what it returns. If it does not say, answer that you don't know. "
    "Two sentences at most."))


@agent.tool
async def retrieve(ctx: RunContext[Deps], query: str) -> str:
    """Search the shop's documents and the e-bike manual."""
    hits = await search(ctx.deps.db, query, k=3)
    print(f"  retrieve({query!r}) -> {[h.source + (f' p.{h.page}' if h.page else '') for h in hits]}")
    return "\n\n".join(h.text for h in hits)


if __name__ == "__main__":
    deps = Deps(connect())  # the library built by Prompt #211
    history = []
    for question in ["How long does it take to charge the Volt 500?",
                     "And if I only charge it to 80 percent?",
                     "Can I do that in my garage in winter?",
                     "Thanks! Is your York shop open on Sundays?"]:
        print(f"> {question}")
        result = agent.run_sync(question, deps=deps, message_history=history)
        history = result.all_messages()
        print(f"  {result.output}\n")
