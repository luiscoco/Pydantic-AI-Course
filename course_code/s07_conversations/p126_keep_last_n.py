# Prompt #126 - a history processor that keeps the last N messages
# Run prompt: five turns; the name is given in turn 1 and asked for in turn 5

from dotenv import load_dotenv
from pydantic_ai import Agent, ModelMessage
from pydantic_ai.capabilities import ProcessHistory

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


def keep_last_5(messages: list[ModelMessage]) -> list[ModelMessage]:
    # Called before every model request. The list ends with the new question, so an odd
    # number keeps whole question/answer pairs: request, response, request, response, request
    kept = messages[-5:]
    print(f"  [history] {len(messages)} messages -> sending {len(kept)}")
    return kept


agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one short sentence.",
              capabilities=[ProcessHistory(keep_last_5)])

history = []
for question in ["Hi, I'm Lucía.", "What's 2 + 2?", "Name a planet.", "Name a colour.",
                 "What's my name?"]:
    result = agent.run_sync(question, message_history=history)
    history = result.all_messages()
    print(f"{question:<16} -> {result.output}  (input tokens: {result.usage.input_tokens})")
