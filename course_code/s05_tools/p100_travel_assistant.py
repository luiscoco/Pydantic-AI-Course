# Prompt #100 - one assistant with both tools
# Run prompt: "I land in Tokyo tonight with 300 euros. What should I wear, and how much cash is that in yen?"

from dotenv import load_dotenv
from pydantic_ai import Agent

from p098_weather_tool import weather  # the tools from the two previous prompts
from p099_currency_tool import convert

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent(
    "anthropic:claude-haiku-5-5",
    tools=[weather, convert],
    instructions="You are a travel assistant. Use the tools for every fact; never guess "
                 "weather or exchange rates. Answer in at most 4 short lines.",
)

result = agent.run_sync("I land in Tokyo tonight with 300 euros. "
                        "What should I wear, and how much cash is that in yen?")
print(result.output)
print("requests:", result.usage.requests, "| tool calls:", result.usage.tool_calls)
