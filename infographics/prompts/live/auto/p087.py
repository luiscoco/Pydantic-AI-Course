from pydantic_ai import Agent, TextOutput

def to_words(text: str) -> list[str]:
    return text.lower().replace(",", " ").split()

agent = Agent("anthropic:claude-haiku-5-5",
              output_type=TextOutput(to_words))
r = agent.run_sync("Name 3 fruits, comma separated.")
print(r.output)

