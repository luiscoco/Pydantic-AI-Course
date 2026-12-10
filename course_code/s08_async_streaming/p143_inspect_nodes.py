# Prompt #143 - inspecting each node of a run
# Run prompt: "What is 17 times 23, plus 100? Use the tools."

import asyncio

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one sentence.")


@agent.tool_plain
def multiply(a: int, b: int) -> int:
    """Multiply two integers."""
    return a * b


@agent.tool_plain
def add(a: int, b: int) -> int:
    """Add two integers."""
    return a + b


async def main() -> None:
    async with agent.iter("What is 17 times 23, plus 100? Use the tools.") as run:
        async for node in run:
            if Agent.is_user_prompt_node(node):
                print(f"UserPromptNode    prompt: {node.user_prompt!r}")
            elif Agent.is_model_request_node(node):
                kinds = [p.part_kind for p in node.request.parts]
                print(f"ModelRequestNode  sending: {kinds}")
            elif Agent.is_call_tools_node(node):
                calls = [f"{p.tool_name}{p.args_as_dict()}" for p in node.model_response.tool_calls]
                print(f"CallToolsNode     model asked for: {calls or 'no tools (final answer)'}")
            elif Agent.is_end_node(node):
                print(f"End               output: {node.data.output!r}")
            print(f"                  requests so far: {run.usage.requests}")


asyncio.run(main())
