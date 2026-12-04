# Prompt #33 - run_sync and result.output
# Run prompts: "Write a haiku about Python." and "Now one about Java."

from pydantic_ai import Agent

agent = Agent("anthropic:claude-sonnet-5-5")

result = agent.run_sync("Write a haiku about Python.")  # waits for the answer
print(result.output)        # the answer
print(type(result.output))  # a plain str (until you set output_type)

# Each run is independent: the agent does not remember the haiku.
second = agent.run_sync("Now one about Java.")
print(second.output)
