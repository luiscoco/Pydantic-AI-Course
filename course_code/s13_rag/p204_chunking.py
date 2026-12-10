# Prompt #204 - chunking documents

from dataclasses import dataclass
from pathlib import Path

DOCS = Path(__file__).with_name("docs")


@dataclass
class Chunk:
    source: str   # the file the chunk comes from
    heading: str  # the section it belongs to
    text: str     # what gets embedded and shown to the model


def chunk_markdown(path: Path, max_chars: int = 800) -> list[Chunk]:
    """One chunk per '## ' section; long sections are split at paragraph breaks."""
    title, *sections = path.read_text(encoding="utf-8").split("\n## ")
    title = title.strip().removeprefix("# ").splitlines()[0]
    chunks = []
    for section in sections:
        heading, _, body = section.partition("\n")
        piece = ""
        for paragraph in body.strip().split("\n\n"):
            if piece and len(piece) + len(paragraph) > max_chars:
                chunks.append(Chunk(path.name, heading, f"{title} > {heading}\n{piece.strip()}"))
                piece = ""
            piece += paragraph + "\n\n"
        chunks.append(Chunk(path.name, heading, f"{title} > {heading}\n{piece.strip()}"))  # title + heading: context
    return chunks


if __name__ == "__main__":
    chunks = [c for file in sorted(DOCS.glob("*.md")) for c in chunk_markdown(file)]
    print(f"{len(chunks)} chunks from {len(list(DOCS.glob('*.md')))} files, "
          f"{min(len(c.text) for c in chunks)} to {max(len(c.text) for c in chunks)} characters")
    for c in chunks[:4]:
        print(f"  {c.source:<12} {c.heading:<38} {len(c.text):>4} chars")
    small = chunk_markdown(DOCS / "repairs.md", max_chars=250)  # a smaller limit splits long sections
    print(f"repairs.md: {len(chunk_markdown(DOCS / 'repairs.md'))} chunks with max_chars=800, "
          f"{len(small)} with max_chars=250")
    print("\nOne chunk, as the model will see it:\n" + chunks[10].text)
