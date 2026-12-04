# Prompt #9 - Installing pydantic-ai and pydantic-ai-slim
# No API key needed.

from importlib.metadata import PackageNotFoundError, version

for name in ("pydantic-ai", "pydantic-ai-slim", "pydantic", "anthropic"):
    try:
        print(f"{name:<17} {version(name)}")
    except PackageNotFoundError:
        print(f"{name:<17} not installed")
