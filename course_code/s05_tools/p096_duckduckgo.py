# Prompt #96 - DuckDuckGo search tool
# Run prompt: "What is Pydantic Logfire? Two sentences, with the URL you used."
# Needs: pip install "pydantic-ai-slim[duckduckgo]"

from dotenv import load_dotenv
from pydantic_ai import Agent
from pydantic_ai.common_tools.duckduckgo import duckduckgo_search_tool

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

# A ready-made tool that runs in your process: works with any model, no API key
agent = Agent("anthropic:claude-haiku-5-5", tools=[duckduckgo_search_tool(max_results=3)])

result = agent.run_sync("What is Pydantic Logfire? Two sentences, with the URL you used.")
print(result.output)
