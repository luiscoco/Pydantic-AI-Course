# Prompt #14 - list, dict and Optional type hints
# Run prompt: "Name three cities in Spain."

from pydantic_ai import Agent


def average(scores: list[float]) -> float:
    return sum(scores) / len(scores)


def find_email(emails: dict[str, str], name: str) -> str | None:
    return emails.get(name)  # None when the name is not there


print(average([7.5, 9.0, 8.0]))
print(find_email({"ana": "ana@example.com"}, "ana"))
print(find_email({"ana": "ana@example.com"}, "luis"))

# The same type hint tells an agent what to return.
agent = Agent("anthropic:claude-sonnet-5-5", output_type=list[str])
cities = agent.run_sync("Name three cities in Spain.").output

print(cities, type(cities))
print("First city:", cities[0])
