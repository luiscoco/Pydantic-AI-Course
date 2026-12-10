# A small MCP server for lectures 91 and 92.
# You do not run it yourself: MCPToolset starts it as a child process and talks to it over stdio.

from fastmcp import FastMCP

mcp = FastMCP("weather")

FORECASTS = {
    "bilbao": "rain all day, 14 °C, strong wind from the north-west",
    "seville": "sunny, 31 °C, no wind",
    "valencia": "sunny, 24 °C, light wind",
}
ALERTS = {"bilbao": ["Yellow alert: coastal winds up to 70 km/h from 14:00 to 22:00"]}


@mcp.tool
def get_forecast(city: str) -> str:
    """Get tomorrow's weather forecast for a Spanish city."""
    return FORECASTS.get(city.lower(), f"No forecast available for {city}")


@mcp.tool
def get_alerts(city: str) -> list[str]:
    """Get the active weather alerts for a Spanish city."""
    return ALERTS.get(city.lower(), [])


if __name__ == "__main__":
    mcp.run(show_banner=False)  # stdio is the default transport
