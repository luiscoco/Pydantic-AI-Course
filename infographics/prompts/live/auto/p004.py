from typing import Literal, Optional, Union

def find(id: int) -> str | None:   # may return None
    return "Ana" if id == 1 else None

nick: Optional[str] = None          # = str | None
value: Union[int, str] = "42"       # = int | str
size: Literal["S", "M", "L"] = "M"  # fixed choices

print(find(1), find(2), size)

