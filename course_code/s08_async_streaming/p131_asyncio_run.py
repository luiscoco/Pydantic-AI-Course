# Prompt #131 - asyncio.run
# No model call: what calling an async function really returns

import asyncio


async def greet(name: str) -> str:
    await asyncio.sleep(0.1)
    return f"Hello, {name}!"


result = greet("Ana")  # calling it does NOT run it...
print("1. greet('Ana') returned:", result)  # ...it returns a coroutine object
result.close()  # we never ran it; close it to tidy up

print("2. asyncio.run(greet('Ana')):", asyncio.run(greet("Ana")))  # runs it to the end


async def main() -> None:
    # inside async code, use await, never asyncio.run
    print("3. await inside main():", await greet("Ben"))


asyncio.run(main())  # the usual pattern: one asyncio.run at the bottom of the script
