from pydantic_ai import (Agent, DeferredToolRequests,
                         DeferredToolResults, ToolDenied)
agent = Agent("anthropic:claude-haiku-5-5",
              instructions="Be brief.",
              output_type=[str, DeferredToolRequests])
@agent.tool_plain(requires_approval=True)
def send_email(to: str, body: str) -> str:
    """Send an email."""
    return f"Email sent to {to}"
r = agent.run_sync("Email bob@acme.com: 'Report is ready.'")
call = r.output.approvals[0]        # paused: nothing sent
print("Approve?", call.tool_name, call.args)
decision = ToolDenied("Manager said no.")   # or True
r = agent.run_sync(message_history=r.all_messages(),
    deferred_tool_results=DeferredToolResults(
        approvals={call.tool_call_id: decision}))
print(r.output)

