# Prompt #89 - a prepare function that hides a tool
# Run prompt: "Refund order A-1042." as a customer, then as a manager

from dotenv import load_dotenv
from pydantic_ai import Agent, RunContext, ToolDefinition

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", deps_type=str, instructions="Answer in one sentence.")


async def managers_only(ctx: RunContext[str], tool_def: ToolDefinition) -> ToolDefinition | None:
    # Called before every request: return the definition to offer the tool, None to hide it
    return tool_def if ctx.deps == "manager" else None


@agent.tool(prepare=managers_only)
def refund(ctx: RunContext[str], order_id: str) -> str:
    """Refund an order in full."""
    print(f"  [tool] refund({order_id!r})")
    return f"Order {order_id} refunded."


for role in ["customer", "manager"]:
    print(f"{role}: {agent.run_sync('Refund order A-1042.', deps=role).output}")
