# Prompt #149 - a local PDF with BinaryContent
# Run prompt: two expense questions answered from files/travel_policy.pdf

from pathlib import Path

from dotenv import load_dotenv
from pydantic_ai import Agent, BinaryContent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5",
              instructions="Answer only from the policy. Quote the section number you used.")

policy = BinaryContent.from_path(Path(__file__).parent / "files" / "travel_policy.pdf")

history = []
for question in ["Can I claim a hotel night in Berlin that cost 190 EUR?",
                 "And a taxi in London at 23:15?"]:
    # The PDF is sent once, in the first message; follow-ups reuse it through the history
    prompt = [question, policy] if not history else question
    result = agent.run_sync(prompt, message_history=history)
    history = result.all_messages()
    print(f"> {question}\n  {result.output}\n")
