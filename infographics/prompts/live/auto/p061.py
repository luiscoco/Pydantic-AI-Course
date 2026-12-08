from pydantic_ai import Agent

INSTRUCTIONS = """\
Label the product review with one word.

Review: "Broke after two days." -> negative
Review: "Does the job, nothing special." -> neutral
Review: "Best purchase this year!" -> positive

Reply with the label only."""

agent = Agent("anthropic:claude-haiku-5-5",
              instructions=INSTRUCTIONS)
r = agent.run_sync('Review: "Arrived late but works great."')
print(r.output)

