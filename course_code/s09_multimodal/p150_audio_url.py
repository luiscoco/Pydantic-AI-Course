# Prompt #150 - AudioUrl
# Run prompt: a voicemail (WAV) turned into a CallBack model, with an OpenAI audio model

from dotenv import load_dotenv
from pydantic import BaseModel
from pydantic_ai import Agent, AudioUrl

load_dotenv()  # reads OPENAI_API_KEY from the .env file in the course folder


class CallBack(BaseModel):
    caller: str
    company: str
    reason: str
    phone: str
    call_back_before: str


# Claude does not accept audio, so this lesson uses OpenAI's audio model (Chat Completions API)
agent = Agent("openai-chat:gpt-audio-1.5", output_type=CallBack)

voicemail = AudioUrl("https://raw.githubusercontent.com/luiscoco/Pydantic-AI-Course/main/"
                     "course_code/s09_multimodal/files/voicemail.wav")
result = agent.run_sync(["Who called me, and what do I need to do?", voicemail])

for field, value in result.output:
    print(f"{field:<16} {value}")
