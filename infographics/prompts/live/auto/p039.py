from pydantic_ai import Agent
from pydantic_ai.models.fallback import FallbackModel

model = FallbackModel(
    "anthropic:claude-haiku-5-5",   # tried first
    "openai:gpt-5",                  # if the first fails
)
agent = Agent(model)
result = agent.run_sync("Say hi")
print(result.response.model_name)
