from dataclasses import dataclass
from pydantic_ai import Agent, RunContext
@dataclass
class AppDeps:
    db: dict
    user_id: int
db = {7: {"name": "Ana", "last_order": "a blue rain jacket, shipped Monday"}}
planner = Agent("anthropic:claude-haiku-5-5", deps_type=AppDeps,
                instructions="Look up the user with get_user, then plan the reply in 3 short bullets.")
@planner.tool
def get_user(ctx: RunContext[AppDeps]) -> dict:
    """The current user's record."""
    return ctx.deps.db[ctx.deps.user_id]
writer = Agent("anthropic:claude-haiku-5-5", deps_type=AppDeps,
               instructions="Turn the plan into a short, friendly reply.")
question = "Where is my last order?"
from pydantic_ai import UsageLimits
from pydantic_ai.usage import RunUsage

deps = AppDeps(db=db, user_id=7)
usage = RunUsage()                     # one counter
limits = UsageLimits(request_limit=10)

plan = planner.run_sync(question, deps=deps,
                        usage=usage, usage_limits=limits)
answer = writer.run_sync(plan.output, deps=deps,
                         usage=usage, usage_limits=limits)
print(usage)

