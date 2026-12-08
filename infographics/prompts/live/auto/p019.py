from pydantic import BaseModel, Field

class Trip(BaseModel):
    city: str = Field(description="City to visit")
    days: int = Field(gt=0, description="Length in days")

schema = Trip.model_json_schema()
for name, prop in schema["properties"].items():
    print(name, prop["type"], "|", prop["description"])
print("required:", schema["required"])

