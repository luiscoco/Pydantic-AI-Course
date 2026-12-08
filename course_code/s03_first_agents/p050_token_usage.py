# Prompt #50 - reading request and response tokens
# Run prompt: "What's the weather in Lisbon?" with a tool, so the run makes two requests.

from dotenv import load_dotenv
from pydantic_ai import Agent
from pydantic_ai.messages import ModelResponse

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", instructions="Be brief.")


@agent.tool_plain
def weather(city: str) -> str:
    """Current weather for a city."""
    return f"{city}: 19 °C, sunny"  # fixed data keeps the example short


result = agent.run_sync("What's the weather in Lisbon?")
print(result.output)

# Each ModelResponse carries the usage of the request that produced it
for i, msg in enumerate(m for m in result.all_messages() if isinstance(m, ModelResponse)):
    print(f"request {i + 1}: {msg.usage.input_tokens} in, {msg.usage.output_tokens} out")

# result.usage adds them up for the whole run
u = result.usage
print(f"whole run: {u.requests} requests, {u.input_tokens} in, {u.output_tokens} out")
