# Prompt #97 - Tavily search tool
# Run prompt: "What were the main AI news this week? Three bullet points."
# Needs: pip install "pydantic-ai-slim[tavily]" and TAVILY_API_KEY in .env (free key at tavily.com)

import os

from dotenv import load_dotenv
from pydantic_ai import Agent
from pydantic_ai.common_tools.tavily import tavily_search_tool

load_dotenv()  # reads ANTHROPIC_API_KEY and TAVILY_API_KEY from the .env file

api_key = os.environ["TAVILY_API_KEY"]

# Tavily is a search API built for agents: it returns clean text snippets
agent = Agent("anthropic:claude-haiku-5-5",
              tools=[tavily_search_tool(api_key, max_results=5, topic="news", time_range="week")])

print(agent.run_sync("What were the main AI news this week? Three bullet points.").output)
