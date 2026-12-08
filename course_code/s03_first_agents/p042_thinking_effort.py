# Prompt #42 - thinking effort
# Run prompt: the bat-and-ball puzzle, once with low and once with high thinking effort.

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5")
question = (
    "A bat and a ball cost $1.10 in total. The bat costs $1.00 more than the ball. "
    "How much does the ball cost? Answer in one short sentence."
)

for effort in ("low", "high"):
    # thinking: how hard the model reasons (privately) before it writes the answer
    result = agent.run_sync(question, model_settings={"thinking": effort, "max_tokens": 4000})
    u = result.usage
    print(f"{effort:>4}: {result.output}")
    print(f"      output tokens: {u.output_tokens} (of which thinking: {u.output_reasoning_tokens})")
