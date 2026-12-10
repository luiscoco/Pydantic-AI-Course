# Prompt #128 - ModelRequest and ModelResponse
# Run prompt: "What is the boiling point of water in Fahrenheit?"

from dotenv import load_dotenv
from pydantic_ai import Agent, ModelRequest, ModelResponse

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one short sentence.")
result = agent.run_sync("What is the boiling point of water in Fahrenheit?")

for msg in result.all_messages():
    if isinstance(msg, ModelRequest):  # what your program sent: role "user" (and instructions)
        print(f"ModelRequest  kind={msg.kind!r}")
        print(f"  instructions: {msg.instructions!r}")
        print(f"  parts:        {[p.part_kind for p in msg.parts]}")
    elif isinstance(msg, ModelResponse):  # what the model sent back: role "assistant"
        print(f"ModelResponse kind={msg.kind!r}")
        print(f"  model:        {msg.model_name} ({msg.provider_name})")
        print(f"  parts:        {[p.part_kind for p in msg.parts]}")
        print(f"  usage:        {msg.usage.input_tokens} in, {msg.usage.output_tokens} out")
        print(f"  finish:       {msg.finish_reason!r}, at {msg.timestamp:%H:%M:%S} UTC")
