from pydantic_ai import Agent, ModelRetry

agent = Agent("anthropic:claude-haiku-5-5",
              instructions="Reply with one English word.")

@agent.output_validator
def one_word(output: str) -> str:
    word = output.strip().strip(".!")
    if len(word.split()) != 1:
        raise ModelRetry("Reply with exactly ONE word.")
    return word

print(agent.run_sync("Describe the sea").output)

