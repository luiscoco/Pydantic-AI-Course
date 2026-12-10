# Prompt #168 - DeferredToolRequests output (approval only above a limit)
# Run prompt: "Refund 25 EUR for order A-17 and 480 EUR for order B-90."

from dotenv import load_dotenv
from pydantic_ai import Agent, ApprovalRequired, DeferredToolRequests, RunContext

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", output_type=[str, DeferredToolRequests])


@agent.tool
def refund(ctx: RunContext, order_id: str, amount_eur: float) -> str:
    """Refund an amount to the customer of an order."""
    if amount_eur > 100 and not ctx.tool_call_approved:  # big refunds need a manager
        raise ApprovalRequired(metadata={"reason": f"{amount_eur:.0f} EUR is over the 100 EUR limit"})
    print(f"  refunded {amount_eur:.2f} EUR for {order_id}")
    return f"Refunded {amount_eur:.2f} EUR for {order_id}"


result = agent.run_sync("Refund 25 EUR for order A-17 and 480 EUR for order B-90.")

requests = result.output
assert isinstance(requests, DeferredToolRequests)
for call in requests.approvals:
    args = requests.validated_args[call.tool_call_id]  # the arguments the tool will receive
    print(f"needs approval: refund({args})  because {requests.metadata[call.tool_call_id]['reason']}")
