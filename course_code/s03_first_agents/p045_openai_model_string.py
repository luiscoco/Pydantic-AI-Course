# Prompt #45 - OpenAI model strings
# Run prompt: "Explain what an API is to a 10-year-old, in two sentences."

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY and OPENAI_API_KEY from the .env file

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in plain English.")
question = "Explain what an API is to a 10-year-old, in two sentences."

# Same agent, same question: model= swaps the model for one run
for model in ["anthropic:claude-haiku-5-5", "openai:gpt-5.6-luna"]:
    result = agent.run_sync(question, model=model)
    u = result.usage
    print(f"--- {model}: {u.input_tokens} in / {u.output_tokens} out, ${u.cost:.6f}")
    print(result.output)
