from pydantic_ai import Agent, UsageLimits
from pydantic_ai.exceptions import UsageLimitExceeded

agent = Agent("anthropic:claude-haiku-5-5")
limits = UsageLimits(request_limit=3, output_tokens_limit=20)
try:
    agent.run_sync("Write a poem", usage_limits=limits)
except UsageLimitExceeded as e:
    print("Stopped:", e)

