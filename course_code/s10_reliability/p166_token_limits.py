# Prompt #166 - token limits with UsageLimits
# Run prompt: "Write a 1000-word story about a lighthouse keeper." with three kinds of limits

from dotenv import load_dotenv
from pydantic_ai import Agent, UsageLimitExceeded, UsageLimits, capture_run_messages

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5")
prompt = "Write a 1000-word story about a lighthouse keeper."
long_prompt = "Summarize this report in one sentence:\n" + "Sales grew in every region. " * 400

tests = [
    ("output_tokens_limit=300", prompt, UsageLimits(output_tokens_limit=300)),
    ("input_tokens_limit=500, checked before sending", long_prompt,
     UsageLimits(input_tokens_limit=500, count_tokens_before_request=True)),
    ("total_tokens_limit=5000", prompt, UsageLimits(total_tokens_limit=5000)),
]

for label, text, limits in tests:
    with capture_run_messages() as messages:
        try:
            result = agent.run_sync(text, usage_limits=limits)
            print(f"{label}\n  OK: {result.usage.total_tokens} tokens, ${result.usage.cost:.5f}")
        except UsageLimitExceeded as e:
            responses = sum(1 for m in messages if m.kind == "response")
            print(f"{label}\n  stopped: {str(e).split('.')[0]} (responses received: {responses})")
