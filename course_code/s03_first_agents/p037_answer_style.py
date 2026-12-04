# Prompt #37 - Instructions that control the answer style
# Run prompt: "What is an API?"

from pydantic_ai import Agent

MODEL = "anthropic:claude-sonnet-5-5"

styles = {
    "Child": "Explain like I am 8 years old. One short sentence, no technical words.",
    "Bullets": "Answer with exactly 3 bullet points of at most 8 words each.",
    "Expert": "You are a senior engineer. One precise sentence with the correct terms.",
}

# Same question, same model: only the instructions change.
for name, style in styles.items():
    agent = Agent(MODEL, instructions=style)
    print(f"--- {name}")
    print(agent.run_sync("What is an API?").output)
