# .env (one line per key, no quotes needed)
# ANTHROPIC_API_KEY=sk-ant-...

import os
from dotenv import load_dotenv

load_dotenv()          # reads .env into os.environ
key = os.getenv("ANTHROPIC_API_KEY")
print("key loaded:", key is not None)

