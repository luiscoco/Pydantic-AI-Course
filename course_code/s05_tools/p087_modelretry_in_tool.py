# Prompt #87 - ModelRetry inside a tool
# Run prompt: "What is Jon's phone extension?"

from dotenv import load_dotenv
from pydantic_ai import Agent, ModelRetry

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

EXTENSIONS = {"jonathan.reyes": 4412, "maria.lopez": 4417, "sam.okafor": 4420}

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one sentence.")


@agent.tool_plain
def extension(username: str) -> int:
    """Get the phone extension of an employee from their username."""
    print(f"  [tool] extension({username!r})")
    if username not in EXTENSIONS:
        # The message goes back to the model, which can call the tool again
        raise ModelRetry(f"No user {username!r}. Valid usernames: {', '.join(EXTENSIONS)}")
    return EXTENSIONS[username]


print(agent.run_sync("What is Jon's phone extension?").output)
