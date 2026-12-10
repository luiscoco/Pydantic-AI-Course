# Prompt #148 - DocumentUrl
# Run prompt: three questions about a research paper (PDF) on arxiv.org

from dotenv import load_dotenv
from pydantic_ai import Agent, DocumentUrl

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in three short bullet points.")

# "Attention Is All You Need", 15 pages. The URL has no .pdf ending, so say what the file is
paper = DocumentUrl("https://arxiv.org/pdf/1706.03762", media_type="application/pdf")
result = agent.run_sync([
    "What problem does this paper solve, what is the new architecture called, "
    "and what BLEU score did it reach on English-to-German translation?",
    paper,
])

print(result.output)
u = result.usage
print(f"\n{u.input_tokens:,} input tokens, ${u.cost:.4f}")  # every page is read: PDFs are not free
