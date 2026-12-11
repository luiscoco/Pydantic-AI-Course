# Prompt #238 - settings with pydantic-settings
# Run: the settings read from .env and the environment, then two bad values

import os
from typing import Literal

from pydantic import Field, SecretStr, ValidationError
from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    model_config = SettingsConfigDict(env_prefix="APP_", env_file=".env", extra="ignore")

    environment: Literal["development", "production"] = "development"  # APP_ENVIRONMENT
    model: str = "anthropic:claude-haiku-5-5"  # APP_MODEL
    max_tokens: int = Field(default=400, gt=0, le=4000)  # APP_MAX_TOKENS
    anthropic_api_key: SecretStr = Field(validation_alias="ANTHROPIC_API_KEY")  # the usual name, no prefix


if __name__ == "__main__":
    settings = Settings()  # reads environment variables, then .env for anything not set
    print(settings)
    print(f"key starts with {settings.anthropic_api_key.get_secret_value()[:7]}...")

    os.environ["APP_ENVIRONMENT"] = "production"  # what a server sets, instead of editing code
    print(f"\nAPP_ENVIRONMENT=production -> {Settings().environment}")

    for name, value in [("APP_MAX_TOKENS", "lots"), ("APP_ENVIRONMENT", "staging")]:
        os.environ[name] = value
        try:
            Settings()
        except ValidationError as e:  # a wrong setting stops the app at startup, not at the first request
            print(f"{name}={value} -> {e.errors()[0]['msg']}")
        os.environ[name] = "400" if name == "APP_MAX_TOKENS" else "production"
