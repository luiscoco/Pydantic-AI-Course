# Prompt #31 - model_json_schema

import json
from typing import Literal

from pydantic import BaseModel, Field


class Recipe(BaseModel):
    """A simple cooking recipe."""

    name: str = Field(description="Name of the dish")
    minutes: int = Field(gt=0, description="Total cooking time")
    level: Literal["easy", "medium", "hard"] = "easy"


# This JSON Schema is what Pydantic AI sends to the model with output_type=Recipe.
print(json.dumps(Recipe.model_json_schema(), indent=2))
