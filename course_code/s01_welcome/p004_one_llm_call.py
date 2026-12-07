# Prompt #4 - What one LLM call is: prompt in, text out
# Run prompt: "Complete the sentence: The sky is"

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5")

result = agent.run_sync("Complete the sentence: The sky is")

print("Answer:", result.output)
print("Requests to the model:", result.usage.requests)

# Look inside: one message went in, one message came back.
for message in result.all_messages():
    print(f"{message.kind:<9} -> {[part.part_kind for part in message.parts]}")
