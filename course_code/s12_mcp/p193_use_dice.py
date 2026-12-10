# Prompt #193 - using the dice server from an agent
# Start p193_dice_server.py first. Run prompt: "Roll for my character's strength: 3 six-sided dice."

from dotenv import load_dotenv
from pydantic_ai import Agent
from pydantic_ai.mcp import MCPToolset

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

dice = MCPToolset("http://localhost:8000/mcp")
agent = Agent("anthropic:claude-haiku-5-5", toolsets=[dice],
              instructions="You are a game master. Always roll real dice with your tool. Answer in two sentences.")

result = agent.run_sync("Roll for my character's strength: 3 six-sided dice.")
print(result.output)
