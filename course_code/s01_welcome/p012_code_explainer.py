# Prompt #12 - Asking an AI assistant to explain Pydantic AI code
# Run:  python course_code\s01_welcome\p012_code_explainer.py course_code\s01_welcome\p005_agent_loop.py
# Run prompt: "Explain this code:" followed by the contents of the file you pass.

from dotenv import load_dotenv
import sys
from pathlib import Path

from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

tutor = Agent(
    "anthropic:claude-haiku-5-5",
    instructions=(
        "You are a patient Python tutor. Explain Pydantic AI code to a beginner "
        "in short, simple sentences, one block of code at a time. "
        "End with one question that checks understanding."
    ),
)

code = Path(sys.argv[1]).read_text(encoding="utf-8")
result = tutor.run_sync(f"Explain this code:\n\n{code}")
print(result.output)
