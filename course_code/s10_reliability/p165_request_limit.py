# Prompt #165 - request_limit
# Run prompt: "Roll the die until you get a six." with at most 4 model requests

import random

from dotenv import load_dotenv
from pydantic_ai import Agent, UsageLimitExceeded, UsageLimits

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", instructions="Roll one die at a time.")
random.seed(3)  # the same rolls every time, so the run is repeatable


@agent.tool_plain
def roll_die() -> int:
    """Roll one six-sided die."""
    value = random.randint(1, 6)
    print(f"  rolled {value}")
    return value


try:
    result = agent.run_sync("Roll the die until you get a six.",
                            usage_limits=UsageLimits(request_limit=4))  # default: 50
    print(result.output)
except UsageLimitExceeded as e:
    print(f"stopped: {str(e).split('.')[0]}")
