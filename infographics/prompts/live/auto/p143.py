from dataclasses import dataclass
from pydantic_settings import BaseSettings, SettingsConfigDict

class Settings(BaseSettings):
    model_config = SettingsConfigDict(env_file=".env")
    weather_api_key: str              # required
    db_path: str = "app.db"           # optional

@dataclass
class Deps:
    settings: Settings

deps = Deps(settings=Settings())   # fails here if no key

