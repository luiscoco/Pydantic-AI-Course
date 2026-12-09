# Prompt #94 - WebSearchTool
# Run prompt: "What is the latest stable version of Python? One sentence, and name your source."

from dotenv import load_dotenv
from pydantic_ai import Agent
from pydantic_ai.capabilities import NativeTool
from pydantic_ai.native_tools import WebSearchTool

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

# A native (built-in) tool runs on the provider's side, not in your Python process
agent = Agent("anthropic:claude-haiku-5-5",
              capabilities=[NativeTool(WebSearchTool(max_uses=2))])

result = agent.run_sync("What is the latest stable version of Python? One sentence, and name your source.")
print(result.output)
print("web searches:", result.usage.web_searches)
print("input tokens:", result.usage.input_tokens)
print(f"cost: ${result.usage.cost:.4f}")
