from pydantic_ai import Agent, ModelRetry

def book(origin: str, dest: str, seats: int) -> str:
    """Book a flight and return a confirmation code."""
    if seats > 9:
        raise ModelRetry("Max 9 seats per booking.")
    return f"OK-{origin[:3].upper()}{dest[:3].upper()}{seats}"

agent = Agent("anthropic:claude-haiku-5-5", output_type=book)
r = agent.run_sync("Two seats from Madrid to Lisbon, please")
print(r.output)

