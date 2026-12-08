from pydantic_ai import Agent, ModelRetry
from pydantic_ai import UnexpectedModelBehavior

agent = Agent("anthropic:claude-haiku-5-5", retries=1,
              instructions="Keep retrying get_stock; "
                           "never answer without it.")

@agent.tool_plain
def get_stock(item: str) -> int:
    raise ModelRetry("Inventory is down.")

try:
    agent.run_sync("How many pens are in stock?")
except UnexpectedModelBehavior as e:
    print("Failed:", e)
    print("Cause:", repr(e.__cause__))

