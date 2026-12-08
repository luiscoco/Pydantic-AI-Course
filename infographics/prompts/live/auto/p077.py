from pydantic_ai import Agent

M = "anthropic:claude-haiku-5-5"
asks = [(int, "How many legs does a spider have?"),
        (bool, "Is 17 a prime number?"),
        (list[str], "Name the 3 primary colours.")]
for t, q in asks:
    r = Agent(M, output_type=t).run_sync(q)
    print(t, "->", repr(r.output))

