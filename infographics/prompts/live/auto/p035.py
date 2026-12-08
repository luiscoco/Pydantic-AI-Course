from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5",
              instructions="Answer in 1-2 sentences.")

while True:
    question = input("You: ").strip()
    if question.lower() in {"", "quit", "exit"}:
        break
    result = agent.run_sync(question)
    print("AI:", result.output, "\n")

