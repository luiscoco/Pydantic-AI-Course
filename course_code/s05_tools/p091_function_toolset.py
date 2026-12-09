# Prompt #91 - FunctionToolset
# Run prompt: "What is (17 + 25) * 3?"

from dotenv import load_dotenv
from pydantic_ai import Agent, FunctionToolset

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

# A toolset groups related tools so several agents can share them
math_tools = FunctionToolset()


@math_tools.tool_plain
def add(a: float, b: float) -> float:
    """Add two numbers."""
    print(f"  [tool] add({a}, {b})")
    return a + b


@math_tools.tool_plain
def multiply(a: float, b: float) -> float:
    """Multiply two numbers."""
    print(f"  [tool] multiply({a}, {b})")
    return a * b


print("tools in the set:", list(math_tools.tools))
agent = Agent("anthropic:claude-haiku-5-5", toolsets=[math_tools],
              instructions="Use the tools for all arithmetic. Reply with the number only.")
print(agent.run_sync("What is (17 + 25) * 3?").output)
