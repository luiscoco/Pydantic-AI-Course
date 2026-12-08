from pydantic_ai import Agent, UsageLimits
from pydantic_ai.exceptions import UsageLimitExceeded

agent = Agent("anthropic:claude-haiku-5-5")
tiny = UsageLimits(output_tokens_limit=20)

try:
    result = agent.run_sync("Tell me a long story",
                            usage_limits=tiny)
    print(result.output)
except UsageLimitExceeded:
    print("Sorry! That answer would be too long.")
    print("Try a shorter question.")

