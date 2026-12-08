from pydantic_ai import Agent, UnexpectedModelBehavior

agent = Agent("anthropic:claude-haiku-5-5",
              output_type=City,
              retries={"output": 3})
try:
    print(agent.run_sync(messy_text).output)
except UnexpectedModelBehavior as e:
    print("Gave up:", e)
