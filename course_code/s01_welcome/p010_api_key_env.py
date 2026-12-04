# Prompt #10 - An API key as an environment variable
# Run it after: $env:ANTHROPIC_API_KEY = "sk-ant-..."

import os

key = os.environ.get("ANTHROPIC_API_KEY")

if key:
    # Never print the whole key: show only the start and the end.
    print("ANTHROPIC_API_KEY is set:", key[:7] + "..." + key[-4:])
else:
    print("ANTHROPIC_API_KEY is NOT set in this terminal.")
