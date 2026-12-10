# Prompt #169 - resuming a run after approval
# Run prompt: the refunds of Prompt #168; a manager answers y/n in the terminal, then the run resumes

from dotenv import load_dotenv
from pydantic_ai import (Agent, ApprovalRequired, DeferredToolRequests, DeferredToolResults, RunContext,
                         ToolDenied)

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", output_type=[str, DeferredToolRequests],
              instructions="Report what was refunded and what was not, in one sentence.")


@agent.tool
def refund(ctx: RunContext, order_id: str, amount_eur: float) -> str:
    """Refund an amount to the customer of an order."""
    if amount_eur > 100 and not ctx.tool_call_approved:
        raise ApprovalRequired()
    print(f"  refunded {amount_eur:.2f} EUR for {order_id}")
    return f"Refunded {amount_eur:.2f} EUR for {order_id}"


result = agent.run_sync("Refund 25 EUR for order A-17, 480 EUR for B-90 and 150 EUR for C-31.")

while isinstance(result.output, DeferredToolRequests):  # the run paused: ask a human
    decisions = DeferredToolResults()
    for call in result.output.approvals:
        args = result.output.validated_args[call.tool_call_id]
        answer = input(f"Approve refund of {args['amount_eur']:.0f} EUR for {args['order_id']}? [y/n] ")
        decisions.approvals[call.tool_call_id] = (
            True if answer.strip().lower() == "y" else ToolDenied("The manager rejected this refund."))
    # Resume: the same history plus the decisions. No new prompt
    result = agent.run_sync(message_history=result.all_messages(), deferred_tool_results=decisions)

print("final answer:", result.output)
