# Prompt #223 - Case and Dataset
# Run: seven customer emails, each with the category a person would choose, saved as triage_cases.yaml

from pathlib import Path

from pydantic_evals import Case, Dataset

cases = [
    Case(name="return", inputs="I want to return my helmet, it doesn't fit.", expected_output="refund"),
    Case(name="late", inputs="My order RC-1002 still hasn't arrived.", expected_output="delivery"),
    Case(name="brakes", inputs="My brakes squeak since last week, can you look at them?", expected_output="repair"),
    Case(name="gloves", inputs="Do you sell gloves?", expected_output="other"),
    Case(name="charged twice", inputs="I was charged twice for order RC-1001, fix this now!",
         expected_output="refund", metadata={"difficulty": "medium"}),
    Case(name="chain", inputs="The chain came off and the derailleur looks bent.", expected_output="repair"),
    Case(name="broken wheel", inputs="My new bike arrived yesterday with a broken wheel.",
         expected_output="refund", metadata={"difficulty": "hard"}),  # a person could say repair, too
]
dataset = Dataset[str, str, dict](name="triage", cases=cases)  # inputs, output and metadata types

if __name__ == "__main__":
    path = Path(__file__).parent / "triage_cases.yaml"
    dataset.to_file(path)  # a dataset is data: save it, review it, add cases from real emails
    print(f"{len(dataset.cases)} cases saved to {path.name}\n")
    print("\n".join(path.read_text(encoding="utf-8").splitlines()[:13]))
    loaded = Dataset[str, str, dict].from_file(path)
    print(f"... loaded again: {[c.name for c in loaded.cases]}")
