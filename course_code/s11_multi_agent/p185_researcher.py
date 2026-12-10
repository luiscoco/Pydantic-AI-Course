# Prompt #185 - the researcher agent with web search
# Run prompt: "How much faster is uv than pip when installing packages?"

from dotenv import load_dotenv
from pydantic import BaseModel, Field
from pydantic_ai import Agent
from pydantic_ai.capabilities import WebSearch

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class Findings(BaseModel):
    question: str
    answer: str = Field(description="What the sources say, in at most 3 sentences, with numbers if any")
    sources: list[str] = Field(description="URLs you used")


researcher = Agent("anthropic:claude-sonnet-5-5", output_type=Findings,
                   capabilities=[WebSearch(max_uses=4)],  # the provider searches the web; at most 4 searches
                   instructions="Research the question on the web with short search queries (3 to 6 words). "
                                "Only state what your sources say.")

if __name__ == "__main__":
    result = researcher.run_sync("How much faster is uv than pip when installing packages?")
    f = result.output
    print(f.answer)
    for url in f.sources:
        print("  source:", url)
    print(f"web searches: {result.usage.details.get('web_search_requests', 0)}, cost: ${result.usage.cost:.4f}")
