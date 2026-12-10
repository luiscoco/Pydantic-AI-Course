# Prompt #201 - RAG without vectors: a keyword search tool
# Run prompts: "How many days do I have to send a bike back?" / "Can I pay for a bike month by month?"

from pathlib import Path

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

DOCS = Path(__file__).with_name("docs")

agent = Agent("anthropic:claude-haiku-5-5", instructions=(
    "You are the customer assistant of Ridgeway Cycles. Answer only with facts from the documents "
    "you find with search_docs. If they do not answer the question, say so. Answer in two sentences."))


@agent.tool_plain
def search_docs(keyword: str) -> list[str]:
    """Search the shop's documents for one keyword. Returns the paragraphs that contain it."""
    hits = [paragraph for file in sorted(DOCS.glob("*.md"))
            for paragraph in file.read_text(encoding="utf-8").split("\n\n")
            if keyword.lower() in paragraph.lower()]
    print(f"  search_docs({keyword!r}) -> {len(hits)} paragraphs")
    return hits[:5]  # Retrieval: the matching text goes into the conversation...


for question in ["How many days do I have to send a bike back?", "Can I pay for a bike month by month?"]:
    print(question)
    print(agent.run_sync(question).output, "\n")  # ...and Generation: the model answers from it
