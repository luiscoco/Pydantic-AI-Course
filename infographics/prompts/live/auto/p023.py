import asyncio, time

async def task(name: str, seconds: float) -> str:
    await asyncio.sleep(seconds)   # waits without blocking
    return f"{name} done"

async def main():
    start = time.perf_counter()
    results = await asyncio.gather(task("A", 1), task("B", 1))
    print(results)
    print(f"took {time.perf_counter() - start:.1f}s")

asyncio.run(main())

