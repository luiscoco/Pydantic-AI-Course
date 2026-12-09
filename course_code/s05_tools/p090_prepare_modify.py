# Prompt #90 - a prepare function that changes a tool definition
# Run prompt: "Send 500 EUR to Ana." for a user with a 200 EUR limit and one with 1000 EUR

from dataclasses import replace

from dotenv import load_dotenv
from pydantic_ai import Agent, RunContext, ToolDefinition

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

# deps is the user's limit per transfer, in euros
agent = Agent("anthropic:claude-haiku-5-5", deps_type=int, instructions="Answer in one sentence.")


async def add_limit(ctx: RunContext[int], tool_def: ToolDefinition) -> ToolDefinition:
    # Same tool for everyone, but each user sees their own limit in the description
    return replace(tool_def, description=f"{tool_def.description} "
                                         f"This user may send at most {ctx.deps} EUR per transfer.")


@agent.tool(prepare=add_limit)
def transfer(ctx: RunContext[int], to: str, amount_eur: float) -> str:
    """Send money to a contact."""
    print(f"  [tool] transfer({to!r}, {amount_eur})")
    if amount_eur > ctx.deps:  # the description guides; the code still enforces
        return "Refused: over the limit."
    return f"Sent {amount_eur:.2f} EUR to {to}."


for limit in [200, 1000]:
    print(f"limit {limit}: {agent.run_sync('Send 500 EUR to Ana.', deps=limit).output}")
