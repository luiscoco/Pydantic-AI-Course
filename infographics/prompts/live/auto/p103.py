from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5")

@agent.tool_plain
def to_miles(km: float, digits: int = 1) -> float:
    """Convert kilometres to miles.

    Args:
        km: Distance in kilometres.
    """
    return round(km * 0.621, digits)

r = agent.run_sync("How many miles is a 42 km marathon?")
call = r.all_messages()[1].parts[-1]     # what the model sent
print(call.tool_name, call.args)
print(r.output)

