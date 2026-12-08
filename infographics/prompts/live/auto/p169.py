from pydantic_ai import Agent, BinaryContent, ImageUrl

agent = Agent("anthropic:claude-haiku-5-5")

photo = ImageUrl(url="https://upload.wikimedia.org/wikipedia/commons/3/3a/Cat03.jpg")
r1 = agent.run_sync(["What is in this photo?", photo])

pdf = BinaryContent.from_path("invoice.pdf")
r2 = agent.run_sync(["What is the invoice total?", pdf])
print(r2.output)

