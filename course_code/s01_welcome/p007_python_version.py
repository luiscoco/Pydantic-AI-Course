# Prompt #7 - Checking your Python version
# No API key needed.

import sys

print("Python", sys.version.split()[0])

if sys.version_info >= (3, 10):
    print("OK: Pydantic AI needs Python 3.10 or newer.")
else:
    print("Too old: install Python 3.10 or newer (Lecture 5).")
