# Prompt #192 - tool prefixes to avoid name clashes
# Run prompt: "I need a hotel and a restaurant in Granada."

from dotenv import load_dotenv
from fastmcp import FastMCP
from pydantic_ai import Agent, ToolCallPart, UserError
from pydantic_ai.mcp import MCPToolset

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

# Two servers from two different teams: both call their tool "search"
hotels = FastMCP("hotels")
restaurants = FastMCP("restaurants")


@hotels.tool
def search(city: str) -> list[str]:
    """Search hotels in a city."""
    return ["Hotel Alhambra Palace (4 stars)", "Casa Morisca (3 stars)"]


@restaurants.tool
def search(city: str) -> list[str]:
    """Search restaurants in a city."""
    return ["Bodegas Castañeda (tapas)", "Carmen Mirador de Aixa (Andalusian)"]


question = "I need a hotel and a restaurant in Granada."

# Without prefixes: two tools called "search" -> the agent refuses to start
clash = Agent("anthropic:claude-haiku-5-5", toolsets=[MCPToolset(hotels), MCPToolset(restaurants)])
try:
    clash.run_sync(question)
except UserError as e:
    print("UserError: name clash on", str(e).split(": ", 1)[-1])

# With prefixes: hotels_search and restaurants_search
agent = Agent("anthropic:claude-haiku-5-5",
              toolsets=[MCPToolset(hotels).prefixed("hotels"), MCPToolset(restaurants).prefixed("restaurants")],
              instructions="Answer in two short sentences.")
result = agent.run_sync(question)
print("tool calls:", [p.tool_name for m in result.new_messages() for p in m.parts if isinstance(p, ToolCallPart)])
print(result.output)
