# Prompt #186 - the writer agent
# Run prompt: two (hand-written) findings turned into a short report

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

# A stronger model for the final text: the team can mix models
writer = Agent("anthropic:claude-sonnet-5-5", instructions=(
    "You write short research reports in Markdown: a title, a 2-sentence answer, one section per finding, "
    "and a 'Sources' list. Use only the findings you are given. Max 200 words."))

if __name__ == "__main__":
    findings = """Goal: Should a small team use SQLite or PostgreSQL for a new internal app?
Finding 1: SQLite needs no server and handles many read-heavy apps well (source: https://sqlite.org/whentouse.html).
Finding 2: PostgreSQL handles many concurrent writers and has more data types (source: https://www.postgresql.org/about/)."""
    print(writer.run_sync(findings).output)
