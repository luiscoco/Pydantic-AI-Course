# Prompt #106 - type checking dependencies in your editor
# Run: python -m mypy course_code\s06_dependencies\p106_type_checking_deps.py
# (this file has two mistakes on purpose; mypy finds them without running anything)

from dataclasses import dataclass

from pydantic_ai import Agent, RunContext


@dataclass
class Deps:
    user_id: str
    max_results: int


agent = Agent("anthropic:claude-haiku-5-5", deps_type=Deps)


@agent.tool
def recent_orders(ctx: RunContext[Deps]) -> list[str]:
    """The user's most recent orders."""
    return [f"order {i} of {ctx.deps.userid}" for i in range(ctx.deps.max_results)]  # typo: userid


result = agent.run_sync("Show my recent orders.", deps="ana")  # wrong type: a str, not Deps
