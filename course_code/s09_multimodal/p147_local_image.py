# Prompt #147 - a local image with BinaryContent
# Run prompt: read the numbers from files/sales_chart.png into a list of Pydantic models

from pathlib import Path

from dotenv import load_dotenv
from pydantic import BaseModel
from pydantic_ai import Agent, BinaryContent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class MonthSales(BaseModel):
    month: str
    sales_k_eur: float


agent = Agent("anthropic:claude-haiku-5-5", output_type=list[MonthSales])

chart = BinaryContent.from_path(Path(__file__).parent / "files" / "sales_chart.png")  # bytes + media type
print("sending", chart.media_type, f"{len(chart.data):,} bytes")

result = agent.run_sync(["Read the monthly sales from this chart.", chart])
for m in result.output:
    print(f"{m.month:<4} {m.sales_k_eur:>5.1f}  {'#' * round(m.sales_k_eur / 4)}")
best = max(result.output, key=lambda m: m.sales_k_eur)
print(f"best month: {best.month}, total: {sum(m.sales_k_eur for m in result.output):.0f}k EUR")
