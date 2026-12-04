# Prompt #3 - The ecosystem: Pydantic, Logfire, Evals and Graph
# No API key needed: this only checks which packages you have installed.

from importlib.metadata import version

packages = {
    "pydantic": "validates data (the foundation)",
    "pydantic-ai": "builds agents (this course)",
    "pydantic-graph": "controls complex flows (Section 11)",
    "pydantic-evals": "measures agent quality (Section 14)",
    "logfire": "shows what your agent does (Section 14)",
}

for name, job in packages.items():
    print(f"{name:<15} {version(name):<8} -> {job}")
