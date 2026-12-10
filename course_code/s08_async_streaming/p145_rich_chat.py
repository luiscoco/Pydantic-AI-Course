# Prompt #145 - a live chat screen in the terminal
# Run it and chat; type "quit" or press Ctrl+C to stop

import asyncio

from dotenv import load_dotenv
from pydantic_ai import Agent
from pydantic_ai.usage import RunUsage
from rich.console import Console
from rich.live import Live
from rich.markdown import Markdown
from rich.panel import Panel

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5",
              instructions="You are a helpful Python tutor. Answer in short Markdown.")
console = Console()


async def main() -> None:
    console.print(Panel("Python tutor  ·  type [bold]quit[/bold] to leave", style="cyan"))
    history, total = [], RunUsage()
    while True:
        try:
            question = console.input("[bold green]you>[/] ").strip()
        except (KeyboardInterrupt, EOFError):
            break
        if question.lower() in {"quit", "exit"}:
            break
        if not question:
            continue
        with Live(console=console, vertical_overflow="visible") as live:
            async with agent.run_stream(question, message_history=history) as result:
                async for text in result.stream_text():
                    live.update(Panel(Markdown(text), title="tutor", border_style="blue"))
        history = result.all_messages()
        total = total + result.usage
    console.print(f"[dim]{total.requests} requests · {total.total_tokens} tokens · ${total.cost:.5f}[/dim]")


asyncio.run(main())
