def greet(name: str, times: int) -> str:
    return f"Hi {name}! " * times

price: float = 9.99
in_stock: bool = True
tags: list[str] = ["python", "ai"]
stock: dict[str, int] = {"apples": 3}

print(greet("Ana", 2))
print(tags[0], stock["apples"])

