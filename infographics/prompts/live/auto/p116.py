from pydantic_ai import Agent, RunContext, ToolDefinition
agent = Agent("anthropic:claude-haiku-5-5", deps_type=str,
              instructions="Reply in at most 10 words.")
async def admins_only(ctx: RunContext[str],
                      tool_def: ToolDefinition):
    return tool_def if ctx.deps == "admin" else None

@agent.tool(prepare=admins_only)
def delete_user(ctx: RunContext[str], user_id: int) -> str:
    return f"deleted {user_id}"

for role in ["guest", "admin"]:
    r = agent.run_sync("Delete user 7.", deps=role)
    print(role, "->", r.output)

