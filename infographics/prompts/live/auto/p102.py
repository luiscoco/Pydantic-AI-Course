from datetime import datetime
from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5")

@agent.tool_plain
def current_time() -> str:
    """Return the current local time as HH:MM."""
    return datetime.now().strftime("%H:%M")

result = agent.run_sync("What time is it now?")
print(result.output)

