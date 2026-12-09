# Prompt #93 - prefixed and filtered toolsets
# Run prompt: "List the names of all the tools you can call, one per line, nothing else."

from dotenv import load_dotenv
from pydantic_ai import Agent, FunctionToolset

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


def search(query: str) -> str:
    """Search for a query."""
    return "..."


def delete(item_id: str) -> str:
    """Delete an item."""
    return "..."


docs = FunctionToolset([search, delete])
tickets = FunctionToolset([search, delete])  # same tool names: they would clash

# prefixed() renames every tool; filtered() keeps only the tools the function accepts
read_only = lambda ctx, tool_def: not tool_def.name.endswith("delete")
toolsets = [docs.prefixed("docs"), tickets.prefixed("tickets").filtered(read_only)]

agent = Agent("anthropic:claude-haiku-5-5", toolsets=toolsets)
print(agent.run_sync("List the names of all the tools you can call, one per line, nothing else.").output)
