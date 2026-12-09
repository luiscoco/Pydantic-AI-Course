# Prompt #80 - viewing the tool schema
# No model call: this prints exactly what the model is sent about the tool.

import json
from typing import Literal

from pydantic_ai import Tool


def shipping_cost(weight: float, distance: float,
                  speed: Literal["standard", "express"] = "standard") -> str:
    """Price of shipping one parcel.

    Args:
        weight: Parcel weight in grams.
        distance: Distance in kilometres.
        speed: Delivery speed.
    """
    return "..."


tool_def = Tool(shipping_cost).tool_def
print("name:       ", tool_def.name)
print("description:", tool_def.description)
print(json.dumps(tool_def.parameters_json_schema, indent=2))
