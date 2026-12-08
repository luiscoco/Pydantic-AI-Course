from pydantic_ai import Agent, RunContext

agent = Agent("anthropic:claude-haiku-5-5", deps_type=str,
              instructions="You are a translator. "
                           "Return only the translation.")

@agent.instructions
def target(ctx: RunContext[str]) -> str:
    return f"Translate the user's text into {ctx.deps}."

for lang in ["Spanish", "German"]:
    r = agent.run_sync("Good morning, friend!", deps=lang)
    print(lang, "->", r.output)

