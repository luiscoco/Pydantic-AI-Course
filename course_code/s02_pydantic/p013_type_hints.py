# Prompt #13 - Type hints on variables and functions
# No API key needed.

# A type hint says what type a value should have.
city: str = "Madrid"
population: int = 3_400_000


def add(a: int, b: int) -> int:
    """Add two whole numbers."""
    return a + b


print(add(2, 3))
print(add.__annotations__)  # the hints are stored, so tools can read them

# Python does NOT check hints when the code runs:
print(add("2", "3"))  # your editor warns you, but Python joins the texts
