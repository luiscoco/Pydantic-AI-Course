# Prompt #203 - cosine similarity
# Run prompt: "How do I get my money back?"

import math

from p202_create_embeddings import embedder


def cosine(a: list[float], b: list[float]) -> float:
    """1.0 = same direction (same meaning), around 0 = unrelated."""
    dot = sum(x * y for x, y in zip(a, b))
    return dot / (math.sqrt(sum(x * x for x in a)) * math.sqrt(sum(y * y for y in b)))


if __name__ == "__main__":
    sentences = ["We refund the full price within 14 days.",
                 "Bikes arrive in 3 to 5 working days.",
                 "Our workshop services any brand of bike.",
                 "You can pay in 3, 6 or 12 monthly instalments."]
    question = "How do I get my money back?"  # shares no important word with the refund sentence

    docs = embedder.embed_documents_sync(sentences).embeddings
    query = embedder.embed_query_sync(question).embeddings[0]

    print(question)
    for score, text in sorted(((cosine(query, d), s) for d, s in zip(docs, sentences)), reverse=True):
        print(f"  {score:.3f}  {text}")
