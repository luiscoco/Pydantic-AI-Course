# Prompt #239 - choosing the model from configuration
# Run: "Recommend a bike for a 10 km city commute." three times: APP_MODEL=test, the default, and an OpenAI model

from dotenv import load_dotenv
from pydantic_ai import Agent

from p238_settings import Settings

load_dotenv()  # pydantic-settings does not copy .env into os.environ, and the providers read their keys there

settings = Settings()
agent = Agent(settings.model, model_settings={"max_tokens": settings.max_tokens}, instructions=(
    "You are the assistant of Ridgeway Cycles, a bike shop. Answer in one sentence."))

if __name__ == "__main__":
    result = agent.run_sync("Recommend a bike for a 10 km city commute.")
    print(f"[{settings.environment}] {agent.model.model_name}: {result.output}")
