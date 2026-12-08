from pydantic_ai import Agent

chef = Agent(
    "anthropic:claude-haiku-5-5",
    instructions=(
        "You are a recipe assistant. Answer only cooking, "
        "recipe and kitchen questions in 2 sentences.\n"
        "For anything else reply: Sorry, I only talk about "
        "cooking. Want a recipe idea?"
    ),
)
for q in ["How do I boil an egg?", "Fix my Python code"]:
    print(q, "\n ->", chef.run_sync(q).output)

