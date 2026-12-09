# Prompt #67 - ToolOutput
# Run prompt: "Lisbon"

from dotenv import load_dotenv
from pydantic import BaseModel
from pydantic_ai import Agent, ToolOutput
from pydantic_ai.messages import ModelResponse

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class City(BaseModel):
    name: str
    country: str
    population_millions: float


# Tool output: the model "calls a tool" whose arguments are the answer
agent = Agent(
    "anthropic:claude-haiku-5-5",
    output_type=ToolOutput(City, name="save_city", description="Save facts about a city"),
)
result = agent.run_sync("Lisbon")
print(result.output)

last = [m for m in result.all_messages() if isinstance(m, ModelResponse)][-1]
for part in last.parts:
    print(type(part).__name__, getattr(part, "tool_name", ""))
