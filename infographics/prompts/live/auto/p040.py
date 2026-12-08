import argparse
from pydantic_ai import Agent

MODELS = {
    "fast": "anthropic:claude-haiku-5-5",
    "smart": "anthropic:claude-sonnet-5-5",
    "test": "test",
}
parser = argparse.ArgumentParser()
parser.add_argument("prompt")
parser.add_argument("--model", choices=MODELS, default="test")
args = parser.parse_args()

result = Agent(MODELS[args.model]).run_sync(args.prompt)
print(f"[{args.model}] {result.output}")

