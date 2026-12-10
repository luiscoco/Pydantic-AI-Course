# Prompt #130 - async def and await
# No model call: two slow jobs, first one after the other, then at the same time

import asyncio
import time

start = time.perf_counter()


def log(msg: str) -> None:
    print(f"{time.perf_counter() - start:4.1f}s  {msg}")


async def boil_water() -> str:  # "async def" makes a coroutine function
    log("kettle on")
    await asyncio.sleep(2)  # await = "wait here, and let other work run meanwhile"
    log("water boiled")
    return "hot water"


async def make_toast() -> str:
    log("toast in")
    await asyncio.sleep(1)
    log("toast ready")
    return "toast"


async def one_after_the_other() -> None:
    await boil_water()
    await make_toast()  # starts only when the water is done


async def at_the_same_time() -> None:
    water, toast = await asyncio.gather(boil_water(), make_toast())  # both start now
    log(f"breakfast: {water} + {toast}")


asyncio.run(one_after_the_other())
print("---")
start = time.perf_counter()
asyncio.run(at_the_same_time())
