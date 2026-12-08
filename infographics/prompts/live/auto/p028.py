from pydantic_ai import Agent

# 1. create the agent once
agent = Agent("anthropic:claude-haiku-5-5")

# 2. run it with a question
result = agent.run_sync("What is Pydantic AI in one line?")

# 3. read the answer
print(result.output)

