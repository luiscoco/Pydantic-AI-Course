# Prompt #202 - creating embeddings
# Needs: Ollama running and "ollama pull nomic-embed-text" done once (about 270 MB)

from pydantic_ai import Embedder
from pydantic_ai.embeddings.openai import OpenAIEmbeddingModel
from pydantic_ai.providers.ollama import OllamaProvider

# A small local embedding model in Ollama: free, and your documents never leave your computer
embedder = Embedder(OpenAIEmbeddingModel("nomic-embed-text",
                                         provider=OllamaProvider(base_url="http://localhost:11434/v1")))
# Or a cloud model (needs OPENAI_API_KEY in .env):  embedder = Embedder("openai:text-embedding-3-small")

if __name__ == "__main__":  # the next prompts import `embedder` without running this demo
    sentences = ["We refund the full price within 14 days.",
                 "Bikes arrive in 3 to 5 working days.",
                 "Our workshop services any brand of bike."]
    result = embedder.embed_documents_sync(sentences)  # one call, one vector per text

    print(f"model: {result.model_name}, tokens: {result.usage.input_tokens}")
    for text, vector in zip(result.inputs, result.embeddings):
        print(f"{len(vector)} numbers {[round(x, 3) for x in vector[:4]]}...  <- {text}")
