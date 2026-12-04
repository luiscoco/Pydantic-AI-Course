# Prompt #30 - model_validate_json

from pydantic import BaseModel, ValidationError


class Weather(BaseModel):
    city: str
    celsius: float
    sunny: bool


# Raw JSON text: from a file, an API... or an LLM answer.
raw = '{"city": "Seville", "celsius": "31.5", "sunny": true}'

weather = Weather.model_validate_json(raw)  # parse + validate in one step
print(weather)

# Broken JSON is a ValidationError too, not a crash somewhere later.
try:
    Weather.model_validate_json('{"city": "Oslo", "celsius": 4')
except ValidationError as error:
    print(error.errors()[0]["msg"])
