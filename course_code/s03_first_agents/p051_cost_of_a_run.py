# Prompt #51 - estimating the cost of a run
# Run prompt: "Explain what an API is." with no length limit, then "in one sentence".

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5")

for prompt in ("Explain what an API is.", "Explain what an API is, in one sentence."):
    u = agent.run_sync(prompt).usage
    # usage.cost: Pydantic AI prices the run with the model's current price list
    print(f"{prompt:<42} {u.input_tokens:>3} in {u.output_tokens:>4} out  ${u.cost:.6f}")
