from pydantic_ai import Agent
from pydantic_ai.models.fallback import FallbackModel

model = FallbackModel(
    "anthropic:claude-haiku-0",     # tried first: no such model
    "anthropic:claude-haiku-5-5",   # so the backup answers
)
agent = Agent(model)
result = agent.run_sync("Say hi")
print(result.response.model_name)

