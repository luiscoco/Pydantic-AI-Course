# Prompt #127 - summarizing old messages with a cheaper model
# Run prompt: five turns planning a trip; old turns are replaced by a summary

from dotenv import load_dotenv
from pydantic_ai import Agent, ModelMessage, ModelRequest
from pydantic_ai.capabilities import ProcessHistory
from pydantic_ai.messages import CompactionPart

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

# The cheap, fast model only writes summaries
summarizer = Agent("anthropic:claude-haiku-5-5",
                   instructions="Summarize the conversation in at most 50 words. "
                                "Keep every name, number, date and preference.")


async def summarize_old(messages: list[ModelMessage]) -> list[ModelMessage]:
    if len(messages) <= 5:
        return messages
    old, recent = messages[:-3], messages[-3:]  # recent = question, answer, new question
    summary = await summarizer.run("Summarize our conversation so far.", message_history=old)
    print(f"  [summary of {len(old)} messages] {summary.output}")
    # The summary replaces the old messages; CompactionPart tells the model a summarizer wrote it
    return [ModelRequest(parts=[CompactionPart(content=summary.output)]), *recent]


# The main agent can use a bigger model: it only ever sees a short history
agent = Agent("anthropic:claude-sonnet-5-5", instructions="You are a travel planner. Answer in one sentence.",
              capabilities=[ProcessHistory(summarize_old)])

history = []
for question in ["I'm planning 10 days in Japan in April with 3000 euros.",
                 "I'm vegetarian.",
                 "I prefer trains to planes.",
                 "Which city should I start in?",
                 "Remind me: what's my budget, and what don't I eat?"]:
    result = agent.run_sync(question, message_history=history)
    history = result.all_messages()
    print(f"> {question}\n  {result.output}  [{len(history)} messages kept]")
