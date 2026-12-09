# Prompt #95 - CodeExecutionTool
# Run prompt: "What is the sum of the first 1000 prime numbers? Reply with the number only."

from dotenv import load_dotenv
from pydantic_ai import Agent
from pydantic_ai.capabilities import NativeTool
from pydantic_ai.messages import NativeToolCallPart
from pydantic_ai.native_tools import CodeExecutionTool

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

# The model writes Python and runs it in the provider's sandbox
agent = Agent("anthropic:claude-haiku-5-5", capabilities=[NativeTool(CodeExecutionTool())])

result = agent.run_sync("What is the sum of the first 1000 prime numbers? Reply with the number only.")
print("answer:", result.output)

for msg in result.all_messages():
    for part in msg.parts:
        if isinstance(part, NativeToolCallPart):
            print(f"--- the model ran ({part.tool_name}):")
            print(part.args_as_dict())
