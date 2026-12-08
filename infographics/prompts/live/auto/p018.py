from pydantic import BaseModel

class Pet(BaseModel):
    name: str
    age: int

pet = Pet(name="Rex", age=3)
print(pet.model_dump())
print(pet.model_dump_json())

back = Pet.model_validate({"name": "Mia", "age": "2"})
print(back)
again = Pet.model_validate_json('{"name":"Bo","age":1}')
print(again.age)

