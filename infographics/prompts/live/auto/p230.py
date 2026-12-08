from typing import Literal
from pydantic_ai import Agent

router = Agent("anthropic:claude-haiku-5-5",
               output_type=Literal["math", "writing"],
               instructions="Classify the user's question.")
experts = {
    "math": Agent("anthropic:claude-sonnet-5-5",
                  instructions="Solve step by step."),
    "writing": Agent("anthropic:claude-sonnet-5-5",
                     instructions="Help with clear writing."),
}
def ask(q: str) -> str:
    label = router.run_sync(q).output
    return f"[{label}] " + experts[label].run_sync(q).output
print(ask("What is 12 x 15?"))
print(ask("Make this kinder: Your order is late. Deal with it."))
