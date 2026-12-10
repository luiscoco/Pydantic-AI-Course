# Prompt #117 - a follow-up question that uses the first answer
# Run prompt: "Suggest 3 names for a coffee shop near a university.", then "Make the second one funnier."

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", instructions="Be brief: names only, no explanations.")

history = []
for question in ["Suggest 3 names for a coffee shop near a university.",
                 "Make the second one funnier.",
                 "Now translate that one into Spanish."]:
    result = agent.run_sync(question, message_history=history)
    history = result.all_messages()  # keep everything for the next turn
    print(f"> {question}\n{result.output}")
    print(f"  (input tokens this turn: {result.usage.input_tokens})\n")
