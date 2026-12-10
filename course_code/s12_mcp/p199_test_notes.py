# Prompt #199 - checking the notes server with a plain MCP client (no model, no API key)

import asyncio
import os
import tempfile
from pathlib import Path

from fastmcp import Client
from fastmcp.exceptions import ToolError

# Test with a temporary notes file, so your real notes.json is never touched
os.environ["NOTES_FILE"] = str(Path(tempfile.mkdtemp()) / "notes.json")
from p199_notes_server import mcp  # noqa: E402  (imported after NOTES_FILE is set)


async def main():
    async with Client(mcp) as client:  # in-process: fast, no subprocess
        print("tools:", [t.name for t in await client.list_tools()])

        await client.call_tool("add_note", {"title": "Dentist", "text": "Thursday 10:30", "tags": ["health"]})
        await client.call_tool("add_note", {"title": "Book idea", "text": "A detective who is a cat",
                                            "tags": ["ideas"]})
        found = await client.call_tool("search_notes", {"tag": "ideas"})
        print("search tag=ideas:", found.structured_content)

        print((await client.call_tool("delete_note", {"note_id": 1})).data)
        try:
            await client.call_tool("delete_note", {"note_id": 99})
        except ToolError as e:
            print("ToolError:", e)


asyncio.run(main())
