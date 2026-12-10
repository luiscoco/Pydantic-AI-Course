# Prompt #129 - message parts: text, tool call and tool return
# Run prompt: "How many days until New Year's Eve?"

from datetime import date

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one short sentence.")


@agent.tool_plain
def today() -> str:
    """Today's date in ISO format."""
    return date.today().isoformat()


result = agent.run_sync("How many days until New Year's Eve?")

for i, msg in enumerate(result.all_messages(), 1):
    print(f"message {i}: {type(msg).__name__}")
    for part in msg.parts:
        if part.part_kind == "tool-call":
            detail = f"{part.tool_name}({part.args_as_dict()})  id={part.tool_call_id[:12]}"
        elif part.part_kind == "tool-return":
            detail = f"{part.tool_name} -> {part.content!r}  id={part.tool_call_id[:12]}"
        elif part.part_kind == "thinking":
            detail = f"({len(part.content)} characters of thinking)"
        else:
            detail = repr(part.content)
        print(f"   {part.part_kind:<12} {detail}")
