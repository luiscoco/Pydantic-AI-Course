# Prompt #151 - VideoUrl
# Run prompt: "Describe what happens in the first minute of this video." (Gemini only)

from dotenv import load_dotenv
from pydantic_ai import Agent, VideoUrl

load_dotenv()  # reads GOOGLE_API_KEY from the .env file in the course folder

# Video input needs a Gemini model: Claude and OpenAI raise NotImplementedError for VideoUrl
agent = Agent("google:gemini-3.8-flash", instructions="Answer in three short sentences.")

video = VideoUrl("https://www.youtube.com/watch?v=aqz-KE-bpKQ")  # "Big Buck Bunny", Blender Foundation
result = agent.run_sync(["Describe what happens in the first minute of this video.", video])

print(result.output)
print("input tokens:", result.usage.input_tokens)
