# Prompt #11 - Loading API keys from a .env file
# Needs a .env file in your course folder with one line:  ANTHROPIC_API_KEY=sk-ant-...

import os

from dotenv import load_dotenv

load_dotenv()  # finds the .env file and loads its values into the environment

print("Key loaded:", os.getenv("ANTHROPIC_API_KEY") is not None)
