# Prompt #167 - tools that require approval
# Run prompt: "Clean up: delete the files old_report.pdf and notes.txt."

from dotenv import load_dotenv
from pydantic_ai import Agent, DeferredToolRequests

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

# DeferredToolRequests in the output type: the run may end with "waiting for approval"
agent = Agent("anthropic:claude-haiku-5-5", output_type=[str, DeferredToolRequests])


@agent.tool_plain(requires_approval=True)  # never runs without a yes from a human
def delete_file(path: str) -> str:
    """Delete a file."""
    print(f"  !!! deleting {path}")
    return f"{path} deleted"


result = agent.run_sync("Clean up: delete the files old_report.pdf and notes.txt.")

print("output type:", type(result.output).__name__)
if isinstance(result.output, DeferredToolRequests):
    for call in result.output.approvals:  # the calls the model wants to make, not yet run
        print(f"  waiting for approval: {call.tool_name}({call.args_as_dict()})  id={call.tool_call_id[:12]}")
