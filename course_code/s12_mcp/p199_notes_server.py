# Prompt #199 - a notes MCP server
# MCP clients start it over stdio (see p199_test_notes.py and p200_notes_agent.py).

import json
import os
from datetime import date
from pathlib import Path

from fastmcp import FastMCP
from fastmcp.exceptions import ToolError
from pydantic import BaseModel, Field

NOTES_FILE = Path(os.environ.get("NOTES_FILE", Path(__file__).with_name("notes.json")))


class Note(BaseModel):
    id: int
    title: str
    text: str
    tags: list[str] = []
    created: date


def load() -> list[Note]:
    if not NOTES_FILE.exists():
        return []
    return [Note(**n) for n in json.loads(NOTES_FILE.read_text(encoding="utf-8"))]


def save(notes: list[Note]) -> None:
    NOTES_FILE.write_text(json.dumps([n.model_dump(mode="json") for n in notes], indent=2), encoding="utf-8")


mcp = FastMCP("notes", instructions="Personal notes. Search before you say a note does not exist.")


@mcp.tool
def add_note(title: str, text: str,
             tags: list[str] = Field(default=[], description="Lowercase single words")) -> Note:
    """Save a new note."""
    notes = load()
    note = Note(id=max((n.id for n in notes), default=0) + 1, title=title, text=text,
                tags=tags, created=date.today())
    save(notes + [note])
    return note


@mcp.tool
def search_notes(query: str = "", tag: str = "") -> list[Note]:
    """Find notes whose title or text contains the query, and that have the tag. Empty values match all."""
    return [n for n in load()
            if query.lower() in f"{n.title} {n.text}".lower() and (not tag or tag in n.tags)]


@mcp.tool
def delete_note(note_id: int) -> str:
    """Delete a note by its id."""
    notes = load()
    if note_id not in [n.id for n in notes]:
        raise ToolError(f"There is no note with id {note_id}")  # the client receives an error result
    save([n for n in notes if n.id != note_id])
    return f"Deleted note {note_id}"


if __name__ == "__main__":
    mcp.run(show_banner=False)
