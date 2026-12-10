# Prompt #191 - MCPToolset with a server URL (Streamable HTTP)
# Run prompt: "In the pydantic/pydantic-ai repository, what is MCPToolset and which transports can it use?"

from dotenv import load_dotenv
from pydantic_ai import Agent, ToolCallPart
from pydantic_ai.mcp import MCPToolset

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

# DeepWiki: a free public MCP server that answers questions about GitHub repositories (no key needed)
deepwiki = MCPToolset("https://mcp.deepwiki.com/mcp")

agent = Agent("anthropic:claude-haiku-5-5", toolsets=[deepwiki],
              instructions="Answer in at most three sentences.")

result = agent.run_sync("In the pydantic/pydantic-ai repository, what is MCPToolset and "
                        "which transports can it use?")
for message in result.new_messages():
    for part in message.parts:
        if isinstance(part, ToolCallPart):
            print(f"tool call: {part.tool_name}({part.args})")
print(result.output)
print(f"requests: {result.usage.requests}, tokens: {result.usage.total_tokens}")
