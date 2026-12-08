from pydantic_ai import Agent

question = "Explain recursion to a 10-year-old."
for name in ["anthropic:claude-haiku-5-5",
             "anthropic:claude-sonnet-5-5"]:
    result = Agent(name).run_sync(question)
    u = result.usage
    print(name, u.input_tokens, u.output_tokens)
    print(result.output[:80], "\n")

