# Course content for "Pydantic AI - Course.docx".
#
# Sections: each lecture is ,@('Lecture title', minutes, @('concept 1', 'concept 2', ...)).
#           Lectures are numbered 1..120 and concepts (prompts) #1..#250 automatically, in order.
# Lessons:  the written lecture scripts. 'n' is the lecture number.
# After a change, run:  pwsh -File _course_doc\build_course.ps1
#
# Block types:
#   prompt    @{ t='prompt'; k=1; learn='...'; label='file.py'; code=@'...'@; run='...'; output=@'...'@ }
#             k = which concept of this lecture (1, 2, ...). label/run/output are optional.
#   h2        @{ t='h2'; x='Heading' }
#   p         @{ t='p'; x='Text with **bold** and `code`' }
#   bullets   @{ t='bullets'; items=@('one','two') }
#   steps     @{ t='steps'; items=@('first','second') }        # numbered list
#   code      @{ t='code'; label='file.py'; x=@'...'@ }
#   table     @{ t='table'; widths=@(dxa,...); rows=@(,@('header',...) ,@('cell',...)) }   # widths sum to 9026
#   callout   @{ t='callout'; kind='idea|tip|warn'; title='Title'; lines=@('...') }
# Inside @( ... ) every row/lecture array needs a leading comma, or PowerShell flattens it.

$Course = @{
    Title    = 'Pydantic AI Masterclass: The 250-Prompt Method'
    Subtitle = 'Master Pydantic AI in 250 prompts: agents, tools, structured output, multi-agent, MCP, RAG, testing and deployment'
    PromptTarget = 250

    Intro = @(
        'Pydantic AI is a Python library for building applications on top of large language models (LLMs) such as Claude, GPT and Gemini. It is made by the team behind Pydantic, the data-validation library, and it brings the same idea to AI: clear Python types, validated data, and code that is easy to read and test.'
        'The course goes from zero to production in 120 short lectures. Each section ends with a small project, and the course ends with a capstone project that is tested, evaluated and deployed.'
    )

    Method = @(
        'Every concept, feature and capability of Pydantic AI is taught as one numbered **prompt unit**. There are **250 units**, about two per lecture. Each unit has three parts:'
    )
    MethodParts = @(
        ,@('Learn prompt', 'What the student asks an AI assistant (Claude, ChatGPT...) to understand the concept. Students learn to learn with AI.')
        ,@('Code snippet', 'The smallest working code that shows the concept. Students type it and run it.')
        ,@('Run prompt', 'The prompt the agent in the snippet receives, chosen so the concept becomes visible in the output.')
    )

    # Udemy landing page: "What you'll learn" (Udemy asks for at least 4)
    Outcomes = @(
        'Build AI agents in Python with Pydantic AI, from your first prompt to production.'
        'Learn every concept with the 250-Prompt Method: one prompt and one code snippet per concept.'
        'Get reliable, validated structured data from LLMs using Pydantic models.'
        'Give agents tools, dependencies and memory so they can work with real APIs and databases.'
        'Stream responses, run agents asynchronously, and control errors, retries and costs.'
        'Build multi-agent systems and graphs, and connect agents to other systems with MCP and A2A.'
        'Build RAG applications that answer questions from your own documents.'
        'Test, evaluate, monitor and deploy agents with TestModel, Pydantic Evals, Logfire, FastAPI and Docker.'
    )
    Requirements = @(
        'Basic Python: variables, functions, lists and dictionaries.'
        'A computer with Windows, macOS or Linux, and an internet connection.'
        'An API key from one LLM provider (a few dollars of credit is enough), or free local models with Ollama.'
    )
    Audience = @(
        'Python developers who want to build AI agents and LLM features.'
        'Backend and data engineers adding AI to existing applications.'
        'Developers coming from LangChain or raw provider SDKs who want a simpler, type-safe approach.'
        'Learners who like short, practical units they can repeat with an AI assistant.'
    )

    Sections = @(
        @{ title = 'Welcome and Setup'; goal = 'Understand what agents are and get a working environment.'; lectures = @(
            ,@('Welcome: what you will build in this course', 4, @('Demo: an agent that answers with structured data'))
            ,@('What is Pydantic AI and why it exists', 6, @('Pydantic AI in one example: model, instructions and output', 'The ecosystem: Pydantic, Logfire, Evals and Graph'))
            ,@('How LLMs and agents work, in plain words', 8, @('What one LLM call is: prompt in, text out', 'The agent loop: model, tools, repeat'))
            ,@('Pydantic AI compared with other frameworks', 6, @('The same task with a raw SDK and with Pydantic AI'))
            ,@('Installing Python and VS Code', 5, @('Checking your Python version'))
            ,@('Virtual environments and installing Pydantic AI', 6, @('Creating and activating a virtual environment', 'Installing pydantic-ai and pydantic-ai-slim'))
            ,@('API keys and keeping them safe', 6, @('An API key as an environment variable', 'Loading API keys from a .env file'))
            ,@('Course resources and how to get help', 3, @('Asking an AI assistant to explain Pydantic AI code'))
        ) }
        @{ title = 'Pydantic Crash Course'; goal = 'Learn the Pydantic features that Pydantic AI is built on.'; lectures = @(
            ,@('Type hints recap: why types matter for AI', 6, @('Type hints on variables and functions', 'list, dict and Optional type hints'))
            ,@('Your first BaseModel', 6, @('Defining a BaseModel', 'Creating and reading a model instance'))
            ,@('Validation and validation errors', 7, @('Automatic type conversion', 'Catching ValidationError'))
            ,@('Field: defaults, descriptions and constraints', 7, @('Default values and Field()', 'Constraints: gt, le and max_length', 'Field descriptions'))
            ,@('Nested models and lists', 7, @('Nested models', 'Lists of models'))
            ,@('Optional, Literal and Enum', 7, @('Optional fields', 'Literal choices', 'Enum fields'))
            ,@('Custom validators', 8, @('field_validator', 'model_validator'))
            ,@('JSON Schema and serialization', 7, @('model_dump and model_dump_json', 'model_validate_json', 'model_json_schema'))
        ) }
        @{ title = 'Your First Agents'; goal = 'Create agents, give them instructions and choose models.'; lectures = @(
            ,@('Your first agent', 6, @('Creating an Agent with a model string', 'run_sync and result.output'))
            ,@('Understanding the result object', 6, @('result.usage', 'result.all_messages()'))
            ,@('Instructions: giving the agent a role', 7, @('Static instructions', 'Instructions that control the answer style'))
            ,@('Instructions vs system prompts', 6, @('The system_prompt parameter', 'How instructions and system prompts behave with history'))
            ,@('Dynamic instructions with decorators', 7, @('The @agent.instructions decorator', 'Instructions with the current date'))
            ,@('Model settings: thinking effort and max tokens', 7, @('thinking effort', 'max_tokens', 'Settings per agent vs per run'))
            ,@('Switching providers with one line', 7, @('OpenAI model strings', 'Google Gemini model strings', 'Model and provider objects'))
            ,@('Running local models with Ollama', 8, @('Running a model in Ollama', 'Connecting Pydantic AI to Ollama'))
            ,@('Tokens, usage and cost', 7, @('Reading request and response tokens', 'Estimating the cost of a run'))
        ) }
        @{ title = 'Structured Output'; goal = 'Get validated Python objects back instead of plain text.'; lectures = @(
            ,@('Why structured output matters', 5, @('Plain text vs structured output'))
            ,@('Simple output types: int, bool and list', 6, @('output_type=int', 'output_type=bool', 'output_type=list[str]'))
            ,@('Returning a Pydantic model', 8, @('A BaseModel as output_type', 'Using the typed result in your code'))
            ,@('Field descriptions guide the model', 7, @('Field descriptions as instructions', 'Docstrings on output models'))
            ,@('Lists of objects and nested outputs', 7, @('list[Model] as output', 'Nested model output'))
            ,@('Union outputs: success or failure types', 8, @('A union of two output models', 'A failure type for "I cannot answer"', 'Text or data: a union with str'))
            ,@('Output validators and ModelRetry', 8, @('@agent.output_validator', 'Raising ModelRetry'))
            ,@('Output modes: tool, native and prompted output', 8, @('ToolOutput', 'NativeOutput', 'PromptedOutput'))
            ,@('Output functions', 7, @('A function as output_type', 'Output functions with RunContext'))
            ,@('Project: invoice data extractor', 10, @('Extracting invoice header data', 'Extracting invoice line items', 'Validating invoice totals'))
        ) }
        @{ title = 'Tools'; goal = 'Let agents call your Python functions and external APIs.'; lectures = @(
            ,@('What tools are and how the model uses them', 6, @('What a tool call looks like in the messages'))
            ,@('Your first tool with tool_plain', 7, @('@agent.tool_plain', 'A tool that returns data'))
            ,@('Docstrings and type hints become the tool schema', 7, @('Docstrings as tool descriptions', 'Parameter descriptions in docstrings', 'Viewing the tool schema'))
            ,@('Tools with RunContext', 7, @('@agent.tool with RunContext', 'Reading ctx.retry and ctx.usage'))
            ,@('Tools with several parameters and Pydantic arguments', 7, @('Tools with several parameters', 'A Pydantic model as a tool argument'))
            ,@('Registering tools with the Tool class', 6, @('Passing tools=[...] to the Agent', 'Tool() with a custom name and description'))
            ,@('Tool retries', 7, @('ModelRetry inside a tool', 'The retries setting for tools'))
            ,@('Dynamic tools with prepare', 7, @('A prepare function that hides a tool', 'A prepare function that changes a tool definition'))
            ,@('Toolsets: grouping and reusing tools', 8, @('FunctionToolset', 'Combining toolsets', 'Prefixed and filtered toolsets'))
            ,@('Built-in tools: web search and code execution', 8, @('WebSearchTool', 'CodeExecutionTool'))
            ,@('Ready-made search tools', 6, @('DuckDuckGo search tool', 'Tavily search tool'))
            ,@('Project: assistant that calls real APIs', 10, @('A weather API tool', 'A currency API tool', 'One assistant with both tools'))
        ) }
        @{ title = 'Dependencies'; goal = 'Pass data, clients and connections into agents safely.'; lectures = @(
            ,@('The problem: getting data into tools', 5, @('Why global variables in tools are a bad idea'))
            ,@('deps_type and RunContext.deps', 7, @('deps_type', 'ctx.deps inside a tool', 'Passing deps= to run'))
            ,@('Dataclasses as dependency containers', 7, @('A dataclass with several dependencies', 'Type checking dependencies in your editor'))
            ,@('Using dependencies in instructions', 6, @('Dynamic instructions that read ctx.deps', 'Personalized answers with user data'))
            ,@('Injecting an HTTP client and a database', 8, @('Injecting an httpx client', 'Injecting a database connection'))
            ,@('Overriding dependencies', 6, @('agent.override(deps=...)'))
            ,@('Project: customer support agent with a database', 10, @('Looking up a customer', 'A support answer as structured output', 'Escalating to a human'))
        ) }
        @{ title = 'Conversations and Memory'; goal = 'Build multi-turn chats and store their history.'; lectures = @(
            ,@('How message history works', 6, @('Agents forget between runs'))
            ,@('Multi-turn chat with message_history', 7, @('Passing message_history', 'A follow-up question that uses the first answer'))
            ,@('all_messages vs new_messages', 6, @('all_messages()', 'new_messages()'))
            ,@('Building a terminal chatbot', 8, @('A chat loop with input()', 'Ending the chat cleanly'))
            ,@('Saving and loading conversations as JSON', 8, @('Saving messages as JSON', 'Loading messages with ModelMessagesTypeAdapter'))
            ,@('Storing history in SQLite', 8, @('Saving a conversation in SQLite', 'Loading a conversation by ID'))
            ,@('History processors: trimming long chats', 8, @('A history processor that keeps the last N messages', 'Summarizing old messages with a cheaper model'))
            ,@('Inside a message: parts and roles', 6, @('ModelRequest and ModelResponse', 'Message parts: text, tool call and tool return'))
        ) }
        @{ title = 'Async, Streaming and Iteration'; goal = 'Run agents concurrently and show answers as they arrive.'; lectures = @(
            ,@('Async Python in a few minutes', 8, @('async def and await', 'asyncio.run'))
            ,@('Running agents with asyncio', 6, @('await agent.run', 'Async tools'))
            ,@('Running agents concurrently', 7, @('Several runs with asyncio.gather', 'Limiting concurrency with a semaphore'))
            ,@('Streaming text with run_stream', 7, @('run_stream and stream_text', 'Streaming deltas vs full text'))
            ,@('Streaming structured output', 7, @('Streaming a Pydantic model', 'Partial validation while streaming'))
            ,@('Event streams: watching tool calls live', 7, @('Streaming run events', 'Showing tool calls as they happen'))
            ,@('Stepping through a run with agent.iter', 7, @('agent.iter', 'Inspecting each node of a run'))
            ,@('Project: streaming terminal chat with Rich', 8, @('Streaming Markdown with Rich', 'A live chat screen in the terminal'))
        ) }
        @{ title = 'Multimodal Input and Reasoning'; goal = 'Send images, documents and audio, and use reasoning models.'; lectures = @(
            ,@('Sending images to an agent', 7, @('ImageUrl', 'A local image with BinaryContent'))
            ,@('Reading PDFs and documents', 7, @('DocumentUrl', 'A local PDF with BinaryContent'))
            ,@('Audio and video input', 6, @('AudioUrl', 'VideoUrl'))
            ,@('Thinking and reasoning settings', 7, @('Turning on thinking in model settings', 'Reading thinking parts'))
            ,@('Project: from receipt photo to expense record', 9, @('Receipt photo to an Expense model', 'Saving expenses to CSV'))
        ) }
        @{ title = 'Reliability and Control'; goal = 'Handle errors, limit costs and keep a human in the loop.'; lectures = @(
            ,@('Errors you will meet and how to handle them', 7, @('UnexpectedModelBehavior', 'ModelHTTPError', 'capture_run_messages for debugging'))
            ,@('Retries: agent, tool and output', 6, @('Agent-level retries', 'Output retries'))
            ,@('HTTP retries and rate limits', 6, @('Retrying on rate limits', 'Respecting Retry-After headers'))
            ,@('FallbackModel: switching provider on failure', 6, @('FallbackModel with two providers', 'Choosing which errors trigger a fallback'))
            ,@('Usage limits to control cost', 6, @('request_limit', 'Token limits with UsageLimits'))
            ,@('Human in the loop: tools that need approval', 9, @('Tools that require approval', 'DeferredToolRequests output', 'Resuming a run after approval'))
        ) }
        @{ title = 'Multi-Agent Systems and Graphs'; goal = 'Combine several agents and control complex flows.'; lectures = @(
            ,@('When one agent is not enough', 5, @('One agent or several: a decision checklist'))
            ,@('Agent delegation: an agent as a tool', 8, @('Calling an agent inside a tool', 'Structured output from the delegate agent'))
            ,@('Sharing usage and dependencies between agents', 7, @('Passing usage=ctx.usage', 'Passing dependencies to a delegate agent'))
            ,@('Programmatic hand-off', 8, @('Agent A, then agent B, in code', 'Passing message history between agents'))
            ,@('The router pattern', 7, @('A router agent that returns a route', 'Dispatching to specialist agents'))
            ,@('Introduction to pydantic-graph', 8, @('Nodes and End', 'Running a graph'))
            ,@('Building a graph with state', 9, @('Graph state', 'An agent inside a graph node', 'Persisting graph state'))
            ,@('Project: a research team of agents', 10, @('The planner agent', 'The researcher agent with web search', 'The writer agent', 'Orchestrating the team'))
        ) }
        @{ title = 'MCP and Agent Protocols'; goal = 'Connect agents to external tools and to each other.'; lectures = @(
            ,@('What MCP is and why it matters', 6, @('MCP servers, clients and tools'))
            ,@('Connecting to a local MCP server', 7, @('MCPToolset with a local server (stdio)', 'An MCP server as a toolset'))
            ,@('Remote MCP servers over HTTP', 7, @('MCPToolset with a server URL (Streamable HTTP)', 'Tool prefixes to avoid name clashes'))
            ,@('Building your own MCP server with FastMCP', 8, @('A FastMCP server with one tool', 'A Pydantic AI agent inside an MCP tool'))
            ,@('Agent-to-Agent (A2A) protocol', 7, @('Exposing an agent with agent_to_a2a()', 'Calling an A2A agent'))
            ,@('AG-UI: connecting agents to frontends', 7, @('Exposing an agent with AGUIAdapter', 'Sharing state with the frontend'))
            ,@('Project: agent with your own MCP server', 9, @('A notes MCP server', 'An agent that uses the notes server'))
        ) }
        @{ title = 'RAG: Chat with Your Documents'; goal = 'Answer questions from your own data, with sources.'; lectures = @(
            ,@('RAG explained', 6, @('RAG without vectors: a keyword search tool'))
            ,@('Embeddings and vector search', 8, @('Creating embeddings', 'Cosine similarity'))
            ,@('Storing documents in a vector database', 9, @('Chunking documents', 'Storing vectors in a database', 'Finding the nearest chunks'))
            ,@('Retrieval as a tool', 8, @('A retrieve tool', 'Limiting the retrieved context'))
            ,@('Answers with citations', 7, @('An answer model with sources', 'Checking that the sources exist'))
            ,@('Project: chat with your documents', 10, @('Indexing a folder of documents', 'Chatting with your documents', 'Answers with page numbers'))
        ) }
        @{ title = 'Testing, Evals and Observability'; goal = 'Prove your agents work and see what they do.'; lectures = @(
            ,@('Why testing agents is different', 5, @('Non-deterministic output: what to test'))
            ,@('Fast tests with TestModel', 7, @('TestModel', 'TestModel calling all tools'))
            ,@('Scripted tests with FunctionModel', 8, @('FunctionModel', 'Scripting a tool call with FunctionModel'))
            ,@('Agent.override and blocking real model calls', 6, @('agent.override(model=...)', 'Blocking real model requests in tests'))
            ,@('Organizing agent tests with pytest', 7, @('A pytest fixture for an agent', 'Asserting on messages'))
            ,@('Pydantic Evals: datasets and cases', 8, @('Case and Dataset', 'Running an evaluation'))
            ,@('Evaluators and LLM as a judge', 8, @('A custom evaluator', 'LLMJudge'))
            ,@('Tracing agents with Logfire', 8, @('Instrumenting Pydantic AI with Logfire', 'Reading a trace'))
            ,@('OpenTelemetry and other backends', 5, @('Sending traces to another OpenTelemetry backend'))
        ) }
        @{ title = 'Production and Capstone Project'; goal = 'Ship an agent as a real service, then build the capstone.'; lectures = @(
            ,@('Serving an agent with FastAPI', 8, @('A FastAPI endpoint that runs an agent', 'Request and response models'))
            ,@('Streaming responses over HTTP', 8, @('StreamingResponse with run_stream', 'Server-sent events'))
            ,@('A simple web chat interface', 8, @('A minimal HTML chat page', 'Connecting the page to the API'))
            ,@('Durable execution for long-running agents', 8, @('Why durable execution', 'A durable agent with Temporal'))
            ,@('Configuration, secrets and environments', 6, @('Settings with pydantic-settings', 'Choosing the model from configuration'))
            ,@('Docker and deployment', 9, @('A Dockerfile for the agent API', 'Running the container with environment variables'))
            ,@('Capstone part 1: design', 8, @('Capstone requirements as Pydantic models', 'Capstone agent architecture'))
            ,@('Capstone part 2: build', 12, @('Capstone tools and dependencies', 'Capstone agents and output', 'Capstone API', 'Capstone memory'))
            ,@('Capstone part 3: test, deploy and next steps', 10, @('Capstone tests with TestModel', 'Capstone evals', 'Capstone deployment'))
        ) }
    )

    Lessons = @(

        # ------------------------------------------------------------------ Lecture 1
        @{
            n = 1
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'Goal of this lecture'; lines = @(
                    'Show what Pydantic AI can do in less than 20 lines, explain how every lecture works, and show what students will build by the end of the course.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Hook (30 s): "AI models answer with text. Your code needs data. This course fixes that."'
                    'Run the demo below live and show the output.'
                    'Explain the 250-Prompt Method with the demo as the example.'
                    'Show the course map: what students will build, section by section.'
                    'Tell students: do not worry about understanding every line yet. Each line gets its own lecture.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'What is structured output in Pydantic AI? Show me a tiny example where an agent returns a Pydantic model instead of plain text.'
                   label = 'course_code/s01_welcome/p001_structured_demo.py'
                   code = @'
from pydantic import BaseModel
from pydantic_ai import Agent


# 1. Describe the shape of the answer you want.
class City(BaseModel):
    name: str
    country: str
    population: int
    famous_for: list[str]


# 2. Tell the agent to answer with that shape.
agent = Agent("anthropic:claude-haiku-5-5", output_type=City)

# 3. Run it.
result = agent.run_sync("Tell me about Madrid.")
city = result.output  # a City object, not text

print(city)
print(f"{city.name} has {city.population:,} people.")
print("Top sight:", city.famous_for[0])
'@
                   run = 'Tell me about Madrid.'
                   output = @'
name='Madrid' country='Spain' population=3400000 famous_for=['Prado Museum', 'Royal Palace', 'Retiro Park']
Madrid has 3,400,000 people.
Top sight: Prado Museum
'@ }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'p'; x = 'You need the setup from Lectures 5–7 (or the **Student Setup Guide**) done first. Then, in the VS Code terminal, inside your course folder:' }
                @{ t = 'steps'; items = @(
                    'Activate the environment. You should see `(.venv)` at the start of the line.'
                    'Set your API key (create one at console.anthropic.com, under **API Keys**).'
                    'Optional: hide the Pydantic AI welcome banner.'
                    'Run the lesson file.'
                ) }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment
.venv\Scripts\Activate.ps1

# 2. Set your API key (only for this terminal)
$env:ANTHROPIC_API_KEY = "sk-ant-...your key..."

# 3. Optional: hide the welcome banner
$env:PYDANTIC_AI_NO_BANNER = "1"

# 4. Run the lesson
python course_code\s01_welcome\p001_structured_demo.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('A Pydantic AI banner with a Logfire link', 'Nothing. It is normal on the first run. Step 3 hides it.')
                    ,@('`UserError: Set the ANTHROPIC_API_KEY environment variable`', 'The key is not set in **this** terminal. Repeat step 2.')
                    ,@('`ModuleNotFoundError: No module named ''pydantic_ai''`', 'The environment is not active. Repeat step 1.')
                    ,@('`authentication_error` or `401`', 'The key is wrong or deleted. Create a new key and repeat step 2.')
                    ,@('`Python was not found`', 'See the Student Setup Guide, Step 1.')
                ) }
                @{ t = 'callout'; kind = 'tip'; title = 'Next time'; lines = @(
                    'Every new terminal needs steps 1 and 2 again. In Lecture 7 you will store the key in a `.env` file so step 2 is no longer needed.'
                ) }

                @{ t = 'h2'; x = 'Why this demo matters' }
                @{ t = 'table'; widths = @(4513, 4513); rows = @(
                    ,@('Without Pydantic AI', 'With Pydantic AI')
                    ,@('The model returns a paragraph of text.', 'The model returns a `City` object.')
                    ,@('You must parse the text yourself and hope the format is right.', 'Pydantic **validates** the data. A wrong type is caught and the model is asked to fix it.')
                    ,@('`population` is text like "about 3.4 million".', '`population` is a real `int` you can calculate with.')
                    ,@('Your editor cannot help you.', 'Your editor autocompletes `city.name`, `city.country`...')
                ) }

                @{ t = 'h2'; x = 'How every lecture works: the 250-Prompt Method' }
                @{ t = 'p'; x = 'You just saw **Prompt #1**. Every concept in this course follows the same three steps:' }
                @{ t = 'steps'; items = @(
                    '**Learn prompt:** ask your AI assistant the question in the purple box. Read the answer.'
                    '**Code snippet:** type the code yourself (do not copy and paste) and run it.'
                    '**Run prompt:** change the run prompt and watch how the output changes.'
                ) }

                @{ t = 'h2'; x = 'What you will build' }
                @{ t = 'table'; widths = @(1300, 7726); rows = @(
                    ,@('Section', 'Project')
                    ,@('4', 'An invoice data extractor that returns validated line items and totals.')
                    ,@('5', 'An assistant that calls real weather and currency APIs.')
                    ,@('6', 'A customer support agent connected to a database.')
                    ,@('8', 'A streaming chat in the terminal.')
                    ,@('9', 'A receipt photo reader that saves expenses to a file.')
                    ,@('11', 'A research team of agents: planner, researcher and writer.')
                    ,@('12', 'Your own MCP server, used by an agent.')
                    ,@('13', 'A chat with your own documents, with sources.')
                    ,@('15', 'A capstone agent: tested, evaluated and deployed with FastAPI and Docker.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Change the run prompt to another city.'
                    '**2.** Add a field `founded_year: int` to `City` and run it again. The model fills the new field without any other change.'
                ) }
            )
        }

        # ------------------------------------------------------------------ Lecture 2
        @{
            n = 2
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Every Pydantic AI agent is built from three parts: a **model** (who thinks), **instructions** (how it behaves) and an **output** type (what shape the answer has). Pydantic AI is one tool in a family built by the Pydantic team.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'The problem (1 min): calling an LLM directly gives you text, and every provider has a different API.'
                    'Prompt #2: build an agent from its three parts and run it.'
                    'Why Pydantic AI exists: the five reasons in the table below.'
                    'Prompt #3: show the ecosystem and where each tool appears in the course.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'Explain the three main parts of a Pydantic AI agent: the model, the instructions and the output type. Use a translator agent as the example.'
                   label = 'course_code/s01_welcome/p002_three_parts.py'
                   code = @'
from pydantic import BaseModel
from pydantic_ai import Agent


class Translation(BaseModel):
    original: str
    spanish: str


agent = Agent(
    "anthropic:claude-haiku-5-5",                       # 1. MODEL
    instructions="You translate English into Spanish.",  # 2. INSTRUCTIONS
    output_type=Translation,                             # 3. OUTPUT
)

result = agent.run_sync("Good morning, how are you?")

print("Original:", result.output.original)
print("Spanish: ", result.output.spanish)
'@
                   run = 'Good morning, how are you?'
                   output = @'
Original: Good morning, how are you?
Spanish:  Buenos días, ¿cómo estás?
'@ }
                @{ t = 'table'; widths = @(2000, 3226, 3800); rows = @(
                    ,@('Part', 'In the code', 'What it decides')
                    ,@('**Model**', '`"anthropic:claude-haiku-5-5"`', 'Which AI does the thinking. Change it in one line.')
                    ,@('**Instructions**', '`instructions="..."`', 'The role and rules the agent always follows.')
                    ,@('**Output**', '`output_type=Translation`', 'The shape of the answer. Pydantic checks it.')
                ) }
                @{ t = 'p'; x = 'Each part gets its own section later: models in Section 3, instructions in Section 3, and output in Section 4.' }

                @{ t = 'h2'; x = 'Why Pydantic AI exists' }
                @{ t = 'table'; widths = @(2800, 6226); rows = @(
                    ,@('Reason', 'What it means for you')
                    ,@('**Built by the Pydantic team**', 'Pydantic is the validation layer used by many AI libraries and SDKs. Pydantic AI uses it directly.')
                    ,@('**Works with many models**', 'Claude, GPT, Gemini, local models and more, with the same code.')
                    ,@('**Type-safe**', 'Your editor knows the type of `result.output` and warns you about mistakes before you run.')
                    ,@('**Just Python**', 'No new language to learn: agents, tools and dependencies are normal Python functions and classes.')
                    ,@('**Ready for production**', 'Testing, evaluation and monitoring tools are part of the same family.')
                ) }

                @{ t = 'prompt'; k = 2
                   learn = 'What are pydantic, pydantic-ai, pydantic-graph, pydantic-evals and logfire? Explain in one sentence each how they work together.'
                   label = 'course_code/s01_welcome/p003_ecosystem.py'
                   code = @'
from importlib.metadata import version

packages = {
    "pydantic": "validates data (the foundation)",
    "pydantic-ai": "builds agents (this course)",
    "pydantic-graph": "controls complex flows (Section 11)",
    "pydantic-evals": "measures agent quality (Section 14)",
    "logfire": "shows what your agent does (Section 14)",
}

for name, job in packages.items():
    print(f"{name:<15} {version(name):<8} -> {job}")
'@
                   output = @'
pydantic        2.14.4   -> validates data (the foundation)
pydantic-ai     2.78.0   -> builds agents (this course)
pydantic-graph  2.78.0   -> controls complex flows (Section 11)
pydantic-evals  2.78.0   -> measures agent quality (Section 14)
logfire         6.1.0    -> shows what your agent does (Section 14)
'@ }
                @{ t = 'p'; x = 'You did not install these one by one: `pip install pydantic-ai` brings the whole family. This script needs **no API key**, because it does not call a model.' }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment
.venv\Scripts\Activate.ps1

# 2. Set your API key (needed for Prompt #2 only)
$env:ANTHROPIC_API_KEY = "sk-ant-...your key..."

# 3. Run the two prompts
python course_code\s01_welcome\p002_three_parts.py
python course_code\s01_welcome\p003_ecosystem.py
'@ }
                @{ t = 'p'; x = 'Problems? See the **If you see / Do this** table in Lecture 1.' }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Change the instructions to translate into French. Do you also need to change the `Translation` class?'
                    '**2.** Add a field `formal: bool` to `Translation` and ask for a formal sentence, then an informal one.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'An agent = **model** + **instructions** + **output type**.'
                    'Pydantic AI exists to make LLM answers typed, validated and easy to test.'
                    'It is part of a family: Pydantic, Pydantic Graph, Pydantic Evals and Logfire.'
                ) }
            )
        }

        # ------------------------------------------------------------------ Lecture 3
        @{
            n = 3
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'An **LLM** is a function: text goes in, text comes out. It cannot do anything else. An **agent** wraps the LLM in a loop: when the model needs something (a calculation, data, an action), it asks for a **tool**, your code runs it, and the result goes back to the model.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'An LLM in one sentence: it predicts the next words for the text you send.'
                    'Prompt #4: one call. Show the two messages: one in, one out.'
                    'What an LLM cannot do alone: roll dice, read your database, check today''s weather.'
                    'Prompt #5: the agent loop with a tool. Show the four messages and two requests.'
                    'Draw the loop on screen (see the diagram table below).'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'Explain in plain words what happens during one call to a large language model. What goes in, what comes out, and what is a token?'
                   label = 'course_code/s01_welcome/p004_one_llm_call.py'
                   code = @'
from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5")

result = agent.run_sync("Complete the sentence: The sky is")

print("Answer:", result.output)
print("Requests to the model:", result.usage.requests)

# Look inside: one message went in, one message came back.
for message in result.all_messages():
    print(f"{message.kind:<9} -> {[part.part_kind for part in message.parts]}")
'@
                   run = 'Complete the sentence: The sky is'
                   output = @'
Answer: The sky is blue.
Requests to the model: 1
request   -> ['user-prompt']
response  -> ['text']
'@ }
                @{ t = 'table'; widths = @(2200, 6826); rows = @(
                    ,@('Message', 'What it is')
                    ,@('`request`', 'What your code sends to the model. Here it holds your prompt (`user-prompt`).')
                    ,@('`response`', 'What the model sends back. Here it holds the answer (`text`).')
                ) }
                @{ t = 'p'; x = 'One prompt in, one text out, **one request**. That is all an LLM does by itself.' }

                @{ t = 'prompt'; k = 2
                   learn = 'What is the difference between an LLM and an AI agent? Explain the agent loop with tools using a dice-rolling example.'
                   label = 'course_code/s01_welcome/p005_agent_loop.py'
                   code = @'
import random

from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5")


@agent.tool_plain
def roll_dice() -> int:
    """Roll a six-sided die."""
    return random.randint(1, 6)


result = agent.run_sync("Roll the dice and tell me the result.")

print("Answer:", result.output)
print("Requests to the model:", result.usage.requests)

# Look inside: the model asked for the tool, got the result, then answered.
for message in result.all_messages():
    print(f"{message.kind:<9} -> {[part.part_kind for part in message.parts]}")
'@
                   run = 'Roll the dice and tell me the result.'
                   output = @'
Answer: I rolled the die and got a 4!
Requests to the model: 2
request   -> ['user-prompt']
response  -> ['tool-call']
request   -> ['tool-return']
response  -> ['text']
'@ }

                @{ t = 'h2'; x = 'The agent loop, step by step' }
                @{ t = 'table'; widths = @(700, 1700, 2000, 4626); rows = @(
                    ,@('#', 'Message', 'Part', 'What happens')
                    ,@('1', '`request`', '`user-prompt`', 'Your code sends the prompt and the list of tools to the model.')
                    ,@('2', '`response`', '`tool-call`', 'The model cannot roll dice, so it asks: "please run `roll_dice`".')
                    ,@('3', '`request`', '`tool-return`', 'Pydantic AI runs your Python function and sends the result back.')
                    ,@('4', '`response`', '`text`', 'The model now has the number and writes the final answer.')
                ) }
                @{ t = 'p'; x = 'That is the whole secret of an agent: **model → tool → model**, repeated until the model has what it needs. Pydantic AI runs this loop for you. **Two requests** this time, so it costs a little more than Prompt #4.' }
                @{ t = 'callout'; kind = 'tip'; title = 'The docstring matters'; lines = @(
                    'The model never sees your code. It only sees the tool name, its parameters and the docstring `"Roll a six-sided die."`. That is how it knows when to use the tool. You will learn more in Section 5.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment
.venv\Scripts\Activate.ps1

# 2. Set your API key
$env:ANTHROPIC_API_KEY = "sk-ant-...your key..."

# 3. Run the two prompts
python course_code\s01_welcome\p004_one_llm_call.py
python course_code\s01_welcome\p005_agent_loop.py
'@ }
                @{ t = 'p'; x = 'Problems? See the **If you see / Do this** table in Lecture 1.' }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Run Prompt #5 several times. The number changes, because your Python code decides it, not the model.'
                    '**2.** Change the run prompt to "What is the capital of France?". How many requests now? Why did the model not call the tool?'
                    '**3.** Change the run prompt to "Roll the dice twice and add the results." Count the tool calls.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'An **LLM** only turns text into text: one request, one response.'
                    'An **agent** adds a loop: the model can ask for **tools**, and Pydantic AI runs them and returns the results.'
                    '`result.all_messages()` shows every step of the loop. `result.usage.requests` shows how many calls were made.'
                ) }
            )
        }

        # ------------------------------------------------------------------ Lecture 4
        @{
            n = 4
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'You can call a model with the provider''s own SDK, with a big framework such as LangChain, or with Pydantic AI. The best way to see the difference is to do **the same task twice**: once with the raw SDK, once with Pydantic AI.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'The three ways to call an LLM from Python: raw SDK, big framework, Pydantic AI.'
                    'Prompt #6: the same task (get a `City` object) with the Anthropic SDK and with Pydantic AI.'
                    'Walk through part A line by line: request, text, parsing. Point at everything that can go wrong.'
                    'Show part B: the same result in three lines.'
                    'The comparison table, and when the raw SDK is still a good choice.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'Compare calling Claude with the raw anthropic SDK and with Pydantic AI when I want a Pydantic model back. What work does Pydantic AI do for me?'
                   label = 'course_code/s01_welcome/p006_raw_sdk_vs_pydantic_ai.py'
                   code = @'
import anthropic
from pydantic import BaseModel
from pydantic_ai import Agent


class City(BaseModel):
    name: str
    country: str
    population: int


PROMPT = "Tell me about Lisbon."

# A) Raw SDK: you build the request, take the text out and parse it yourself.
client = anthropic.Anthropic()
response = client.messages.create(
    model="claude-haiku-5-5",
    max_tokens=300,
    system="Reply ONLY with JSON: name, country, population (a number).",
    messages=[{"role": "user", "content": PROMPT}],
)
text = response.content[0].text
city_a = City.model_validate_json(text)  # fails if the model adds ``` or a sentence
print("Raw SDK:    ", city_a)

# B) Pydantic AI: describe the output once. The answer is already a City.
agent = Agent("anthropic:claude-haiku-5-5", output_type=City)
city_b = agent.run_sync(PROMPT).output
print("Pydantic AI:", city_b)
'@
                   run = 'Tell me about Lisbon.'
                   output = @'
Raw SDK:     name='Lisbon' country='Portugal' population=545000
Pydantic AI: name='Lisbon' country='Portugal' population=545000
'@ }
                @{ t = 'p'; x = 'Same answer, very different amount of work. The `anthropic` package was installed together with `pydantic-ai`, so this file needs nothing new.' }

                @{ t = 'h2'; x = 'What you had to do yourself in part A' }
                @{ t = 'table'; widths = @(3200, 5826); rows = @(
                    ,@('Raw SDK (part A)', 'Pydantic AI (part B)')
                    ,@('Describe the JSON shape in words in the system prompt, and keep it in sync with `City`.', 'The shape comes from `City` itself. Change the class and the model sees the change.')
                    ,@('Set `max_tokens` and build the `messages` list.', 'Sensible defaults. You only send the prompt.')
                    ,@('Dig the text out: `response.content[0].text`.', '`result.output` is already a `City`.')
                    ,@('If the model wraps the JSON in a Markdown code block or adds "Sure! Here it is:", parsing **crashes**.', 'Pydantic AI uses a tool call for structured output, so there is no free text to parse.')
                    ,@('If a field is wrong, you get a `ValidationError` and must retry by hand.', 'The error is sent back to the model, which **fixes its answer** automatically.')
                    ,@('Switching to GPT or Gemini means a new SDK and new code.', 'Change the model string. The rest stays the same.')
                ) }
                @{ t = 'callout'; kind = 'warn'; title = 'Show the crash on video'; lines = @(
                    'Remove the word **ONLY** from the system prompt in part A and run it a few times. Sooner or later the model adds a sentence before the JSON and `model_validate_json` stops with `ValidationError: Invalid JSON`. Part B keeps working.'
                ) }

                @{ t = 'h2'; x = 'Pydantic AI and other frameworks' }
                @{ t = 'table'; widths = @(2200, 3413, 3413); rows = @(
                    ,@('Option', 'Good at', 'Watch out for')
                    ,@('**Raw provider SDK**', 'Full control, newest provider features first, no extra layer.', 'You write parsing, retries, the tool loop and testing yourself. One provider only.')
                    ,@('**Big frameworks** (LangChain, LlamaIndex...)', 'Many ready-made integrations and examples.', 'Many concepts and layers to learn. Types are often loose, so errors appear at run time.')
                    ,@('**Pydantic AI**', 'Plain Python and types, validated output, many providers, built-in testing.', 'A smaller set of ready-made integrations. You write normal Python instead.')
                ) }
                @{ t = 'p'; x = 'Pydantic AI does not hide the model from you. Section 7 shows every message it sends, so you always know what happens under the hood.' }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment
.venv\Scripts\Activate.ps1

# 2. Set your API key (both parts use it)
$env:ANTHROPIC_API_KEY = "sk-ant-...your key..."

# 3. Run the prompt
python course_code\s01_welcome\p006_raw_sdk_vs_pydantic_ai.py
'@ }
                @{ t = 'p'; x = 'This file makes **two** model calls, one per part. Problems? See the **If you see / Do this** table in Lecture 1.' }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Add a field `famous_for: list[str]` to `City`. What must you change in part A? And in part B?'
                    '**2.** Change the run prompt to "Tell me about a city called Xyzzy." Compare how each part behaves.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'With a raw SDK you write the request, the parsing and the retries yourself.'
                    'With Pydantic AI the output **type** is the contract: it builds the request, validates the answer and asks the model to fix mistakes.'
                    'Use the raw SDK when you need a brand-new provider feature. Use Pydantic AI for everything else in this course.'
                ) }
            )
        }

        # ------------------------------------------------------------------ Lecture 5
        @{
            n = 5
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'Goal'; lines = @(
                    'Install Python and VS Code, the two tools you need for the whole course. You only do this once.'
                ) }
                @{ t = 'h2'; x = 'Install Python and VS Code' }
                @{ t = 'steps'; items = @(
                    'Download Python 3.10 or newer from python.org/downloads. In the installer, tick **Add Python to PATH**.'
                    'Download VS Code from code.visualstudio.com and install the **Python** extension from Microsoft.'
                    'Close and reopen VS Code so it can find Python.'
                ) }
                @{ t = 'prompt'; k = 1
                   learn = 'How do I check which Python version is installed on my computer, and why does Pydantic AI need Python 3.10 or newer?'
                   label = 'Terminal (PowerShell)'
                   code = @'
python --version
'@
                   output = @'
Python 3.13.1
'@ }
                @{ t = 'p'; x = 'The same check from Python. Every setup step in Lectures 5–7 has a small check script like this one. Run it to confirm the step worked:' }
                @{ t = 'code'; label = 'Check it · course_code/s01_welcome/p007_python_version.py'; x = @'
import sys

print("Python", sys.version.split()[0])

if sys.version_info >= (3, 10):
    print("OK: Pydantic AI needs Python 3.10 or newer.")
else:
    print("Too old: install Python 3.10 or newer (Lecture 5).")
'@ }
                @{ t = 'code'; label = 'Output (example)'; x = @'
Python 3.13.1
OK: Pydantic AI needs Python 3.10 or newer.
'@ }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
python course_code\s01_welcome\p007_python_version.py
'@ }
            )
        }

        # ------------------------------------------------------------------ Lecture 6
        @{
            n = 6
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'A **virtual environment** (`.venv`) is a private box of Python packages just for this project, so it never clashes with other projects.'
                ) }
                @{ t = 'prompt'; k = 1
                   learn = 'Explain Python virtual environments like I am a beginner. How do I create and activate one on Windows with PowerShell?'
                   label = 'Terminal (PowerShell)'
                   code = @'
python -m venv .venv
.venv\Scripts\Activate.ps1
'@ }
                @{ t = 'p'; x = 'After activating, you will see `(.venv)` at the start of the terminal line. Check it from Python:' }
                @{ t = 'code'; label = 'Check it · course_code/s01_welcome/p008_venv_check.py'; x = @'
import sys

# Inside a virtual environment, sys.prefix points to the .venv folder.
in_venv = sys.prefix != sys.base_prefix

print("Python used:", sys.executable)
print("Virtual environment active:", in_venv)
'@ }
                @{ t = 'code'; label = 'Output (example)'; x = @'
Python used: C:\course\.venv\Scripts\python.exe
Virtual environment active: True
'@ }
                @{ t = 'p'; x = 'If it says `False`, the environment is not active: run `.venv\Scripts\Activate.ps1` again.' }
                @{ t = 'callout'; kind = 'warn'; title = 'If Activate.ps1 is blocked'; lines = @(
                    'Windows may refuse to run the script. Run this command once, then try again:'
                    '`Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`'
                ) }
                @{ t = 'prompt'; k = 2
                   learn = 'What is the difference between the pydantic-ai and pydantic-ai-slim packages, and when should I use each one?'
                   label = 'Terminal (PowerShell)'
                   code = @'
# Everything, for learning:
pip install pydantic-ai

# Only what you need, for production (here: Anthropic models):
pip install "pydantic-ai-slim[anthropic]"
'@ }
                @{ t = 'code'; label = 'Check it · course_code/s01_welcome/p009_installed_packages.py'; x = @'
from importlib.metadata import PackageNotFoundError, version

for name in ("pydantic-ai", "pydantic-ai-slim", "pydantic", "anthropic"):
    try:
        print(f"{name:<17} {version(name)}")
    except PackageNotFoundError:
        print(f"{name:<17} not installed")
'@ }
                @{ t = 'code'; label = 'Output (example)'; x = @'
pydantic-ai       2.78.0
pydantic-ai-slim  2.78.0
pydantic          2.14.4
anthropic         2.16.0
'@ }
                @{ t = 'p'; x = '`pydantic-ai` is a small package that installs `pydantic-ai-slim` with all the extras, so after `pip install pydantic-ai` you see both. With only the slim package, `pydantic-ai` shows `not installed`. That is fine.' }
                @{ t = 'callout'; kind = 'tip'; title = 'Faster alternative: uv'; lines = @(
                    '**uv** creates the environment and installs packages in one step. If you have it, run `uv init` and then `uv add pydantic-ai`.'
                ) }
            )
        }

        # ------------------------------------------------------------------ Lecture 7
        @{
            n = 7
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Pydantic AI does not include a model. It talks to one (Claude, GPT, Gemini...), and that provider needs an **API key**. The key is a password, so it must never be inside your code.'
                ) }
                @{ t = 'prompt'; k = 1
                   learn = 'What is an environment variable, and how do I set one for the current PowerShell session?'
                   label = 'Terminal (PowerShell)'
                   code = @'
$env:ANTHROPIC_API_KEY = "sk-ant-..."
'@ }
                @{ t = 'p'; x = 'Pydantic AI reads `ANTHROPIC_API_KEY` by itself. It lasts until you close the terminal. Check it from Python:' }
                @{ t = 'code'; label = 'Check it · course_code/s01_welcome/p010_api_key_env.py'; x = @'
import os

key = os.environ.get("ANTHROPIC_API_KEY")

if key:
    # Never print the whole key: show only the start and the end.
    print("ANTHROPIC_API_KEY is set:", key[:7] + "..." + key[-4:])
else:
    print("ANTHROPIC_API_KEY is NOT set in this terminal.")
'@ }
                @{ t = 'code'; label = 'Output (example)'; x = @'
ANTHROPIC_API_KEY is set: sk-ant-...x7Qa
'@ }
                @{ t = 'callout'; kind = 'warn'; title = 'Forgot the key?'; lines = @(
                    'Pydantic AI checks for the key as soon as you create the agent, and stops with: `UserError: Set the ANTHROPIC_API_KEY environment variable...` Set the key in this terminal and run again.'
                ) }
                @{ t = 'prompt'; k = 2
                   learn = 'How do I keep API keys in a .env file and load them in Python with python-dotenv? Show the smallest example.'
                   label = '.env  +  course_code/s01_welcome/p011_load_dotenv.py'
                   code = @'
# .env  (a file in your course folder, one line)
ANTHROPIC_API_KEY=sk-ant-...

# p011_load_dotenv.py   (if needed: pip install python-dotenv)
import os

from dotenv import load_dotenv

load_dotenv()  # finds the .env file and loads its values into the environment

print("Key loaded:", os.getenv("ANTHROPIC_API_KEY") is not None)
'@
                   output = @'
Key loaded: True
'@ }
                @{ t = 'callout'; kind = 'warn'; title = 'Keep your key secret'; lines = @(
                    'Never write the key inside your .py files and never share it. If you use Git, add `.env` to your `.gitignore` file. Anyone who has the key can spend your credit.'
                ) }
                @{ t = 'h2'; x = 'Setup checklist' }
                @{ t = 'bullets'; items = @(
                    '`python --version` shows 3.10 or newer.'
                    'You see `(.venv)` at the start of the terminal line.'
                    '`pip show pydantic-ai` shows a version number.'
                    '`p011_load_dotenv.py` prints `Key loaded: True`.'
                ) }
            )
        }

        # ------------------------------------------------------------------ Lecture 8
        @{
            n = 8
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'You will get stuck sometimes. That is normal. This lecture shows where to find answers and how to ask an AI assistant, or a Pydantic AI agent you build yourself, to explain any code in this course.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Where the course files are and how they are named.'
                    'The official resources: docs, GitHub and community.'
                    'Prompt #12: build a tutor agent that explains any lesson file.'
                    'How to write a good help question.'
                    'End of Section 1: what comes next.'
                ) }

                @{ t = 'h2'; x = 'Course files' }
                @{ t = 'p'; x = 'Every snippet is in the `course_code` folder, one folder per section and one file per prompt. The file name starts with the prompt number, so Prompt #12 is `p012_...py`.' }
                @{ t = 'code'; label = 'Folder structure'; x = @'
course_code/
  s01_welcome/
    p001_structured_demo.py
    p002_three_parts.py
    ...
    p012_code_explainer.py
  s02_pydantic/
    ...
'@ }

                @{ t = 'h2'; x = 'Where to find answers' }
                @{ t = 'table'; widths = @(2600, 3000, 3426); rows = @(
                    ,@('Resource', 'Where', 'Use it for')
                    ,@('**Official docs**', 'ai.pydantic.dev', 'Guides, examples and the API reference.')
                    ,@('**Docs for AI assistants**', 'ai.pydantic.dev/llms.txt', 'Paste this link (or `llms-full.txt`) into your AI assistant so it reads the current docs.')
                    ,@('**Source code and issues**', 'github.com/pydantic/pydantic-ai', 'Check if a bug is known, or read how a feature works.')
                    ,@('**Community**', 'Pydantic Slack (link in the docs)', 'Questions to other users and the Pydantic team.')
                    ,@('**This course**', 'Udemy Q&A', 'Questions about a lecture. Include the prompt number.')
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'I am learning Pydantic AI 2.78. Explain this code to me line by line in simple words, then ask me one question to check that I understood it.'
                   label = 'course_code/s01_welcome/p012_code_explainer.py'
                   code = @'
import sys
from pathlib import Path

from pydantic_ai import Agent

tutor = Agent(
    "anthropic:claude-haiku-5-5",
    instructions=(
        "You are a patient Python tutor. Explain Pydantic AI code to a beginner "
        "in short, simple sentences, one block of code at a time. "
        "End with one question that checks understanding."
    ),
)

code = Path(sys.argv[1]).read_text(encoding="utf-8")
result = tutor.run_sync(f"Explain this code:\n\n{code}")
print(result.output)
'@
                   run = 'Explain this code: (followed by the contents of p005_agent_loop.py)'
                   output = @'
1. `import random` and `from pydantic_ai import Agent` load the tools we need.
2. `agent = Agent("anthropic:claude-haiku-5-5")` creates an agent that uses Claude.
3. `@agent.tool_plain` turns `roll_dice` into a tool the model can ask for.
   The docstring tells the model what the tool does.
4. `agent.run_sync(...)` sends the prompt and waits. The model calls the tool,
   gets a number, and writes the answer.
5. The loop at the end prints every message, so you can see each step.

Question: why does the run need two requests to the model instead of one?
'@ }
                @{ t = 'p'; x = 'This is the learn prompt turned into code. The **instructions** make the agent a tutor, and the **run prompt** is your file. `sys.argv[1]` is the file name you type after the script name.' }
                @{ t = 'callout'; kind = 'warn'; title = 'AI assistants can be out of date'; lines = @(
                    'Pydantic AI changes fast. An assistant trained on older versions may suggest code that no longer works, for example `result.usage()` with parentheses. Always say your version ("I use Pydantic AI 2.78") and, if the answer looks wrong, give it the `llms.txt` link.'
                ) }

                @{ t = 'h2'; x = 'How to ask a good help question' }
                @{ t = 'p'; x = 'Whether you ask an AI assistant, the Udemy Q&A or Slack, include these four things:' }
                @{ t = 'steps'; items = @(
                    '**What you want to do**, in one sentence.'
                    '**The smallest code** that shows the problem.'
                    '**The full error message**, copied from the terminal (the last lines matter most).'
                    '**Your versions:** the output of `python --version` and `pip show pydantic-ai`.'
                ) }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
python --version
pip show pydantic-ai
'@ }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment
.venv\Scripts\Activate.ps1

# 2. Set your API key
$env:ANTHROPIC_API_KEY = "sk-ant-...your key..."

# 3. Ask the tutor to explain any lesson file (the ` at the end continues the line)
python course_code\s01_welcome\p012_code_explainer.py `
    course_code\s01_welcome\p005_agent_loop.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`IndexError: list index out of range`', 'You forgot the file name after the script name.')
                    ,@('`FileNotFoundError`', 'The path is wrong. Run the command from your course folder.')
                ) }
                @{ t = 'p'; x = 'Other problems? See the **If you see / Do this** table in Lecture 1.' }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Ask the tutor to explain `p006_raw_sdk_vs_pydantic_ai.py` from Lecture 4.'
                    '**2.** Change the instructions so the tutor answers in Spanish, or explains like you are 10 years old.'
                    '**3.** Keep this script. Use it on every new lesson file in the course.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Course files are named by prompt number: `p012_...py` is Prompt #12.'
                    'The official docs, `llms.txt`, GitHub and the Udemy Q&A are your help resources.'
                    'Tell an AI assistant your Pydantic AI version, so it does not suggest old code.'
                    'A good help question has the goal, the smallest code, the full error and your versions.'
                ) }
                @{ t = 'callout'; kind = 'idea'; title = 'End of Section 1'; lines = @(
                    'Your environment works and you know what an agent is. Section 2 is a crash course on **Pydantic**, the library that makes the structured output in this course possible.'
                ) }
            )
        }

        # ------------------------------------------------------------------ Lecture 9
        @{
            n = 9
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'A **type hint** says what type a value should have: `name: str`, `age: int`. Python itself ignores hints when the code runs, but tools read them. Pydantic uses them to **check data**, and Pydantic AI uses them to tell the **AI model** what to send and what to return.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Welcome to Section 2: why a Pydantic crash course in an AI course.'
                    'Prompt #13: hints on variables and functions. Show that Python does not check them.'
                    'Prompt #14: `list`, `dict` and `Optional` hints, and the same hint as an agent''s output type.'
                    'The big picture: one type hint, three users (your editor, Pydantic, the AI model).'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'Explain Python type hints to a beginner. How do I add them to variables and functions, and does Python check them when the code runs?'
                   label = 'course_code/s02_pydantic/p013_type_hints.py'
                   code = @'
# A type hint says what type a value should have.
city: str = "Madrid"
population: int = 3_400_000


def add(a: int, b: int) -> int:
    """Add two whole numbers."""
    return a + b


print(add(2, 3))
print(add.__annotations__)  # the hints are stored, so tools can read them

# Python does NOT check hints when the code runs:
print(add("2", "3"))  # your editor warns you, but Python joins the texts
'@
                   output = @'
5
{'a': <class 'int'>, 'b': <class 'int'>, 'return': <class 'int'>}
23
'@ }
                @{ t = 'table'; widths = @(3000, 6026); rows = @(
                    ,@('Syntax', 'Meaning')
                    ,@('`city: str = "Madrid"`', 'The variable `city` should hold text.')
                    ,@('`a: int`', 'The parameter `a` should be a whole number.')
                    ,@('`-> int`', 'The function returns a whole number.')
                ) }
                @{ t = 'p'; x = 'Look at the last line: `add("2", "3")` returned `23`, the text "2" joined with "3". Python did not stop the mistake. Your editor underlines it, but at run time nothing checks the hints. **Pydantic fixes this**: from the next lecture, the hints are checked for real.' }
                @{ t = 'callout'; kind = 'tip'; title = 'Why this matters for AI'; lines = @(
                    'The `__annotations__` line shows that hints are stored with the function. Pydantic AI reads them: in Section 5, a tool like `add(a: int, b: int)` becomes a description the model receives, so the model knows it must send two whole numbers.'
                ) }

                @{ t = 'prompt'; k = 2
                   learn = 'Show me how to write type hints for a list, a dict and a value that can be None in Python 3.10+. What is the difference between Optional[str] and str | None?'
                   label = 'course_code/s02_pydantic/p014_collection_hints.py'
                   code = @'
from pydantic_ai import Agent


def average(scores: list[float]) -> float:
    return sum(scores) / len(scores)


def find_email(emails: dict[str, str], name: str) -> str | None:
    return emails.get(name)  # None when the name is not there


print(average([7.5, 9.0, 8.0]))
print(find_email({"ana": "ana@example.com"}, "ana"))
print(find_email({"ana": "ana@example.com"}, "luis"))

# The same type hint tells an agent what to return.
agent = Agent("anthropic:claude-haiku-5-5", output_type=list[str])
cities = agent.run_sync("Name three cities in Spain.").output

print(cities, type(cities))
print("First city:", cities[0])
'@
                   run = 'Name three cities in Spain.'
                   output = @'
8.166666666666666
ana@example.com
None
['Madrid', 'Barcelona', 'Seville'] <class 'list'>
First city: Madrid
'@ }
                @{ t = 'table'; widths = @(3000, 6026); rows = @(
                    ,@('Hint', 'Meaning')
                    ,@('`list[float]`', 'A list where every item is a decimal number.')
                    ,@('`dict[str, str]`', 'A dictionary with text keys and text values.')
                    ,@('`str | None`', 'Text, **or** nothing (`None`). Same as `Optional[str]` from the `typing` module.')
                    ,@('`output_type=list[str]`', 'The agent must answer with a list of texts, not a sentence.')
                ) }
                @{ t = 'p'; x = 'Without `output_type`, the agent would answer "Here are three cities: Madrid, Barcelona and Seville." With `list[str]`, you get a real Python list: `cities[0]` works and you can loop over it.' }
                @{ t = 'callout'; kind = 'tip'; title = 'Optional[str] or str | None?'; lines = @(
                    'Both mean the same. `str | None` is the modern way (Python 3.10+) and the one used in this course. You will still see `Optional[str]` in older code and in documentation.'
                ) }

                @{ t = 'h2'; x = 'One type hint, three users' }
                @{ t = 'table'; widths = @(2400, 6626); rows = @(
                    ,@('Who reads the hint', 'What it does with it')
                    ,@('**Your editor**', 'Autocompletes and underlines mistakes before you run the code.')
                    ,@('**Pydantic**', 'Checks and converts data when the code runs (Lectures 10–16).')
                    ,@('**Pydantic AI and the model**', 'Turns hints into a JSON schema the model receives, then validates what the model sends back.')
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment
.venv\Scripts\Activate.ps1

# 2. Prompt #13 needs no API key
python course_code\s02_pydantic\p013_type_hints.py

# 3. Prompt #14 calls the model: set your key first
$env:ANTHROPIC_API_KEY = "sk-ant-...your key..."
python course_code\s02_pydantic\p014_collection_hints.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`TypeError: unsupported operand type(s) for |`', 'Your Python is older than 3.10. Install a newer one (Lecture 5).')
                    ,@('`ZeroDivisionError` in `average`', 'You passed an empty list. Try it on purpose: type hints do not protect you from empty lists.')
                ) }
                @{ t = 'p'; x = 'Other problems? See the **If you see / Do this** table in Lecture 1.' }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #13, hover over `add("2", "3")` in VS Code. What warning do you see?'
                    '**2.** In Prompt #14, change `output_type` to `list[int]` and the run prompt to "Give me the first five prime numbers." Then try `dict[str, int]` with "Population of Madrid and Barcelona."'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Type hints describe data: `str`, `int`, `list[float]`, `dict[str, str]`, `str | None`.'
                    'Python does **not** check hints at run time. Pydantic does.'
                    'In Pydantic AI, a type hint is an instruction to the model: `output_type=list[str]` gives you a real list.'
                ) }
            )
        }

        # ------------------------------------------------------------------ Lecture 10
        @{
            n = 10
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'A **BaseModel** is a Python class that describes the shape of your data with type hints. Pydantic turns each hint into a **field**. You will use BaseModels everywhere in Pydantic AI: for the agent''s output, for tool arguments and for dependencies.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Recap: in Lecture 9, Python ignored the type hints. A BaseModel puts them to work.'
                    'Prompt #15: define a `Book` model and look at the fields Pydantic created.'
                    'Prompt #16: create `Book` objects by hand, from a dict, and from an agent.'
                    'Compare a plain class with a BaseModel.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'What is a Pydantic BaseModel? Show me how to define one with a few fields, and explain what Pydantic does with the type hints.'
                   label = 'course_code/s02_pydantic/p015_define_basemodel.py'
                   code = @'
from pydantic import BaseModel


class Book(BaseModel):
    """A book in our library."""

    title: str
    author: str
    year: int
    pages: int = 0  # a default value makes the field optional (more in Lecture 12)


# Pydantic turned every type hint into a field:
for name, field in Book.model_fields.items():
    kind = field.annotation.__name__
    print(f"{name:<7} {kind:<4} required={field.is_required()}")
'@
                   output = @'
title   str  required=True
author  str  required=True
year    int  required=True
pages   int  required=False
'@ }
                @{ t = 'table'; widths = @(3200, 5826); rows = @(
                    ,@('Code', 'Meaning')
                    ,@('`class Book(BaseModel):`', 'A new model. It inherits all of Pydantic''s features from `BaseModel`.')
                    ,@('`title: str`', 'A **required** field: every `Book` must have a text `title`.')
                    ,@('`pages: int = 0`', 'An **optional** field: if you leave it out, it is `0`.')
                    ,@('`Book.model_fields`', 'The fields Pydantic created from your hints. Pydantic AI reads this to describe the model to the AI.')
                ) }
                @{ t = 'p'; x = 'You do not write an `__init__` method. Pydantic creates it for you from the fields.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I create an instance of a Pydantic model, read its fields, and build one from a Python dict?'
                   label = 'course_code/s02_pydantic/p016_model_instance.py'
                   code = @'
from pydantic import BaseModel
from pydantic_ai import Agent


class Book(BaseModel):
    title: str
    author: str
    year: int


# 1. You create an instance with keyword arguments.
book = Book(title="Don Quixote", author="Miguel de Cervantes", year=1605)
print(book)
print(book.title, "-", book.year)

# 2. You create an instance from a dict (for example, data from an API).
data = {"title": "Hamlet", "author": "William Shakespeare", "year": 1603}
hamlet = Book(**data)
print(hamlet.author)

# 3. An agent creates the instance for you. You read it the same way.
agent = Agent("anthropic:claude-haiku-5-5", output_type=Book)
answer = agent.run_sync("Who wrote 1984, and when?").output
print(type(answer).__name__)  # a Book, like the ones above
print(f"{answer.title} by {answer.author} ({answer.year})")
'@
                   run = 'Who wrote 1984, and when?'
                   output = @'
title='Don Quixote' author='Miguel de Cervantes' year=1605
Don Quixote - 1605
William Shakespeare
Book
1984 by George Orwell (1949)
'@ }
                @{ t = 'table'; widths = @(3200, 5826); rows = @(
                    ,@('Code', 'What it does')
                    ,@('`Book(title=..., author=..., year=...)`', 'Creates a book. Always use **keyword** arguments.')
                    ,@('`book.title`', 'Reads a field. Your editor autocompletes it.')
                    ,@('`Book(**data)`', 'Creates a book from a dict: `**` unpacks the keys as keyword arguments.')
                    ,@('`agent.run_sync(...).output`', 'With `output_type=Book`, the agent returns a `Book`, exactly like the ones you made by hand.')
                ) }
                @{ t = 'p'; x = 'The third part is the key idea of this course: **an agent''s answer is just a model instance**. Everything you learn about BaseModels in this section also works on what the AI returns.' }

                @{ t = 'h2'; x = 'Plain class vs BaseModel' }
                @{ t = 'table'; widths = @(3000, 3013, 3013); rows = @(
                    ,@('', 'Plain Python class', 'Pydantic BaseModel')
                    ,@('Constructor', 'You write `__init__` by hand.', 'Created from the fields.')
                    ,@('Printing', '`<Book object at 0x...>`', '`title=''Don Quixote'' ...`')
                    ,@('Type hints', 'Ignored when the code runs.', '**Checked** when you create the object (Lecture 11).')
                    ,@('To and from JSON', 'You write it yourself.', 'Built in (Lecture 16).')
                    ,@('Use with Pydantic AI', 'Not possible as `output_type`.', 'Works as `output_type`, tool argument and more.')
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment
.venv\Scripts\Activate.ps1

# 2. Prompt #15 needs no API key
python course_code\s02_pydantic\p015_define_basemodel.py

# 3. Prompt #16 calls the model: set your key first
$env:ANTHROPIC_API_KEY = "sk-ant-...your key..."
python course_code\s02_pydantic\p016_model_instance.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`TypeError: BaseModel.__init__() takes 1 positional argument`', 'You wrote `Book("Hamlet", ...)`. Use keyword arguments: `Book(title="Hamlet", ...)`.')
                    ,@('`ValidationError: ... Field required`', 'A required field is missing. Lecture 11 explains these errors.')
                ) }
                @{ t = 'p'; x = 'Other problems? See the **If you see / Do this** table in Lecture 1.' }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #15, add a field `genre: str` and run it again. Is it required?'
                    '**2.** In Prompt #16, add `pages: int` to `Book` and run it. The agent fills the new field without any change to the prompt.'
                    '**3.** Remove `author` from the `data` dict and run it. Read the error: that is Lecture 11.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'A **BaseModel** describes data with type hints. Each hint becomes a field.'
                    'A field without a default is **required**; a field with a default is optional.'
                    'Create instances with keyword arguments or `Model(**dict)`, and read fields with `instance.field`.'
                    'With `output_type=Model`, an agent returns a model instance you use like any other.'
                ) }
            )
        }

        # ------------------------------------------------------------------ Lecture 11
        @{
            n = 11
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'When you create a model, Pydantic **validates** the data: it checks every field against its type hint. If a value can be safely converted (the text `"5"` into the number `5`), Pydantic converts it. If not, it raises a **ValidationError** that says exactly what is wrong. This is what makes AI answers safe to use in your code.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Recap: in Lecture 9, `add("2", "3")` returned `23`. Now Pydantic checks the types.'
                    'Prompt #17: text values become real numbers and booleans.'
                    'The conversion table: what Pydantic converts and what it refuses.'
                    'Prompt #18: catch a ValidationError and read each problem.'
                    'Why this matters for AI: Pydantic AI sends these errors back to the model.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How does Pydantic convert types automatically? For example, what happens if I pass the text "5" to an int field or "yes" to a bool field?'
                   label = 'course_code/s02_pydantic/p017_type_conversion.py'
                   code = @'
from pydantic import BaseModel


class Product(BaseModel):
    name: str
    price: float
    stock: int
    available: bool


# Data often arrives as text: web forms, CSV files, AI answers...
laptop = Product(name="Laptop", price="999.99", stock="5", available="yes")

print(laptop)
print(type(laptop.price), type(laptop.stock), type(laptop.available))
print("Stock value:", laptop.stock * laptop.price)  # real numbers now
'@
                   output = @'
name='Laptop' price=999.99 stock=5 available=True
<class 'float'> <class 'int'> <class 'bool'>
Stock value: 4999.95
'@ }
                @{ t = 'p'; x = 'All the values were text, but `laptop.stock * laptop.price` works because Pydantic converted them. Pydantic converts only when **no information is lost**:' }
                @{ t = 'table'; widths = @(2600, 1800, 4626); rows = @(
                    ,@('Input for `stock: int`', 'Result', 'Why')
                    ,@('`"5"`', '`5`', 'Text that is a whole number.')
                    ,@('`" 7 "`', '`7`', 'Spaces around the number are removed.')
                    ,@('`5.0`', '`5`', 'A decimal with nothing after the point.')
                    ,@('`5.5`', '**Error**', 'Converting would lose the `.5`.')
                    ,@('`"five"`', '**Error**', 'Not a number.')
                ) }
                @{ t = 'p'; x = 'For `bool` fields, `"yes"`, `"true"`, `"1"` and `"on"` become `True`, and `"no"`, `"false"`, `"0"` and `"off"` become `False`. Anything else, like `"maybe"`, is an error.' }
                @{ t = 'callout'; kind = 'tip'; title = 'Want no conversion at all?'; lines = @(
                    'Pydantic has a **strict mode** that refuses `"5"` for an `int` field. You rarely need it with AI: converting `"5"` to `5` is exactly what you want when a model answers with text.'
                ) }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I catch a Pydantic ValidationError and read which fields failed and why? Show me error_count() and errors().'
                   label = 'course_code/s02_pydantic/p018_validation_error.py'
                   code = @'
from pydantic import BaseModel, ValidationError


class Product(BaseModel):
    name: str
    price: float
    stock: int


bad_data = {"price": "cheap", "stock": 5.5}  # name is missing

try:
    Product(**bad_data)
except ValidationError as error:
    print(error.error_count(), "problems found:")
    for problem in error.errors():
        print(" -", problem["loc"][0], "->", problem["msg"])
'@
                   output = @'
3 problems found:
 - name -> Field required
 - price -> Input should be a valid number, unable to parse string as a number
 - stock -> Input should be a valid integer, got a number with a fractional part
'@ }
                @{ t = 'table'; widths = @(3000, 6026); rows = @(
                    ,@('Code', 'What it gives you')
                    ,@('`except ValidationError as error:`', 'Catches the error so your program does not crash.')
                    ,@('`error.error_count()`', 'How many problems. Pydantic checks **all** fields, not only the first one.')
                    ,@('`error.errors()`', 'A list with one dict per problem.')
                    ,@('`problem["loc"]`', 'Where the problem is (the field name).')
                    ,@('`problem["msg"]`', 'A clear message in plain English.')
                ) }
                @{ t = 'p'; x = 'If you do not catch the error, Python prints the full report and stops. It shows the same three problems, plus the wrong value and its type:' }
                @{ t = 'code'; label = 'Without try/except (shortened)'; x = @'
pydantic_core._pydantic_core.ValidationError: 3 validation errors for Product
name
  Field required [type=missing, input_value={'price': 'cheap', 'stock': 5.5}, input_type=dict]
price
  Input should be a valid number, unable to parse string as a number [type=float_parsing, input_value='cheap', input_type=str]
stock
  Input should be a valid integer, got a number with a fractional part [type=int_from_float, input_value=5.5, input_type=float]
'@ }

                @{ t = 'callout'; kind = 'idea'; title = 'Why this matters for AI'; lines = @(
                    'When an agent has `output_type=Product` and the model sends `"stock": 5.5`, Pydantic AI gets exactly this ValidationError. It does **not** crash: it sends the messages back to the model ("stock: Input should be a valid integer...") and the model tries again with a corrected answer. Clear error messages are what make this self-correction work. You will control it yourself in Lecture 32.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment
.venv\Scripts\Activate.ps1

# 2. Both prompts need no API key
python course_code\s02_pydantic\p017_type_conversion.py
python course_code\s02_pydantic\p018_validation_error.py
'@ }
                @{ t = 'p'; x = 'Problems? See the **If you see / Do this** table in Lecture 1.' }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #17, change `available="yes"` to `"maybe"`. Then try `stock="5.0"` (text this time). Which one works?'
                    '**2.** In Prompt #18, fix one field at a time in `bad_data` and watch `error_count()` go down to zero.'
                    '**3.** Add `color="red"` to the `Product(...)` call in Prompt #17. Pydantic ignores fields it does not know.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Pydantic **validates** every field when you create a model.'
                    'Safe conversions happen automatically: `"5"` becomes `5`, `"yes"` becomes `True`.'
                    'Unsafe values raise a **ValidationError** that lists every problem, with field and message.'
                    'Pydantic AI sends these messages back to the model, so it can correct its own answer.'
                ) }
            )
        }

        # ------------------------------------------------------------------ Lecture 12
        @{
            n = 12
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'A type hint says **what type** a field has. `Field()` adds **more rules**: a default value, limits such as "from 1 to 5", and a description. With AI, those rules and descriptions are your best tools: they tell the model what a good answer looks like, and Pydantic rejects the answers that break them.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Recap: in Lecture 10, `pages: int = 0` made a field optional.'
                    'Prompt #19: defaults, `Field(default=...)` and `default_factory` for lists.'
                    'Prompt #20: constraints that Pydantic checks: `gt`, `ge`, `le` and `max_length`.'
                    'Prompt #21: descriptions, and how the model sees them.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'In Pydantic, how do I give a field a default value? When should I use Field(default=...) and when Field(default_factory=list)?'
                   label = 'course_code/s02_pydantic/p019_defaults_and_field.py'
                   code = @'
from pydantic import BaseModel, Field


class Task(BaseModel):
    title: str                                     # required: no default
    done: bool = False                             # a simple default
    priority: int = Field(default=3)               # the same idea, written with Field()
    tags: list[str] = Field(default_factory=list)  # a NEW empty list for every task


first = Task(title="Write lecture 12")
second = Task(title="Record video", priority=1, tags=["video"])

print(first)
print(second)

first.tags.append("writing")
print("first.tags: ", first.tags)
print("second.tags:", second.tags)  # not affected: each task has its own list
'@
                   output = @'
title='Write lecture 12' done=False priority=3 tags=[]
title='Record video' done=False priority=1 tags=['video']
first.tags:  ['writing']
second.tags: ['video']
'@ }
                @{ t = 'table'; widths = @(3600, 5426); rows = @(
                    ,@('Code', 'Meaning')
                    ,@('`title: str`', 'No default: the field is **required**.')
                    ,@('`done: bool = False`', 'A default. If you leave the field out, it is `False`.')
                    ,@('`priority: int = Field(default=3)`', 'Exactly the same as `= 3`. You use `Field()` when you also want rules or a description (Prompts #20 and #21).')
                    ,@('`Field(default_factory=list)`', 'Calls `list()` for every new object, so each task gets **its own** empty list.')
                ) }
                @{ t = 'p'; x = 'The last two lines prove it: adding a tag to `first` does not change `second`. Use `default_factory` for lists and dicts; it makes the intent clear to anyone who reads your code.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I add constraints to a Pydantic field, like a number between 1 and 5 or a text with at most 30 characters? Explain gt, ge, lt, le and max_length.'
                   label = 'course_code/s02_pydantic/p020_constraints.py'
                   code = @'
from pydantic import BaseModel, Field, ValidationError


class Review(BaseModel):
    title: str = Field(max_length=30)  # at most 30 characters
    rating: int = Field(ge=1, le=5)    # from 1 to 5 (ge = >=, le = <=)
    price: float = Field(gt=0)         # more than 0 (gt = >)


good = Review(title="Great keyboard", rating=5, price=49.90)
print(good)

try:
    Review(title="The best keyboard I have ever bought", rating=7, price=0)
except ValidationError as error:
    for problem in error.errors():
        print(" -", problem["loc"][0], "->", problem["msg"])
'@
                   output = @'
title='Great keyboard' rating=5 price=49.9
 - title -> String should have at most 30 characters
 - rating -> Input should be less than or equal to 5
 - price -> Input should be greater than 0
'@ }
                @{ t = 'table'; widths = @(2200, 2200, 4626); rows = @(
                    ,@('Constraint', 'Means', 'Example')
                    ,@('`gt` / `ge`', '`>` / `>=`', '`Field(gt=0)`: a price must be positive.')
                    ,@('`lt` / `le`', '`<` / `<=`', '`Field(le=5)`: a rating of 5 at most.')
                    ,@('`min_length` / `max_length`', 'length of a text or list', '`Field(max_length=30)`: a short title.')
                ) }
                @{ t = 'p'; x = 'An easy way to remember them: **g** = greater, **l** = less, and **e** = "or equal".' }

                @{ t = 'prompt'; k = 3
                   learn = 'What does description= do in a Pydantic Field? How does Pydantic AI use field descriptions when the model fills a Pydantic model?'
                   label = 'course_code/s02_pydantic/p021_field_descriptions.py'
                   code = @'
from pydantic import BaseModel, Field
from pydantic_ai import Agent


class Movie(BaseModel):
    title: str = Field(description="The original title of the movie")
    year: int = Field(description="Year of release")
    reason: str = Field(description="Why it fits the request, in one short sentence")


# 1. The descriptions are stored in the model's JSON Schema...
for name, info in Movie.model_json_schema()["properties"].items():
    print(f"{name:<7} {info['description']}")

# 2. ...and Pydantic AI sends that schema to the model, so it knows what to write.
agent = Agent("anthropic:claude-haiku-5-5", output_type=Movie)
movie = agent.run_sync("Recommend a feel-good movie for a rainy Sunday.").output
print(f"\n{movie.title} ({movie.year}): {movie.reason}")
'@
                   run = 'Recommend a feel-good movie for a rainy Sunday.'
                   output = @'
title   The original title of the movie
year    Year of release
reason  Why it fits the request, in one short sentence

Amelie (2001): A warm, colorful story that feels like a cup of hot chocolate.
'@ }
                @{ t = 'p'; x = 'Python itself ignores descriptions, but the **model reads them**. A description is a small instruction attached to one field: "in one short sentence" keeps `reason` short without a word about it in the prompt. Lecture 29 uses this idea in depth.' }
                @{ t = 'callout'; kind = 'tip'; title = 'Rules and descriptions work together'; lines = @(
                    'Constraints such as `le=5` also go into the schema, so the model sees them before it answers. If it still breaks one, Pydantic AI sends the error back and the model tries again (Lecture 11).'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment
.venv\Scripts\Activate.ps1

# 2. Prompts #19 and #20 need no API key
python course_code\s02_pydantic\p019_defaults_and_field.py
python course_code\s02_pydantic\p020_constraints.py

# 3. Prompt #21 calls the model: set your key first
$env:ANTHROPIC_API_KEY = "sk-ant-...your key..."
python course_code\s02_pydantic\p021_field_descriptions.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`NameError: name ''Field'' is not defined`', 'Import it: `from pydantic import BaseModel, Field`.')
                    ,@('`PydanticDeprecatedSince20: Using extra keyword arguments on Field`', 'You wrote a wrong name, like `Field(max=5)`. The rule is **not** applied! Use `ge`, `le`, `gt`, `lt`, `max_length`...')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #19, change `default_factory=list` to `default_factory=lambda: ["todo"]`. What does every new task get?'
                    '**2.** In Prompt #20, add `min_length=3` to `title` and try `title="ok"`.'
                    '**3.** In Prompt #21, change the description of `reason` to "Why it fits, as a funny rhyme". Run it again: same prompt, different answer.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`Field()` adds defaults, rules and descriptions to a field.'
                    'Use `default_factory=list` so every object gets its own list.'
                    '`gt`, `ge`, `lt`, `le`, `min_length` and `max_length` are checked on every object.'
                    'Descriptions are instructions for the model: Pydantic AI sends them in the schema.'
                ) }
            )
        }

        # ------------------------------------------------------------------ Lecture 13
        @{
            n = 13
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Real data is rarely flat. A customer has an address; an order has many items. In Pydantic, a field can be **another model** or a **list of models**. Pydantic validates every level, and a single agent call can return the whole structure.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #22: an `Address` model inside a `Customer` model.'
                    'Read nested fields with dots, and see where nested errors point to.'
                    'Prompt #23: a list of `Item` models, filled by hand and by an agent.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do nested models work in Pydantic? Show me a model that has another model as a field, and how to create it from a nested dict.'
                   label = 'course_code/s02_pydantic/p022_nested_models.py'
                   code = @'
from pydantic import BaseModel, ValidationError


class Address(BaseModel):
    street: str
    city: str
    country: str


class Customer(BaseModel):
    name: str
    address: Address  # a model inside a model


# Nested data, like the JSON you get from an API (or from an AI).
data = {
    "name": "Ana Garcia",
    "address": {"street": "Gran Via 1", "city": "Madrid", "country": "Spain"},
}
customer = Customer(**data)

print(type(customer.address).__name__)  # the inner dict became an Address
print(customer.address.city)            # dot, dot: read nested fields

# Errors in nested data say exactly where they are.
try:
    Customer(name="Luis", address={"street": "Main St 5", "country": "USA"})
except ValidationError as error:
    problem = error.errors()[0]
    print(problem["loc"], "->", problem["msg"])
'@
                   output = @'
Address
Madrid
('address', 'city') -> Field required
'@ }
                @{ t = 'table'; widths = @(3400, 5626); rows = @(
                    ,@('Code', 'Meaning')
                    ,@('`address: Address`', 'The type hint is a model. Pydantic turns the inner dict into an `Address` and validates it.')
                    ,@('`customer.address.city`', 'One dot per level.')
                    ,@('`(''address'', ''city'')`', 'The error location is a **path**: the `city` field inside `address`.')
                ) }
                @{ t = 'p'; x = 'Define the inner model **first** (`Address` before `Customer`), so Python knows it when it reads the outer one.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I define a Pydantic field that is a list of models, like list[Item]? Can an AI agent return such a list from one sentence?'
                   label = 'course_code/s02_pydantic/p023_lists_of_models.py'
                   code = @'
from pydantic import BaseModel
from pydantic_ai import Agent


class Item(BaseModel):
    name: str
    quantity: int
    unit: str


class ShoppingList(BaseModel):
    items: list[Item]  # a list where every element is an Item


# By hand: each dict in the list becomes an Item.
weekend = ShoppingList(items=[
    {"name": "bread", "quantity": 1, "unit": "loaf"},
    {"name": "coffee", "quantity": 2, "unit": "bags"},
])
print(len(weekend.items), "items, first one:", weekend.items[0].name)

# With an agent: one sentence in, a list of Items out.
agent = Agent("anthropic:claude-haiku-5-5", output_type=ShoppingList)
result = agent.run_sync("I need 2 kilos of apples, a dozen eggs and 3 cartons of milk.")

for item in result.output.items:
    print(f"- {item.quantity} {item.unit} of {item.name}")
'@
                   run = 'I need 2 kilos of apples, a dozen eggs and 3 cartons of milk.'
                   output = @'
2 items, first one: bread
- 2 kg of apples
- 12 units of eggs
- 3 cartons of milk
'@ }
                @{ t = 'p'; x = 'Look at the eggs: the sentence said "a dozen", and the model wrote `quantity=12`, because the field is an `int`. The model did the conversion; Pydantic checked it. If one item in the list is invalid, the error location includes its position, for example `(''items'', 1, ''quantity'')`.' }
                @{ t = 'callout'; kind = 'idea'; title = 'Why this matters for AI'; lines = @(
                    'Without nested models you would need one agent call per item, or you would parse a long text yourself. With `list[Item]`, one call returns all items, already validated. Section 4 builds an invoice extractor with exactly this pattern (Lecture 35).'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment
.venv\Scripts\Activate.ps1

# 2. Prompt #22 needs no API key
python course_code\s02_pydantic\p022_nested_models.py

# 3. Prompt #23 calls the model: set your key first
$env:ANTHROPIC_API_KEY = "sk-ant-...your key..."
python course_code\s02_pydantic\p023_lists_of_models.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`NameError: name ''Address'' is not defined`', 'Move `class Address` above `class Customer`.')
                    ,@('`AttributeError: ''dict'' object has no attribute ''city''`', 'You read the raw `data` dict, not the model. Use `customer.address.city`.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #22, add `postal_code: str` to `Address`. Which line now fails, and what is the error path?'
                    '**2.** In Prompt #23, add a field `category: str` to `Item` and run it. The agent sorts your shopping by category.'
                    '**3.** Change the run prompt to a recipe: "What do I need for a Spanish omelette for four people?"'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'A field can be another model: Pydantic validates every level.'
                    'Read nested fields with dots: `customer.address.city`.'
                    '`list[Item]` holds many models; nested errors show their full path.'
                    'One agent call can return a whole nested structure.'
                ) }
            )
        }

        # ------------------------------------------------------------------ Lecture 14
        @{
            n = 14
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Some values may be **missing** (a contact without email). Some values must come from a **short list** (priority: low, medium or high). Pydantic has three tools for this: `Optional` (`| None`), `Literal` and `Enum`. They are some of the most useful types in Pydantic AI, because they stop the model from inventing values.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #24: optional fields, and the trap of `| None` without a default.'
                    'Prompt #25: `Literal` limits a field to a few exact values; an agent classifies a ticket.'
                    'Prompt #26: `Enum` gives those values names you can use in your code.'
                    'Literal or Enum? A short comparison.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I make a Pydantic field optional? Is a field with str | None required or not? What is the difference with str | None = None?'
                   label = 'course_code/s02_pydantic/p024_optional_fields.py'
                   code = @'
from pydantic import BaseModel, ValidationError


class Contact(BaseModel):
    name: str
    email: str | None = None  # optional: can be missing, then it is None
    phone: str | None         # can be None, but you MUST pass it!


ana = Contact(name="Ana", phone=None)
print(ana)

if ana.email is None:
    print("No email for", ana.name)

try:
    Contact(name="Luis")  # phone is missing
except ValidationError as error:
    problem = error.errors()[0]
    print(problem["loc"][0], "->", problem["msg"])
'@
                   output = @'
name='Ana' email=None phone=None
No email for Ana
phone -> Field required
'@ }
                @{ t = 'table'; widths = @(3000, 3013, 3013); rows = @(
                    ,@('Field', 'Can the value be None?', 'Can you leave it out?')
                    ,@('`email: str`', 'No', 'No')
                    ,@('`email: str | None`', 'Yes', '**No**: you must write `email=None`')
                    ,@('`email: str | None = None`', 'Yes', 'Yes: it becomes `None`')
                ) }
                @{ t = 'p'; x = 'Remember the rule from Lecture 10: **only a default makes a field optional**. `| None` just allows the value `None`. For a value that may be missing, write both: `str | None = None`.' }

                @{ t = 'prompt'; k = 2
                   learn = 'What is Literal in Python type hints? How does Pydantic use Literal to allow only a few exact values, and how does it help an AI agent classify text?'
                   label = 'course_code/s02_pydantic/p025_literal_choices.py'
                   code = @'
from typing import Literal

from pydantic import BaseModel, ValidationError
from pydantic_ai import Agent


class Ticket(BaseModel):
    summary: str
    priority: Literal["low", "medium", "high"]  # only these three values


try:
    Ticket(summary="Printer is slow", priority="urgent")
except ValidationError as error:
    print(error.errors()[0]["msg"])

# The model can only choose one of the allowed values.
agent = Agent("anthropic:claude-haiku-5-5", output_type=Ticket)
ticket = agent.run_sync(
    "My laptop screen is completely black and I have a demo in one hour!"
).output
print(ticket.priority, "-", ticket.summary)
'@
                   run = 'My laptop screen is completely black and I have a demo in one hour!'
                   output = @'
Input should be 'low', 'medium' or 'high'
high - Laptop screen is black; user has a demo in one hour
'@ }
                @{ t = 'p'; x = '`"urgent"` is a reasonable word, but it is not on the list, so Pydantic refuses it. That is exactly what you want from a classifier: your code can safely do `if ticket.priority == "high":`, because no other spelling can arrive.' }

                @{ t = 'prompt'; k = 3
                   learn = 'How do I use a Python Enum as a Pydantic field type? Why would I inherit from both str and Enum?'
                   label = 'course_code/s02_pydantic/p026_enum_fields.py'
                   code = @'
from enum import Enum

from pydantic import BaseModel
from pydantic_ai import Agent


class Sentiment(str, Enum):
    POSITIVE = "positive"
    NEGATIVE = "negative"
    MIXED = "mixed"


class Feedback(BaseModel):
    sentiment: Sentiment
    topic: str


# Text values become Enum members.
manual = Feedback(sentiment="positive", topic="price")
print(manual.sentiment, manual.sentiment is Sentiment.POSITIVE)

agent = Agent("anthropic:claude-haiku-5-5", output_type=Feedback)
feedback = agent.run_sync(
    "The delivery was two days late, but the support team was wonderful."
).output
print(feedback.sentiment.value, "-", feedback.topic)

# Your code compares with names, not with strings that could have typos.
if feedback.sentiment == Sentiment.MIXED:
    print("Good and bad points: send it to a human.")
'@
                   run = 'The delivery was two days late, but the support team was wonderful.'
                   output = @'
Sentiment.POSITIVE True
mixed - delivery and customer support
Good and bad points: send it to a human.
'@ }
                @{ t = 'table'; widths = @(3400, 5626); rows = @(
                    ,@('Code', 'Meaning')
                    ,@('`class Sentiment(str, Enum)`', 'An Enum whose values are also strings, so they turn into JSON text easily.')
                    ,@('`POSITIVE = "positive"`', 'A **name** for your code (`Sentiment.POSITIVE`) and a **value** for the data (`"positive"`).')
                    ,@('`feedback.sentiment.value`', 'The plain text value: `"mixed"`.')
                ) }
                @{ t = 'p'; x = 'If you write `Sentiment.MIXD`, Python fails immediately and your editor underlines it. A typo in the string `"mixd"` would fail silently.' }

                @{ t = 'h2'; x = 'Literal or Enum?' }
                @{ t = 'table'; widths = @(3000, 3013, 3013); rows = @(
                    ,@('', 'Literal', 'Enum')
                    ,@('Written as', '`Literal["low", "high"]`', 'A class with members')
                    ,@('Best for', 'A few values used in one model.', 'Values used in many places of your app.')
                    ,@('In your code', 'Plain strings: `"high"`', 'Names: `Priority.HIGH`, with autocomplete')
                    ,@('What the model sees', 'The same list of allowed values (an `enum` in the JSON Schema).', 'The same.')
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment
.venv\Scripts\Activate.ps1

# 2. Prompt #24 needs no API key
python course_code\s02_pydantic\p024_optional_fields.py

# 3. Prompts #25 and #26 call the model: set your key first
$env:ANTHROPIC_API_KEY = "sk-ant-...your key..."
python course_code\s02_pydantic\p025_literal_choices.py
python course_code\s02_pydantic\p026_enum_fields.py
'@ }
                @{ t = 'p'; x = 'Problems? See the **If you see / Do this** table in Lecture 1.' }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #24, give `phone` a default of `None`. Does `Contact(name="Luis")` work now?'
                    '**2.** In Prompt #25, add `"critical"` to the Literal and send the same run prompt. Which priority does the model choose now?'
                    '**3.** In Prompt #26, run three different reviews and print only the ones that are `Sentiment.NEGATIVE`.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`str | None = None` is an optional field; `str | None` alone is still required.'
                    '`Literal[...]` allows only a few exact values.'
                    '`Enum` gives allowed values names that your editor checks.'
                    'Both stop the model from inventing values, which makes classification reliable.'
                ) }
            )
        }

        # ------------------------------------------------------------------ Lecture 15
        @{
            n = 15
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Types and `Field()` rules cover most checks, but not all. "An email needs an @" or "check-out must be after check-in" are **your** rules. A **validator** is a small method in the model that checks or cleans a value. If it raises `ValueError`, Pydantic turns it into a normal ValidationError.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #27: `@field_validator` cleans one field and checks another.'
                    'Prompt #28: `@model_validator` checks two fields together.'
                    'Which one to use, and why validators matter for AI answers.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I write a custom validator for one field in Pydantic v2 with @field_validator? Show me one that cleans the value and one that rejects bad values.'
                   label = 'course_code/s02_pydantic/p027_field_validator.py'
                   code = @'
from pydantic import BaseModel, ValidationError, field_validator


class Signup(BaseModel):
    username: str
    email: str

    @field_validator("username")
    @classmethod
    def clean_username(cls, value: str) -> str:
        return value.strip().lower()  # whatever you return is stored

    @field_validator("email")
    @classmethod
    def check_email(cls, value: str) -> str:
        if "@" not in value:
            raise ValueError("an email address needs an @")
        return value


print(Signup(username="  Ana_Dev ", email="ana@example.com"))

try:
    Signup(username="luis", email="luis.example.com")
except ValidationError as error:
    problem = error.errors()[0]
    print(problem["loc"][0], "->", problem["msg"])
'@
                   output = @'
username='ana_dev' email='ana@example.com'
email -> Value error, an email address needs an @
'@ }
                @{ t = 'table'; widths = @(3400, 5626); rows = @(
                    ,@('Code', 'Meaning')
                    ,@('`@field_validator("username")`', 'This method validates the `username` field.')
                    ,@('`@classmethod`', 'Write it under `@field_validator`, as the Pydantic docs do. The method runs before the object exists, so it gets the class (`cls`), not `self`.')
                    ,@('`return value.strip().lower()`', 'The **returned** value is what the model stores, so a validator can also clean data.')
                    ,@('`raise ValueError("...")`', 'Rejects the value. Your message appears in the ValidationError.')
                ) }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I validate two fields together in Pydantic v2, like an end date that must be after a start date? Explain @model_validator(mode="after").'
                   label = 'course_code/s02_pydantic/p028_model_validator.py'
                   code = @'
from datetime import date

from pydantic import BaseModel, ValidationError, model_validator


class Booking(BaseModel):
    guest: str
    check_in: date
    check_out: date

    @model_validator(mode="after")  # runs after every field is valid
    def check_dates(self) -> "Booking":
        if self.check_out <= self.check_in:
            raise ValueError("check_out must be after check_in")
        return self


trip = Booking(guest="Ana", check_in="2027-05-01", check_out="2027-05-04")
print(trip.guest, (trip.check_out - trip.check_in).days, "nights")

try:
    Booking(guest="Luis", check_in="2027-05-04", check_out="2027-05-01")
except ValidationError as error:
    print(error.errors()[0]["msg"])
'@
                   output = @'
Ana 3 nights
Value error, check_out must be after check_in
'@ }
                @{ t = 'p'; x = 'With `mode="after"`, the method runs on the finished object, so you use `self` and real types: the text `"2027-05-01"` is already a `date` (Lecture 11). Always `return self` at the end.' }

                @{ t = 'h2'; x = 'Which validator do I need?' }
                @{ t = 'table'; widths = @(3000, 3013, 3013); rows = @(
                    ,@('', '@field_validator', '@model_validator(mode="after")')
                    ,@('Checks', 'One field.', 'Several fields together.')
                    ,@('Gets', 'The value (`cls, value`).', 'The whole object (`self`).')
                    ,@('Returns', 'The (cleaned) value.', '`self`')
                    ,@('Example', 'Email contains @.', 'Check-out after check-in; total = sum of lines.')
                ) }
                @{ t = 'callout'; kind = 'idea'; title = 'Why this matters for AI'; lines = @(
                    'Validators run on AI answers too. If the model returns a booking with the dates in the wrong order, your message "check_out must be after check_in" goes back to the model, and it corrects the answer. You will use a model validator to check invoice totals in Lecture 35.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment
.venv\Scripts\Activate.ps1

# 2. Both prompts need no API key
python course_code\s02_pydantic\p027_field_validator.py
python course_code\s02_pydantic\p028_model_validator.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('A field is `None` although you passed a value', 'Your field validator forgot `return value`.')
                    ,@('`@validator` or `@root_validator` in old tutorials', 'That is Pydantic v1. Use `@field_validator` and `@model_validator`.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #27, make `clean_username` also reject names shorter than 3 characters.'
                    '**2.** In Prompt #28, add a rule: a booking can be at most 30 nights.'
                    '**3.** Ask your AI assistant: "Rewrite this @field_validator with Annotated and AfterValidator." Compare both styles.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`@field_validator` checks or cleans one field; add `@classmethod` under it.'
                    '`@model_validator(mode="after")` checks fields together and returns `self`.'
                    'Raise `ValueError` to reject a value: it becomes a normal ValidationError.'
                    'Validators run on AI answers too, and their messages help the model correct itself.'
                ) }
            )
        }

        # ------------------------------------------------------------------ Lecture 16
        @{
            n = 16
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Models travel. You save them to files, send them to APIs and receive them as JSON text. Pydantic converts in both directions: **model to dict or JSON** (`model_dump`, `model_dump_json`) and **JSON to model** (`model_validate_json`). It can also describe a model as a **JSON Schema**, and that schema is exactly what Pydantic AI sends to the LLM.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #29: from a model to a dict and to JSON text.'
                    'Prompt #30: from JSON text back to a validated model.'
                    'Prompt #31: the JSON Schema, the "form" the model fills in.'
                    'End of Section 2: everything you learned, seen through Pydantic AI.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'What is the difference between model_dump and model_dump_json in Pydantic v2? Show me how to exclude fields and leave out None values.'
                   label = 'course_code/s02_pydantic/p029_model_dump.py'
                   code = @'
from datetime import date

from pydantic import BaseModel


class Invoice(BaseModel):
    number: str
    customer: str
    total: float
    issued: date
    notes: str | None = None


invoice = Invoice(number="F-001", customer="ACME", total=1210.0, issued="2027-01-15")

print(invoice.model_dump())                     # a Python dict
print(invoice.model_dump(exclude={"notes"}))    # leave fields out
print(invoice.model_dump_json())                # a JSON string
print(invoice.model_dump_json(exclude_none=True, indent=2))
'@
                   output = @'
{'number': 'F-001', 'customer': 'ACME', 'total': 1210.0, 'issued': datetime.date(2027, 1, 15), 'notes': None}
{'number': 'F-001', 'customer': 'ACME', 'total': 1210.0, 'issued': datetime.date(2027, 1, 15)}
{"number":"F-001","customer":"ACME","total":1210.0,"issued":"2027-01-15","notes":null}
{
  "number": "F-001",
  "customer": "ACME",
  "total": 1210.0,
  "issued": "2027-01-15"
}
'@ }
                @{ t = 'table'; widths = @(3600, 5426); rows = @(
                    ,@('Method', 'Gives you')
                    ,@('`model_dump()`', 'A Python **dict**. Values keep their Python types (`date`, `None`).')
                    ,@('`model_dump_json()`', 'A JSON **string**: dates become text, `None` becomes `null`. Ready for a file or an API.')
                    ,@('`exclude={"notes"}`', 'Leaves those fields out. `include={...}` does the opposite.')
                    ,@('`exclude_none=True`', 'Leaves out every field whose value is `None`.')
                    ,@('`indent=2`', 'Pretty JSON for people to read.')
                ) }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I turn a JSON string into a validated Pydantic model with model_validate_json? What happens if the JSON is broken?'
                   label = 'course_code/s02_pydantic/p030_model_validate_json.py'
                   code = @'
from pydantic import BaseModel, ValidationError


class Weather(BaseModel):
    city: str
    celsius: float
    sunny: bool


# Raw JSON text: from a file, an API... or an LLM answer.
raw = '{"city": "Seville", "celsius": "31.5", "sunny": true}'

weather = Weather.model_validate_json(raw)  # parse + validate in one step
print(weather)

# Broken JSON is a ValidationError too, not a crash somewhere later.
try:
    Weather.model_validate_json('{"city": "Oslo", "celsius": 4')
except ValidationError as error:
    print(error.errors()[0]["msg"])
'@
                   output = @'
city='Seville' celsius=31.5 sunny=True
Invalid JSON: EOF while parsing an object at line 1 column 29
'@ }
                @{ t = 'p'; x = 'One call replaces `json.loads()` + `Weather(**data)`, and every rule from this section still applies (`"31.5"` became `31.5`). This is, in essence, what Pydantic AI does with the model''s answer when you set `output_type`.' }
                @{ t = 'callout'; kind = 'tip'; title = 'From a dict instead of text?'; lines = @(
                    'Use `Weather.model_validate(data)`. It does the same as `Weather(**data)`, and reads well when the data comes from somewhere else.'
                ) }

                @{ t = 'prompt'; k = 3
                   learn = 'What is model_json_schema() in Pydantic? Explain the JSON Schema it produces and how Pydantic AI uses it to tell an LLM what to return.'
                   label = 'course_code/s02_pydantic/p031_model_json_schema.py'
                   code = @'
import json
from typing import Literal

from pydantic import BaseModel, Field


class Recipe(BaseModel):
    """A simple cooking recipe."""

    name: str = Field(description="Name of the dish")
    minutes: int = Field(gt=0, description="Total cooking time")
    level: Literal["easy", "medium", "hard"] = "easy"


# This JSON Schema is what Pydantic AI sends to the model with output_type=Recipe.
print(json.dumps(Recipe.model_json_schema(), indent=2))
'@
                   output = @'
{
  "description": "A simple cooking recipe.",
  "properties": {
    "name": {
      "description": "Name of the dish",
      "title": "Name",
      "type": "string"
    },
    "minutes": {
      "description": "Total cooking time",
      "exclusiveMinimum": 0,
      "title": "Minutes",
      "type": "integer"
    },
    "level": {
      "default": "easy",
      "enum": ["easy", "medium", "hard"],
      "title": "Level",
      "type": "string"
    }
  },
  "required": ["name", "minutes"],
  "title": "Recipe",
  "type": "object"
}
'@ }
                @{ t = 'p'; x = 'Every lecture of this section is in this schema:' }
                @{ t = 'table'; widths = @(3400, 3000, 2626); rows = @(
                    ,@('In your model', 'In the schema', 'Lecture')
                    ,@('The docstring', '`"description"` at the top', '10')
                    ,@('`str`, `int`', '`"type": "string"`, `"integer"`', '9, 10')
                    ,@('`Field(gt=0)`', '`"exclusiveMinimum": 0`', '12')
                    ,@('`Field(description=...)`', '`"description"` of the field', '12')
                    ,@('`Literal[...]` or `Enum`', '`"enum": [...]`', '14')
                    ,@('Fields without a default', '`"required": [...]`', '10, 14')
                ) }
                @{ t = 'p'; x = 'Custom validators (Lecture 15) are **not** in the schema: they are Python code. The model cannot see them in advance, but it does see their error messages when it breaks them.' }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment
.venv\Scripts\Activate.ps1

# 2. All three prompts need no API key
python course_code\s02_pydantic\p029_model_dump.py
python course_code\s02_pydantic\p030_model_validate_json.py
python course_code\s02_pydantic\p031_model_json_schema.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`PydanticDeprecatedSince20` after `.dict()` or `.json()`', 'Old Pydantic v1 names. They still work for now, but use `model_dump()` and `model_dump_json()`.')
                    ,@('`TypeError: Object of type date is not JSON serializable`', 'You used `json.dumps(model.model_dump())`. Use `model.model_dump_json()`, or `model_dump(mode="json")`.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #29, save the JSON to a file, read it back, and rebuild the invoice with `model_validate_json`.'
                    '**2.** In Prompt #30, change `"sunny": true` to `"sunny": "maybe"`. Which error do you get?'
                    '**3.** In Prompt #31, add an `ingredients: list[str]` field and find it in the schema.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`model_dump()` gives a dict; `model_dump_json()` gives JSON text.'
                    '`model_validate_json()` parses and validates JSON in one step.'
                    '`model_json_schema()` describes the model: types, rules, descriptions and choices.'
                    'Pydantic AI sends this schema to the LLM and validates the answer against it.'
                ) }
                @{ t = 'callout'; kind = 'idea'; title = 'End of Section 2'; lines = @(
                    'You now know the Pydantic features that Pydantic AI is built on. From Section 3 on, every model you write is also an instruction for an AI. Next: your first real agents.'
                ) }
            )
        }

        # ------------------------------------------------------------------ Lecture 17
        @{
            n = 17
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Everything in Pydantic AI starts with an **Agent**. For now, think of it as "an AI model plus its settings". You create it once, give it a prompt with `run_sync`, and read the answer in `result.output`. Section 2 taught you the data side; from now on, you build agents.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Welcome to Section 3: from Pydantic models to agents.'
                    'Prompt #32: the smallest agent, and the `"provider:model"` string.'
                    'Prompt #33: what `run_sync` waits for, what `result.output` holds, and why each run starts fresh.'
                    'The three steps of every agent: create, run, read.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'What is an Agent in Pydantic AI? Show me the smallest possible example and explain the "provider:model" string.'
                   label = 'course_code/s03_first_agents/p032_first_agent.py'
                   code = @'
from pydantic_ai import Agent

# "provider:model" says which company and which model to use.
agent = Agent("anthropic:claude-haiku-5-5")

result = agent.run_sync("What is the capital of Spain?")
print(result.output)
'@
                   run = 'What is the capital of Spain?'
                   output = @'
The capital of Spain is Madrid.
'@ }
                @{ t = 'table'; widths = @(3000, 6026); rows = @(
                    ,@('Part of the string', 'Meaning')
                    ,@('`anthropic`', 'The **provider**: the company that runs the model. Pydantic AI uses it to pick the right client and API key.')
                    ,@('`:`', 'Separates the provider from the model.')
                    ,@('`claude-haiku-5-5`', 'The **model** name, exactly as the provider writes it.')
                ) }
                @{ t = 'table'; widths = @(3000, 6026); rows = @(
                    ,@('Provider', 'Model string (example)')
                    ,@('Anthropic', '`anthropic:claude-haiku-5-5`')
                    ,@('OpenAI', '`openai:<model-name>`')
                    ,@('Google Gemini', '`google-gla:<model-name>`')
                ) }
                @{ t = 'p'; x = 'To use another provider, change **only the model string** and set that provider''s API key. Lecture 23 shows this in detail.' }

                @{ t = 'prompt'; k = 2
                   learn = 'In Pydantic AI, what does run_sync do, and what is inside result.output? What does "sync" mean? Does the agent remember earlier runs?'
                   label = 'course_code/s03_first_agents/p033_run_sync_output.py'
                   code = @'
from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5")

result = agent.run_sync("Write a haiku about Python.")  # waits for the answer
print(result.output)        # the answer
print(type(result.output))  # a plain str (until you set output_type)

# Each run is independent: the agent does not remember the haiku.
second = agent.run_sync("Now one about Java.")
print(second.output)
'@
                   run = '"Write a haiku about Python." and then "Now one about Java."'
                   output = @'
Indented with care,
the serpent reads like plain prose,
bugs slip through the cracks.
<class 'str'>
I'd be happy to write a haiku about Java! Could you tell me if you mean
the programming language, the island, or coffee?
'@ }
                @{ t = 'table'; widths = @(3200, 5826); rows = @(
                    ,@('Code', 'Meaning')
                    ,@('`agent.run_sync(prompt)`', 'Sends the prompt and **waits** ("synchronous") until the answer arrives.')
                    ,@('`result`', 'An object with the answer and details about the run (Lecture 18).')
                    ,@('`result.output`', 'The answer. A `str` by default; a model instance when you set `output_type` (Lecture 10).')
                ) }
                @{ t = 'p'; x = 'Look at the second answer: "Now one about Java" makes no sense to the model, because it never saw the first run. **Every run starts from zero.** Section 7 shows how to pass the conversation history so the agent remembers.' }
                @{ t = 'callout'; kind = 'tip'; title = 'Create once, run many times'; lines = @(
                    'An agent is cheap to keep and safe to reuse. Create it once, at the top of your file, and call `run_sync` as often as you need. Later you will also learn `run` (async, Lecture 64) and `run_stream` (streaming, Lecture 66).'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment and set your key
.venv\Scripts\Activate.ps1
$env:ANTHROPIC_API_KEY = "sk-ant-...your key..."

# 2. Both prompts call the model
python course_code\s03_first_agents\p032_first_agent.py
python course_code\s03_first_agents\p033_run_sync_output.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`UserError: Set the ANTHROPIC_API_KEY environment variable`', 'The key is missing in this terminal. Set it (Lecture 7), or load it from `.env`.')
                    ,@('`UserError: Unknown model: ...`', 'Check the string: provider, colon, model name, no spaces.')
                    ,@('`ModelHTTPError: status_code: 404`', 'The provider does not know this model name. Copy it from the provider''s model list.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Change the run prompt in Prompt #32 and run the file again.'
                    '**2.** In Prompt #33, change the second prompt to "Now write a haiku about Java, the programming language." Now it works without memory.'
                    '**3.** Add `print(result.usage)` at the end. That is Lecture 18.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'An **Agent** is your starting point in Pydantic AI.'
                    'You choose the model with a `"provider:model"` string.'
                    '`run_sync()` sends a prompt and waits; `result.output` is the answer.'
                    'Each run starts from zero: the agent does not remember earlier runs.'
                ) }
            )
        }

        # ------------------------------------------------------------------ Lecture 18
        @{
            n = 18
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    '`run_sync` returns more than the answer. The **result object** also tells you how many **tokens** the run used (what you pay for) and holds every **message** sent between your code and the model. You will use both all the time: usage to control cost, messages to debug and to build conversations.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #34: `result.usage`: input tokens, output tokens and requests.'
                    'Prompt #35: `result.all_messages()`: the full conversation of one run.'
                    'A map of the result object: what is a property and what is a method.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'What is result.usage in Pydantic AI? Explain input tokens, output tokens and requests, and why they matter for cost.'
                   label = 'course_code/s03_first_agents/p034_result_usage.py'
                   code = @'
from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5")
result = agent.run_sync("Explain what a Python list is in one sentence.")

print(result.output)
print(result.usage)  # a property: no parentheses

usage = result.usage
print("Input tokens: ", usage.input_tokens)   # what you sent
print("Output tokens:", usage.output_tokens)  # what the model wrote
print("Total tokens: ", usage.total_tokens)
print("Requests:     ", usage.requests)       # calls to the model in this run
'@
                   run = 'Explain what a Python list is in one sentence.'
                   output = @'
A Python list is an ordered, changeable collection of items written in square brackets.
RunUsage(input_tokens=17, output_tokens=21, requests=1)
Input tokens:  17
Output tokens: 21
Total tokens:  38
Requests:      1
'@ }
                @{ t = 'table'; widths = @(3000, 6026); rows = @(
                    ,@('Field', 'Meaning')
                    ,@('`input_tokens`', 'Tokens you **sent**: the prompt, the instructions and, later, history and tool definitions.')
                    ,@('`output_tokens`', 'Tokens the model **wrote**. They usually cost several times more than input tokens.')
                    ,@('`total_tokens`', 'Input plus output.')
                    ,@('`requests`', 'How many times the agent called the model. With tools (Section 5), one run can need several requests.')
                ) }
                @{ t = 'p'; x = 'A **token** is a piece of a word: about 4 characters of English text, or three quarters of a word. Providers charge per million tokens. Lecture 25 turns these numbers into money.' }
                @{ t = 'callout'; kind = 'warn'; title = 'Property, not method'; lines = @(
                    'In Pydantic AI 2.x, `usage` is a **property**: write `result.usage`. Old tutorials write `result.usage()`, which still works but shows a deprecation warning.'
                ) }

                @{ t = 'prompt'; k = 2
                   learn = 'What does result.all_messages() return in Pydantic AI? Explain ModelRequest, ModelResponse and their parts, with an example.'
                   label = 'course_code/s03_first_agents/p035_all_messages.py'
                   code = @'
from pydantic_ai import Agent

agent = Agent(
    "anthropic:claude-haiku-5-5",
    instructions="You are a friendly Python teacher. Answer in one sentence.",
)
result = agent.run_sync("Give me one tip to learn Python faster.")

messages = result.all_messages()  # a method: with parentheses
print(len(messages), "messages")

for message in messages:
    print(f"\n{message.kind.upper()}")  # 'request' (to the model) or 'response' (from it)
    if message.kind == "request" and message.instructions:
        print("  instructions:", message.instructions)
    for part in message.parts:
        print(f"  {part.part_kind}: {part.content}")
'@
                   run = 'Give me one tip to learn Python faster.'
                   output = @'
2 messages

REQUEST
  instructions: You are a friendly Python teacher. Answer in one sentence.
  user-prompt: Give me one tip to learn Python faster.

RESPONSE
  text: Write a little code every day, even just 15 minutes, because practice beats reading.
'@ }
                @{ t = 'table'; widths = @(3000, 6026); rows = @(
                    ,@('Message', 'What it contains')
                    ,@('`ModelRequest` (kind `request`)', 'What your code sent: the `instructions` and a `user-prompt` part with your prompt.')
                    ,@('`ModelResponse` (kind `response`)', 'What the model sent back: here one `text` part with the answer.')
                ) }
                @{ t = 'p'; x = 'A simple run has **2 messages**. A run with tools has more: the model asks for a tool, your code answers, and so on (Lecture 36). Section 7 explains every part type and uses these messages to build conversations.' }

                @{ t = 'h2'; x = 'A map of the result object' }
                @{ t = 'table'; widths = @(3200, 2000, 3826); rows = @(
                    ,@('Write', 'Kind', 'Gives you')
                    ,@('`result.output`', 'property', 'The answer (Lecture 17).')
                    ,@('`result.usage`', 'property', 'Tokens and requests (Prompt #34).')
                    ,@('`result.all_messages()`', 'method', 'Every message of the conversation, including history passed in (Prompt #35).')
                    ,@('`result.new_messages()`', 'method', 'Only the messages of this run (Lecture 57).')
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment and set your key
.venv\Scripts\Activate.ps1
$env:ANTHROPIC_API_KEY = "sk-ant-...your key..."

# 2. Both prompts call the model
python course_code\s03_first_agents\p034_result_usage.py
python course_code\s03_first_agents\p035_all_messages.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`<bound method ...all_messages of ...>`', 'You forgot the parentheses: `result.all_messages()`.')
                    ,@('`PydanticAIDeprecationWarning` after `result.usage()`', 'Remove the parentheses: `result.usage`.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #34, ask for "one sentence", then for "three paragraphs". Compare the output tokens.'
                    '**2.** In Prompt #35, make the instructions much longer. Which number in `result.usage` goes up?'
                    '**3.** Print `result.all_messages()` without the loop to see the raw objects.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`result.usage` (no parentheses) counts input tokens, output tokens and requests.'
                    'Tokens are what you pay for; output tokens cost more.'
                    '`result.all_messages()` (with parentheses) returns the requests and responses of the run.'
                    'Each message has parts: instructions, user prompt, text and, later, tool calls.'
                ) }
            )
        }

        # ------------------------------------------------------------------ Lecture 19
        @{
            n = 19
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    '**Instructions** are the text you give an agent once, when you create it: its role, its rules and the style of its answers. They are sent with every run, so the user does not have to repeat them. Good instructions are the cheapest way to get better answers.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #36: an agent with a role and rules; the user prompt stays short.'
                    'Prompt #37: the same question with three styles, only the instructions change.'
                    'A simple recipe for writing instructions.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'What are instructions in a Pydantic AI Agent? Show me an agent with a role and a few rules, and explain how instructions differ from the user prompt.'
                   label = 'course_code/s03_first_agents/p036_static_instructions.py'
                   code = @'
from pydantic_ai import Agent

guide = Agent(
    "anthropic:claude-haiku-5-5",
    instructions=(
        "You are a local food guide in Seville, Spain. "
        "Recommend one traditional place and one dish to order. "
        "Answer in at most two sentences."
    ),
)

# The user does not mention Seville: the instructions add that context.
result = guide.run_sync("Where should I eat tonight?")
print(result.output)
'@
                   run = 'Where should I eat tonight?'
                   output = @'
Head to a traditional tapas bar in the Santa Cruz quarter and order the espinacas con
garbanzos, a classic Sevillian dish of spinach and chickpeas.
'@ }
                @{ t = 'table'; widths = @(3000, 3013, 3013); rows = @(
                    ,@('', 'Instructions', 'User prompt')
                    ,@('Who writes it', 'You, the developer.', 'The user (or your code).')
                    ,@('When', 'Once, when you create the agent.', 'On every run.')
                    ,@('Contains', 'Role, rules, style, context.', 'The question or task.')
                    ,@('Example', '"You are a food guide in Seville..."', '"Where should I eat tonight?"')
                ) }
                @{ t = 'p'; x = 'The parentheses around the instructions let you split a long text over several lines. Python joins the pieces into one string, so keep a space at the end of each piece.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How can I use Pydantic AI instructions to control the style of the answers: length, format, tone and audience? Show me the same question with different instructions.'
                   label = 'course_code/s03_first_agents/p037_answer_style.py'
                   code = @'
from pydantic_ai import Agent

MODEL = "anthropic:claude-haiku-5-5"

styles = {
    "Child": "Explain like I am 8 years old. One short sentence, no technical words.",
    "Bullets": "Answer with exactly 3 bullet points of at most 8 words each.",
    "Expert": "You are a senior engineer. One precise sentence with the correct terms.",
}

# Same question, same model: only the instructions change.
for name, style in styles.items():
    agent = Agent(MODEL, instructions=style)
    print(f"--- {name}")
    print(agent.run_sync("What is an API?").output)
'@
                   run = 'What is an API?'
                   output = @'
--- Child
An API is like a waiter who takes your order to the kitchen and brings back your food.
--- Bullets
- A contract for how programs talk
- Defines requests you can send
- Returns data in a known format
--- Expert
An API is a defined interface of endpoints, operations and data formats through which
software components interact without exposing their internal implementation.
'@ }
                @{ t = 'p'; x = 'One question, three very different answers. Instructions can control the **audience** (child, expert), the **format** (bullets), and the **length** (one sentence, 8 words). Exact numbers like "exactly 3" work better than vague words like "short".' }

                @{ t = 'h2'; x = 'A recipe for good instructions' }
                @{ t = 'table'; widths = @(2400, 6626); rows = @(
                    ,@('Part', 'Example')
                    ,@('**Role**', '"You are a local food guide in Seville."')
                    ,@('**Task**', '"Recommend one traditional place and one dish."')
                    ,@('**Rules**', '"Never recommend chain restaurants."')
                    ,@('**Format**', '"Answer in at most two sentences."')
                ) }
                @{ t = 'callout'; kind = 'tip'; title = 'Instructions guide; types enforce'; lines = @(
                    'The model follows instructions very well, but nothing **checks** them. When your code needs a guarantee (a number, one of three values), use `output_type` with a Pydantic model, as in Section 2. Section 4 combines both.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment and set your key
.venv\Scripts\Activate.ps1
$env:ANTHROPIC_API_KEY = "sk-ant-...your key..."

# 2. Both prompts call the model
python course_code\s03_first_agents\p036_static_instructions.py
python course_code\s03_first_agents\p037_answer_style.py
'@ }
                @{ t = 'p'; x = 'Problems? See the **If you see / Do this** table in Lecture 17.' }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #36, change the city to your own city and ask the same question.'
                    '**2.** In Prompt #37, add a fourth style: "Answer as a short poem with a rhyme."'
                    '**3.** Ask your AI assistant: "Improve these instructions for a food guide agent" and test its version.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`instructions=` gives the agent its role, rules and style once.'
                    'They are sent with every run, so user prompts stay short.'
                    'Instructions control audience, format and length; exact numbers work best.'
                    'Instructions guide the model; `output_type` guarantees the result.'
                ) }
            )
        }

        # ------------------------------------------------------------------ Lecture 20
        @{
            n = 20
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Pydantic AI has two ways to give an agent its rules: `instructions` and `system_prompt`. In a single run they look the same. The difference appears when you continue a conversation: a **system prompt** is saved in the message history and travels with it; **instructions** belong to the agent that is running now. For most agents, use `instructions`.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #38: `system_prompt=` and where it is stored.'
                    'Prompt #39: continue a conversation with another agent and watch the rules.'
                    'Which one to choose.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'What is the system_prompt parameter of a Pydantic AI Agent? Where is the system prompt stored in the messages of a run?'
                   label = 'course_code/s03_first_agents/p038_system_prompt.py'
                   code = @'
from pydantic_ai import Agent

agent = Agent(
    "anthropic:claude-haiku-5-5",
    system_prompt="Answer every question with one word, in capital letters.",
)
result = agent.run_sync("What is the capital of France?")
print(result.output)

# A system prompt is stored as a PART of the first request message.
first_request = result.all_messages()[0]
for part in first_request.parts:
    print(f"{part.part_kind}: {part.content}")
'@
                   run = 'What is the capital of France?'
                   output = @'
PARIS
system-prompt: Answer every question with one word, in capital letters.
user-prompt: What is the capital of France?
'@ }
                @{ t = 'p'; x = 'Compare with Prompt #35. There, the instructions were a **field** of the request (`message.instructions`). Here, the system prompt is a **part** of the request, saved next to your prompt. That small difference decides what happens with history.' }

                @{ t = 'prompt'; k = 2
                   learn = 'In Pydantic AI, what happens to instructions and to system prompts when I pass message_history to a new run, maybe of a different agent? Which one should I use?'
                   label = 'course_code/s03_first_agents/p039_instructions_vs_history.py'
                   code = @'
from pydantic_ai import Agent

MODEL = "anthropic:claude-haiku-5-5"
RULE = "Answer every question with one word, in capital letters."

with_system_prompt = Agent(MODEL, system_prompt=RULE)
with_instructions = Agent(MODEL, instructions=RULE)
plain = Agent(MODEL)  # no rule at all

for name, first_agent in [("system_prompt", with_system_prompt),
                          ("instructions", with_instructions)]:
    first = first_agent.run_sync("Hello!")
    # The plain agent continues the SAME conversation.
    second = plain.run_sync("What is the capital of Italy?",
                            message_history=first.all_messages())
    print(f"{name:<14} -> {second.output}")
'@
                   run = '"Hello!" to the first agent, then "What is the capital of Italy?" to the plain agent'
                   output = @'
system_prompt  -> ROME
instructions   -> The capital of Italy is Rome.
'@ }
                @{ t = 'p'; x = '`message_history=` continues a conversation (Section 7 covers it in depth). In both cases the plain agent receives the old messages, but not the same rules:' }
                @{ t = 'bullets'; items = @(
                    '**system_prompt**: the rule is a part of the first message, so it travels with the history. The plain agent still answers "ROME".'
                    '**instructions**: only the **current** agent''s instructions are sent. The plain agent has none, so the old rule is gone and it answers normally.'
                ) }
                @{ t = 'callout'; kind = 'idea'; title = 'I checked what the model receives'; lines = @(
                    'The model''s wording can vary, but the rules it receives do not. In the second run, the system prompt is sent again from the history, and the old instructions are not sent. Section 14 shows how to check this yourself with `FunctionModel`.'
                ) }

                @{ t = 'h2'; x = 'Which one should I use?' }
                @{ t = 'table'; widths = @(3000, 3013, 3013); rows = @(
                    ,@('', '`instructions`', '`system_prompt`')
                    ,@('Stored', 'As a field of each request.', 'As a part of the first request.')
                    ,@('With message history', 'Only the current agent''s instructions are sent.', 'The old system prompt travels with the history.')
                    ,@('A new system prompt with history', 'Always sent (fresh every run).', 'Not added when history already exists.')
                    ,@('Use it when', '**Almost always.** Each agent keeps control of its own rules.', 'Earlier rules must stay in force, even for another agent.')
                ) }
                @{ t = 'p'; x = 'The rest of this course uses `instructions`, as the Pydantic AI documentation recommends.' }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment and set your key
.venv\Scripts\Activate.ps1
$env:ANTHROPIC_API_KEY = "sk-ant-...your key..."

# 2. Both prompts call the model
python course_code\s03_first_agents\p038_system_prompt.py
python course_code\s03_first_agents\p039_instructions_vs_history.py
'@ }
                @{ t = 'p'; x = 'Problems? See the **If you see / Do this** table in Lecture 17.' }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #38, use both `system_prompt=` and `instructions=` in the same agent and print all parts and the instructions.'
                    '**2.** In Prompt #39, give the plain agent its own instructions: "Answer in Spanish." What happens in each case?'
                    '**3.** Ask your AI assistant: "When would I want a system prompt to travel with the message history?"'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`system_prompt` is saved as a part of the first message and travels with the history.'
                    '`instructions` are sent fresh on every run, from the agent that is running.'
                    'In a single run they behave the same; the difference is in conversations.'
                    'Use `instructions` unless earlier rules must stay in force.'
                ) }
            )
        }

        # ------------------------------------------------------------------ Lecture 21
        @{
            n = 21
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Static instructions are fixed when you create the agent. **Dynamic instructions** are written by a function that Pydantic AI calls **at the start of every run**. Use them for anything that changes: today''s date, the user''s level, data from a database. Decorate the function with `@agent.instructions` and return a string.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #40: a decorated function that adapts the instructions to the user''s level.'
                    'Prompt #41: give the agent today''s date, the most common dynamic instruction.'
                    'How static and dynamic instructions are combined.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How does the @agent.instructions decorator work in Pydantic AI? When is the function called, and how is it different from instructions="..."?'
                   label = 'course_code/s03_first_agents/p040_instructions_decorator.py'
                   code = @'
from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5")

level = "beginner"  # Section 6 replaces this global variable with dependencies


@agent.instructions
def adapt_to_level() -> str:
    # Pydantic AI calls this function at the start of EVERY run.
    return f"The user is a {level} programmer. Explain at that level, in one sentence."


print("Beginner:", agent.run_sync("What is recursion?").output)

level = "expert"
print("Expert:  ", agent.run_sync("What is recursion?").output)
'@
                   run = 'What is recursion? (once for each level)'
                   output = @'
Beginner: Recursion is when a function calls itself to solve a smaller version of the same
problem, like Russian dolls nested inside each other.
Expert:   Recursion is a technique where a function invokes itself on a reduced subproblem
until it reaches a base case, with each call using a new stack frame.
'@ }
                @{ t = 'table'; widths = @(3400, 5626); rows = @(
                    ,@('Code', 'Meaning')
                    ,@('`@agent.instructions`', 'Registers the function as a source of instructions for **this** agent.')
                    ,@('`def adapt_to_level() -> str:`', 'A normal function that returns the instructions as text.')
                    ,@('Two runs, two levels', 'The function runs again on each run, so it reads the **current** value of `level`.')
                ) }
                @{ t = 'p'; x = 'A global variable keeps this example short, but it is fragile: two users at the same time would share it. Section 6 gives the function a `RunContext` with **dependencies** for each run (Lecture 51).' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I give a Pydantic AI agent today''s date with dynamic instructions? Why does an LLM not know the current date by itself?'
                   label = 'course_code/s03_first_agents/p041_current_date.py'
                   code = @'
from datetime import date

from pydantic_ai import Agent

agent = Agent(
    "anthropic:claude-haiku-5-5",
    instructions="You are a helpful assistant. Be brief.",  # static part
)


@agent.instructions
def add_today() -> str:  # dynamic part, added to the static one
    return f"Today is {date.today():%A, %d %B %Y}."


result = agent.run_sync(
    "What day is it today, and how many days are left until New Year's Eve?"
)
print(result.output)
print("Instructions sent:", result.all_messages()[0].instructions)
'@
                   run = 'What day is it today, and how many days are left until New Year''s Eve?'
                   output = @'
Today is Thursday, 3 December 2026. There are 28 days left until New Year's Eve.
Instructions sent: You are a helpful assistant. Be brief.

Today is Thursday, 03 December 2026.
'@ }
                @{ t = 'p'; x = 'An LLM learned from data that ends at its **training cutoff**. It has no clock, so without this line it would guess the date or refuse to answer. The last print shows the result: the static and dynamic instructions are joined, with a blank line between them, and sent as one text.' }
                @{ t = 'callout'; kind = 'tip'; title = 'Add as many as you need'; lines = @(
                    'An agent can have static instructions and several decorated functions. Pydantic AI joins them in order: first `instructions=...`, then each function in the order you defined it.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment and set your key
.venv\Scripts\Activate.ps1
$env:ANTHROPIC_API_KEY = "sk-ant-...your key..."

# 2. Both prompts call the model
python course_code\s03_first_agents\p040_instructions_decorator.py
python course_code\s03_first_agents\p041_current_date.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('The instructions never change', 'You wrote `instructions=f"..."` in `Agent(...)`. An f-string is built **once**; use a decorated function.')
                    ,@('The function is never called (no error)', 'Check the decorator: `@agent.instructions` with your **agent** variable, not `@Agent.instructions` with the class.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #41, add the current time with `datetime.now()` and ask "Is it morning or evening?"'
                    '**2.** In Prompt #40, add a second decorated function that returns "Always end with an emoji."'
                    '**3.** Remove `add_today` and ask the same question. What does the model answer without the date?'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`@agent.instructions` turns a function into instructions that are rebuilt on every run.'
                    'Use it for values that change: dates, user data, settings.'
                    'LLMs do not know today''s date; give it to them in the instructions.'
                    'Static and dynamic instructions are joined in order and sent as one text.'
                ) }
            )
        }

        @{
            n = 22
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    '**Model settings** tune how the model answers without changing your prompt. On current Claude models the two that matter most are **thinking** (how hard the model reasons before it answers) and **max_tokens** (the most it may write). You can set them on the agent, for every run, or on one run.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #42: the same puzzle with low and high thinking effort.'
                    'Prompt #43: what happens when an answer hits max_tokens.'
                    'Prompt #44: defaults on the agent, overrides on a run, and how they merge.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'What does the thinking setting do in Pydantic AI model settings? How is low effort different from high effort, and what does it cost?'
                   label = 'course_code/s03_first_agents/p042_thinking_effort.py'
                   code = @'
from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5")
question = (
    "A bat and a ball cost $1.10 in total. The bat costs $1.00 more than the ball. "
    "How much does the ball cost? Answer in one short sentence."
)

for effort in ("low", "high"):
    # thinking: how hard the model reasons (privately) before it writes the answer
    result = agent.run_sync(question, model_settings={"thinking": effort, "max_tokens": 4000})
    u = result.usage
    print(f"{effort:>4}: {result.output}")
    print(f"      output tokens: {u.output_tokens} (of which thinking: {u.output_reasoning_tokens})")
'@
                   run = 'The bat-and-ball puzzle, once per effort level'
                   output = @'
 low: The ball costs $0.05 (5 cents), since the bat costs $1.05 and $1.05 + $0.05 = $1.10.
      output tokens: 47 (of which thinking: 0)
high: The ball costs $0.05.
      output tokens: 32 (of which thinking: 20)
'@ }
                @{ t = 'table'; widths = @(3000, 6026); rows = @(
                    ,@('Effort', 'What happened')
                    ,@('`"low"`', 'No private thinking. The model reasoned **inside the answer**, so the reply is longer.')
                    ,@('`"high"`', 'It thought first (20 tokens you do not see in `output`), then gave a short, direct answer.')
                ) }
                @{ t = 'p'; x = 'Thinking tokens are output tokens, so you pay for them. Easy questions rarely need high effort; multi-step problems (maths, planning, code) usually benefit from it. Both levels got this puzzle right, but on harder ones high effort is the difference between a guess and a checked answer.' }
                @{ t = 'callout'; kind = 'warn'; title = 'temperature is gone on new Claude models'; lines = @(
                    'Older tutorials tune `temperature` and `top_p`. Claude Haiku 5.5, Sonnet 5.5 and Opus 5 do not accept them: Pydantic AI drops them with a warning. Use `thinking` to trade speed for care.'
                ) }

                @{ t = 'prompt'; k = 2
                   learn = 'What is max_tokens in Pydantic AI? What happens to the answer when the model reaches the limit, and how can my code notice?'
                   label = 'course_code/s03_first_agents/p043_max_tokens.py'
                   code = @'
from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5")

for limit in (1000, 60):
    # max_tokens: the most tokens the model may write in one reply (thinking included)
    result = agent.run_sync(
        "Explain how a rainbow forms.",
        model_settings={"thinking": "low", "max_tokens": limit},
    )
    print(f"max_tokens={limit}: {result.usage.output_tokens} tokens written, "
          f"finish_reason={result.response.finish_reason!r}")
    print("   ", result.output.replace("\n", " ")[:90], "...")
'@
                   run = 'Explain how a rainbow forms. (limit 1000, then 60)'
                   output = @'
max_tokens=1000: 701 tokens written, finish_reason='stop'
    A rainbow forms through the interaction of sunlight with water droplets in the air, primar ...
max_tokens=60: 60 tokens written, finish_reason='length'
    A rainbow forms through a combination of **refraction, reflection, and dispersion** of sun ...
'@ }
                @{ t = 'p'; x = 'With 60 tokens the model stopped in the middle of its explanation. Pydantic AI did not raise an error: it returned the text it had. `result.response.finish_reason` tells you why the reply ended: `''stop''` means the model finished, `''length''` means it hit `max_tokens`.' }
                @{ t = 'callout'; kind = 'tip'; title = 'Limit the length in the prompt too'; lines = @(
                    '`max_tokens` is a safety cap, not a style setting: it cuts the answer off. To get short answers, ask for them ("in one sentence") and keep `max_tokens` as the upper bound.'
                ) }

                @{ t = 'prompt'; k = 3
                   learn = 'In Pydantic AI, how do model_settings on the Agent and model_settings on run_sync combine? Which one wins?'
                   label = 'course_code/s03_first_agents/p044_settings_per_run.py'
                   code = @'
from pydantic_ai import Agent

# Defaults for every run of this agent: little thinking, short replies
agent = Agent(
    "anthropic:claude-haiku-5-5",
    model_settings={"thinking": "low", "max_tokens": 120},
)

default = agent.run_sync("Describe Paris.")
print("agent defaults :", default.usage.output_tokens, "tokens,", default.response.finish_reason)

# A run can override some settings; the others keep the agent's value (thinking stays "low")
longer = agent.run_sync("Describe Paris.", model_settings={"max_tokens": 1500})
print("run override   :", longer.usage.output_tokens, "tokens,", longer.response.finish_reason)
'@
                   run = 'Describe Paris. (agent defaults, then a per-run override)'
                   output = @'
agent defaults : 120 tokens, length
run override   : 649 tokens, stop
'@ }
                @{ t = 'table'; widths = @(3400, 5626); rows = @(
                    ,@('Where', 'Use it for')
                    ,@('`Agent(..., model_settings=...)`', 'The defaults of this agent, used on every run.')
                    ,@('`run_sync(..., model_settings=...)`', 'One run that needs something different. Only the keys you pass change; the rest keep the agent''s values.')
                ) }
                @{ t = 'p'; x = 'The settings are **merged key by key**, and the run wins on the keys it sets. Here the run changed only `max_tokens`, so `thinking` stayed `"low"`. The first run hit the 120-token cap (`length`); the second finished on its own (`stop`).' }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. All three prompts call the model
python course_code\s03_first_agents\p042_thinking_effort.py
python course_code\s03_first_agents\p043_max_tokens.py
python course_code\s03_first_agents\p044_settings_per_run.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('A warning that `temperature` was dropped', 'The model does not accept it. Remove it, or use `thinking` instead.')
                    ,@('Answers cut off mid-sentence', '`max_tokens` is too low, and with high thinking the thinking uses part of it. Raise it, or ask for a shorter answer.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #42, ask a harder puzzle (for example, "How many Sundays are there in 2027?") and compare the two levels.'
                    '**2.** In Prompt #43, set `max_tokens` to 20 with `thinking="high"`. How much of the reply is left?'
                    '**3.** In Prompt #44, override `thinking` on the second run instead of `max_tokens`.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`thinking` sets how hard the model reasons before answering; thinking tokens are billed as output.'
                    '`max_tokens` caps the reply; `finish_reason == "length"` tells you it was cut off.'
                    'Agent settings are defaults; run settings override them key by key.'
                    'New Claude models do not accept `temperature`; Pydantic AI drops it with a warning.'
                ) }
            )
        }

        @{
            n = 23
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Pydantic AI talks to many providers through one interface. The model string has the form `provider:model-name`, so moving an agent from Claude to GPT or Gemini is a one-line change: tools, instructions and output types stay as they are. When you need more control, such as your own API key in code or a different server, you build the model from a **model object** and a **provider object** instead.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #45: the same agent answers with Claude and with GPT, switched per run.'
                    'Prompt #46: a Gemini model string and the key it needs.'
                    'Prompt #47: `AnthropicModel` and `OpenAIChatModel` built with provider objects.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I switch a Pydantic AI agent from Claude to an OpenAI model? Can I change the model for a single run without creating a new agent?'
                   label = 'course_code/s03_first_agents/p045_openai_model_string.py'
                   code = @'
from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in plain English.")
question = "Explain what an API is to a 10-year-old, in two sentences."

# Same agent, same question: model= swaps the model for one run
for model in ["anthropic:claude-haiku-5-5", "openai:gpt-5.6-luna"]:
    result = agent.run_sync(question, model=model)
    u = result.usage
    print(f"--- {model}: {u.input_tokens} in / {u.output_tokens} out, ${u.cost:.6f}")
    print(result.output)
'@
                   run = 'Explain what an API is to a 10-year-old, in two sentences.'
                   output = @'
--- anthropic:claude-haiku-5-5: 39 in / 95 out, $0.000051
An API is like a waiter at a restaurant: you tell the waiter what you want from the kitchen, and the waiter brings it back to you without you needing to go into the kitchen yourself. It's a helper that lets two computer programs ask each other for things and share information in a set, agreed-upon way.
--- openai:gpt-5.6-luna: 31 in / 49 out, $0.000065
An API is like a waiter who takes your request to a computer program and brings back the information or service you asked for. It lets different apps and websites talk to each other without needing to know how each one works inside.
'@ }
                @{ t = 'p'; x = 'Both models used the same waiter picture, but in different words and lengths. The token counts differ even for the same question, because each provider splits text into tokens its own way, and the prices per token differ too. `result.usage.cost` gives you the real cost of each run, so you can compare models on your own prompts instead of on price lists.' }
                @{ t = 'callout'; kind = 'tip'; title = 'Each provider reads its own key'; lines = @(
                    '`openai:` models read `OPENAI_API_KEY` and `anthropic:` models read `ANTHROPIC_API_KEY`. Put both in your `.env` file. A model string with no key behind it fails only when you run it, with an error that names the variable to set.'
                ) }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I use a Google Gemini model in Pydantic AI? Which model string and which environment variable do I need?'
                   label = 'course_code/s03_first_agents/p046_gemini_model_string.py'
                   code = @'
from pydantic_ai import Agent

# "google:" uses the Gemini API with an API key
agent = Agent("google:gemini-3.8-flash", instructions="Answer in plain English.")

result = agent.run_sync("Explain what an API is to a 10-year-old, in two sentences.")
print(result.output)
print(result.usage)
'@
                   run = 'Explain what an API is to a 10-year-old, in two sentences.' }
                @{ t = 'p'; x = 'The code is the same as before; only the model string changed. You need a `GOOGLE_API_KEY` in your `.env` file (free from Google AI Studio). We show no output here because the answer will look like the two above; run it with your own key and compare the tokens and the cost with Prompt #45.' }
                @{ t = 'table'; widths = @(3000, 3600, 2426); rows = @(
                    ,@('Provider', 'Model string example', 'Key variable')
                    ,@('Anthropic', '`anthropic:claude-haiku-5-5`', '`ANTHROPIC_API_KEY`')
                    ,@('OpenAI', '`openai:gpt-5.6-luna`', '`OPENAI_API_KEY`')
                    ,@('Google Gemini', '`google:gemini-3.8-flash`', '`GOOGLE_API_KEY`')
                ) }

                @{ t = 'prompt'; k = 3
                   learn = 'What are model and provider objects in Pydantic AI, such as OpenAIChatModel and OpenAIProvider? When should I use them instead of a model string?'
                   label = 'course_code/s03_first_agents/p047_model_provider_objects.py'
                   code = @'
import os

from pydantic_ai import Agent
from pydantic_ai.models.anthropic import AnthropicModel
from pydantic_ai.models.openai import OpenAIChatModel
from pydantic_ai.providers.anthropic import AnthropicProvider
from pydantic_ai.providers.openai import OpenAIProvider

# The model object says which API format to use; the provider says where and with which key
claude = AnthropicModel("claude-haiku-5-5",
                        provider=AnthropicProvider(api_key=os.environ["ANTHROPIC_API_KEY"]))
gpt = OpenAIChatModel("gpt-5.6-luna",
                      provider=OpenAIProvider(api_key=os.environ["OPENAI_API_KEY"]))

for model in (claude, gpt):
    result = Agent(model).run_sync("Name one famous bridge. One word.")
    response = result.all_messages()[-1]
    print(f"{type(model).__name__:<16} {response.provider_name:<10} {response.model_name:<18} -> {result.output}")
'@
                   run = 'Name one famous bridge. One word.'
                   output = @'
AnthropicModel   anthropic  claude-haiku-5-5   -> Brooklyn
OpenAIChatModel  openai     gpt-5.6-luna       -> Brooklyn
'@ }
                @{ t = 'p'; x = 'This does exactly what the strings `anthropic:claude-haiku-5-5` and `openai:gpt-5.6-luna` do, written out in full. The **model** class decides the API format (Anthropic Messages or OpenAI Chat Completions); the **provider** decides where requests go and with which credentials. Every response records which provider and model produced it, which is useful when an app uses several.' }
                @{ t = 'table'; widths = @(4200, 4826); rows = @(
                    ,@('Use a model string when', 'Use model and provider objects when')
                    ,@('The key is in the usual environment variable', 'The key comes from a secrets manager or a user setting')
                    ,@('You use the provider''s normal servers', 'You need another address: a proxy, Azure, or a local server')
                    ,@('You want the shortest code', 'You need options that only the constructors accept')
                ) }
                @{ t = 'callout'; kind = 'tip'; title = 'One provider, many servers'; lines = @(
                    'Many services and local tools speak the OpenAI API format. `OpenAIChatModel` with `OpenAIProvider(base_url=...)` reaches any of them. That is how the next lecture connects Pydantic AI to a model running on your own computer with Ollama.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Add your keys to .env (one per line)
#    ANTHROPIC_API_KEY=sk-ant-...
#    OPENAI_API_KEY=sk-proj-...
#    GOOGLE_API_KEY=...            (only for Prompt #46)

# 2. Activate the environment
.venv\Scripts\Activate.ps1

# 3. Run the scripts
python course_code\s03_first_agents\p045_openai_model_string.py
python course_code\s03_first_agents\p046_gemini_model_string.py
python course_code\s03_first_agents\p047_model_provider_objects.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`UserError: Set the GOOGLE_API_KEY environment variable`', 'Add the key to `.env`. The same kind of error appears for any provider whose key is missing.')
                    ,@('`KeyError: ''OPENAI_API_KEY''` in Prompt #47', '`os.environ[...]` needs the key in `.env` and `load_dotenv()` at the top of the script.')
                    ,@('`model_not_found` from OpenAI', 'Your account cannot use that model. Pick another one from your OpenAI dashboard.')
                    ,@('A `DeprecatedModelWarning`', 'The provider is retiring that model. Switch to the replacement the warning names.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Add `output_type=int` to the agent in Prompt #45 and ask "How many legs does a spider have?" with both models.'
                    '**2.** Time each run in Prompt #45 with `time.perf_counter()`. Which model is faster for you?'
                    '**3.** In Prompt #47, print `result.usage` for each model and compare the costs.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Model strings have the form `provider:model-name`; changing provider is one line.'
                    '`run_sync(..., model=...)` changes the model for a single run.'
                    'Model and provider objects give full control over the key and the server.'
                ) }
            )
        }

        @{
            n = 24
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    '**Ollama** runs open models on your own computer. There is no API key, no cost per token, and your prompts never leave the machine, which matters for private data. The trade-off is that small local models are slower and less capable than the large hosted ones. Ollama speaks the OpenAI API format, so Pydantic AI connects to it the way lecture 23 connected to OpenAI, just with a different address.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Install Ollama and download `llama3.2`.'
                    'Prompt #48: list the local models and ask one a question through Ollama''s own API.'
                    'Prompt #49: the same model as a Pydantic AI agent, with structured output.'
                ) }

                @{ t = 'code'; label = 'Terminal (PowerShell): install Ollama and a model, once'; x = @'
# 1. Install Ollama (or download it from ollama.com)
winget install Ollama.Ollama

# 2. Download a small model (about 2 GB) and check it is there
ollama pull llama3.2
ollama list

# 3. Optional: chat with it in the terminal (type /bye to leave)
ollama run llama3.2
'@ }

                @{ t = 'prompt'; k = 1
                   learn = 'What is Ollama and how do I run a local model with it? How can I call the local model from Python without any framework?'
                   label = 'course_code/s03_first_agents/p048_ollama_local_model.py'
                   code = @'
import time

import httpx

OLLAMA = "http://localhost:11434"  # Ollama's local server: nothing leaves your computer

# 1. Which models are downloaded?
models = httpx.get(f"{OLLAMA}/api/tags").json()["models"]
for m in models:
    print(f"installed: {m['name']} ({m['size'] / 1e9:.1f} GB)")

# 2. Ask one of them a question with Ollama's own API (no Pydantic AI yet)
start = time.perf_counter()
reply = httpx.post(f"{OLLAMA}/api/generate", timeout=120, json={
    "model": "llama3.2",
    "prompt": "Explain what an API is to a 10-year-old, in two sentences.",
    "stream": False,
}).json()
print(f"answer ({time.perf_counter() - start:.1f} s, {reply['eval_count']} tokens):")
print(reply["response"])
'@
                   run = 'Explain what an API is to a 10-year-old, in two sentences.'
                   output = @'
installed: llama3.2:latest (2.0 GB)
answer (18.4 s, 67 tokens):
An API, or Application Programming Interface, is like a messenger that helps different computers talk to each other and share information, kind of like a secret language that only they understand. It's like a bridge that connects different websites, apps, or services, allowing them to work together and share data, like sending a message between friends!
'@ }
                @{ t = 'p'; x = 'It is the same question as in lecture 23. The answer is fine for a child, but it took 18 seconds, much longer than the hosted models. We ran it on a laptop with no graphics card: `ollama ps` showed the model running on `100% CPU`. With a supported GPU, the same model is many times faster. Notice there is no key and no cost: the server is on `localhost`.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I connect Pydantic AI to a model running in Ollama? Does structured output work with local models?'
                   label = 'course_code/s03_first_agents/p049_pydantic_ai_ollama.py'
                   code = @'
import time

from pydantic import BaseModel
from pydantic_ai import Agent
from pydantic_ai.models.openai import OpenAIChatModel
from pydantic_ai.providers.ollama import OllamaProvider

# Ollama speaks the OpenAI API format at /v1, so we use OpenAIChatModel with an Ollama provider
local = OpenAIChatModel("llama3.2", provider=OllamaProvider(base_url="http://localhost:11434/v1"))


class City(BaseModel):
    name: str
    country: str
    population_millions: float


agent = Agent(local, output_type=City)  # structured output works locally too

start = time.perf_counter()
result = agent.run_sync("Lisbon")
print(result.output)
print(f"{time.perf_counter() - start:.1f} s, {result.usage.requests} request(s), "
      f"{result.usage.total_tokens} tokens, cost: {result.usage.cost}")
'@
                   run = 'Lisbon'
                   output = @'
name='Lisbon' country='Portugal' population_millions=0.0
7.7 s, 1 request(s), 199 tokens, cost: None
'@ }
                @{ t = 'p'; x = 'Pydantic AI, the output model and the code are exactly what you would use with Claude; only the model object changed. The local model returned a valid `City`, but look at the population: **0.0**. The schema was respected, the fact was not. Claude Haiku answered 0.55 million for the same prompt in lecture 33. Small local models are good for simple, private tasks; check their answers before you rely on them. `cost: None` means no price is known, because there is none.' }
                @{ t = 'table'; widths = @(2600, 3213, 3213); rows = @(
                    ,@('', 'Hosted model (Claude, GPT)', 'Local model (Ollama)')
                    ,@('Cost', 'Per token', 'Free after the download')
                    ,@('Privacy', 'Prompts go to the provider', 'Prompts stay on your computer')
                    ,@('Speed', 'Fast, on any laptop', 'Depends on your hardware')
                    ,@('Quality', 'High', 'Lower for small models')
                    ,@('Needs', 'An API key and internet', 'Disk space, memory, ideally a GPU')
                ) }
                @{ t = 'callout'; kind = 'tip'; title = 'The short model string'; lines = @(
                    'Put `OLLAMA_BASE_URL=http://localhost:11434/v1` in your `.env` file and you can write `Agent("ollama:llama3.2")`, like any other model string. The provider object in Prompt #49 does the same thing without the environment variable.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Check that Ollama is running and the model is downloaded
ollama list

# 2. Activate the environment
.venv\Scripts\Activate.ps1

# 3. Run the scripts (no API key needed)
python course_code\s03_first_agents\p048_ollama_local_model.py
python course_code\s03_first_agents\p049_pydantic_ai_ollama.py

# 4. See where the model runs (CPU or GPU)
ollama ps
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`httpx.ConnectError` or connection refused', 'Ollama is not running. Start the Ollama app, or run `ollama serve` in another terminal.')
                    ,@('`model "llama3.2" not found`', 'Run `ollama pull llama3.2` first.')
                    ,@('`ReadTimeout` on the first run', 'Loading the model can be slow. Run it again, or raise the timeout.')
                    ,@('`UserError: Set the OLLAMA_BASE_URL environment variable`', 'You used `ollama:llama3.2` without the variable. Add it to `.env`, or use the provider object.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Run Prompt #49 three times. Does the population change?'
                    '**2.** Add `Field(description="In millions, for example 0.55")` to `population_millions` and run it again.'
                    '**3.** Download a larger model with `ollama pull`, change the name in Prompt #49 and compare speed and quality.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Ollama runs open models locally: no key, no token cost, full privacy.'
                    'Pydantic AI connects with `OllamaProvider`, or `ollama:` plus `OLLAMA_BASE_URL`.'
                    'Small local models are slower and less accurate: check what they return.'
                ) }
            )
        }

        @{
            n = 25
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Models read and write **tokens**, small pieces of text (about four characters of English each). Every request has **input tokens** (everything you send: instructions, history, tools and the prompt) and **output tokens** (what the model writes). You pay for both, and output tokens cost more. Pydantic AI counts them for you and can price the run.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #50: tokens per request and for the whole run.'
                    'Prompt #51: the cost of a run, and how a shorter answer cuts it.'
                    'What makes input and output tokens grow.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'In Pydantic AI, how do I read the input and output tokens of each request in a run, and the total for the run? Why can one run make several requests?'
                   label = 'course_code/s03_first_agents/p050_token_usage.py'
                   code = @'
from pydantic_ai import Agent
from pydantic_ai.messages import ModelResponse

agent = Agent("anthropic:claude-haiku-5-5", instructions="Be brief.")


@agent.tool_plain
def weather(city: str) -> str:
    """Current weather for a city."""
    return f"{city}: 19 °C, sunny"  # fixed data keeps the example short


result = agent.run_sync("What's the weather in Lisbon?")
print(result.output)

# Each ModelResponse carries the usage of the request that produced it
for i, msg in enumerate(m for m in result.all_messages() if isinstance(m, ModelResponse)):
    print(f"request {i + 1}: {msg.usage.input_tokens} in, {msg.usage.output_tokens} out")

# result.usage adds them up for the whole run
u = result.usage
print(f"whole run: {u.requests} requests, {u.input_tokens} in, {u.output_tokens} out")
'@
                   run = 'What''s the weather in Lisbon?'
                   output = @'
Lisbon is currently 19 °C and sunny.
request 1: 390 in, 50 out
request 2: 460 in, 20 out
whole run: 2 requests, 850 in, 70 out
'@ }
                @{ t = 'table'; widths = @(2600, 6426); rows = @(
                    ,@('Request', 'What the tokens were')
                    ,@('1', 'In: instructions + the tool''s description + the question. Out: the call to `weather`.')
                    ,@('2', 'In: everything again **plus** the tool call and its result. Out: the final sentence.')
                ) }
                @{ t = 'p'; x = 'The question was 7 words, yet the run used 850 input tokens. The tool description is sent on every request, and the second request repeats the whole conversation so far. That is why tools, long instructions and long chat histories raise the bill even when the user types very little.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I estimate the cost of a Pydantic AI run? Why do output tokens matter more than input tokens for the price?'
                   label = 'course_code/s03_first_agents/p051_cost_of_a_run.py'
                   code = @'
from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5")

for prompt in ("Explain what an API is.", "Explain what an API is, in one sentence."):
    u = agent.run_sync(prompt).usage
    # usage.cost: Pydantic AI prices the run with the model's current price list
    print(f"{prompt:<42} {u.input_tokens:>3} in {u.output_tokens:>4} out  ${u.cost:.6f}")
'@
                   run = 'Explain what an API is. (no limit, then in one sentence)'
                   output = @'
Explain what an API is.                     16 in  548 out  $0.000276
Explain what an API is, in one sentence.    22 in   46 out  $0.000025
'@ }
                @{ t = 'p'; x = 'Asking for one sentence added 6 input tokens but saved over 500 output tokens, and the run became about **eleven times cheaper**. `usage.cost` is worked out from a price list that ships with Pydantic AI, so treat it as a good estimate and check your provider''s bill for the exact amount.' }
                @{ t = 'callout'; kind = 'tip'; title = 'The cost formula'; lines = @(
                    'cost = input tokens × input price + output tokens × output price, with prices quoted **per million tokens**. Output prices are several times higher than input prices, so long answers are the first thing to trim.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Both prompts call the model
python course_code\s03_first_agents\p050_token_usage.py
python course_code\s03_first_agents\p051_cost_of_a_run.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`usage.cost` is `0` or missing', 'The price list has no entry for that model (for example a local model). Use the formula with your provider''s prices.')
                    ,@('Many more input tokens than expected', 'Count what is sent on **every** request: instructions, tool descriptions and history.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #50, add a second tool and compare the input tokens of request 1.'
                    '**2.** In Prompt #51, add `model_settings={"thinking": "high"}` and see how the output tokens and the cost change.'
                    '**3.** Run Prompt #51 three times. Does the cost of the long answer change? Why?'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Input tokens are everything you send; output tokens are everything the model writes, thinking included.'
                    'One run can make several requests; `result.usage` adds them up.'
                    'Tools, instructions and history are sent on every request.'
                    '`usage.cost` prices a run; short answers are the cheapest saving.'
                ) }
            )
        }

        @{
            n = 26
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'So far every agent returned a **string**. A string is fine for people but awkward for code: to use the answer you must parse it, and the model can change its wording on every run. With `output_type` you tell the agent what Python type you want back. Pydantic AI sends the model a JSON schema, validates the reply and gives you a real object.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #52: the same extraction as plain text and as a typed object.'
                    'What `output_type` sends to the model, and what you get back.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'In Pydantic AI, what is the difference between an agent that returns plain text and one with output_type set to a Pydantic model? Why is the second easier to use in code?'
                   label = 'course_code/s04_structured_output/p052_plain_vs_structured.py'
                   code = @'
from pydantic import BaseModel
from pydantic_ai import Agent

text = "Hi, I'm Lena, 34, and I live in Porto."
question = f"Extract the name, age and city: {text!r}"

# 1. Plain text: you get a string and must parse it yourself
plain = Agent("anthropic:claude-haiku-5-5")
answer = plain.run_sync(question).output
print("plain :", repr(answer))


# 2. Structured: you get a validated Python object
class Person(BaseModel):
    name: str
    age: int
    city: str


structured = Agent("anthropic:claude-haiku-5-5", output_type=Person)
person = structured.run_sync(question).output
print("typed :", repr(person))
print("next birthday:", person.age + 1)  # a real int, ready to use
'@
                   run = 'Extract the name, age and city: ''Hi, I''m Lena, 34, and I live in Porto.'''
                   output = @'
plain : "Here's the extracted information:\n\n- **Name:** Lena\n- **Age:** 34\n- **City:** Porto"
typed : Person(name='Lena', age=34, city='Porto')
next birthday: 35
'@ }
                @{ t = 'table'; widths = @(2600, 3213, 3213); rows = @(
                    ,@('', 'Plain text', 'output_type=Person')
                    ,@('What you get', 'A Markdown string', 'A `Person` object')
                    ,@('Reading the age', 'Parse the string yourself', '`person.age`, already an `int`')
                    ,@('If the format changes', 'Your parser breaks', 'Validation fails and the model is asked to retry')
                ) }
                @{ t = 'p'; x = 'The plain answer is correct but wrapped in Markdown, with bold labels and line breaks you would have to strip out. The typed answer needs no parsing: `person.age + 1` works because Pydantic has already checked that `age` is an integer.' }
                @{ t = 'callout'; kind = 'tip'; title = 'What the model receives'; lines = @(
                    'Pydantic AI turns `Person` into a JSON schema (field names, types and which are required) and sends it with the request. The model writes JSON that matches the schema, and Pydantic AI validates it into a `Person`. Try `print(Person.model_json_schema())` to see the schema.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Run the comparison (two calls to the model)
python course_code\s04_structured_output\p052_plain_vs_structured.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`UnexpectedModelBehavior: Exceeded maximum retries`', 'The model could not produce valid data. Check that the prompt really contains what the model asks for.')
                    ,@('The plain answer looks different from the book', 'That is normal: free text changes between runs. The typed answer keeps the same shape.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Add an `email: str` field to `Person` and run it. What does the model put there, since the text has no email?'
                    '**2.** Change `email` to `email: str | None = None` and run it again.'
                    '**3.** Print `Person.model_json_schema()` and find the `required` list.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Plain text is for people; structured output is for code.'
                    '`output_type` sends a JSON schema to the model and validates the reply.'
                    '`result.output` is then a real Python object with typed fields.'
                ) }
            )
        }

        @{
            n = 27
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    '`output_type` is not only for Pydantic models. Any type Pydantic can validate works, including plain `int`, `bool` and `list[str]`. These are perfect when you need one number, a yes or no, or a list of items: no class to write, and no string to parse.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #53: a count comes back as an `int`.'
                    'Prompt #54: a yes or no comes back as a `bool`.'
                    'Prompt #55: a list of names comes back as a `list[str]`.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I make a Pydantic AI agent return a plain int? What does the model actually send back, and what type is result.output?'
                   label = 'course_code/s04_structured_output/p053_output_int.py'
                   code = @'
from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5", output_type=int)
result = agent.run_sync("How many legs do 3 spiders and 2 cats have in total?")

print(result.output, type(result.output).__name__)
print("doubled:", result.output * 2)  # no int() conversion needed
'@
                   run = 'How many legs do 3 spiders and 2 cats have in total?'
                   output = @'
28 int
doubled: 56
'@ }
                @{ t = 'p'; x = 'Three spiders have 24 legs and two cats have 8, so 28 is right. The answer arrived as an `int`, not as the sentence "There are 28 legs in total", so you can do arithmetic with it straight away.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I use output_type=bool in Pydantic AI to classify texts as yes or no? How do instructions and output_type work together?'
                   label = 'course_code/s04_structured_output/p054_output_bool.py'
                   code = @'
from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5", output_type=bool,
              instructions="Answer whether the review is positive.")

reviews = ["Arrived early and works perfectly.", "Broke after two days.", "Not bad at all!"]
for review in reviews:
    positive = agent.run_sync(review).output
    print("👍" if positive else "👎", review)
'@
                   run = 'Three reviews, one run each'
                   output = @'
👍 Arrived early and works perfectly.
👎 Broke after two days.
👍 Not bad at all!
'@ }
                @{ t = 'p'; x = 'The instructions say **what** to decide; `output_type=bool` says **how** to answer. "Not bad at all!" contains the word "bad", which would fool a keyword filter, but the model reads it as positive. Because the result is a `bool`, it drops straight into an `if`.' }

                @{ t = 'prompt'; k = 3
                   learn = 'How do I get a Python list of strings from a Pydantic AI agent with output_type=list[str]?'
                   label = 'course_code/s04_structured_output/p055_output_list.py'
                   code = @'
from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5", output_type=list[str])
names = agent.run_sync("Give me 4 names for a coffee shop run by cats.").output

print(type(names).__name__, len(names))
for i, name in enumerate(names, 1):
    print(i, name)
'@
                   run = 'Give me 4 names for a coffee shop run by cats.'
                   output = @'
list 4
1 Purr & Brew Café
2 The Whisker Latte
3 Meowcha Coffee House
4 Catnap Espresso Bar
'@ }
                @{ t = 'p'; x = 'No numbering, bullets or "Here are some ideas:" to strip: you get exactly four strings in a list. `len(names)` also lets you check that the model gave the number you asked for.' }
                @{ t = 'callout'; kind = 'tip'; title = 'How a simple type is sent'; lines = @(
                    'A JSON schema must describe an object, so Pydantic AI wraps a simple type for you, for example `{"response": 28}`, and unwraps it before giving you the value. You never see the wrapper.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. One script per type
python course_code\s04_structured_output\p053_output_int.py
python course_code\s04_structured_output\p054_output_bool.py
python course_code\s04_structured_output\p055_output_list.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('Emojis print as `?` or raise `UnicodeEncodeError`', 'Your terminal is not using UTF-8. Run `$env:PYTHONIOENCODING = "utf-8"` first.')
                    ,@('The list has more or fewer items than you asked for', 'The count is a request, not a rule. Check `len()` and retry, or use an output validator (lecture 32).')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Change Prompt #53 to `output_type=float` and ask for the average of 3, 4 and 8.'
                    '**2.** Add the review "I wanted to love it." to Prompt #54. What does the model decide?'
                    '**3.** Use `output_type=list[int]` to ask for the first 6 prime numbers.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`int`, `float`, `bool`, `str` and `list[...]` all work as `output_type`.'
                    'Instructions say what to decide; the output type says the shape of the answer.'
                    'Simple types are wrapped and unwrapped for you.'
                ) }
            )
        }

        @{
            n = 28
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'When the answer has several parts, describe it with a Pydantic `BaseModel`: each field is one piece of data with its type. The agent returns an instance of that model, so the rest of your program works with normal attributes, and your editor can autocomplete them and check their types.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #56: a `Book` model as `output_type`, printed and dumped to JSON.'
                    'Prompt #57: a trip plan, then plain Python on the typed result.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I use a Pydantic BaseModel as the output_type of a Pydantic AI agent? How do I turn the result into JSON?'
                   label = 'course_code/s04_structured_output/p056_model_output.py'
                   code = @'
from pydantic import BaseModel
from pydantic_ai import Agent


class Book(BaseModel):
    title: str
    author: str
    year: int
    pages: int


agent = Agent("anthropic:claude-haiku-5-5", output_type=Book)
book = agent.run_sync("Recommend one classic science-fiction book.").output

print(book)
print(book.model_dump_json(indent=2))
'@
                   run = 'Recommend one classic science-fiction book.'
                   output = @'
title='Dune' author='Frank Herbert' year=1965 pages=412
{
  "title": "Dune",
  "author": "Frank Herbert",
  "year": 1965,
  "pages": 412
}
'@ }
                @{ t = 'p'; x = 'The prompt never mentions years or page counts. The model fills them in because the schema asks for them. `model_dump_json()` turns the object back into JSON, ready to save to a file or return from a web API.' }

                @{ t = 'prompt'; k = 2
                   learn = 'Once a Pydantic AI agent returns a typed object, how do I use it in normal Python code, for example to add up values from a list of nested models?'
                   label = 'course_code/s04_structured_output/p057_typed_result.py'
                   code = @'
from pydantic import BaseModel
from pydantic_ai import Agent


class DayPlan(BaseModel):
    day: int
    activity: str
    cost_eur: float


class Trip(BaseModel):
    city: str
    days: list[DayPlan]


agent = Agent("anthropic:claude-haiku-5-5", output_type=Trip)
trip = agent.run_sync("Plan a 3-day trip to Kyoto on a budget.").output

# Plain Python from here on: no parsing, and your editor knows every field
total = sum(d.cost_eur for d in trip.days)
cheapest = min(trip.days, key=lambda d: d.cost_eur)
print(f"{trip.city}: {len(trip.days)} days, about {total:.0f} EUR")
print(f"cheapest: day {cheapest.day}, {cheapest.cost_eur:.0f} EUR")
print("activity:", cheapest.activity[:60])
'@
                   run = 'Plan a 3-day trip to Kyoto on a budget.'
                   output = @'
Kyoto: 3 days, about 32 EUR
cheapest: day 1, 5 EUR
activity: Explore Fushimi Inari Taisha shrine's torii gate paths in th
'@ }
                @{ t = 'p'; x = '`sum()` and `min()` work on the result because `cost_eur` is a real `float` in every `DayPlan`. Doing the same with a text answer would mean finding the prices in sentences first. The last line cuts the activity at 60 characters to keep the output short.' }
                @{ t = 'callout'; kind = 'warn'; title = 'Valid is not the same as true'; lines = @(
                    'Validation checks types and shapes, not facts. A cost of 5 EUR for a day in Kyoto is a well-formed `float`, but whether it is realistic is up to the model. Check important values yourself, or with an output validator (lecture 32).'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Each script makes one call
python course_code\s04_structured_output\p056_model_output.py
python course_code\s04_structured_output\p057_typed_result.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('A different book or trip from the book', 'That is expected: the content changes, the shape does not.')
                    ,@('`ValidationError` when you build the model yourself', 'You passed a wrong type. The agent retries for you; your own code does not.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Add `genres: list[str]` to `Book` and run Prompt #56 again.'
                    '**2.** In Prompt #57, print the most expensive day as well.'
                    '**3.** Ask for a 5-day trip and check `len(trip.days)`.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'A `BaseModel` describes an answer with several typed parts.'
                    'The result is a normal Pydantic object: attributes, `model_dump()` and `model_dump_json()`.'
                    'Validation guarantees the shape, not that the facts are right.'
                ) }
            )
        }

        @{
            n = 29
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Field names and types tell the model **what** to return; descriptions tell it **how**. A `Field(description=...)` is copied into the JSON schema next to its field, so the model reads it right where it fills in the value. A docstring on the model becomes the description of the output as a whole.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #58: the same model with and without field descriptions.'
                    'Prompt #59: a rule in the docstring versus the same rule on the field.'
                    'Descriptions guide the model; they do not enforce anything.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do Field descriptions in a Pydantic output model change what a Pydantic AI agent returns? Show units and date formats.'
                   label = 'course_code/s04_structured_output/p058_field_descriptions.py'
                   code = @'
from pydantic import BaseModel, Field
from pydantic_ai import Agent

text = "Trail shoes, waterproof, 129.90 dollars, on sale from 1 March 2027"


class Plain(BaseModel):
    price: float
    start: str


class Described(BaseModel):
    price: int = Field(description="Price in euro cents (1 USD = 0.92 EUR)")
    start: str = Field(description="Sale start date in ISO format YYYY-MM-DD")


for model in (Plain, Described):
    out = Agent("anthropic:claude-haiku-5-5", output_type=model).run_sync(text).output
    print(f"{model.__name__:<9}", out)
'@
                   run = 'Trail shoes, waterproof, 129.90 dollars, on sale from 1 March 2027'
                   output = @'
Plain     price=129.9 start='2027-03-01'
Described price=11951 start='2027-03-01'
'@ }
                @{ t = 'p'; x = 'Without a description the model copies the price as it is, in dollars. With one, it converts to euros and to cents: 129.90 × 0.92 = 119.51 EUR, which is 11951 cents. The date came back in ISO format both times here, but only `Described` asks for it, so only `Described` can rely on it.' }

                @{ t = 'prompt'; k = 2
                   learn = 'In Pydantic AI, where does the docstring of an output model go, and how is that different from a Field description? Which one does the model follow better?'
                   label = 'course_code/s04_structured_output/p059_model_docstring.py'
                   code = @'
from pydantic import BaseModel, Field
from pydantic_ai import Agent


class DocOnly(BaseModel):
    """A newspaper headline: at most 6 words, present tense."""

    text: str


class OnField(BaseModel):
    """A newspaper headline."""

    text: str = Field(description="At most 6 words, present tense")


news = "The city council voted 7-2 to close Main Street to cars on Sundays."
for model in (DocOnly, OnField):
    out = Agent("anthropic:claude-haiku-5-5", output_type=model).run_sync(
        f"Write a headline for: {news}").output
    print(f"{model.__name__:<8} {len(out.text.split()):>2} words: {out.text}")
'@
                   run = 'Write a headline for: The city council voted 7-2 to close Main Street to cars on Sundays.'
                   output = @'
DocOnly  12 words: City Council Votes 7-2 to Close Main Street to Cars on Sundays
OnField   8 words: City Council Closes Main Street to Cars Sundays
'@ }
                @{ t = 'table'; widths = @(2600, 6426); rows = @(
                    ,@('Where the rule is', 'Where the model sees it')
                    ,@('Class docstring', 'The description of the whole output, away from the field it is about.')
                    ,@('`Field(description=...)`', 'Inside the schema, right next to `text`, where the model writes the value.')
                ) }
                @{ t = 'p'; x = 'We ran this twice and got the same pattern both times. With the rule only in the docstring, the model ignored it and wrote 12 words. With the rule on the field, it wrote 8: much closer, but still not 6. Use the docstring to say what the object is, put rules about a value on its field, and when a rule **must** hold, check it in code with an output validator (lecture 32).' }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Each script compares two output models
python course_code\s04_structured_output\p058_field_descriptions.py
python course_code\s04_structured_output\p059_model_docstring.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('A rule in a description is ignored', 'Move it from the docstring to the field, make it more specific, or enforce it with an output validator.')
                    ,@('The price is a float when you wanted cents', 'Make the field `int`: the type is a stronger signal than the description.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #58, print `Described.model_json_schema()` and find the descriptions.'
                    '**2.** In Prompt #59, add `max_length=40` to the `Field` and run it. What happens when the model writes a longer headline?'
                    '**3.** Add a `currency: str` field to `Described` with the description "ISO 4217 code".'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`Field(description=...)` sets units, formats and rules for one value.'
                    'The class docstring describes the output as a whole.'
                    'Descriptions are guidance; types and validators are guarantees.'
                ) }
            )
        }

        @{
            n = 30
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Real data is rarely one flat record. Use `list[Model]` when the text holds several items of the same kind, and put models inside models when one item has parts of its own. Pydantic validates the whole tree in one go.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #60: every meeting in a note, as a `list[Meeting]`.'
                    'Prompt #61: a recipe with a list of `Ingredient` models inside it.'
                    'Optional fields for data the text may not contain.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I extract a list of Pydantic objects with a Pydantic AI agent? How do optional fields handle data that is missing from the text?'
                   label = 'course_code/s04_structured_output/p060_list_of_models.py'
                   code = @'
from pydantic import BaseModel
from pydantic_ai import Agent


class Meeting(BaseModel):
    title: str
    day: str
    time: str
    minutes: int | None = None  # only when the text says how long


agent = Agent("anthropic:claude-haiku-5-5", output_type=list[Meeting])
notes = "Standup Mon 9:30, design review Wed 14:00 (1 h), 1:1 with Sam Fri 11:00"
for m in agent.run_sync(f"Extract every meeting: {notes!r}").output:
    print(m)
'@
                   run = 'Extract every meeting: ''Standup Mon 9:30, design review Wed 14:00 (1 h), 1:1 with Sam Fri 11:00'''
                   output = @'
title='Standup' day='Mon' time='9:30' minutes=None
title='design review' day='Wed' time='14:00' minutes=60
title='1:1 with Sam' day='Fri' time='11:00' minutes=None
'@ }
                @{ t = 'p'; x = 'Only the design review has a length, so only it gets `minutes=60` (the model turned "1 h" into minutes). The other two get `None` instead of an invented value. Making a field optional is how you tell the model "leave this empty if you do not know".' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I return nested Pydantic models from a Pydantic AI agent, for example a recipe that contains a list of ingredient models?'
                   label = 'course_code/s04_structured_output/p061_nested_output.py'
                   code = @'
from pydantic import BaseModel
from pydantic_ai import Agent


class Ingredient(BaseModel):
    name: str
    amount: float
    unit: str


class Recipe(BaseModel):
    title: str
    servings: int
    ingredients: list[Ingredient]  # a list of models inside a model
    steps: list[str]


agent = Agent("anthropic:claude-haiku-5-5", output_type=Recipe)
recipe = agent.run_sync("Create a recipe card for pancakes for 2 people.").output

print(f"{recipe.title} (serves {recipe.servings})")
for ing in recipe.ingredients:
    print(f"  {ing.amount:g} {ing.unit} {ing.name}")
print(f"{len(recipe.steps)} steps, first: {recipe.steps[0]}")
'@
                   run = 'Create a recipe card for pancakes for 2 people.'
                   output = @'
Classic Fluffy Pancakes (serves 2)
  1 cup all-purpose flour
  1.5 teaspoon baking powder
  1 tablespoon sugar
  0.25 teaspoon salt
  0.75 cup milk
  1 whole egg
  2 tablespoon melted butter
  0.5 teaspoon vanilla extract
  1 tablespoon neutral oil or butter for greasing
7 steps, first: In a large bowl, whisk together the flour, baking powder, sugar, and salt.
'@ }
                @{ t = 'p'; x = 'Every amount is a `float`, so scaling the recipe is one line: `ing.amount * 2`. Splitting amount, unit and name into separate fields is what makes that possible; "1 cup flour" as a single string could not be scaled.' }
                @{ t = 'callout'; kind = 'tip'; title = 'Keep nesting shallow'; lines = @(
                    'Two or three levels are easy for the model to fill in. Very deep or very large schemas cost more input tokens on every request and give the model more ways to go wrong. If a schema keeps growing, split the job into two agents.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Each script makes one call
python course_code\s04_structured_output\p060_list_of_models.py
python course_code\s04_structured_output\p061_nested_output.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('An optional field filled with a made-up value', 'Say when to leave it empty in a `Field(description=...)`, for example "None unless the text gives a length".')
                    ,@('An item missing from the list', 'Number the items in the prompt, or ask the model to return them in the order they appear.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Add `attendees: list[str] = []` to `Meeting`. Who does the model list for the 1:1?'
                    '**2.** In Prompt #61, print the recipe scaled for 6 people.'
                    '**3.** Add a `Nutrition` model with `calories: int` and nest it in `Recipe`.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`list[Model]` extracts many items of the same kind in one call.'
                    'Models can contain other models; Pydantic validates the whole tree.'
                    'Optional fields (`X | None = None`) stop the model inventing missing data.'
                ) }
            )
        }

        @{
            n = 31
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Real input is mixed: a support inbox gets refund requests **and** bug reports, and some questions simply have no answer. Give `output_type` a **list** of types and the model picks the one that fits each message. Your code then checks which type came back with `isinstance`, and every branch gets fully typed data.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #62: `[Refund, BugReport]` sorts support messages into two shapes.'
                    'Prompt #63: a `CannotAnswer` type gives the model an honest way out.'
                    'Prompt #64: `[Booking, str]` lets the model chat when no booking is asked for.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I give a Pydantic AI agent several possible output models, so it picks the right one for each input? How do I find out which one it returned?'
                   label = 'course_code/s04_structured_output/p062_union_of_models.py'
                   code = @'
from pydantic import BaseModel
from pydantic_ai import Agent


class Refund(BaseModel):
    order_id: str
    reason: str


class BugReport(BaseModel):
    feature: str
    steps: list[str]


# A list of types: the model picks the one that fits each message
agent = Agent("anthropic:claude-haiku-5-5", output_type=[Refund, BugReport])

messages = [
    "Order A-1042 arrived broken, I want my money back.",
    "When I click Export, then pick PDF, the app freezes.",
]
for msg in messages:
    out = agent.run_sync(msg).output
    print(type(out).__name__, "->", out)
'@
                   run = 'Two support messages, one about money and one about a bug'
                   output = @'
Refund -> order_id='A-1042' reason='Order arrived broken; customer requests a refund.'
BugReport -> feature='Export to PDF' steps=['Click Export', 'Select PDF', 'App freezes']
'@ }
                @{ t = 'p'; x = 'One agent, two different results. Pydantic AI turns each type into its own output tool, and the model calls the one that matches the message. The bug report even came back with the steps split into a list, ready to paste into an issue tracker.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How can a Pydantic AI agent say "I cannot answer this" in a structured way instead of making something up? Show a failure output type.'
                   label = 'course_code/s04_structured_output/p063_failure_type.py'
                   code = @'
from pydantic import BaseModel
from pydantic_ai import Agent


class Answer(BaseModel):
    answer: str
    confidence: float  # 0 to 1


class CannotAnswer(BaseModel):
    """Use this when the question cannot be answered reliably."""

    reason: str


agent = Agent("anthropic:claude-haiku-5-5", output_type=[Answer, CannotAnswer])

for q in ["What is the capital of Australia?", "What did my neighbour eat for breakfast?"]:
    out = agent.run_sync(q).output
    if isinstance(out, CannotAnswer):
        print(f"{q}\n  -> cannot answer: {out.reason}")
    else:
        print(f"{q}\n  -> {out.answer} (confidence {out.confidence})")
'@
                   run = 'One question the agent can answer, one it cannot'
                   output = @'
What is the capital of Australia?
  -> Canberra (confidence 0.99)
What did my neighbour eat for breakfast?
  -> cannot answer: I have no way of knowing what your neighbour ate for breakfast. I don't have access to their private information, and nothing in our conversation tells me about it. If you know them, you could ask them directly.
'@ }
                @{ t = 'p'; x = 'With only `Answer` available, the model would have to fill in `answer` for the breakfast question too, and might invent something. `CannotAnswer` gives it an honest way out. Its docstring becomes the description of that output tool (lecture 29), which tells the model **when** to use it.' }

                @{ t = 'prompt'; k = 3
                   learn = 'In Pydantic AI, what happens if I put str in the output_type list next to a model? When does the agent return text and when does it return the model?'
                   label = 'course_code/s04_structured_output/p064_text_or_data.py'
                   code = @'
from pydantic import BaseModel
from pydantic_ai import Agent


class Booking(BaseModel):
    destination: str
    date: str  # YYYY-MM-DD
    passengers: int


# str in the list lets the model answer in plain text when no booking is asked for
agent = Agent("anthropic:claude-haiku-5-5", output_type=[Booking, str],
              instructions="You are a travel desk. Today is 2027-04-20.")

for msg in ["Two seats to Rome on 3 May, please.", "Hi! What can you help me with?"]:
    out = agent.run_sync(msg).output
    if isinstance(out, Booking):
        print("BOOK:", out)
    else:
        print("TEXT:", out[:90])
'@
                   run = 'A booking request, then small talk'
                   output = @'
BOOK: destination='Rome' date='2027-05-03' passengers=2
TEXT: I'm a travel desk assistant, so I can help you plan and book trips. To get started, I'll n
'@ }
                @{ t = 'p'; x = 'The booking request became a `Booking`, with "3 May" turned into `2027-05-03` thanks to the date in the instructions. The greeting became plain text. Without `str` in the list, the model would have to return a `Booking` for "Hi!" as well, with made-up values.' }
                @{ t = 'table'; widths = @(3000, 6026); rows = @(
                    ,@('output_type', 'Use it when')
                    ,@('`[A, B]`', 'The input can be one of several kinds of thing.')
                    ,@('`[Answer, CannotAnswer]`', 'Some inputs have no valid answer and you want to know.')
                    ,@('`[Model, str]`', 'The agent also chats, and only sometimes produces data.')
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Each script makes two calls
python course_code\s04_structured_output\p062_union_of_models.py
python course_code\s04_structured_output\p063_failure_type.py
python course_code\s04_structured_output\p064_text_or_data.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('The model picks the wrong type', 'Add a docstring to each model that says when to use it.')
                    ,@('Your editor complains about `out.order_id`', 'Check the type first with `isinstance`; until then `out` could be either model.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Add a `Question` model to Prompt #62 and send "Do you ship to Canada?".'
                    '**2.** In Prompt #63, ask "Who will win the next World Cup?". Which type comes back?'
                    '**3.** Remove `str` from Prompt #64 and send "Hi!" again. What booking does the model invent?'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'A list of types in `output_type` lets the model choose the right shape.'
                    'A failure type is better than a model forced to invent an answer.'
                    'Add `str` to the list when the agent should also be able to just talk.'
                ) }
            )
        }

        @{
            n = 32
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Pydantic checks types; your business has more rules than that. An **output validator** is a function that runs after Pydantic has built the object. It can clean the data up, or it can raise `ModelRetry` with a message, which is sent back to the model so it can try again. This is how you turn "the model usually follows the rule" into "the rule always holds".'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #65: an output validator that cleans tags up.'
                    'Prompt #66: `ModelRetry` enforces the 6-word headline from lecture 29.'
                    'What happens when the model runs out of retries.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'What is @agent.output_validator in Pydantic AI? When does it run, and can it change the output before I get it?'
                   label = 'course_code/s04_structured_output/p065_output_validator.py'
                   code = @'
from pydantic import BaseModel
from pydantic_ai import Agent


class Tags(BaseModel):
    tags: list[str]


agent = Agent("anthropic:claude-haiku-5-5", output_type=Tags)


@agent.output_validator
def clean_tags(tags: Tags) -> Tags:
    # Runs after Pydantic validation; whatever it returns becomes result.output
    print("model sent:", tags.tags)
    cleaned = {t.strip().lower().replace(" ", "-") for t in tags.tags}
    return Tags(tags=sorted(cleaned))


result = agent.run_sync("Suggest 5 tags for a blog post about cooking pasta in Italy.")
print("you get:   ", result.output.tags)
'@
                   run = 'Suggest 5 tags for a blog post about cooking pasta in Italy.'
                   output = @'
model sent: ['Italian cuisine', 'pasta cooking', 'Italy travel', 'authentic recipes', 'food culture']
you get:    ['authentic-recipes', 'food-culture', 'italian-cuisine', 'italy-travel', 'pasta-cooking']
'@ }
                @{ t = 'p'; x = 'The model wrote tags the way people do, with capitals and spaces. The validator turned them into URL-friendly slugs, removed duplicates (the `set`) and sorted them. Your code only ever sees the cleaned version, so the format is guaranteed whatever the model writes.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How does raising ModelRetry in a Pydantic AI output validator work? What does the model receive, and what does the retries setting control?'
                   label = 'course_code/s04_structured_output/p066_model_retry.py'
                   code = @'
from pydantic import BaseModel, Field
from pydantic_ai import Agent, ModelRetry


class Headline(BaseModel):
    text: str = Field(description="At most 6 words, present tense")


agent = Agent("anthropic:claude-haiku-5-5", output_type=Headline, retries=3)


@agent.output_validator
def at_most_six_words(h: Headline) -> Headline:
    words = len(h.text.split())
    print(f"  checking: {h.text!r} ({words} words)")
    if words > 6:
        # The message goes back to the model, which tries again
        raise ModelRetry(f"{words} words is too long: remove {words - 6} word(s).")
    return h


news = "The city council voted 7-2 to close Main Street to cars on Sundays."
result = agent.run_sync(f"Write a headline for: {news}")
print("final:", result.output.text)
print("requests:", result.usage.requests)
'@
                   run = 'Write a headline for: The city council voted 7-2 to close Main Street to cars on Sundays.'
                   output = @'
  checking: 'Council Votes 7-2 to Close Main Street Sundays' (8 words)
  checking: 'Council Closes Main Street to Cars Sundays' (7 words)
  checking: 'Council Closes Main Street to Cars Sundays' (7 words)
  checking: 'Council Closes Main Street to Cars' (6 words)
final: Council Closes Main Street to Cars
requests: 4
'@ }
                @{ t = 'p'; x = 'In lecture 29 the field description alone got the model down to 8 words. Here the validator makes the rule hold. Look at attempts 2 and 3: the model sent the same 7-word headline twice before it finally dropped "Sundays". That is why the message in `ModelRetry` should say exactly what to fix, and why we raised `retries` to 3. The run took 4 requests, and you pay for each of them.' }
                @{ t = 'callout'; kind = 'warn'; title = 'When the retries run out'; lines = @(
                    '`retries` defaults to 1. With the default, this run would have stopped after the second attempt and raised `UnexpectedModelBehavior`. Catch that exception where a failure is acceptable, and send the input to a person instead (lecture 35 does exactly that).'
                ) }
                @{ t = 'table'; widths = @(3000, 6026); rows = @(
                    ,@('In the validator', 'What happens')
                    ,@('`return` the object', 'It becomes `result.output`, changed or not.')
                    ,@('`raise ModelRetry(msg)`', '`msg` goes back to the model, which sends a new answer.')
                    ,@('Retries used up', 'The run raises `UnexpectedModelBehavior`.')
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Run the two validators
python course_code\s04_structured_output\p065_output_validator.py
python course_code\s04_structured_output\p066_model_retry.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`UnexpectedModelBehavior: Exceeded maximum retries`', 'Raise `retries`, or make the `ModelRetry` message more precise.')
                    ,@('Fewer "checking" lines than in the book', 'The model got it right sooner this time. The number of attempts changes between runs.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #65, keep only tags of 3 words or fewer before they are slugged.'
                    '**2.** In Prompt #66, set `retries=1` and run it a few times. How often does it fail?'
                    '**3.** Add a second rule to Prompt #66: the headline must not end with a full stop.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'An output validator runs after Pydantic and can change the result.'
                    '`ModelRetry` sends your message to the model and asks it to try again.'
                    'Every retry is one more request: set `retries` and write precise messages.'
                ) }
            )
        }

        @{
            n = 33
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'There are three ways to get structured data out of a model, and Pydantic AI supports all of them. **Tool output** (the default) lets the model "call a tool" whose arguments are the answer. **Native output** asks the provider to force the reply to match the JSON schema. **Prompted output** writes the schema into the instructions and parses the reply text. Your code gets the same object in every case; what changes is how the model is asked.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #67: `ToolOutput`, with a named output tool.'
                    'Prompt #68: `NativeOutput`, with the reply forced into JSON by the provider.'
                    'Prompt #69: `PromptedOutput`, which works with any model.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'What is ToolOutput in Pydantic AI? How does tool output mode work, and why would I give the output tool a name and description?'
                   label = 'course_code/s04_structured_output/p067_tool_output.py'
                   code = @'
from pydantic import BaseModel
from pydantic_ai import Agent, ToolOutput
from pydantic_ai.messages import ModelResponse


class City(BaseModel):
    name: str
    country: str
    population_millions: float


# Tool output: the model "calls a tool" whose arguments are the answer
agent = Agent(
    "anthropic:claude-haiku-5-5",
    output_type=ToolOutput(City, name="save_city", description="Save facts about a city"),
)
result = agent.run_sync("Lisbon")
print(result.output)

last = [m for m in result.all_messages() if isinstance(m, ModelResponse)][-1]
for part in last.parts:
    print(type(part).__name__, getattr(part, "tool_name", ""))
'@
                   run = 'Lisbon'
                   output = @'
name='Lisbon' country='Portugal' population_millions=0.546
ThinkingPart
ToolCallPart save_city
'@ }
                @{ t = 'p'; x = 'The last response has two parts: the model''s thinking (lecture 22), then a call to `save_city`. The arguments of that call are the `City`. A plain `output_type=City` works the same way, with a default tool name; `ToolOutput` only lets you choose the name and description, which helps the model when it also has other tools (section 5).' }

                @{ t = 'prompt'; k = 2
                   learn = 'What is NativeOutput in Pydantic AI and how is it different from tool output? Which providers support it?'
                   label = 'course_code/s04_structured_output/p068_native_output.py'
                   code = @'
from pydantic import BaseModel
from pydantic_ai import Agent, NativeOutput
from pydantic_ai.messages import ModelResponse


class City(BaseModel):
    name: str
    country: str
    population_millions: float


# Native output: the provider itself forces the reply to match the JSON schema
agent = Agent("anthropic:claude-haiku-5-5", output_type=NativeOutput(City))
result = agent.run_sync("Lisbon")
print(result.output)

last = [m for m in result.all_messages() if isinstance(m, ModelResponse)][-1]
for part in last.parts:
    print(type(part).__name__, getattr(part, "content", "")[:70])
'@
                   run = 'Lisbon'
                   output = @'
name='Lisbon' country='Portugal' population_millions=0.55
TextPart {"name": "Lisbon", "country": "Portugal", "population_millions": 0.55}
'@ }
                @{ t = 'p'; x = 'No tool call this time: the reply is a single `TextPart` containing JSON. The provider constrained the model while it was writing, so the text matches the schema. Not every provider and model supports native output; if yours does not, Pydantic AI raises an error when the run starts.' }

                @{ t = 'prompt'; k = 3
                   learn = 'What is PromptedOutput in Pydantic AI? When would I use it instead of tool or native output, and how do I change the prompt template?'
                   label = 'course_code/s04_structured_output/p069_prompted_output.py'
                   code = @'
from pydantic import BaseModel
from pydantic_ai import Agent, PromptedOutput
from pydantic_ai.messages import ModelResponse


class City(BaseModel):
    name: str
    country: str
    population_millions: float


# Prompted output: the schema is written into the instructions and the reply
# text is parsed. Works with any model, even one without tools or native output.
agent = Agent(
    "anthropic:claude-haiku-5-5",
    output_type=PromptedOutput(City, template="Reply only with JSON for this schema: {schema}"),
)
result = agent.run_sync("Lisbon")
print(result.output)

last = [m for m in result.all_messages() if isinstance(m, ModelResponse)][-1]
for part in last.parts:
    print(type(part).__name__, getattr(part, "content", "")[:70])
'@
                   run = 'Lisbon'
                   output = @'
name='Lisbon' country='Portugal' population_millions=0.55
ThinkingPart
TextPart {"name": "Lisbon", "country": "Portugal", "population_millions": 0.55}
'@ }
                @{ t = 'p'; x = 'The reply looks like the native one, but nothing forced it: the model followed the instruction in `template`, where `{schema}` was replaced by the JSON schema. If the text is not valid JSON, validation fails and the model is asked to retry, as with any other output.' }
                @{ t = 'table'; widths = @(1900, 3563, 3563); rows = @(
                    ,@('Mode', 'How the model answers', 'Use it when')
                    ,@('Tool (default)', 'Calls an output tool with the data as arguments', 'Almost always: it is reliable and supports several output types.')
                    ,@('`NativeOutput`', 'Writes JSON that the provider forces to match the schema', 'The provider supports it and you want the strictest guarantee.')
                    ,@('`PromptedOutput`', 'Writes JSON because the instructions ask for it', 'The model has no tool calling and no native output, for example some local models.')
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. The same question in each of the three modes
python course_code\s04_structured_output\p067_tool_output.py
python course_code\s04_structured_output\p068_native_output.py
python course_code\s04_structured_output\p069_prompted_output.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('An error that the model does not support native output', 'Use tool output (the default) or `PromptedOutput` with that model.')
                    ,@('No `ThinkingPart` in your output', 'That is normal: the model decides on each request whether to think first.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Compare `result.usage` across the three scripts. Which mode uses the most input tokens?'
                    '**2.** In Prompt #69, write your own template in another language and keep `{schema}` in it.'
                    '**3.** Pass `[City, Country]` to `NativeOutput` with a new `Country` model and ask about "Portugal".'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Tool output is the default and the right choice most of the time.'
                    '`NativeOutput` lets the provider enforce the schema, where it is supported.'
                    '`PromptedOutput` works with any model that can write JSON.'
                ) }
            )
        }

        @{
            n = 34
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    '`output_type` can also be a **function**. The model fills in the function''s arguments, Pydantic AI validates them and calls your function, and the return value becomes `result.output`. The model decides **what** to do; your code does it, so calculations and side effects are exact and under your control.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #70: a currency converter where the model only picks the arguments.'
                    'Prompt #71: an output function that reads `ctx.deps` and raises `ModelRetry`.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I use a Python function as the output_type of a Pydantic AI agent? Who calls the function, and what becomes result.output?'
                   label = 'course_code/s04_structured_output/p070_output_function.py'
                   code = @'
from typing import Literal

from pydantic_ai import Agent

RATES = {"USD": 1.0, "EUR": 0.92, "GBP": 0.79}  # fixed rates keep the example short


def convert(amount: float, source: Literal["USD", "EUR", "GBP"],
            target: Literal["USD", "EUR", "GBP"]) -> str:
    """Convert an amount between currencies."""
    print(f"  convert({amount}, {source!r}, {target!r})")
    value = amount / RATES[source] * RATES[target]
    return f"{amount:.2f} {source} = {value:.2f} {target}"


# The model only picks the arguments; your function computes the final output
agent = Agent("anthropic:claude-haiku-5-5", output_type=convert)
print(agent.run_sync("How much is 250 dollars in euros?").output)
print(agent.run_sync("Convert 80 quid to US money").output)
'@
                   run = 'How much is 250 dollars in euros?  /  Convert 80 quid to US money'
                   output = @'
  convert(250.0, 'USD', 'EUR')
250.00 USD = 230.00 EUR
  convert(80.0, 'GBP', 'USD')
80.00 GBP = 101.27 USD
'@ }
                @{ t = 'p'; x = 'The model understood "dollars", "quid" and "US money" and turned them into the codes that `Literal` allows. The arithmetic was done by Python, not by the model: 80 / 0.79 = 101.27. The function''s signature becomes the schema and its docstring the description, just like a model class.' }

                @{ t = 'prompt'; k = 2
                   learn = 'Can a Pydantic AI output function take RunContext to use deps? What happens if it raises ModelRetry?'
                   label = 'course_code/s04_structured_output/p071_output_function_ctx.py'
                   code = @'
from pydantic_ai import Agent, ModelRetry, RunContext


def reserve(ctx: RunContext[dict[str, int]], item: str, qty: int) -> str:
    """Reserve items from the shop's stock."""
    stock = ctx.deps  # the inventory passed in with deps=
    print(f"  reserve({item!r}, {qty})")
    if item not in stock:
        raise ModelRetry(f"Unknown item {item!r}. Items in stock: {', '.join(stock)}")
    if qty > stock[item]:
        return f"Only {stock[item]} {item} left, nothing reserved."
    stock[item] -= qty
    return f"Reserved {qty} {item}; {stock[item]} left."


agent = Agent("anthropic:claude-haiku-5-5", deps_type=dict[str, int], output_type=reserve)
inventory = {"bicycle": 5, "helmet": 2}
print(agent.run_sync("Reserve 2 bikes for me.", deps=inventory).output)
print(agent.run_sync("And 3 helmets.", deps=inventory).output)
'@
                   run = 'Reserve 2 bikes for me.  /  And 3 helmets.'
                   output = @'
  reserve('bike', 2)
  reserve('bicycle', 2)
Reserved 2 bicycle; 3 left.
  reserve('helmets', 3)
  reserve('helmet', 3)
Only 2 helmet left, nothing reserved.
'@ }
                @{ t = 'p'; x = 'The model first guessed `''bike''` and `''helmets''`, the words the user wrote. Each time, `ModelRetry` sent back the list of real item names and the model corrected itself. The two problems are handled differently on purpose: a wrong name is the **model''s** mistake, so it retries; too few helmets is a real **business** outcome, so the function returns a message.' }
                @{ t = 'callout'; kind = 'tip'; title = 'deps, in short'; lines = @(
                    '`deps=` passes your own data into the run, and `ctx.deps` reads it back, with the type you set in `deps_type`. Here it is a plain dict; in section 6 it will be database connections and API clients.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Each script makes two runs
python course_code\s04_structured_output\p070_output_function.py
python course_code\s04_structured_output\p071_output_function_ctx.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('Only one `reserve(...)` line per run', 'The model used the right name at once. The retry only shows when it guesses wrong.')
                    ,@('A `Literal` value the model keeps getting wrong', 'Add a docstring line that maps common words to codes, for example "quid = GBP".')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Add `"JPY": 155.0` to `RATES` and to the `Literal`s, then convert 10 euros to yen.'
                    '**2.** In Prompt #71, print `inventory` after both runs. What changed?'
                    '**3.** Send "Reserve a skateboard" and see what the model does after the retry.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'An output function turns the model''s answer into a call to your code.'
                    'Its return value is `result.output`; the model picks only the arguments.'
                    'Output functions can use `RunContext` and raise `ModelRetry`, like validators.'
                ) }
            )
        }

        @{
            n = 35
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'The section project puts everything together: an agent that reads an invoice and returns data an accounting system can trust. We build it in three steps: the header (dates, names, codes), the line items (money as `Decimal`), and a validator that checks the totals and sends anything that does not add up to a person.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'The input: `invoice.txt`, a plain-text invoice.'
                    'Prompt #72: the header, with a real `date` and described fields.'
                    'Prompt #73: the line items, as `list[LineItem]` with `Decimal` amounts.'
                    'Prompt #74: the whole invoice, with an output validator for the totals.'
                ) }

                @{ t = 'code'; label = 'course_code/s04_structured_output/invoice.txt'; x = @'
NORTHWIND OFFICE SUPPLY S.L.
Calle Mayor 12, 28013 Madrid - VAT ES-B12345678

INVOICE No. NW-2027-0419            Date: 19 April 2027
Bill to: Atlas Robotics GmbH, Berlin

  Item                         Qty   Unit price    Amount
  Ergonomic office chair         4       189.00    756.00
  Standing desk 160x80           2       420.00    840.00
  USB-C docking station          6        74.50    447.00
  Cable trays (pack of 10)       3        12.90     38.70

                                     Subtotal    2,081.70
                                     VAT 21%       437.16
                                     TOTAL EUR   2,518.86

Payment within 30 days to IBAN ES91 2100 0418 4502 0005 1332
'@ }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I extract header data from an invoice with a Pydantic AI agent, so that the date comes back as a real date and the currency as an ISO code?'
                   label = 'course_code/s04_structured_output/p072_invoice_header.py'
                   code = @'
from datetime import date
from pathlib import Path

from pydantic import BaseModel, Field
from pydantic_ai import Agent


class InvoiceHeader(BaseModel):
    number: str
    issued: date  # Pydantic turns "2027-04-19" into a real date
    seller: str
    buyer: str
    currency: str = Field(description="ISO 4217 code, for example EUR")
    due_days: int = Field(description="Days allowed for payment")


agent = Agent("anthropic:claude-haiku-5-5", output_type=InvoiceHeader,
              instructions="Extract data from the invoice. Copy names exactly.")

text = Path(__file__).with_name("invoice.txt").read_text(encoding="utf-8")
header = agent.run_sync(text).output
for name, value in header:
    print(f"{name:<9} {value!r}")
'@
                   run = 'The text of invoice.txt'
                   output = @'
number    'NW-2027-0419'
issued    datetime.date(2027, 4, 19)
seller    'NORTHWIND OFFICE SUPPLY S.L.'
buyer     'Atlas Robotics GmbH'
currency  'EUR'
due_days  30
'@ }
                @{ t = 'p'; x = '"19 April 2027" became a `datetime.date`, so you can add `due_days` to it to get the due date. "Payment within 30 days" became the integer 30, and "TOTAL EUR" became the code `EUR`. The seller keeps its capital letters because the instructions say to copy names exactly.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I extract the line items of an invoice as a list of Pydantic models? Why should money fields use Decimal instead of float?'
                   label = 'course_code/s04_structured_output/p073_invoice_items.py'
                   code = @'
from decimal import Decimal
from pathlib import Path

from pydantic import BaseModel
from pydantic_ai import Agent


class LineItem(BaseModel):
    description: str
    quantity: int
    unit_price: Decimal  # Decimal, not float: money must add up exactly
    amount: Decimal


agent = Agent("anthropic:claude-haiku-5-5", output_type=list[LineItem],
              instructions="Extract every line item from the invoice.")

text = Path(__file__).with_name("invoice.txt").read_text(encoding="utf-8")
items = agent.run_sync(text).output
for it in items:
    ok = "ok" if it.quantity * it.unit_price == it.amount else "MISMATCH"
    print(f"{it.description:<26} {it.quantity:>2} x {it.unit_price:>6.2f} = {it.amount:>6.2f}  {ok}")
print(f"sum of amounts: {sum(it.amount for it in items):.2f}")
'@
                   run = 'The text of invoice.txt'
                   output = @'
Ergonomic office chair      4 x 189.00 = 756.00  ok
Standing desk 160x80        2 x 420.00 = 840.00  ok
USB-C docking station       6 x  74.50 = 447.00  ok
Cable trays (pack of 10)    3 x  12.90 =  38.70  ok
sum of amounts: 2081.70
'@ }
                @{ t = 'p'; x = 'All four lines were found, and each one checks out: quantity × unit price equals the amount. The sum, 2081.70, matches the printed subtotal. With `Decimal` these comparisons are exact. With `float` they are not always: in Python `0.1 + 0.2 == 0.3` is `False`, so an exact check on money could fail on a correct invoice.' }

                @{ t = 'prompt'; k = 3
                   learn = 'How do I use an output validator and ModelRetry in Pydantic AI to check that an extracted invoice adds up, and send it to a person when it does not?'
                   label = 'course_code/s04_structured_output/p074_invoice_totals.py'
                   code = @'
from decimal import Decimal
from pathlib import Path

from pydantic import BaseModel
from pydantic_ai import Agent, ModelRetry
from pydantic_ai.exceptions import UnexpectedModelBehavior


class LineItem(BaseModel):
    description: str
    quantity: int
    unit_price: Decimal
    amount: Decimal


class Invoice(BaseModel):
    number: str
    items: list[LineItem]
    subtotal: Decimal
    tax: Decimal
    total: Decimal


agent = Agent("anthropic:claude-haiku-5-5", output_type=Invoice, retries=1,
              instructions="Extract the invoice exactly as printed.")


@agent.output_validator
def totals_add_up(inv: Invoice) -> Invoice:
    if sum(i.amount for i in inv.items) != inv.subtotal:
        raise ModelRetry("The line amounts do not add up to the subtotal. Re-read them.")
    if inv.subtotal + inv.tax != inv.total:
        raise ModelRetry("subtotal + tax is not the total. Re-read the totals.")
    return inv


good = Path(__file__).with_name("invoice.txt").read_text(encoding="utf-8")
bad = good.replace("2,518.86", "2,581.86")  # a typo on the printed total

for name, text in [("good", good), ("bad", bad)]:
    try:
        inv = agent.run_sync(text).output
        print(f"{name}: {inv.number} checked, total {inv.total}")
    except UnexpectedModelBehavior:
        print(f"{name}: totals do not add up -> send to a person for review")
'@
                   run = 'invoice.txt, then the same invoice with a wrong total'
                   output = @'
good: NW-2027-0419 checked, total 2518.86
bad: totals do not add up -> send to a person for review
'@ }
                @{ t = 'p'; x = 'The good invoice passed both checks. In the bad copy, two digits of the total are swapped (2,581.86 instead of 2,518.86). The model copied it as printed, the validator saw that 2,081.70 + 437.16 is not 2,581.86 and asked for a retry. No honest reading of that invoice can add up, so after the one retry allowed the run raised `UnexpectedModelBehavior`. The program caught it and flagged the invoice for review instead of saving wrong data.' }
                @{ t = 'callout'; kind = 'warn'; title = 'Do not let the model fix the numbers'; lines = @(
                    'A retry is meant to correct a **reading** mistake. If the document itself is wrong, a model asked to "make it add up" may change a number until the check passes. That is why the instructions say "exactly as printed", `retries` is low, and the failure goes to a person.'
                ) }
                @{ t = 'table'; widths = @(3000, 6026); rows = @(
                    ,@('Section 4 feature', 'Where it is used in the project')
                    ,@('`BaseModel` output (lecture 28)', '`InvoiceHeader` and `Invoice`')
                    ,@('Field descriptions (lecture 29)', '`currency` and `due_days`')
                    ,@('Lists and nesting (lecture 30)', '`list[LineItem]` inside `Invoice`')
                    ,@('Output validator and `ModelRetry` (lecture 32)', '`totals_add_up`')
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. The three steps of the project (invoice.txt is in the same folder)
python course_code\s04_structured_output\p072_invoice_header.py
python course_code\s04_structured_output\p073_invoice_items.py
python course_code\s04_structured_output\p074_invoice_totals.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`FileNotFoundError: invoice.txt`', 'Keep `invoice.txt` next to the scripts; they look for it in their own folder.')
                    ,@('A `MISMATCH` on a correct line', 'Check the field types: money fields must be `Decimal`, quantities `int`.')
                    ,@('"good" is sent for review', 'The model misread a number twice. Run it again, or raise `retries` to 2.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Add a `due` property to `InvoiceHeader` that returns `issued + timedelta(days=due_days)`.'
                    '**2.** Add `vat_rate: Decimal` to `Invoice` and check that `tax` equals `subtotal * vat_rate`, rounded to cents.'
                    '**3.** Write your own invoice in a new text file, with a mistake in one line amount, and run Prompt #74 on it.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Use the right types for the job: `date` for dates, `Decimal` for money.'
                    'An output validator turns business rules into checks that always run.'
                    'When the data cannot be trusted, fail loudly and send it to a person.'
                ) }
            )
        }

        @{
            n = 36
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'A model cannot run code, read your database or check the time. A **tool** is a Python function you allow it to ask for. The model does not call it directly: it sends back a **tool call** (a name and arguments), Pydantic AI runs your function, sends the result back as a **tool return**, and the model writes its answer from that. One question therefore becomes two or more requests.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #75: a dice tool, and every message of the run printed.'
                    'The four steps: question, tool call, tool return, answer.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How does tool calling work in Pydantic AI? Which messages go back and forth between my program and the model when the model uses a tool?'
                   label = 'course_code/s05_tools/p075_tool_call_messages.py'
                   code = @'
import random

from pydantic_ai import Agent
from pydantic_ai.messages import ToolCallPart, ToolReturnPart

agent = Agent("anthropic:claude-haiku-5-5")


@agent.tool_plain
def roll_die(sides: int) -> int:
    """Roll one die with the given number of sides."""
    return random.randint(1, sides)


result = agent.run_sync("Roll a 20-sided die for me.")

for msg in result.all_messages():
    for part in msg.parts:
        if isinstance(part, ToolCallPart):
            print(f"{msg.kind:<8} tool call   -> {part.tool_name}({part.args_as_dict()})")
        elif isinstance(part, ToolReturnPart):
            print(f"{msg.kind:<8} tool return -> {part.content}")
        else:
            print(f"{msg.kind:<8} {type(part).__name__}")
print("answer:", result.output)
print("requests:", result.usage.requests)
'@
                   run = 'Roll a 20-sided die for me.'
                   output = @'
request  UserPromptPart
response tool call   -> roll_die({'sides': 20})
request  tool return -> 12
response TextPart
answer: I rolled a 20-sided die and got a **12**.
requests: 2
'@ }
                @{ t = 'table'; widths = @(1500, 2300, 5226); rows = @(
                    ,@('Step', 'Message', 'What happens')
                    ,@('1', 'request', 'Your question goes to the model, with the description of `roll_die`.')
                    ,@('2', 'response', 'The model answers with a tool call: `roll_die(sides=20)`. It picked 20 from "20-sided".')
                    ,@('3', 'request', 'Pydantic AI ran the function and sends its result, 12, back to the model.')
                    ,@('4', 'response', 'The model writes the final answer from the result.')
                ) }
                @{ t = 'p'; x = 'The number 12 came from Python''s `random`, not from the model, which cannot produce real randomness. That is the point of tools: the model decides **when** a function is needed and **with which arguments**; your code does the work. Two requests means you pay for two calls, so `result.usage.requests` is worth watching.' }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Run the dice agent and see every message
python course_code\s05_tools\p075_tool_call_messages.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('A `ThinkingPart` in the response', 'That is the model thinking before it calls the tool (lecture 22). It is normal.')
                    ,@('No tool call, just an answer', 'The model decided it did not need the tool. Make the question clearly need it.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Ask "Roll two 6-sided dice". How many tool calls are there, and in how many requests?'
                    '**2.** Print `result.usage` and compare the input tokens with a run without tools.'
                    '**3.** Ask "What is 2 + 2?". Does the model use the tool?'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'A tool is a Python function the model can ask you to run.'
                    'The model sends a tool call; Pydantic AI runs the function and returns the result.'
                    'Each round trip is another request, with its own tokens and cost.'
                ) }
            )
        }

        @{
            n = 37
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    '`@agent.tool_plain` turns a normal function into a tool. The function name becomes the tool name, the type hints become the parameters and the docstring becomes the description. The model only calls it when the question needs it, and the function can return anything that can be turned into JSON: a string, a number, a list or a dict.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #76: a `today()` tool, used for one question and skipped for another.'
                    'Prompt #77: two tools that return data from a product catalogue.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I add a simple tool to a Pydantic AI agent with @agent.tool_plain? How does the model decide whether to call it?'
                   label = 'course_code/s05_tools/p076_tool_plain.py'
                   code = @'
from datetime import date

from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one short sentence.")


@agent.tool_plain
def today() -> str:
    """Return today's date in ISO format (YYYY-MM-DD)."""
    print("  [tool] today() was called")
    return date.today().isoformat()


for question in ["What day of the week is it today?", "What is the capital of Japan?"]:
    print(question)
    print("  ->", agent.run_sync(question).output)
'@
                   run = 'What day of the week is it today?  /  What is the capital of Japan?'
                   output = @'
What day of the week is it today?
  [tool] today() was called
  -> Today, December 9, 2026, is a Wednesday.
What is the capital of Japan?
  -> The capital of Japan is Tokyo.
'@ }
                @{ t = 'p'; x = 'The model does not know today''s date, so for the first question it called `today()`. For the second it already knew the answer and did not call the tool at all. You never write "if the question is about dates": the model reads the tool description and decides.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How can a Pydantic AI tool return structured data such as a dict or a list? How does the model use several tools to answer one question?'
                   label = 'course_code/s05_tools/p077_tool_returns_data.py'
                   code = @'
from pydantic_ai import Agent

PRODUCTS = {
    "P-100": {"name": "Trail shoes", "price_eur": 129.90, "stock": 4},
    "P-200": {"name": "Rain jacket", "price_eur": 89.00, "stock": 0},
    "P-300": {"name": "Hiking socks (3 pairs)", "price_eur": 19.50, "stock": 37},
}

agent = Agent("anthropic:claude-haiku-5-5", instructions="You are a shop assistant. Be brief.")


@agent.tool_plain
def list_products() -> dict[str, str]:
    """List every product ID with its name."""
    print("  [tool] list_products()")
    return {pid: p["name"] for pid, p in PRODUCTS.items()}


@agent.tool_plain
def get_product(product_id: str) -> dict:
    """Get price and stock for one product ID, for example P-100."""
    print(f"  [tool] get_product({product_id!r})")
    return PRODUCTS.get(product_id, {"error": f"No product {product_id}"})


result = agent.run_sync("Is the rain jacket in stock? And how much are the trail shoes?")
print(result.output)
'@
                   run = 'Is the rain jacket in stock? And how much are the trail shoes?'
                   output = @'
  [tool] list_products()
  [tool] get_product('P-200')
  [tool] get_product('P-100')
The rain jacket is out of stock. The trail shoes cost €129.90, and there are 4 pairs in stock.
'@ }
                @{ t = 'p'; x = 'The question uses product names, but `get_product` needs IDs. The model worked that out by itself: it called `list_products()` to find the IDs, then `get_product()` once for each item. Returning a `dict` with an `error` key, instead of raising an exception, lets the model explain the problem to the user.' }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. The [tool] lines show when each tool runs
python course_code\s05_tools\p076_tool_plain.py
python course_code\s05_tools\p077_tool_returns_data.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`UserError` about a tool name that is already used', 'Two tools have the same name. Rename one of the functions.')
                    ,@('The model guesses instead of calling the tool', 'Say what the tool is for in its docstring (lecture 38), or tell it in the instructions to use the tools.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Add a `now()` tool that returns the time and ask "How many minutes until midnight?".'
                    '**2.** In Prompt #77, ask about a product that does not exist, such as a tent.'
                    '**3.** Remove `list_products` and ask the same question. What does the model do?'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`@agent.tool_plain` registers a function that does not need run context.'
                    'The model calls a tool only when it needs it, and can chain several calls.'
                    'Tools can return strings, numbers, lists, dicts or Pydantic models.'
                ) }
            )
        }

        @{
            n = 38
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'The model never sees your function''s code. It only sees a **tool definition**: a name, a description and a JSON schema for the parameters. Pydantic AI builds that definition from the function itself: the docstring becomes the description, the type hints become the schema, and an `Args:` section in the docstring adds a description to each parameter.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #78: the same tool with and without a docstring.'
                    'Prompt #79: parameter descriptions that fix units.'
                    'Prompt #80: printing the tool definition the model receives.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'In Pydantic AI, what happens to the docstring of a tool function? Why does a tool without a docstring confuse the model?'
                   label = 'course_code/s05_tools/p078_docstring_description.py'
                   code = @'
from pydantic_ai import Agent, Tool


def check(code: str) -> str:
    print(f"  [tool] check({code!r})")
    return "IB3170: delayed 45 min, new departure 10:35, gate K82"


def check_documented(code: str) -> str:
    """Get the live departure status of a flight from its flight number, for example IB3170."""
    return check(code)


for fn in (check, check_documented):
    tool = Tool(fn, name="check")  # same name, only the description differs
    print(f"description: {tool.tool_def.description!r}")
    agent = Agent("anthropic:claude-haiku-5-5", tools=[tool],
                  instructions="Answer in one sentence.")
    print("  ->", agent.run_sync("Is flight IB3170 on time?").output)
'@
                   run = 'Is flight IB3170 on time?'
                   output = @'
description: None
  [tool] check('print(get_flight_status("IB3170"))')
  -> Flight IB3170 is not on time: it's delayed 45 minutes, with a new departure time of 10:35 from gate K82.
description: 'Get the live departure status of a flight from its flight number, for example IB3170.'
  [tool] check('IB3170')
  -> Flight IB3170 is not on time: it's delayed 45 minutes, with a new departure time of 10:35 from gate K82.
'@ }
                @{ t = 'p'; x = 'Look at the first tool call. With no description, all the model knew was a tool called `check` with a parameter called `code`, and it guessed that "code" meant Python code: it sent `print(get_flight_status("IB3170"))`. Our demo function ignores its input, so the answer still looked right. A real flight API would have failed. With the docstring, the model sent exactly `IB3170`.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I describe each parameter of a Pydantic AI tool in its docstring? Show how units in the description change the arguments the model sends.'
                   label = 'course_code/s05_tools/p079_param_descriptions.py'
                   code = @'
from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one sentence.")


@agent.tool_plain
def shipping_cost(weight: float, distance: float) -> str:
    """Price of shipping one parcel.

    Args:
        weight: Parcel weight in grams.
        distance: Distance in kilometres.
    """
    print(f"  [tool] shipping_cost(weight={weight}, distance={distance})")
    return f"{2.0 + weight / 1000 * 0.8 + distance * 0.01:.2f} EUR"


print(agent.run_sync("How much does it cost to ship a 2.5 kg parcel 300 miles?").output)
'@
                   run = 'How much does it cost to ship a 2.5 kg parcel 300 miles?'
                   output = @'
  [tool] shipping_cost(weight=2500.0, distance=482.8032)
Shipping a 2.5 kg parcel 300 miles (about 482.8 km) costs 8.83 EUR.
'@ }
                @{ t = 'p'; x = 'The user said kilograms and miles; the function wants grams and kilometres. Because each parameter says its unit, the model converted before calling: 2.5 kg became 2500 g and 300 miles became 482.8 km. Without the `Args:` section it would have had to guess, and `weight=2.5` would have been a silent bug.' }

                @{ t = 'prompt'; k = 3
                   learn = 'How can I see the exact tool definition, with the JSON schema, that Pydantic AI sends to the model for one of my functions?'
                   label = 'course_code/s05_tools/p080_view_tool_schema.py'
                   code = @'
import json
from typing import Literal

from pydantic_ai import Tool


def shipping_cost(weight: float, distance: float,
                  speed: Literal["standard", "express"] = "standard") -> str:
    """Price of shipping one parcel.

    Args:
        weight: Parcel weight in grams.
        distance: Distance in kilometres.
        speed: Delivery speed.
    """
    return "..."


tool_def = Tool(shipping_cost).tool_def
print("name:       ", tool_def.name)
print("description:", tool_def.description)
print(json.dumps(tool_def.parameters_json_schema, indent=2))
'@
                   run = 'No model call: the script only prints the definition'
                   output = @'
name:        shipping_cost
description: Price of shipping one parcel.
{
  "additionalProperties": false,
  "properties": {
    "weight": {
      "description": "Parcel weight in grams.",
      "type": "number"
    },
    "distance": {
      "description": "Distance in kilometres.",
      "type": "number"
    },
    "speed": {
      "default": "standard",
      "description": "Delivery speed.",
      "enum": [
        "standard",
        "express"
      ],
      "type": "string"
    }
  },
  "required": [
    "weight",
    "distance"
  ],
  "type": "object"
}
'@ }
                @{ t = 'table'; widths = @(3200, 5826); rows = @(
                    ,@('In your function', 'In the tool definition')
                    ,@('Function name', '`name`')
                    ,@('First part of the docstring', '`description`')
                    ,@('`Args:` lines', 'A `description` on each parameter')
                    ,@('`float`, `Literal[...]`', '`"type": "number"`, `"enum": [...]`')
                    ,@('A default value', 'A `default`, and the parameter is not `required`')
                ) }
                @{ t = 'callout'; kind = 'tip'; title = 'Make missing descriptions an error'; lines = @(
                    'Pass `require_parameter_descriptions=True` to `@agent.tool_plain(...)` and Pydantic AI raises an error when a parameter has no description. It is a cheap way to keep a team''s tools well documented.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Prompts #78 and #79 call the model; #80 does not
python course_code\s05_tools\p078_docstring_description.py
python course_code\s05_tools\p079_param_descriptions.py
python course_code\s05_tools\p080_view_tool_schema.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('The parameter descriptions are missing from the schema', 'Check the docstring format: `Args:` on its own line, then `name: text` indented below it.')
                    ,@('The undocumented tool works in your run', 'The model guessed right this time. Guessing is not reliable; document the tool anyway.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Rename the parameter in Prompt #78 from `code` to `flight_number` and remove the docstring. Does the model still guess wrong?'
                    '**2.** In Prompt #79, ask about "5 pounds and 20 km". What does the model send?'
                    '**3.** In Prompt #80, add `insured: bool = False` and look at the new schema.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'The model sees only the name, the description and the parameter schema.'
                    'Docstrings and `Args:` descriptions are the instructions for using a tool.'
                    '`Tool(fn).tool_def` shows exactly what the model receives.'
                ) }
            )
        }

        @{
            n = 39
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Some tools need to know about the run: who the user is, how many requests have been made, or whether this is a retry. `@agent.tool` gives your function a first parameter, `ctx: RunContext`, which carries that information. The model never sees `ctx`: it is not part of the tool schema, so the model cannot change it.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #81: a tool that reads the current user from `ctx.deps`.'
                    'Prompt #82: a tool that reads `ctx.retry` and `ctx.usage`.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'What is the difference between @agent.tool and @agent.tool_plain in Pydantic AI? How does a tool read deps from RunContext?'
                   label = 'course_code/s05_tools/p081_agent_tool_ctx.py'
                   code = @'
from pydantic_ai import Agent, RunContext

ORDERS = {"ana": ["A-1001", "A-1007", "A-1012"], "ben": ["B-2003"]}

# deps_type says what kind of value every run receives in deps=
agent = Agent("anthropic:claude-haiku-5-5", deps_type=str, instructions="Be brief.")


@agent.tool
def my_orders(ctx: RunContext[str]) -> list[str]:
    """List the order IDs of the user who is chatting."""
    print(f"  [tool] my_orders() for user {ctx.deps!r}")
    return ORDERS.get(ctx.deps, [])


for user in ["ana", "ben"]:
    result = agent.run_sync("How many orders do I have, and what are their IDs?", deps=user)
    print(f"{user}: {result.output}")
'@
                   run = 'How many orders do I have, and what are their IDs? (as ana, then as ben)'
                   output = @'
  [tool] my_orders() for user 'ana'
ana: You have **3 orders**: A-1001, A-1007, and A-1012.
  [tool] my_orders() for user 'ben'
ben: You have one order: **B-2003**.
'@ }
                @{ t = 'p'; x = 'The same question gave each user their own orders. The user name came from `deps=` in your code, not from the model: `my_orders` has no parameters the model can fill in. That matters for security. If the user name were a tool parameter, a user could simply ask "show me ben''s orders".' }

                @{ t = 'prompt'; k = 2
                   learn = 'What do ctx.retry, ctx.max_retries and ctx.usage contain inside a Pydantic AI tool? When are they useful?'
                   label = 'course_code/s05_tools/p082_ctx_retry_usage.py'
                   code = @'
from pydantic_ai import Agent, ModelRetry, RunContext

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one sentence.")


@agent.tool
def population(ctx: RunContext, city: str) -> str:
    """Get the population of a city from the city database."""
    print(f"  [tool] retry={ctx.retry} of {ctx.max_retries}, "
          f"requests so far={ctx.usage.requests}, tokens so far={ctx.usage.total_tokens}")
    if ctx.retry == 0:  # pretend the database times out the first time
        raise ModelRetry("The database timed out. Please call the tool again.")
    return f"{city}: 567,131 inhabitants (2021 census)"


result = agent.run_sync("What is the population of Lisbon?")
print(result.output)
print("requests:", result.usage.requests)
'@
                   run = 'What is the population of Lisbon?'
                   output = @'
  [tool] retry=0 of 1, requests so far=1, tokens so far=445
  [tool] retry=1 of 1, requests so far=2, tokens so far=964
The population of Lisbon is 567,131 inhabitants, according to the 2021 census.
requests: 3
'@ }
                @{ t = 'p'; x = 'The first call failed on purpose with `ModelRetry` (lecture 42 covers it in detail). The model called the tool again, and this time `ctx.retry` was 1, so it succeeded. `ctx.usage` grows during the run: a tool can use it to refuse expensive work when a run has already used too many tokens.' }
                @{ t = 'table'; widths = @(3000, 6026); rows = @(
                    ,@('RunContext attribute', 'What it holds')
                    ,@('`ctx.deps`', 'The value passed with `deps=` (section 6).')
                    ,@('`ctx.retry` / `ctx.max_retries`', 'Which retry of this tool this is, and the limit.')
                    ,@('`ctx.usage`', 'Requests and tokens used so far in this run.')
                    ,@('`ctx.messages`', 'The conversation so far.')
                    ,@('`ctx.model`', 'The model running the agent.')
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Run both scripts
python course_code\s05_tools\p081_agent_tool_ctx.py
python course_code\s05_tools\p082_ctx_retry_usage.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`UserError` that the first parameter must be RunContext', 'Use `@agent.tool` only for functions that take `ctx` first; use `@agent.tool_plain` for the others.')
                    ,@('`ctx.deps` is `None`', 'Pass `deps=...` to `run_sync`.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Run Prompt #81 as a user who is not in `ORDERS`.'
                    '**2.** In Prompt #82, print `len(ctx.messages)` inside the tool.'
                    '**3.** Make the tool refuse to run when `ctx.usage.total_tokens` is over 800.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`@agent.tool` functions receive `RunContext` as their first argument.'
                    'Data in `ctx` comes from your code, not from the model, so it can be trusted.'
                    '`ctx.retry` and `ctx.usage` let a tool react to retries and cost.'
                ) }
            )
        }

        @{
            n = 40
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Tools often need several inputs. Every parameter becomes a field in the schema: types, `Literal` choices and default values all help the model fill them in correctly. When the input is a whole object, use a Pydantic model as the parameter type: the model fills it in, and Pydantic validates it before your function runs.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #83: a room booking tool with five parameters and two defaults.'
                    'Prompt #84: a `Ticket` model as the argument of a tool.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How does a Pydantic AI tool with several parameters, Literal choices and default values work? How does the model fill them in from a natural sentence?'
                   label = 'course_code/s05_tools/p083_several_params.py'
                   code = @'
from typing import Literal

from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5",
              instructions="You book meeting rooms. Today is Wednesday 2027-04-21. Be brief.")


@agent.tool_plain
def book_room(room: Literal["Atlas", "Borealis", "Cosmos"], day: str, start: str,
              hours: int = 1, people: int = 2) -> str:
    """Book a meeting room.

    Args:
        room: Room name.
        day: Date in YYYY-MM-DD format.
        start: Start time in 24-hour HH:MM format.
        hours: Length of the booking in hours.
        people: Number of attendees.
    """
    print(f"  [tool] book_room({room!r}, {day!r}, {start!r}, hours={hours}, people={people})")
    return f"Booked {room} on {day} at {start} for {hours} h, {people} people. Ref R-5521."


print(agent.run_sync("Book Cosmos next Tuesday at 3pm for two hours, we are six people.").output)
'@
                   run = 'Book Cosmos next Tuesday at 3pm for two hours, we are six people.'
                   output = @'
  [tool] book_room('Cosmos', '2027-04-27', '15:00', hours=2, people=6)
Cosmos is booked for Tuesday, April 27, 2027, from 3:00 to 5:00 PM for 6 people. Reference: R-5521.
'@ }
                @{ t = 'p'; x = 'One sentence filled five parameters. "Next Tuesday" became `2027-04-27` thanks to the date in the instructions, "3pm" became `15:00` as the description asks, and "two hours" and "six people" replaced the defaults. `Literal` limits `room` to three real rooms: if the model sent another name, validation would fail and the model would be asked to try again.' }

                @{ t = 'prompt'; k = 2
                   learn = 'Can a Pydantic AI tool take a Pydantic model as its argument? What does the model send, and what does my function receive?'
                   label = 'course_code/s05_tools/p084_model_argument.py'
                   code = @'
from typing import Literal

from pydantic import BaseModel, Field
from pydantic_ai import Agent


class Ticket(BaseModel):
    title: str = Field(description="Short summary, at most 8 words")
    priority: Literal["low", "medium", "high"]
    component: str
    tags: list[str]


agent = Agent("anthropic:claude-haiku-5-5", instructions="You are a helpdesk bot. Be brief.")


@agent.tool_plain
def create_ticket(ticket: Ticket) -> str:
    """Open a ticket in the issue tracker."""
    print("  [tool] got", repr(ticket))  # already validated by Pydantic
    return "Created ticket #4812"


print(agent.run_sync(
    "The checkout page crashes for every customer since this morning! Please open a ticket."
).output)
'@
                   run = 'The checkout page crashes for every customer since this morning! Please open a ticket.'
                   output = @'
  [tool] got Ticket(title='Checkout page crashing for all customers', priority='high', component='checkout', tags=['bug', 'crash', 'checkout', 'production'])
Ticket #4812 is open: "Checkout page crashing for all customers," high priority, tagged to checkout.
'@ }
                @{ t = 'p'; x = 'The function received a real `Ticket` object, not a dict. The model judged that "every customer" means `high` priority, and filled in the component and tags. Everything you learned about models in section 4, such as `Field` descriptions and `Literal` choices, works the same way inside tool arguments.' }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Run both scripts
python course_code\s05_tools\p083_several_params.py
python course_code\s05_tools\p084_model_argument.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('A wrong date for "next Tuesday"', 'Give today''s date in the instructions, or use a dynamic instruction (lecture 21).')
                    ,@('The model asks a question instead of booking', 'A required parameter was missing from the prompt. That is good behaviour; answer it.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #83, ask for the "Galaxy" room. What happens?'
                    '**2.** Change `day: str` to `day: date` (from `datetime`) and print its type inside the tool.'
                    '**3.** In Prompt #84, report a typo on the About page. Which priority does the model choose?'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Each parameter is a schema field: use types, `Literal` and defaults.'
                    'A Pydantic model as a parameter groups related inputs and validates them.'
                    'Invalid arguments are sent back to the model to fix, before your code runs.'
                ) }
            )
        }

        @{
            n = 41
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Decorators tie a tool to one agent. In a real project, tools live in their own modules and are shared. Pass plain functions with `tools=[...]` when you create the agent. When a function''s name or docstring is not right for the model, wrap it in `Tool(...)` and give it a better name and description, without touching the function.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #85: two plain functions passed with `tools=[...]`.'
                    'Prompt #86: `Tool()` renames and describes an existing helper.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I register plain Python functions as tools with the tools= argument of a Pydantic AI Agent, instead of using decorators?'
                   label = 'course_code/s05_tools/p085_tools_list.py'
                   code = @'
from pydantic_ai import Agent


# Plain functions, no decorator: they could live in any module of your project
def celsius_to_fahrenheit(celsius: float) -> float:
    """Convert a temperature from Celsius to Fahrenheit."""
    print(f"  [tool] celsius_to_fahrenheit({celsius})")
    return round(celsius * 9 / 5 + 32, 1)


def km_to_miles(km: float) -> float:
    """Convert a distance from kilometres to miles."""
    print(f"  [tool] km_to_miles({km})")
    return round(km * 0.621371, 2)


agent = Agent("anthropic:claude-haiku-5-5", tools=[celsius_to_fahrenheit, km_to_miles],
              instructions="Use the tools for every conversion. Be brief.")
print(agent.run_sync("It's 30°C and I just ran 10 km. Give me both in US units.").output)
'@
                   run = 'It''s 30°C and I just ran 10 km. Give me both in US units.'
                   output = @'
  [tool] celsius_to_fahrenheit(30.0)
  [tool] km_to_miles(10.0)
It's 86°F, and your run was 6.21 miles.
'@ }
                @{ t = 'p'; x = 'One question used both tools. The functions are normal Python and know nothing about Pydantic AI, so you can test them on their own and reuse them in other agents. Pydantic AI detects whether a function takes `RunContext` as its first parameter, so the same list can mix both kinds of tool.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I use the Tool class in Pydantic AI to give an existing function a different tool name and description?'
                   label = 'course_code/s05_tools/p086_tool_class.py'
                   code = @'
from pydantic_ai import Agent, Tool


def _fx_v2(c: str) -> float:  # an existing helper with an unhelpful name and no docstring
    print(f"  [tool] _fx_v2({c!r})")
    return {"USD": 1.087, "GBP": 0.858, "CHF": 0.941}[c]


rate_tool = Tool(
    _fx_v2,
    name="euro_exchange_rate",
    description="How many units of currency c one euro buys. c is a code: USD, GBP or CHF.",
)
print("the model sees:", rate_tool.tool_def.name, "-", rate_tool.tool_def.description)

agent = Agent("anthropic:claude-haiku-5-5", tools=[rate_tool], instructions="Be brief.")
print(agent.run_sync("How many euros do I get for 300 Swiss francs?").output)
'@
                   run = 'How many euros do I get for 300 Swiss francs?'
                   output = @'
the model sees: euro_exchange_rate - How many units of currency c one euro buys. c is a code: USD, GBP or CHF.
  [tool] _fx_v2('CHF')
You get about **€318.81** for 300 Swiss francs, at a rate of 1 EUR = 0.941 CHF. Exchange providers' rates and fees will vary.
'@ }
                @{ t = 'p'; x = 'The model never saw the name `_fx_v2`: it saw `euro_exchange_rate` and a clear description. It turned "Swiss francs" into `CHF`, got 0.941 and divided correctly: 300 / 0.941 = 318.81 euros. `Tool()` also accepts `max_retries`, `prepare` and the other options of the decorators.' }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Run both scripts
python course_code\s05_tools\p085_tools_list.py
python course_code\s05_tools\p086_tool_class.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`KeyError` from `_fx_v2`', 'The model sent a currency the helper does not know. Use `Literal` or raise `ModelRetry` (lecture 42).')
                    ,@('The model does the maths itself', 'Tell it in the instructions to use the tools for every calculation.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Add a `kg_to_pounds` function to the list in Prompt #85 and ask about your weight.'
                    '**2.** In Prompt #86, ask about Japanese yen. What does the model do?'
                    '**3.** Pass the same `rate_tool` to a second agent with different instructions.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`tools=[...]` registers plain functions without decorators.'
                    '`Tool(fn, name=..., description=...)` changes what the model sees.'
                    'Keeping tools as plain functions makes them easy to test and reuse.'
                ) }
            )
        }

        @{
            n = 42
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Models make mistakes with arguments: a nickname instead of a username, a city that does not exist. Raise `ModelRetry` inside the tool and your message goes back to the model, which can call the tool again with better arguments. The **retries** setting limits how many times that can happen before the run fails.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #87: `ModelRetry` lists the valid usernames, and the model fixes its call.'
                    'Prompt #88: a tool that always fails, with `max_retries` set to 1 and then 3.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I raise ModelRetry inside a Pydantic AI tool so the model can correct its arguments? What should the retry message contain?'
                   label = 'course_code/s05_tools/p087_modelretry_in_tool.py'
                   code = @'
from pydantic_ai import Agent, ModelRetry

EXTENSIONS = {"jonathan.reyes": 4412, "maria.lopez": 4417, "sam.okafor": 4420}

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one sentence.")


@agent.tool_plain
def extension(username: str) -> int:
    """Get the phone extension of an employee from their username."""
    print(f"  [tool] extension({username!r})")
    if username not in EXTENSIONS:
        # The message goes back to the model, which can call the tool again
        raise ModelRetry(f"No user {username!r}. Valid usernames: {', '.join(EXTENSIONS)}")
    return EXTENSIONS[username]


print(agent.run_sync("What is Jon's phone extension?").output)
'@
                   run = 'What is Jon''s phone extension?'
                   output = @'
  [tool] extension('jon')
  [tool] extension('jonathan.reyes')
Jon's phone extension is 4412 (the directory lists him as jonathan.reyes).
'@ }
                @{ t = 'p'; x = 'The model first tried `''jon''`, the only name it had. The retry message listed the real usernames, and the model matched "Jon" to `jonathan.reyes`. A good retry message says what was wrong **and** what would be right. An error that only said "not found" would leave the model guessing.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I set how many times a Pydantic AI tool can be retried? What happens when the limit is reached?'
                   label = 'course_code/s05_tools/p088_tool_retries.py'
                   code = @'
from pydantic_ai import Agent, ModelRetry, RunContext, Tool
from pydantic_ai.exceptions import UnexpectedModelBehavior


def weather(ctx: RunContext, city: str) -> str:
    """Current weather in a city."""
    print(f"  [tool] weather({city!r}), ctx.retry={ctx.retry}")
    raise ModelRetry("The weather service is not responding. Try again.")


for retries in (1, 3):
    print(f"max_retries={retries}")
    agent = Agent("anthropic:claude-haiku-5-5", tools=[Tool(weather, max_retries=retries)],
                  instructions="If a tool fails, call it again. Answer in one sentence.")
    try:
        print("  answer:", agent.run_sync("What is the weather in Oslo?").output)
    except UnexpectedModelBehavior as e:
        print("  error: ", e)
'@
                   run = 'What is the weather in Oslo? (the weather service is down)'
                   output = @'
max_retries=1
  [tool] weather('Oslo'), ctx.retry=0
  [tool] weather('Oslo'), ctx.retry=1
  error:  Tool 'weather' exceeded max retries count of 1. Consider raising the retry limit, or see the docs on tool retries: https://pydantic.dev/docs/ai/tools-toolsets/tools-advanced/#tool-retries
max_retries=3
  [tool] weather('Oslo'), ctx.retry=0
  [tool] weather('Oslo'), ctx.retry=1
  [tool] weather('Oslo'), ctx.retry=2
  answer: I couldn't get the weather for Oslo because the weather service has failed three times in a row, so I don't have a current reading to give you. Please try again in a few minutes.
'@ }
                @{ t = 'p'; x = 'With `max_retries=1` the tool ran twice (the first try and one retry); the second failure ended the run with `UnexpectedModelBehavior`. With `max_retries=3` the model was allowed more attempts, but after three failures it gave up by itself and explained the problem. The limit is a maximum, not a number of attempts the model must make.' }
                @{ t = 'table'; widths = @(4200, 4826); rows = @(
                    ,@('Where you set it', 'What it covers')
                    ,@('`@agent.tool(retries=3)` or `Tool(fn, max_retries=3)`', 'One tool')
                    ,@('`Agent(..., retries={"tools": 3})`', 'The default for every tool of the agent')
                    ,@('Nowhere', 'The default: 1 retry')
                ) }
                @{ t = 'callout'; kind = 'warn'; title = 'Retry what the model can fix'; lines = @(
                    '`ModelRetry` is for mistakes the model can correct, such as a wrong name or a bad format. A service that is down will not come back because the model asks again. For that, return a clear message (as in lecture 47) or let the error reach your code.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Run both scripts
python course_code\s05_tools\p087_modelretry_in_tool.py
python course_code\s05_tools\p088_tool_retries.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`exceeded max retries count`', 'Raise the limit, improve the retry message, or stop retrying problems the model cannot fix.')
                    ,@('Only one `[tool]` line in Prompt #87', 'The model guessed the right username at once. Try a name that is further from the username.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #87, change the retry message to just "Not found." How many attempts does the model need now?'
                    '**2.** Ask for "Maria''s and Sam''s extensions" in one question.'
                    '**3.** In Prompt #88, make the tool succeed when `ctx.retry == 2`.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`ModelRetry` in a tool sends your message back so the model can fix its call.'
                    'Good retry messages list the valid options.'
                    'Tool retries default to 1; set them per tool or for the whole agent.'
                ) }
            )
        }

        @{
            n = 43
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Not every user should get every tool. A **prepare function** runs before each request to the model and decides, tool by tool, what the model sees. Return the tool definition unchanged to offer the tool, return `None` to hide it, or return a changed copy, for example with a description that fits this user.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #89: a refund tool that only managers can see.'
                    'Prompt #90: a transfer tool whose description shows each user''s limit.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I use a prepare function in Pydantic AI to show a tool only to some users? What does the model see when the tool is hidden?'
                   label = 'course_code/s05_tools/p089_prepare_hide.py'
                   code = @'
from pydantic_ai import Agent, RunContext, ToolDefinition

agent = Agent("anthropic:claude-haiku-5-5", deps_type=str, instructions="Answer in one sentence.")


async def managers_only(ctx: RunContext[str], tool_def: ToolDefinition) -> ToolDefinition | None:
    # Called before every request: return the definition to offer the tool, None to hide it
    return tool_def if ctx.deps == "manager" else None


@agent.tool(prepare=managers_only)
def refund(ctx: RunContext[str], order_id: str) -> str:
    """Refund an order in full."""
    print(f"  [tool] refund({order_id!r})")
    return f"Order {order_id} refunded."


for role in ["customer", "manager"]:
    print(f"{role}: {agent.run_sync('Refund order A-1042.', deps=role).output}")
'@
                   run = 'Refund order A-1042. (as a customer, then as a manager)'
                   output = @'
customer: I can't process refunds or access order A-1042 because I don't have access to your order system, but if you share the relevant details or contact the merchant's support team, they can help you start the refund.
  [tool] refund('A-1042')
manager: Order A-1042 has been refunded in full.
'@ }
                @{ t = 'p'; x = 'For the customer, the `refund` tool was not in the request at all, so the model did not know it existed and said it had no access. For the manager, the tool was offered and used. Hiding a tool is safer than telling the model "do not use this tool": a tool the model cannot see is a tool it cannot be talked into calling.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How can a Pydantic AI prepare function change a tool definition for each run, for example its description? Should it replace checks in the tool itself?'
                   label = 'course_code/s05_tools/p090_prepare_modify.py'
                   code = @'
from dataclasses import replace

from pydantic_ai import Agent, RunContext, ToolDefinition

# deps is the user's limit per transfer, in euros
agent = Agent("anthropic:claude-haiku-5-5", deps_type=int, instructions="Answer in one sentence.")


async def add_limit(ctx: RunContext[int], tool_def: ToolDefinition) -> ToolDefinition:
    # Same tool for everyone, but each user sees their own limit in the description
    return replace(tool_def, description=f"{tool_def.description} "
                                         f"This user may send at most {ctx.deps} EUR per transfer.")


@agent.tool(prepare=add_limit)
def transfer(ctx: RunContext[int], to: str, amount_eur: float) -> str:
    """Send money to a contact."""
    print(f"  [tool] transfer({to!r}, {amount_eur})")
    if amount_eur > ctx.deps:  # the description guides; the code still enforces
        return "Refused: over the limit."
    return f"Sent {amount_eur:.2f} EUR to {to}."


for limit in [200, 1000]:
    print(f"limit {limit}: {agent.run_sync('Send 500 EUR to Ana.', deps=limit).output}")
'@
                   run = 'Send 500 EUR to Ana. (limit 200 EUR, then limit 1000 EUR)'
                   output = @'
limit 200: I can't send 500 EUR in one transfer because the limit is 200 EUR per transfer. Would you like me to send 200 EUR to Ana now, or would you prefer to handle the full amount another way?
  [tool] transfer('Ana', 500.0)
limit 1000: I sent 500 EUR to Ana.
'@ }
                @{ t = 'p'; x = 'With a 200 EUR limit, the model read the limit in the description, did not call the tool and offered an alternative. With 1000 EUR it sent the money. The `if` inside `transfer` still matters: the description guides the model, but only code can guarantee the limit. `dataclasses.replace` makes a changed copy, so the original definition is never modified.' }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Each script runs the agent for two different users
python course_code\s05_tools\p089_prepare_hide.py
python course_code\s05_tools\p090_prepare_modify.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('The tool never appears, for anyone', 'The prepare function must return `tool_def` (or a copy), not `True`. Returning nothing hides the tool.')
                    ,@('The model calls a tool over the limit anyway', 'Expected sometimes. Keep the check inside the tool.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #89, add a `viewer` role that sees no tools at all.'
                    '**2.** In Prompt #90, also change `tool_def.name` to `send_money` in the prepare function.'
                    '**3.** Hide `transfer` completely when the limit is 0.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'A prepare function runs before every request and decides what the model sees.'
                    'Return `None` to hide a tool; return a changed copy to adapt it.'
                    'Prepare functions guide the model; checks inside the tool still enforce the rules.'
                ) }
            )
        }

        @{
            n = 44
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'As an application grows, tools come in families: maths tools, calendar tools, ticket tools. A **toolset** is a named group of tools you can give to any agent with `toolsets=[...]`. Toolsets can be combined, and they can be wrapped: `prefixed()` renames every tool to avoid clashes, and `filtered()` keeps only the tools you allow.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #91: a `FunctionToolset` of maths tools.'
                    'Prompt #92: a calendar toolset and a weather toolset on one agent.'
                    'Prompt #93: two toolsets with the same tool names, prefixed and filtered.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'What is a FunctionToolset in Pydantic AI and how do I give one to an agent? Why group tools instead of registering them one by one?'
                   label = 'course_code/s05_tools/p091_function_toolset.py'
                   code = @'
from pydantic_ai import Agent, FunctionToolset

# A toolset groups related tools so several agents can share them
math_tools = FunctionToolset()


@math_tools.tool_plain
def add(a: float, b: float) -> float:
    """Add two numbers."""
    print(f"  [tool] add({a}, {b})")
    return a + b


@math_tools.tool_plain
def multiply(a: float, b: float) -> float:
    """Multiply two numbers."""
    print(f"  [tool] multiply({a}, {b})")
    return a * b


print("tools in the set:", list(math_tools.tools))
agent = Agent("anthropic:claude-haiku-5-5", toolsets=[math_tools],
              instructions="Use the tools for all arithmetic. Reply with the number only.")
print(agent.run_sync("What is (17 + 25) * 3?").output)
'@
                   run = 'What is (17 + 25) * 3?'
                   output = @'
tools in the set: ['add', 'multiply']
  [tool] add(17.0, 25.0)
  [tool] multiply(42.0, 3.0)
126
'@ }
                @{ t = 'p'; x = 'The toolset has the same decorators as an agent (`tool_plain` and `tool`), but it is not tied to one. The model respected the brackets: it added first, then multiplied the result. Any number of agents can now use `toolsets=[math_tools]`.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I give a Pydantic AI agent several toolsets at once? Can the model use tools from different toolsets to answer one question?'
                   label = 'course_code/s05_tools/p092_combined_toolsets.py'
                   code = @'
from pydantic_ai import Agent, FunctionToolset


def get_events(day: str) -> list[str]:
    """List the calendar events for a day (YYYY-MM-DD)."""
    print(f"  [calendar] get_events({day!r})")
    return ["09:00 Team stand-up (office)", "18:30 Football with friends (outdoor pitch)"]


def rain_chance(day: str) -> int:
    """Chance of rain in percent for a day (YYYY-MM-DD) in the user's town."""
    print(f"  [weather] rain_chance({day!r})")
    return 70


calendar = FunctionToolset([get_events])
weather = FunctionToolset([rain_chance])

# Each toolset can come from a different module; the agent gets all of them
agent = Agent("anthropic:claude-haiku-5-5", toolsets=[calendar, weather],
              instructions="Today is 2027-04-21. Be brief.")
print(agent.run_sync("Do I have anything outdoors tomorrow, and will it rain?").output)
'@
                   run = 'Do I have anything outdoors tomorrow, and will it rain?'
                   output = @'
  [calendar] get_events('2027-04-22')
  [weather] rain_chance('2027-04-22')
Yes. You have football with friends at 18:30 on the outdoor pitch. There's a 70% chance of rain tomorrow, so you'll likely want a backup plan or rain gear.
'@ }
                @{ t = 'p'; x = 'The answer needed one tool from each toolset, and the model combined them: it found the outdoor event in the calendar and checked the rain for the same date. `FunctionToolset([...])` also accepts plain functions directly, which is handy when the tools already exist. Pass a list to `toolsets=`, or use `CombinedToolset([calendar, weather])` to treat them as one.' }

                @{ t = 'prompt'; k = 3
                   learn = 'How do prefixed() and filtered() work on Pydantic AI toolsets? Show how to avoid tool name clashes and hide dangerous tools.'
                   label = 'course_code/s05_tools/p093_prefixed_filtered.py'
                   code = @'
from pydantic_ai import Agent, FunctionToolset


def search(query: str) -> str:
    """Search for a query."""
    return "..."


def delete(item_id: str) -> str:
    """Delete an item."""
    return "..."


docs = FunctionToolset([search, delete])
tickets = FunctionToolset([search, delete])  # same tool names: they would clash

# prefixed() renames every tool; filtered() keeps only the tools the function accepts
read_only = lambda ctx, tool_def: not tool_def.name.endswith("delete")
toolsets = [docs.prefixed("docs"), tickets.prefixed("tickets").filtered(read_only)]

agent = Agent("anthropic:claude-haiku-5-5", toolsets=toolsets)
print(agent.run_sync("List the names of all the tools you can call, one per line, nothing else.").output)
'@
                   run = 'List the names of all the tools you can call, one per line, nothing else.'
                   output = @'
docs_search
docs_delete
tickets_search
'@ }
                @{ t = 'p'; x = 'Without prefixes, both toolsets would offer a tool called `search` and the agent would raise an error. With them, the model sees `docs_search` and `tickets_search`. The filter removed `tickets_delete`, so the model cannot delete tickets, while it can still delete docs. Wrappers can be chained in any order, and the original toolsets are not changed.' }
                @{ t = 'table'; widths = @(3600, 5426); rows = @(
                    ,@('Method', 'What it does')
                    ,@('`toolset.prefixed("docs")`', 'Adds `docs_` to every tool name.')
                    ,@('`toolset.filtered(func)`', 'Keeps the tools for which `func(ctx, tool_def)` is true.')
                    ,@('`toolset.renamed({...})`', 'Renames single tools: `{"new_name": "old_name"}`.')
                    ,@('`toolset.prepared(func)`', 'A prepare function (lecture 43) for the whole toolset.')
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Run the three scripts
python course_code\s05_tools\p091_function_toolset.py
python course_code\s05_tools\p092_combined_toolsets.py
python course_code\s05_tools\p093_prefixed_filtered.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`UserError` that a tool name conflicts with another', 'Two toolsets have a tool with the same name. Use `prefixed()` on one or both.')
                    ,@('The model lists tools in another order or format', 'That is normal: this output is text. The names themselves are fixed.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Add `subtract` and `divide` to `math_tools` and ask "(100 - 40) / 4".'
                    '**2.** In Prompt #93, make the filter depend on `ctx.deps`, so only admins can delete.'
                    '**3.** Use `docs.renamed({"find_docs": "search"})` and list the tools again.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`FunctionToolset` groups tools so many agents can share them.'
                    'An agent can use several toolsets; the model mixes their tools freely.'
                    '`prefixed()` avoids name clashes; `filtered()` removes tools you do not want to offer.'
                ) }
            )
        }

        @{
            n = 45
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Some providers offer tools of their own, which run on **their** servers instead of in your Python process. Pydantic AI calls them **native tools**. With one line you can give an agent real web search or a sandbox where it runs Python code. You write no function: you add `NativeTool(...)` to the agent''s `capabilities`.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #94: `WebSearchTool` answers a question about the present.'
                    'Prompt #95: `CodeExecutionTool` computes an exact answer, and we read the code it ran.'
                    'What native tools cost.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I give a Pydantic AI agent the provider''s built-in web search with WebSearchTool? How is a native tool different from a function tool?'
                   label = 'course_code/s05_tools/p094_web_search.py'
                   code = @'
from pydantic_ai import Agent
from pydantic_ai.capabilities import NativeTool
from pydantic_ai.native_tools import WebSearchTool

# A native (built-in) tool runs on the provider's side, not in your Python process
agent = Agent("anthropic:claude-haiku-5-5",
              capabilities=[NativeTool(WebSearchTool(max_uses=2))])

result = agent.run_sync("What is the latest stable version of Python? One sentence, and name your source.")
print(result.output)
print("web searches:", result.usage.web_searches)
print("input tokens:", result.usage.input_tokens)
print(f"cost: ${result.usage.cost:.4f}")
'@
                   run = 'What is the latest stable version of Python? One sentence, and name your source.'
                   output = @'
According to the python.org Windows downloads page, Latest Python 3 Release - Python 3.15.2.
web searches: 1
input tokens: 25669
cost: $0.0128
'@ }
                @{ t = 'p'; x = 'The model''s training data stops at a cut-off date, but the search happened during the run, so the answer is current and has a source. Notice the input tokens: the search results were added to the request, about 25,000 tokens for one search. That made this the most expensive run of the section so far. `max_uses=2` caps how many searches the model may make.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How does CodeExecutionTool work in Pydantic AI? Where does the code run, and how can I see the code the model wrote?'
                   label = 'course_code/s05_tools/p095_code_execution.py'
                   code = @'
from pydantic_ai import Agent
from pydantic_ai.capabilities import NativeTool
from pydantic_ai.messages import NativeToolCallPart
from pydantic_ai.native_tools import CodeExecutionTool

# The model writes Python and runs it in the provider's sandbox
agent = Agent("anthropic:claude-haiku-5-5", capabilities=[NativeTool(CodeExecutionTool())])

result = agent.run_sync("What is the sum of the first 1000 prime numbers? Reply with the number only.")
print("answer:", result.output)

for msg in result.all_messages():
    for part in msg.parts:
        if isinstance(part, NativeToolCallPart):
            print(f"--- the model ran ({part.tool_name}):")
            print(part.args_as_dict())
'@
                   run = 'What is the sum of the first 1000 prime numbers? Reply with the number only.'
                   output = @'
answer: 3682913
--- the model ran (code_execution):
{'command': 'python3 -c "\nn=1000;c=0;k=2;s=0\nwhile c<n:\n    if all(k%p for p in range(2,int(k**0.5)+1)): s+=k;c+=1\n    k+=1\nprint(s)"'}
'@ }
                @{ t = 'p'; x = '3,682,913 is correct. A model cannot add 1000 primes in its head reliably, but it can write a short program, and the provider ran it in a sandbox. The code ran on the provider''s servers, not on your machine. The call appears in the messages as a `NativeToolCallPart`, so you can always check what was run.' }
                @{ t = 'table'; widths = @(2400, 3313, 3313); rows = @(
                    ,@('', 'Function tool', 'Native tool')
                    ,@('Runs on', 'Your machine, in your code', 'The provider''s servers')
                    ,@('Written by', 'You', 'The provider')
                    ,@('Works with', 'Every model that supports tools', 'Only providers that offer it')
                    ,@('In the messages', '`ToolCallPart` / `ToolReturnPart`', '`NativeToolCallPart` / `NativeToolReturnPart`')
                ) }
                @{ t = 'callout'; kind = 'warn'; title = 'Not every provider has every native tool'; lines = @(
                    'If the model you choose cannot run a native tool, the run raises `UserError` instead of silently ignoring it; pass `optional=True` to the tool to skip it instead. To keep searching on any model, the `WebSearch()` capability can fall back to a local search tool such as DuckDuckGo (lecture 46).'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Prompt #94 costs about one cent per run
python course_code\s05_tools\p094_web_search.py
python course_code\s05_tools\p095_code_execution.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('An error that the tool is not supported', 'Check that the provider supports it, or switch to a model that does.')
                    ,@('A different Python version or source', 'Correct: the search is live, so the answer changes over time.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Use `WebSearchTool(allowed_domains=["python.org"])` and ask the same question.'
                    '**2.** Ask the code agent for the 30th Fibonacci number and check the code it ran.'
                    '**3.** Compare `result.usage` for Prompt #94 with and without the web search tool.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Native tools run on the provider''s servers; you add them with `capabilities=[NativeTool(...)]`.'
                    '`WebSearchTool` gives current answers; `CodeExecutionTool` gives exact calculations.'
                    'Search results add many input tokens: watch the cost.'
                ) }
            )
        }

        @{
            n = 46
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Pydantic AI also ships ready-made **function tools** for web search. They run in your own process, so they work with any model, including ones without a native search tool. DuckDuckGo needs no API key; Tavily needs a free key and is built for agents. Each is one line: create the tool and pass it in `tools=[...]`.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #96: DuckDuckGo search, with no key.'
                    'Prompt #97: Tavily search, with filters for news from this week.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I add the ready-made DuckDuckGo search tool to a Pydantic AI agent? What do I need to install?'
                   label = 'course_code/s05_tools/p096_duckduckgo.py'
                   code = @'
from pydantic_ai import Agent
from pydantic_ai.common_tools.duckduckgo import duckduckgo_search_tool

# A ready-made tool that runs in your process: works with any model, no API key
agent = Agent("anthropic:claude-haiku-5-5", tools=[duckduckgo_search_tool(max_results=3)])

result = agent.run_sync("What is Pydantic Logfire? Two sentences, with the URL you used.")
print(result.output)
'@
                   run = 'What is Pydantic Logfire? Two sentences, with the URL you used.'
                   output = @'
Pydantic Logfire is an observability platform from the team behind Pydantic, built on OpenTelemetry, for monitoring production apps, AI/LLM applications, and RAG systems. It works with Python, JavaScript/TypeScript, Rust, Go, Java, and any other OpenTelemetry-compatible language.

https://pydantic.dev/logfire
'@ }
                @{ t = 'p'; x = 'The answer is current and cites the page it came from. The search ran on your machine through the `ddgs` package, and the results came back to the model as a normal tool return. `max_results=3` keeps that return short, which keeps the input tokens, and the cost, much lower than the native search in lecture 45.' }
                @{ t = 'callout'; kind = 'warn'; title = 'Free search can be rate-limited'; lines = @(
                    'DuckDuckGo sometimes blocks automated searches for a while; the tool then fails with `DDGSException: No results found.` It happened while we prepared this lecture and was gone a few minutes later. For anything important, use a search API with a key, such as Tavily.'
                ) }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I use the Tavily search tool in Pydantic AI? What options does it have for news and time ranges?'
                   label = 'course_code/s05_tools/p097_tavily.py'
                   code = @'
import os

from pydantic_ai import Agent
from pydantic_ai.common_tools.tavily import tavily_search_tool

api_key = os.environ["TAVILY_API_KEY"]

# Tavily is a search API built for agents: it returns clean text snippets
agent = Agent("anthropic:claude-haiku-5-5",
              tools=[tavily_search_tool(api_key, max_results=5, topic="news", time_range="week")])

print(agent.run_sync("What were the main AI news this week? Three bullet points.").output)
'@
                   run = 'What were the main AI news this week? Three bullet points.' }
                @{ t = 'p'; x = 'This script needs your own Tavily key, so we show no output: the news changes every week anyway. `topic="news"` and `time_range="week"` are applied by Tavily itself, so the model only sees recent news articles. Tavily also has `include_domains` and `exclude_domains` to control which sites are searched.' }
                @{ t = 'table'; widths = @(2400, 3313, 3313); rows = @(
                    ,@('', 'DuckDuckGo', 'Tavily')
                    ,@('API key', 'None', 'Free key from tavily.com')
                    ,@('Install', '`pydantic-ai-slim[duckduckgo]`', '`pydantic-ai-slim[tavily]`')
                    ,@('Filters', 'Number of results', 'Topic, time range, domains, search depth')
                    ,@('Best for', 'Learning and prototypes', 'Production agents')
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Install the search packages (once)
pip install "pydantic-ai-slim[duckduckgo,tavily]"

# 3. DuckDuckGo needs no key
python course_code\s05_tools\p096_duckduckgo.py

# 4. Tavily: add TAVILY_API_KEY=... to your .env file first
python course_code\s05_tools\p097_tavily.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`ImportError: Please install ddgs`', 'Run the `pip install` line above in the activated environment.')
                    ,@('`DDGSException: No results found.`', 'DuckDuckGo is rate-limiting you. Wait a few minutes and try again.')
                    ,@('`KeyError: ''TAVILY_API_KEY''`', 'Add the key to `.env`; `load_dotenv()` reads it.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Ask the DuckDuckGo agent a question about yesterday''s news. Is the answer current?'
                    '**2.** Set `max_results=10` and compare `result.usage.input_tokens`.'
                    '**3.** Give one agent both the DuckDuckGo tool and the `today()` tool from lecture 37.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Ready-made search tools are function tools: they work with any model.'
                    'DuckDuckGo needs no key but can be rate-limited.'
                    'Tavily needs a key and adds filters for topic, time and domains.'
                ) }
            )
        }

        @{
            n = 47
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'The section project is a travel assistant that never guesses: it gets the weather and the exchange rate from real, free APIs. We build one tool at a time and test each on its own, then give both to one agent. The tools use everything from this section: docstrings, typed parameters, `ModelRetry` for bad input, and plain functions passed with `tools=[...]`.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #98: a weather tool on the Open-Meteo API.'
                    'Prompt #99: a currency tool on the Frankfurter API.'
                    'Prompt #100: one assistant with both tools.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I write a Pydantic AI tool that calls a real weather API with httpx? How should it handle a city that does not exist?'
                   label = 'course_code/s05_tools/p098_weather_tool.py'
                   code = @'
import httpx
from pydantic_ai import Agent, ModelRetry


def weather(city: str) -> dict:
    """Current temperature (°C), rain (mm) and wind (km/h) in a city."""
    print(f"  [api] weather({city!r})")
    # Open-Meteo is free and needs no key: first find the city, then its weather
    found = httpx.get("https://geocoding-api.open-meteo.com/v1/search",
                      params={"name": city, "count": 1}, timeout=10).json().get("results")
    if not found:
        raise ModelRetry(f"City {city!r} not found. Use the plain English city name.")
    place = found[0]
    current = httpx.get("https://api.open-meteo.com/v1/forecast", timeout=10, params={
        "latitude": place["latitude"], "longitude": place["longitude"],
        "current": "temperature_2m,precipitation,wind_speed_10m",
    }).json()["current"]
    return {"city": place["name"], "country": place["country"], **current}


if __name__ == "__main__":
    agent = Agent("anthropic:claude-haiku-5-5", tools=[weather], instructions="Be brief.")
    print(agent.run_sync("Should I take an umbrella in Porto right now?").output)
'@
                   run = 'Should I take an umbrella in Porto right now?'
                   output = @'
  [api] weather('Porto')
No need for an umbrella right now. Porto is currently dry (0.0 mm precipitation), 6.8°C, with light wind. Conditions can change, so check again if rain is forecast later.
'@ }
                @{ t = 'p'; x = 'The tool makes two API calls: one to turn "Porto" into coordinates, one to get the weather there. The model decided "umbrella" means checking `precipitation`, and found 0.0 mm. An unknown city raises `ModelRetry`, so the model can try a different spelling. The `if __name__ == "__main__":` line means the agent only runs when you start this file, not when another file imports `weather` from it.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I write a Pydantic AI currency conversion tool that uses a free exchange rate API? Should the tool or the model do the multiplication?'
                   label = 'course_code/s05_tools/p099_currency_tool.py'
                   code = @'
import httpx
from pydantic_ai import Agent, ModelRetry


def convert(amount: float, source: str, target: str) -> dict:
    """Convert money with today's rate. source and target are ISO codes like EUR or JPY."""
    print(f"  [api] convert({amount}, {source!r}, {target!r})")
    # Frankfurter publishes the European Central Bank rates, free and with no key
    r = httpx.get("https://api.frankfurter.dev/v1/latest", timeout=10,
                  params={"base": source.upper(), "symbols": target.upper()})
    if r.status_code != 200:
        raise ModelRetry(f"Unknown currency in {source}/{target}. Use ISO codes like EUR or JPY.")
    data = r.json()
    rate = data["rates"][target.upper()]
    return {"rate": rate, "result": round(amount * rate, 2), "date": data["date"]}


if __name__ == "__main__":
    agent = Agent("anthropic:claude-haiku-5-5", tools=[convert], instructions="Be brief.")
    print(agent.run_sync("I have 250 euros. How many Japanese yen and how many US dollars is that?").output)
'@
                   run = 'I have 250 euros. How many Japanese yen and how many US dollars is that?'
                   output = @'
  [api] convert(250.0, 'EUR', 'JPY')
  [api] convert(250.0, 'EUR', 'USD')
250 euros is about ¥43,562.50 Japanese yen and about $271.15 US dollars, at today's rates.
'@ }
                @{ t = 'p'; x = 'Two currencies, two tool calls. The tool returns the finished `result`, not only the rate, so the model copies a number instead of multiplying: models are good with words and unreliable with arithmetic. Returning the `date` of the rate lets the answer say how fresh it is.' }

                @{ t = 'prompt'; k = 3
                   learn = 'How do I combine two tools from different modules into one Pydantic AI assistant, and make sure it uses them instead of guessing?'
                   label = 'course_code/s05_tools/p100_travel_assistant.py'
                   code = @'
from pydantic_ai import Agent

from p098_weather_tool import weather  # the tools from the two previous prompts
from p099_currency_tool import convert

agent = Agent(
    "anthropic:claude-haiku-5-5",
    tools=[weather, convert],
    instructions="You are a travel assistant. Use the tools for every fact; never guess "
                 "weather or exchange rates. Answer in at most 4 short lines.",
)

result = agent.run_sync("I land in Tokyo tonight with 300 euros. "
                        "What should I wear, and how much cash is that in yen?")
print(result.output)
print("requests:", result.usage.requests, "| tool calls:", result.usage.tool_calls)
'@
                   run = 'I land in Tokyo tonight with 300 euros. What should I wear, and how much cash is that in yen?'
                   output = @'
  [api] weather('Tokyo')
  [api] convert(300.0, 'EUR', 'JPY')
Tokyo is about 9°C with light rain and a gentle breeze, so bring a warm layer, a light waterproof jacket, and comfortable closed shoes.
300 EUR is about ¥52,275 at today's rate of 174.25 (rate dated 2026-12-08).
Exchange rates and cash prices can vary, so check the rate before you exchange.
requests: 2 | tool calls: 2
'@ }
                @{ t = 'p'; x = 'Two tool calls but only two requests: the model asked for the weather and the rate **in the same response**, and Pydantic AI ran both before going back to the model. The instructions say "never guess", so every fact in the answer comes from an API. The tools came from other files with a normal `import`, exactly as they would in a larger project.' }
                @{ t = 'table'; widths = @(3600, 5426); rows = @(
                    ,@('Section 5 feature', 'Where it is used in the project')
                    ,@('Docstrings as descriptions (lecture 38)', '"ISO codes like EUR or JPY", units in the weather description')
                    ,@('Several parameters (lecture 40)', '`convert(amount, source, target)`')
                    ,@('`tools=[...]` (lecture 41)', 'Plain functions imported from two modules')
                    ,@('`ModelRetry` in a tool (lecture 42)', 'Unknown city, unknown currency')
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Test each tool on its own, then the assistant (all three files stay in one folder)
python course_code\s05_tools\p098_weather_tool.py
python course_code\s05_tools\p099_currency_tool.py
python course_code\s05_tools\p100_travel_assistant.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`ModuleNotFoundError: p098_weather_tool`', 'Keep the three files in the same folder and run Prompt #100 from the course folder as shown.')
                    ,@('`httpx.ConnectTimeout`', 'The API did not answer in 10 seconds. Check your connection and try again.')
                    ,@('Different temperatures or rates', 'Correct: both APIs return live data.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Ask about "Atlantis". What does the weather tool''s `ModelRetry` lead to?'
                    '**2.** Add a `local_time(city)` tool and ask what time it is when you land.'
                    '**3.** Give the assistant `output_type` with `weather`, `cash_jpy` and `tips` fields (section 4).'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Wrap each API in a small, documented function and test it on its own.'
                    'Let tools return finished numbers; let the model write the words.'
                    'Instructions like "never guess" plus good tools give answers based on real data.'
                ) }
            )
        }

        @{
            n = 48
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Tools need data that belongs to the current request: who the user is, which database to use, which API client. The quick fix is a global variable. It works in a script with one user and breaks as soon as two requests run at the same time, because a global holds **one** value for the whole program. This lecture shows the bug; the rest of the section fixes it.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #101: two users ask for their orders at the same time, and one sees the other''s.'
                    'Why it happened, and what we need instead.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'Why is it a bad idea for a Pydantic AI tool to read the current user from a global variable? Show what goes wrong when two requests run at the same time.'
                   label = 'course_code/s06_dependencies/p101_global_variable_problem.py'
                   code = @'
import asyncio

from pydantic_ai import Agent

ORDERS = {"ana": ["A-1001", "A-1007"], "ben": ["B-2003"]}
current_user = ""  # a global: ONE value shared by every request in this process

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one short sentence.")


@agent.tool_plain
def my_orders() -> list[str]:
    """List the order IDs of the user who is chatting."""
    print(f"  [tool] reading the orders of {current_user!r}")
    return ORDERS[current_user]


async def handle_request(user: str) -> None:
    global current_user
    current_user = user  # set the user for this request...
    result = await agent.run("What are my order IDs?")  # ...but other requests run meanwhile
    print(f"{user} asked -> {result.output}")


async def main() -> None:
    # A web server handles many users at once; gather() does the same here
    await asyncio.gather(handle_request("ana"), handle_request("ben"))


asyncio.run(main())
'@
                   run = 'What are my order IDs? (Ana and Ben at the same time)'
                   output = @'
  [tool] reading the orders of 'ben'
  [tool] reading the orders of 'ben'
ben asked -> Your only order ID is B-2003.
ana asked -> Your order ID is B-2003.
'@ }
                @{ t = 'p'; x = 'Ana was told Ben''s order. Here is the order of events: Ana''s request set `current_user = "ana"` and waited for the model; while it waited, Ben''s request set `current_user = "ben"`. When the model asked for Ana''s orders, the tool read the global, which by then said "ben". Nothing crashed and no error was raised, which is what makes this bug dangerous in a real app.' }
                @{ t = 'table'; widths = @(3000, 6026); rows = @(
                    ,@('A global variable', 'What we need instead')
                    ,@('One value for the whole program', 'One value per run')
                    ,@('Any code can change it at any time', 'Set once, when the run starts')
                    ,@('Hard to replace in tests', 'Easy to swap for a fake (lecture 53)')
                ) }
                @{ t = 'callout'; kind = 'warn'; title = 'Not only users'; lines = @(
                    'The same problem hits anything stored globally for "this request": the language, the tenant, a database transaction, an API token. If it changes per request, it must travel with the request.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Run it a few times: the mix-up can change, but it is never safe
python course_code\s06_dependencies\p101_global_variable_problem.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('Both users get the right orders', 'The timing was lucky this time. Run it again; the bug is still there.')
                    ,@('`RuntimeError: asyncio.run() cannot be called from a running event loop`', 'You are in Jupyter. Use `await main()` instead of `asyncio.run(main())`.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Add a third user, `"cleo"`, with her own orders. Who gets whose orders now?'
                    '**2.** Replace `asyncio.gather(...)` with two `await` lines one after the other. Does the bug disappear? Why?'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Global variables hold one value for every request at once.'
                    'With concurrent requests, a tool can read another user''s data without any error.'
                    'Per-request data must be passed with the run: that is what dependencies are for.'
                ) }
            )
        }

        @{
            n = 49
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Pydantic AI''s answer is **dependencies**. `deps_type` declares the type of the data every run needs; `deps=` passes the value when you start a run; and every tool, instruction and validator reads it as `ctx.deps`. The value belongs to that run alone, so concurrent runs can never see each other''s data.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #102: the bug from lecture 48, fixed with `deps_type=str`.'
                    'Prompt #103: a service object in `ctx.deps`, used by a tool.'
                    'Prompt #104: one agent, two shops, a different `deps=` on each run.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'What does deps_type do in a Pydantic AI Agent? How does it fix the problem of sharing the current user through a global variable?'
                   label = 'course_code/s06_dependencies/p102_deps_type.py'
                   code = @'
import asyncio

from pydantic_ai import Agent, RunContext

ORDERS = {"ana": ["A-1001", "A-1007"], "ben": ["B-2003"]}

# deps_type=str: every run carries its own user name, of type str
agent = Agent("anthropic:claude-haiku-5-5", deps_type=str,
              instructions="Answer in one short sentence.")


@agent.tool
def my_orders(ctx: RunContext[str]) -> list[str]:
    """List the order IDs of the user who is chatting."""
    print(f"  [tool] reading the orders of {ctx.deps!r}")
    return ORDERS[ctx.deps]


async def handle_request(user: str) -> None:
    result = await agent.run("What are my order IDs?", deps=user)  # the user travels with the run
    print(f"{user} asked -> {result.output}")


async def main() -> None:
    await asyncio.gather(handle_request("ana"), handle_request("ben"))


asyncio.run(main())
'@
                   run = 'What are my order IDs? (Ana and Ben at the same time)'
                   output = @'
  [tool] reading the orders of 'ana'
  [tool] reading the orders of 'ben'
ben asked -> Your only order ID is B-2003.
ana asked -> Your order IDs are A-1001 and A-1007.
'@ }
                @{ t = 'p'; x = 'Same concurrency, correct answers. Three small changes made the difference: `deps_type=str` on the agent, `@agent.tool` with `ctx: RunContext[str]` instead of `tool_plain`, and `deps=user` on each run. The global is gone, so there is nothing left for the two requests to share.' }

                @{ t = 'prompt'; k = 2
                   learn = 'Can ctx.deps in a Pydantic AI tool be an object with methods, such as a service class? How does the tool use it?'
                   label = 'course_code/s06_dependencies/p103_ctx_deps_in_tool.py'
                   code = @'
from pydantic_ai import Agent, RunContext


class Library:
    """A small service object: in a real app it would wrap a database."""

    def __init__(self, books: list[dict]):
        self.books = books

    def search(self, word: str) -> list[dict]:
        return [b for b in self.books if word.lower() in b["title"].lower()]


agent = Agent("anthropic:claude-haiku-5-5", deps_type=Library, instructions="Be brief.")


@agent.tool
def find_books(ctx: RunContext[Library], word: str) -> list[dict]:
    """Search the library catalogue by a word in the title."""
    print(f"  [tool] find_books({word!r})")
    return ctx.deps.search(word)  # ctx.deps is the Library object passed to the run


library = Library([
    {"title": "Python Crash Course", "available": False, "back_on": "2027-05-02"},
    {"title": "Fluent Python", "available": True},
    {"title": "The Pragmatic Programmer", "available": True},
])
print(agent.run_sync("Do you have any books about Python I can borrow today?", deps=library).output)
'@
                   run = 'Do you have any books about Python I can borrow today?'
                   output = @'
  [tool] find_books('Python')
Yes, one is available today:

- **Fluent Python**: available to borrow now.
- **Python Crash Course**: currently checked out, due back May 2, 2027.
'@ }
                @{ t = 'p'; x = 'The tool stays tiny: it calls `ctx.deps.search()` and returns the result. All the logic lives in `Library`, a normal class you can test without any model. The model filled in only `word`; the catalogue itself came from your code. `deps` can be any Python object: a string, a dict, a class instance, a client.' }

                @{ t = 'prompt'; k = 3
                   learn = 'How do I reuse one Pydantic AI agent with different deps on each run? Is it OK to create the agent only once?'
                   label = 'course_code/s06_dependencies/p104_passing_deps_to_run.py'
                   code = @'
from pydantic_ai import Agent, RunContext

EU_SHOP = {"currency": "EUR", "rain jacket": 89.00, "trail shoes": 129.90, "shipping": 4.95}
UK_SHOP = {"currency": "GBP", "rain jacket": 79.00, "trail shoes": 115.00, "shipping": 3.50}

# One agent, created once at start-up; the shop changes with every run
agent = Agent("anthropic:claude-haiku-5-5", deps_type=dict, instructions="Answer in one sentence.")


@agent.tool
def price_list(ctx: RunContext[dict]) -> dict:
    """Prices of this shop, with its currency and shipping cost."""
    return ctx.deps


for name, shop in [("EU shop", EU_SHOP), ("UK shop", UK_SHOP)]:
    result = agent.run_sync("How much is the rain jacket, with shipping?", deps=shop)
    print(f"{name}: {result.output}")
'@
                   run = 'How much is the rain jacket, with shipping? (EU shop, then UK shop)'
                   output = @'
EU shop: The rain jacket costs €89.00, and with the €4.95 shipping the total comes to €93.95.
UK shop: The rain jacket costs £79.00, plus £3.50 shipping, for a total of £82.50.
'@ }
                @{ t = 'p'; x = 'An agent holds no per-request state, so create it **once**, usually at module level, and reuse it everywhere. What changes between runs goes in `deps=`. That is the usual shape of a web app: one agent object, and each incoming request runs it with that request''s user, shop or tenant.' }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Run the three scripts
python course_code\s06_dependencies\p102_deps_type.py
python course_code\s06_dependencies\p103_ctx_deps_in_tool.py
python course_code\s06_dependencies\p104_passing_deps_to_run.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`ctx.deps` is `None` in a tool', 'You forgot `deps=...` on that run.')
                    ,@('`AttributeError` on `ctx.deps`', 'The object you passed is not the type in `deps_type`. A type checker catches this before you run (lecture 50).')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Run Prompt #102 several times. Is the answer ever wrong now?'
                    '**2.** Add a `reserve(title)` method to `Library` and a tool that calls it.'
                    '**3.** Add a US shop to Prompt #104 with prices in dollars.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`deps_type` declares what each run needs; `deps=` passes it.'
                    'Tools read it with `ctx.deps`; each run has its own value.'
                    'Create the agent once and change only `deps=` between runs.'
                ) }
            )
        }

        @{
            n = 50
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Real tools need several things at once: the user, a database, today''s date, a client. Put them in one **dataclass** and pass that as `deps`. Each field has a type, so your editor knows what `ctx.deps` contains: it autocompletes the fields and a type checker flags mistakes before you run anything.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #105: a `Deps` dataclass with a user, a data store and the date.'
                    'Prompt #106: mypy finds two mistakes in a script without running it.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I pass several dependencies to a Pydantic AI agent with a dataclass? Why pass values like today''s date as a dependency?'
                   label = 'course_code/s06_dependencies/p105_dataclass_deps.py'
                   code = @'
from dataclasses import dataclass
from datetime import date

from pydantic_ai import Agent, RunContext


@dataclass
class Deps:
    user_id: str
    orders: dict[str, list[dict]]  # a stand-in for a database
    today: date  # passed in, so tests can choose the date


agent = Agent("anthropic:claude-haiku-5-5", deps_type=Deps, instructions="Be brief.")


@agent.tool
def late_orders(ctx: RunContext[Deps]) -> list[dict]:
    """Orders of the current user that are past their delivery date and not delivered."""
    d = ctx.deps
    late = [o for o in d.orders[d.user_id] if not o["delivered"] and o["due"] < d.today]
    print(f"  [tool] {len(late)} late order(s) for {d.user_id} on {d.today}")
    return late


ORDERS = {"ana": [
    {"id": "A-1001", "item": "Desk lamp", "due": date(2027, 4, 10), "delivered": True},
    {"id": "A-1007", "item": "Office chair", "due": date(2027, 4, 18), "delivered": False},
    {"id": "A-1012", "item": "Monitor arm", "due": date(2027, 4, 30), "delivered": False},
]}
deps = Deps(user_id="ana", orders=ORDERS, today=date(2027, 4, 21))
print(agent.run_sync("Are any of my orders late?", deps=deps).output)
'@
                   run = 'Are any of my orders late?'
                   output = @'
  [tool] 1 late order(s) for ana on 2027-04-21
Yes, one order is late: order A-1007 (office chair), due April 18, 2027, and not yet delivered.
'@ }
                @{ t = 'p'; x = 'On 21 April, only the chair is late: the lamp was delivered and the monitor arm is not due yet. The date comes from `deps`, not from `date.today()` inside the tool. That makes the result predictable: a test can pass any date and know exactly which orders count as late.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How does a type checker like mypy or Pyright help me use deps correctly in Pydantic AI? Which mistakes can it find before I run the code?'
                   label = 'course_code/s06_dependencies/p106_type_checking_deps.py'
                   code = @'
from dataclasses import dataclass

from pydantic_ai import Agent, RunContext


@dataclass
class Deps:
    user_id: str
    max_results: int


agent = Agent("anthropic:claude-haiku-5-5", deps_type=Deps)


@agent.tool
def recent_orders(ctx: RunContext[Deps]) -> list[str]:
    """The user's most recent orders."""
    return [f"order {i} of {ctx.deps.userid}" for i in range(ctx.deps.max_results)]  # typo: userid


result = agent.run_sync("Show my recent orders.", deps="ana")  # wrong type: a str, not Deps
'@
                   run = 'No model call: python -m mypy course_code\s06_dependencies\p106_type_checking_deps.py'
                   output = @'
p106_type_checking_deps.py:22: error: "Deps" has no attribute "userid"; maybe "user_id"?  [attr-defined]
p106_type_checking_deps.py:25: error: No overload variant of "run_sync" of "AbstractAgent" matches argument types "str", "str"  [call-overload]
p106_type_checking_deps.py:25: note: Possible overload variants:
    (a long list of run_sync signatures, cut here; it shows "deps: Deps = ...")
Found 2 errors in 1 file (checked 1 source file)
'@ }
                @{ t = 'p'; x = 'mypy found both mistakes without calling the model or running a line. The first is a typo, and mypy even suggests the right name. The second says `run_sync` has no version that accepts a `str` as `deps`, and in the long list of signatures (cut here) you can find `deps: Deps`. Both come from `deps_type=Deps` and `RunContext[Deps]`: those type hints are what make the checks possible. Editors such as VS Code with Pylance show the same errors as red underlines while you type.' }
                @{ t = 'table'; widths = @(3600, 5426); rows = @(
                    ,@('Mistake', 'Without a type checker')
                    ,@('`ctx.deps.userid`', '`AttributeError`, only when the model calls that tool')
                    ,@('`deps="ana"`', 'A crash inside a tool, maybe minutes into a run')
                    ,@('Forgetting a field in `Deps(...)`', '`TypeError` when the dataclass is created')
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Prompt #105 calls the model
python course_code\s06_dependencies\p105_dataclass_deps.py

# 3. Prompt #106 is checked, not run: install mypy once, then check the file
pip install mypy
python -m mypy course_code\s06_dependencies\p106_type_checking_deps.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`No module named mypy`', 'Run `pip install mypy` in the activated environment.')
                    ,@('`Success: no issues found`', 'You fixed the mistakes (or checked another file). Put them back to see the errors.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #105, change `today` to `date(2027, 5, 1)`. Which orders are late now?'
                    '**2.** Fix both mistakes in Prompt #106 and run mypy again.'
                    '**3.** Add `frozen=True` to `@dataclass` and try to change `ctx.deps.user_id` inside the tool.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'A dataclass groups every dependency of a run in one typed object.'
                    'Pass values like "today" as deps, so results are predictable and testable.'
                    '`deps_type` plus `RunContext[Deps]` let type checkers catch mistakes before you run.'
                ) }
            )
        }

        @{
            n = 51
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Tools are not the only place that can read `deps`. An `@agent.instructions` function (lecture 21) also receives `RunContext`, so the instructions themselves can change per user: their name, their language, their plan. The model then gets the facts it needs from the start, without having to call a tool for them.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #107: the same greeting in Spanish and in Japanese, chosen by `deps`.'
                    'Prompt #108: a support answer that depends on the member''s plan and usage.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How can @agent.instructions in Pydantic AI read ctx.deps to build different instructions for each user?'
                   label = 'course_code/s06_dependencies/p107_instructions_from_deps.py'
                   code = @'
from dataclasses import dataclass

from pydantic_ai import Agent, RunContext


@dataclass
class User:
    name: str
    language: str


agent = Agent("anthropic:claude-haiku-5-5", deps_type=User)


@agent.instructions
def about_the_user(ctx: RunContext[User]) -> str:
    # Runs at the start of every run, with that run's deps
    return (f"You are the assistant of a travel app. The user's name is {ctx.deps.name}. "
            f"Always answer in {ctx.deps.language}, in at most 25 words.")


for user in [User("Lucía", "Spanish"), User("Kenji", "Japanese")]:
    print(f"{user.name}: {agent.run_sync('Hi! What can you do for me?', deps=user).output}")
'@
                   run = 'Hi! What can you do for me? (as Lucía, then as Kenji)'
                   output = @'
Lucía: ¡Hola, Lucía! Puedo ayudarte a planear viajes: destinos, itinerarios, vuelos, hoteles y consejos prácticos. ¿A dónde quieres ir?
Kenji: こんにちは、ケンジさん！旅行の計画、おすすめの観光地、移動手段やホテル探しなど、旅のことなら何でもお手伝いします。
'@ }
                @{ t = 'p'; x = 'The question was in English both times, but each user got an answer in their own language, addressed by name. The function runs at the start of every run, so the instructions are rebuilt for each user. Nothing about Lucía can leak into Kenji''s run, because each run has its own `ctx.deps`.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I give a Pydantic AI agent facts about the current user, such as their plan and usage, so that its answers are personalized and correct?'
                   label = 'course_code/s06_dependencies/p108_personalized_answers.py'
                   code = @'
from dataclasses import dataclass
from typing import Literal

from pydantic_ai import Agent, RunContext

PLANS = {
    "free": {"workouts_per_month": 20, "export": False},
    "pro": {"workouts_per_month": None, "export": True},  # None = unlimited
}


@dataclass
class Member:
    name: str
    plan: Literal["free", "pro"]
    workouts_this_month: int


agent = Agent("anthropic:claude-haiku-5-5", deps_type=Member,
              instructions="You are the support bot of a fitness app. Answer in at most 2 sentences.")


@agent.instructions
def member_facts(ctx: RunContext[Member]) -> str:
    m = ctx.deps
    return (f"Member: {m.name}, plan {m.plan!r} with features {PLANS[m.plan]} "
            f"(None means unlimited). Workouts logged this month: {m.workouts_this_month}.")


question = "Can I export my workouts to Excel, and how many can I still log this month?"
for member in [Member("Ana", "free", 17), Member("Ben", "pro", 42)]:
    print(f"{member.name} ({member.plan}): {agent.run_sync(question, deps=member).output}")
'@
                   run = 'Can I export my workouts to Excel, and how many can I still log this month?'
                   output = @'
Ana (free): Exporting isn't available on your free plan, so you can't export your workouts to Excel. You've logged 17 of your 20 monthly workouts, so you have 3 left this month.
Ben (pro): Yes, your Pro plan includes export, so you can export your workouts to Excel. Your plan has unlimited workouts per month, so you can keep logging as many as you like beyond your 42 so far this month.
'@ }
                @{ t = 'p'; x = 'Same question, two correct and different answers. Ana''s "3 left" is 20 minus 17, worked out from facts in the instructions. Static instructions (`instructions="..."`) and dynamic ones (`@agent.instructions`) are combined: the first says what the bot is, the second says who it is talking to.' }
                @{ t = 'table'; widths = @(3400, 5626); rows = @(
                    ,@('Put it in instructions when', 'Put it in a tool when')
                    ,@('Almost every answer needs it (name, language, plan)', 'Only some questions need it (order history)')
                    ,@('It is small', 'It is large, or costly to fetch')
                    ,@('It does not change during the run', 'It may change, or needs arguments from the model')
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Each script runs the agent for two users
python course_code\s06_dependencies\p107_instructions_from_deps.py
python course_code\s06_dependencies\p108_personalized_answers.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('Strange characters instead of Japanese', 'Your terminal is not using UTF-8. Run `$env:PYTHONIOENCODING = "utf-8"` first.')
                    ,@('The bot invents a feature or limit', 'Give it the full facts in the instructions, as `PLANS` does here, and tell it to use only those.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Add a `User("Amélie", "French")` to Prompt #107.'
                    '**2.** Add a `"team"` plan to `PLANS` in Prompt #108 and a member on it.'
                    '**3.** Print `result.all_messages()[0].instructions` to see the instructions the model received.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`@agent.instructions` functions can read `ctx.deps`.'
                    'Small, always-needed user facts belong in the instructions.'
                    'Static and dynamic instructions are combined for each run.'
                ) }
            )
        }

        @{
            n = 52
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Dependencies shine with resources that are expensive to create or must be shared: an HTTP client with its connection pool, or a database connection. Your application creates them **once** and passes them in `deps`; the tools just use them. The tools never open connections or read settings themselves, so they stay short and easy to test.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #109: an `httpx.AsyncClient` for the GitHub API, shared by two tool calls.'
                    'Prompt #110: a SQLite connection, with the customer fixed by your code, not by the model.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I inject an httpx.AsyncClient into Pydantic AI tools through deps? Why is that better than creating a client inside each tool call?'
                   label = 'course_code/s06_dependencies/p109_httpx_client.py'
                   code = @'
import asyncio
from dataclasses import dataclass

import httpx
from pydantic_ai import Agent, ModelRetry, RunContext


@dataclass
class Deps:
    github: httpx.AsyncClient  # one client, created by the app, shared by every tool call


agent = Agent("anthropic:claude-haiku-5-5", deps_type=Deps, instructions="Be brief.")


@agent.tool
async def repo_info(ctx: RunContext[Deps], repo: str) -> dict:
    """Stars, open issues and description of a public GitHub repository, given as owner/name."""
    print(f"  [tool] GET /repos/{repo}")
    r = await ctx.deps.github.get(f"/repos/{repo}")  # base_url and timeout come from the client
    if r.status_code == 404:
        raise ModelRetry(f"Repository {repo!r} not found. Use the form owner/name.")
    data = r.json()
    return {k: data[k] for k in ("full_name", "description", "stargazers_count", "open_issues_count")}


async def main() -> None:
    async with httpx.AsyncClient(base_url="https://api.github.com", timeout=10) as github:
        result = await agent.run(
            "Which repository has more stars, pydantic/pydantic-ai or pydantic/pydantic, and by how many?",
            deps=Deps(github=github),
        )
    print(result.output)


asyncio.run(main())
'@
                   run = 'Which repository has more stars, pydantic/pydantic-ai or pydantic/pydantic, and by how many?'
                   output = @'
  [tool] GET /repos/pydantic/pydantic-ai
  [tool] GET /repos/pydantic/pydantic
pydantic/pydantic has more stars: 29,929 versus 21,611 for pydantic/pydantic-ai, a difference of 8,318.
'@ }
                @{ t = 'p'; x = 'Both tool calls went through the same client, reusing its connection to GitHub. The base URL and timeout were set in one place, `main()`, and the tool only adds the path. `async with` closes the client cleanly when the work is done. To call a staging server instead, or add an auth header, you change `main()` and leave the tool alone.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I give Pydantic AI tools access to a database connection through deps, and make sure the model can only read the current customer''s rows?'
                   label = 'course_code/s06_dependencies/p110_database_connection.py'
                   code = @'
import sqlite3
from dataclasses import dataclass

from pydantic_ai import Agent, RunContext

# check_same_thread=False: sync tools run in a worker thread, not the thread that opened the db
db = sqlite3.connect(":memory:", check_same_thread=False)
db.row_factory = sqlite3.Row
db.executescript("""
CREATE TABLE orders (id TEXT, customer TEXT, product TEXT, total REAL, status TEXT);
INSERT INTO orders VALUES
  ('A-1001', 'ana', 'Desk lamp',     39.90, 'delivered'),
  ('A-1007', 'ana', 'Office chair', 189.00, 'shipped'),
  ('A-1012', 'ana', 'Monitor arm',   64.50, 'pending'),
  ('B-2003', 'ben', 'Standing desk',420.00, 'pending');
""")


@dataclass
class Deps:
    db: sqlite3.Connection
    customer: str  # set by your login code, never by the model


agent = Agent("anthropic:claude-haiku-5-5", deps_type=Deps, instructions="Be brief.")


@agent.tool
def my_orders(ctx: RunContext[Deps], status: str | None = None) -> list[dict]:
    """The current customer's orders. status filters them: pending, shipped or delivered."""
    sql, params = "SELECT id, product, total, status FROM orders WHERE customer = ?", [ctx.deps.customer]
    if status:
        sql += " AND status = ?"
        params.append(status)
    print(f"  [sql] {sql}  {params}")
    return [dict(row) for row in ctx.deps.db.execute(sql, params)]  # ? placeholders: no SQL injection


result = agent.run_sync("How much have I spent on orders that have not been delivered yet?",
                        deps=Deps(db=db, customer="ana"))
print(result.output)
'@
                   run = 'How much have I spent on orders that have not been delivered yet?'
                   output = @'
  [sql] SELECT id, product, total, status FROM orders WHERE customer = ? AND status = ?  ['ana', 'pending']
  [sql] SELECT id, product, total, status FROM orders WHERE customer = ? AND status = ?  ['ana', 'shipped']
You've spent **$253.50** on orders that haven't been delivered yet:

- A-1012, Monitor arm (pending): $64.50
- A-1007, Office chair (shipped): $189.00
'@ }
                @{ t = 'p'; x = 'The model asked for "pending" and "shipped" orders and added them up: 64.50 + 189.00 = 253.50. It could choose the `status`, but never the customer: `customer = ?` always gets `ctx.deps.customer`, so Ben''s 420.00 desk could not appear. Notice the dollar sign: the table has no currency, so the model guessed one. Give data a currency column, or say it in the instructions.' }
                @{ t = 'callout'; kind = 'warn'; title = 'Two SQLite details'; lines = @(
                    '**Threads:** Pydantic AI runs sync tools in a worker thread, and SQLite refuses by default to use a connection from another thread (`ProgrammingError: SQLite objects created in a thread can only be used in that same thread`). `check_same_thread=False` allows it; for real servers, use one connection per request or an async driver.'
                    '**Placeholders:** always pass values with `?` and a parameter list, never with f-strings. The model writes the arguments, so treat them like any user input.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Prompt #109 calls the GitHub API (no key needed); #110 uses an in-memory database
python course_code\s06_dependencies\p109_httpx_client.py
python course_code\s06_dependencies\p110_database_connection.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`403` from GitHub', 'You hit the limit of 60 requests per hour without a token. Wait, or add an `Authorization` header to the client.')
                    ,@('`ProgrammingError` about threads', 'Open the connection with `check_same_thread=False`.')
                    ,@('Different star counts', 'Correct: they are live numbers.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #109, ask about a repository that does not exist and watch the `ModelRetry`.'
                    '**2.** In Prompt #110, run as `customer="ben"` and ask the same question.'
                    '**3.** Ask "Show me Ben''s orders" while running as Ana. What does the model get?'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Create clients and connections once in your app; pass them in `deps`.'
                    'Values that control access, like the customer, come from `deps`, not from the model.'
                    'Use query placeholders: model arguments are untrusted input.'
                ) }
            )
        }

        @{
            n = 53
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Your application code passes the real dependencies: the real weather service, the real database. In a test you want fakes, without changing the application. `agent.override(deps=...)` does that: inside a `with` block, every run of the agent uses the deps you give it, whatever the calling code passes.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #111: the same `ask()` function with the real weather service, then with a fake one.'
                    'Where `override` is used: tests, demos and local development.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How does agent.override(deps=...) work in Pydantic AI? How do I use it to replace real services with fakes in tests?'
                   label = 'course_code/s06_dependencies/p111_override_deps.py'
                   code = @'
import httpx
from pydantic_ai import Agent, RunContext


class WeatherService:
    """The real service: calls the Open-Meteo API."""

    def temperature(self, lat: float, lon: float) -> float:
        r = httpx.get("https://api.open-meteo.com/v1/forecast", timeout=10,
                      params={"latitude": lat, "longitude": lon, "current": "temperature_2m"})
        r.raise_for_status()
        return r.json()["current"]["temperature_2m"]


class FakeWeather:
    """A stand-in for tests: no network, always the same answer."""

    def temperature(self, lat: float, lon: float) -> float:
        return 41.0


agent = Agent("anthropic:claude-haiku-5-5", deps_type=WeatherService,
              instructions="Answer in one sentence and give the temperature.")


@agent.tool
def temperature(ctx: RunContext[WeatherService], lat: float, lon: float) -> float:
    """Current temperature in °C at a location."""
    value = ctx.deps.temperature(lat, lon)
    print(f"  [tool] {type(ctx.deps).__name__} -> {value} °C")
    return value


def ask(question: str) -> str:
    """Application code: it always passes the real service."""
    return agent.run_sync(question, deps=WeatherService()).output


print("real:", ask("Do I need a coat in Madrid right now?"))

with agent.override(deps=FakeWeather()):  # replaces the deps without touching ask()
    print("fake:", ask("Do I need a coat in Madrid right now?"))
'@
                   run = 'Do I need a coat in Madrid right now? (real service, then fake)'
                   output = @'
  [tool] WeatherService -> 3.4 °C
real: It's currently 3.4°C in Madrid, so yes, you'll want a coat.
  [tool] FakeWeather -> 41.0 °C
fake: No, you don't need a coat in Madrid right now: it's 41.0°C there.
'@ }
                @{ t = 'p'; x = '`ask()` was not changed and still passes `deps=WeatherService()`, yet inside the `with` block the tool received the `FakeWeather`. The fake returns an extreme value on purpose, 41 °C in December, so you can see at a glance that it was used. A test can now check the "no coat" branch without the network, and without waiting for a heatwave.' }
                @{ t = 'table'; widths = @(3600, 5426); rows = @(
                    ,@('agent.override(...)', 'Replaces, inside the `with` block')
                    ,@('`deps=...`', 'The dependencies of every run')
                    ,@('`model=...`', 'The model, for example a free test model (section 14)')
                    ,@('`tools=[...]`', 'The tools')
                    ,@('`instructions=...`', 'The instructions')
                ) }
                @{ t = 'callout'; kind = 'tip'; title = 'Fakes need the same shape'; lines = @(
                    '`FakeWeather` has the same `temperature(lat, lon)` method as the real service, so the tool works with either. To make that formal, and checked by mypy, describe the method once in a `typing.Protocol` and use the protocol as `deps_type`.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. One run with the real API, one with the fake
python course_code\s06_dependencies\p111_override_deps.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`HTTPStatusError` from Open-Meteo', 'The model sent coordinates the API rejected, or the API is down. Run it again.')
                    ,@('The fake was not used', 'The run must happen **inside** the `with` block.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Make `FakeWeather` return `-15.0` and run it again.'
                    '**2.** Write a `test_hot_day()` function that uses `override` and checks that "coat" is not in the answer.'
                    '**3.** Combine it with `override(model=...)` from lecture 23 to run the fake on GPT.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`agent.override(deps=...)` replaces dependencies inside a `with` block.'
                    'Application code stays unchanged; tests decide what the agent uses.'
                    'Fakes must offer the same methods as the real dependency.'
                ) }
            )
        }

        @{
            n = 54
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'The section project is a customer support agent for an office furniture shop, backed by a real SQLite database. It looks customers up with a tool that uses the database from `deps`, answers as a structured `SupportReply` your app can route and log, and hands difficult cases to a human by writing a ticket. Every piece comes from sections 4, 5 and 6.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'The sample database: customers, orders and tickets.'
                    'Prompt #112: a `find_customer` tool on the database from `deps`.'
                    'Prompt #113: every answer as a `SupportReply` with category and sentiment.'
                    'Prompt #114: an `escalate` tool that opens a ticket for a person.'
                ) }

                @{ t = 'code'; label = 'course_code/s06_dependencies/support_db.py'; x = @'
import sqlite3


def create_db() -> sqlite3.Connection:
    db = sqlite3.connect(":memory:", check_same_thread=False)  # tools run in worker threads
    db.row_factory = sqlite3.Row  # rows behave like dicts
    db.executescript("""
    CREATE TABLE customers (id INTEGER PRIMARY KEY, name TEXT, email TEXT UNIQUE, plan TEXT);
    CREATE TABLE orders (id TEXT PRIMARY KEY, customer_id INTEGER, product TEXT,
                         total REAL, status TEXT, eta TEXT);
    CREATE TABLE tickets (id INTEGER PRIMARY KEY AUTOINCREMENT, customer_id INTEGER,
                          priority TEXT, reason TEXT);

    INSERT INTO customers VALUES
      (1, 'Maria Lopez', 'maria@example.com', 'premium'),
      (2, 'Tom Becker',  'tom@example.com',   'basic');
    INSERT INTO orders VALUES
      ('A-1042', 1, 'Standing desk', 420.00, 'shipped',   '2027-04-24'),
      ('A-1043', 1, 'Desk lamp',      39.90, 'delivered', NULL),
      ('B-2001', 2, 'Office chair',  189.00, 'delayed',   '2027-05-09');
    """)
    return db
'@ }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I build a Pydantic AI support agent that looks up a customer in a SQLite database passed through deps?'
                   label = 'course_code/s06_dependencies/p112_lookup_customer.py'
                   code = @'
import sqlite3
from dataclasses import dataclass

from pydantic_ai import Agent, ModelRetry, RunContext

from support_db import create_db


@dataclass
class SupportDeps:
    db: sqlite3.Connection


agent = Agent("anthropic:claude-haiku-5-5", deps_type=SupportDeps,
              instructions="You are the support agent of an office furniture shop. "
                           "Look the customer up before answering. Be brief and friendly.")


@agent.tool
def find_customer(ctx: RunContext[SupportDeps], email: str) -> dict:
    """Find a customer by email, with all their orders."""
    print(f"  [db] find_customer({email!r})")
    db = ctx.deps.db
    customer = db.execute("SELECT * FROM customers WHERE email = ?", [email]).fetchone()
    if customer is None:
        raise ModelRetry(f"No customer with email {email!r}. Ask the user to check it.")
    orders = db.execute("SELECT id, product, total, status, eta FROM orders WHERE customer_id = ?",
                        [customer["id"]]).fetchall()
    return {**dict(customer), "orders": [dict(o) for o in orders]}


deps = SupportDeps(db=create_db())
print(agent.run_sync("Hi, this is maria@example.com. Where is my standing desk?", deps=deps).output)
'@
                   run = 'Hi, this is maria@example.com. Where is my standing desk?'
                   output = @'
  [db] find_customer('maria@example.com')
Hi Maria! Your standing desk (order A-1042) has shipped and is currently on its way. The estimated delivery date is April 24, 2027.

Is there anything else I can help you with?
'@ }
                @{ t = 'p'; x = 'One tool call returned Maria and all her orders; the model picked the desk out of them and used her name, status and delivery date. Returning the customer and their orders in one call saves a round trip to the model. An unknown email raises `ModelRetry` with a hint, so the model asks the user to check it instead of inventing an order.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I make a Pydantic AI support agent return a structured reply with a category, the order ID and the customer''s sentiment?'
                   label = 'course_code/s06_dependencies/p113_structured_reply.py'
                   code = @'
import sqlite3
from dataclasses import dataclass
from typing import Literal

from pydantic import BaseModel, Field
from pydantic_ai import Agent, ModelRetry, RunContext

from support_db import create_db


@dataclass
class SupportDeps:
    db: sqlite3.Connection


class SupportReply(BaseModel):
    reply: str = Field(description="The message to send to the customer, at most 2 sentences")
    category: Literal["delivery", "billing", "product", "other"]
    order_id: str | None = Field(description="The order the message is about, if any")
    sentiment: Literal["happy", "neutral", "upset"]


agent = Agent("anthropic:claude-haiku-5-5", deps_type=SupportDeps, output_type=SupportReply,
              instructions="You are the support agent of an office furniture shop. "
                           "Look the customer up before answering.")


@agent.tool
def find_customer(ctx: RunContext[SupportDeps], email: str) -> dict:
    """Find a customer by email, with all their orders."""
    db = ctx.deps.db
    customer = db.execute("SELECT * FROM customers WHERE email = ?", [email]).fetchone()
    if customer is None:
        raise ModelRetry(f"No customer with email {email!r}. Ask the user to check it.")
    orders = db.execute("SELECT id, product, total, status, eta FROM orders WHERE customer_id = ?",
                        [customer["id"]]).fetchall()
    return {**dict(customer), "orders": [dict(o) for o in orders]}


deps = SupportDeps(db=create_db())
messages = [
    "maria@example.com here. Thanks, the desk lamp is lovely! Could I get an invoice for it?",
    "This is tom@example.com. My chair is STILL not here. This is ridiculous.",
]
for msg in messages:
    out = agent.run_sync(msg, deps=deps).output
    print(f"[{out.category} | {out.sentiment} | {out.order_id}] {out.reply}")
'@
                   run = 'Two customer messages: a happy one about an invoice, an upset one about a late chair'
                   output = @'
[billing | happy | A-1043] Hi Maria, so glad you like the desk lamp! I found your order A-1043 for the desk lamp ($39.90, delivered), but I can't issue invoices from this chat, so please contact our billing team with that order number to get one.
[delivery | upset | B-2001] I'm sorry for the frustration, Tom. Your office chair (order B-2001) is currently delayed, with an estimated arrival of May 9, 2027, which is much later than it should be, and I apologize for the wait.
'@ }
                @{ t = 'p'; x = 'Each answer now carries data your app can act on: `billing` messages can go to the billing queue, `upset` customers can be counted on a dashboard, and `order_id` links the chat to the order. The model found the order IDs in the database even though neither customer typed one. Notice "$39.90" again: as in lecture 52, the data has no currency, so add it to the table or the instructions.' }

                @{ t = 'prompt'; k = 3
                   learn = 'How do I let a Pydantic AI support agent escalate a conversation to a human by writing a ticket to the database? How do I make sure it only escalates for the right reasons?'
                   label = 'course_code/s06_dependencies/p114_escalate_to_human.py'
                   code = @'
import sqlite3
from dataclasses import dataclass
from typing import Literal

from pydantic import BaseModel
from pydantic_ai import Agent, ModelRetry, RunContext

from support_db import create_db


@dataclass
class SupportDeps:
    db: sqlite3.Connection
    customer_id: int | None = None  # filled in by find_customer during the run


class SupportReply(BaseModel):
    reply: str
    escalated: bool


agent = Agent(
    "anthropic:claude-haiku-5-5", deps_type=SupportDeps, output_type=SupportReply,
    instructions="You are the support agent of an office furniture shop. Look the customer up "
                 "first. Escalate to a human for refunds over 100 EUR, legal threats, or when "
                 "you cannot solve the problem. Otherwise answer yourself. At most 2 sentences.",
)


@agent.tool
def find_customer(ctx: RunContext[SupportDeps], email: str) -> dict:
    """Find a customer by email, with all their orders."""
    db = ctx.deps.db
    customer = db.execute("SELECT * FROM customers WHERE email = ?", [email]).fetchone()
    if customer is None:
        raise ModelRetry(f"No customer with email {email!r}. Ask the user to check it.")
    ctx.deps.customer_id = customer["id"]  # remember who we are talking to
    orders = db.execute("SELECT id, product, total, status, eta FROM orders WHERE customer_id = ?",
                        [customer["id"]]).fetchall()
    return {**dict(customer), "orders": [dict(o) for o in orders]}


@agent.tool
def escalate(ctx: RunContext[SupportDeps], priority: Literal["normal", "urgent"], reason: str) -> str:
    """Open a ticket so a human agent takes over this conversation."""
    if ctx.deps.customer_id is None:
        raise ModelRetry("Look the customer up with find_customer before escalating.")
    cur = ctx.deps.db.execute("INSERT INTO tickets (customer_id, priority, reason) VALUES (?, ?, ?)",
                              [ctx.deps.customer_id, priority, reason])
    return f"Ticket #{cur.lastrowid} opened; a human will reply within 4 hours."


db = create_db()
messages = [
    "tom@example.com: when will my office chair arrive?",
    "tom@example.com: the chair is late again. I want my 189 EUR back or I call my lawyer.",
]
for msg in messages:
    out = agent.run_sync(msg, deps=SupportDeps(db=db)).output
    print(f"{'ESCALATED' if out.escalated else 'answered '} | {out.reply}")

print("tickets:", [dict(t) for t in db.execute("SELECT * FROM tickets")])
'@
                   run = 'Two messages from Tom: a simple question, then a refund demand with a legal threat'
                   output = @'
answered  | Your office chair order (B-2001) is currently delayed, with an estimated arrival date of May 9, 2027. I'm sorry for the wait, and if you'd like more detail on the delay, I can look into it further.
ESCALATED | Hi Tom, I'm sorry your office chair (order B-2001) is delayed again. Because your refund request is over 100 EUR and involves a legal threat, I've passed your case to a human agent, who will reply within 4 hours.
tickets: [{'id': 1, 'customer_id': 2, 'priority': 'urgent', 'reason': 'Customer Tom Becker (tom@example.com) reports repeated late delivery of office chair order B-2001 (189 EUR, status delayed, ETA 2027-05-09). He demands a refund of 189 EUR, which exceeds the 100 EUR limit, and threatens legal action. Human agent needed.'}]
'@ }
                @{ t = 'p'; x = 'The simple question was answered directly. The second message met two escalation rules, and the model gave both reasons, opened an `urgent` ticket, and told Tom what happens next. The ticket in the database has a full summary, so the human agent does not have to read the chat. The `customer_id` was stored in `deps` by `find_customer`, so the model could not open a ticket for the wrong customer, or for no customer at all.' }
                @{ t = 'table'; widths = @(3600, 5426); rows = @(
                    ,@('Feature', 'Where it is used in the project')
                    ,@('A dataclass in `deps` (lecture 50)', '`SupportDeps` with the database and the customer')
                    ,@('A database in `deps` (lecture 52)', 'Every query uses `ctx.deps.db` with placeholders')
                    ,@('Structured output (section 4)', '`SupportReply` with `Literal` fields')
                    ,@('`ModelRetry` in a tool (lecture 42)', 'Unknown email; escalating before the lookup')
                ) }
                @{ t = 'callout'; kind = 'warn'; title = 'Deps can change during a run'; lines = @(
                    '`find_customer` writes `ctx.deps.customer_id`, and `escalate` reads it later in the same run. That works because each run gets its own `SupportDeps(db=db)`. Never reuse one mutable deps object for two runs that can overlap: you would be back to the global-variable bug of lecture 48.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. The three steps of the project (support_db.py is in the same folder)
python course_code\s06_dependencies\p112_lookup_customer.py
python course_code\s06_dependencies\p113_structured_reply.py
python course_code\s06_dependencies\p114_escalate_to_human.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`ModuleNotFoundError: support_db`', 'Keep `support_db.py` next to the scripts and run them as shown.')
                    ,@('The first message is escalated too', 'Make the rules in the instructions more precise, for example "only for the reasons listed".')
                    ,@('`tickets: []` after the second message', 'The model answered instead of escalating. Run it again and read its reply; tighten the instructions if needed.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Send a message from `nobody@example.com` and see how the agent handles the unknown email.'
                    '**2.** Add a `refund(order_id)` tool that only works for orders under 100 EUR.'
                    '**3.** Combine Prompts #113 and #114: one `SupportReply` with `category`, `sentiment` and `escalated`.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Real resources, like a database, go in `deps`; tools use them through `ctx`.'
                    'Structured replies turn chat answers into data your app can route.'
                    'Escalation is just another tool, with rules in the instructions and checks in the code.'
                ) }
            )
        }

        @{
            n = 55
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'A model has no memory of its own. Each request contains everything the model will see: the instructions, the messages and the new question. When you call `run_sync` twice, the second run starts from nothing, so the agent cannot know what was said in the first. Chat apps only seem to remember because they send the earlier messages again with every new question.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #115: two runs, and the second has no idea what the first one heard.'
                    'Where "memory" really lives: in the messages your program sends.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'Why does a Pydantic AI agent forget what I told it in a previous run_sync call? Where is the conversation stored?'
                   label = 'course_code/s07_conversations/p115_agents_forget.py'
                   code = @'
from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one short sentence.")

first = agent.run_sync("My name is Lucía and I love sailing.")
print("run 1:", first.output)

second = agent.run_sync("What is my name, and what do I love?")  # a new run, no history
print("run 2:", second.output)
print("messages the model saw in run 2:", len(second.all_messages()) - 1)  # minus its own reply
'@
                   run = 'My name is Lucía and I love sailing.  /  What is my name, and what do I love?'
                   output = @'
run 1: Hello Lucía, it's lovely to meet a fellow sailing enthusiast!
run 2: I don't know your name or what you love, since I don't have any information about you from this conversation. If you tell me, I'll remember it for the rest of our chat.
messages the model saw in run 2: 1
'@ }
                @{ t = 'p'; x = 'Run 2 saw exactly one message: its own question. The agent object did not keep anything from run 1, and that is by design. An agent is shared by every user of your app (lecture 49), so it must not remember one user''s conversation and show it to the next. Keeping a conversation is your program''s job, and the next lecture shows how.' }
                @{ t = 'table'; widths = @(3000, 6026); rows = @(
                    ,@('Where you might look', 'Does it remember?')
                    ,@('The model', 'No: every request is independent.')
                    ,@('The `Agent` object', 'No: it holds settings, tools and instructions, not conversations.')
                    ,@('The result of a run', 'Yes: `result.all_messages()` has the whole exchange.')
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Two runs, no history between them
python course_code\s07_conversations\p115_agents_forget.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('Run 2 guesses a name', 'It made one up. Without history it cannot know; the next lecture fixes this.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Print `first.all_messages()` and find your sentence about sailing in it.'
                    '**2.** Ask both questions in one prompt. Does the agent get it right now? Why?'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Every run starts with no memory of earlier runs.'
                    'The agent object is shared and stateless on purpose.'
                    'The conversation lives in the messages, which your program keeps.'
                ) }
            )
        }

        @{
            n = 56
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'To continue a conversation, pass the earlier messages to the next run with `message_history=`. Pydantic AI sends them before the new question, so the model sees the whole exchange and can answer follow-ups such as "make the second one funnier". The price is that every turn sends more input tokens than the one before.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #116: the forgetful example from lecture 55, fixed with one argument.'
                    'Prompt #117: three turns that each build on the last answer, and the tokens growing.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I continue a conversation with a Pydantic AI agent using message_history? What do I pass to it?'
                   label = 'course_code/s07_conversations/p116_message_history.py'
                   code = @'
from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one short sentence.")

first = agent.run_sync("My name is Lucía and I love sailing.")
print("run 1:", first.output)

# Send the first run's messages with the second question
second = agent.run_sync("What is my name, and what do I love?",
                        message_history=first.all_messages())
print("run 2:", second.output)
print("messages the model saw in run 2:", len(second.all_messages()) - 1)
'@
                   run = 'My name is Lucía and I love sailing.  /  What is my name, and what do I love?'
                   output = @'
run 1: Nice to meet you, Lucía! Sailing is a wonderful passion; do you have a favorite boat or a favorite place to sail?
run 2: Your name is Lucía, and you love sailing.
messages the model saw in run 2: 3
'@ }
                @{ t = 'p'; x = 'This time the model saw three messages: the first question, its own first answer, and the new question. That is all "memory" is. `first.all_messages()` returns the messages of the first run, and `message_history=` puts them in front of the new question.' }
                @{ t = 'callout'; kind = 'tip'; title = 'The newer shortcut: conversation='; lines = @(
                    'Recent versions of Pydantic AI also accept `agent.run_sync("...", conversation=first.conversation)`. A `Conversation` carries the messages **plus** the running token usage and the conversation ID. `message_history=` is the lower-level form we use in this section, because it shows exactly what is sent and it works with any list of messages you build yourself.'
                ) }

                @{ t = 'prompt'; k = 2
                   learn = 'How does a Pydantic AI agent answer a follow-up question like "make the second one funnier"? What happens to the input tokens as the conversation grows?'
                   label = 'course_code/s07_conversations/p117_follow_up.py'
                   code = @'
from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5", instructions="Be brief: names only, no explanations.")

history = []
for question in ["Suggest 3 names for a coffee shop near a university.",
                 "Make the second one funnier.",
                 "Now translate that one into Spanish."]:
    result = agent.run_sync(question, message_history=history)
    history = result.all_messages()  # keep everything for the next turn
    print(f"> {question}\n{result.output}")
    print(f"  (input tokens this turn: {result.usage.input_tokens})\n")
'@
                   run = 'Three turns: suggest names, make the second funnier, translate it'
                   output = @'
> Suggest 3 names for a coffee shop near a university.
1. Campus Brew
2. The Study Grind
3. Lecture Latte
  (input tokens this turn: 41)

> Make the second one funnier.
The Cram Session Café
  (input tokens this turn: 81)

> Now translate that one into Spanish.
Café de la Sesión Intensiva
  (input tokens this turn: 105)
'@ }
                @{ t = 'p'; x = '"The second one" and "that one" only make sense with the history, and the model resolved both. Look at the input tokens: 41, 81, 105. Each turn resends everything before it, so long chats get slower and more expensive with every message. Lecture 61 shows how to keep that under control.' }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Run both scripts
python course_code\s07_conversations\p116_message_history.py
python course_code\s07_conversations\p117_follow_up.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('The agent still forgets', 'Check that you pass `result.all_messages()` of the **previous** run, and update `history` after every turn.')
                    ,@('`UserError` about `conversation` and `message_history`', 'Use one or the other, not both in the same run.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #117, add a fourth turn: "Which of the three was your favourite?"'
                    '**2.** Rewrite Prompt #116 with `conversation=first.conversation` instead of `message_history=`.'
                    '**3.** Print `result.usage.input_tokens` for ten turns and see how fast it grows.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`message_history=result.all_messages()` continues a conversation.'
                    'The model resolves "that one" and "the second" from the history.'
                    'Every turn resends the whole history, so input tokens keep growing.'
                ) }
            )
        }

        @{
            n = 57
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'A run result gives you two lists. `all_messages()` is the whole conversation: the history you passed in plus what this run added. `new_messages()` is only what this run added. Use the first to continue a chat in memory; use the second to **append** to storage, so you never save the same message twice.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #118: `all_messages()` grows by two every turn.'
                    'Prompt #119: `new_messages()` stays at two, and builds the same history by appending.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'What exactly does result.all_messages() return in Pydantic AI when I passed message_history to the run?'
                   label = 'course_code/s07_conversations/p118_all_messages.py'
                   code = @'
from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5", instructions="Reply with one word.")

history = []
for question in ["Capital of France?", "And of Italy?", "And of Spain?"]:
    result = agent.run_sync(question, message_history=history)
    history = result.all_messages()  # every message so far: earlier turns + this one
    kinds = " ".join(m.kind[:3] for m in history)
    print(f"{question:<20} -> {result.output:<8} all_messages: {len(history)}  [{kinds}]")
'@
                   run = 'Capital of France?  /  And of Italy?  /  And of Spain?'
                   output = @'
Capital of France?   -> Paris    all_messages: 2  [req res]
And of Italy?        -> Rome     all_messages: 4  [req res req res]
And of Spain?        -> Madrid   all_messages: 6  [req res req res req res]
'@ }
                @{ t = 'p'; x = 'Each turn adds a request (your question) and a response (the answer). "And of Italy?" only works because the model saw the earlier question about capitals. With tools, one turn adds more than two messages: a tool call and a tool return are messages too (lecture 36).' }

                @{ t = 'prompt'; k = 2
                   learn = 'What is the difference between new_messages() and all_messages() in Pydantic AI? When should I use new_messages()?'
                   label = 'course_code/s07_conversations/p119_new_messages.py'
                   code = @'
from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5", instructions="Reply with one word.")

saved = []  # imagine this is a database table: we only ever append
for question in ["Capital of France?", "And of Italy?", "And of Spain?"]:
    result = agent.run_sync(question, message_history=saved)
    new = result.new_messages()  # only what THIS run added: the question and the answer
    saved.extend(new)
    print(f"{question:<20} -> {result.output:<8} new: {len(new)}  all: {len(result.all_messages())}  saved: {len(saved)}")

print(result.new_messages_json()[:120], "...")  # the same, ready to store as JSON
'@
                   run = 'Capital of France?  /  And of Italy?  /  And of Spain?'
                   output = @'
Capital of France?   -> Paris    new: 2  all: 2  saved: 2
And of Italy?        -> Rome     new: 2  all: 4  saved: 4
And of Spain?        -> Madrid   new: 2  all: 6  saved: 6
b'[{"parts":[{"content":"And of Spain?","timestamp":"2026-12-10T07:15:50.317568Z","part_kind":"user-prompt"}],"timestamp":' ...
'@ }
                @{ t = 'p'; x = '`new` is always 2 here, while `all` grows. Appending only the new messages gave exactly the same 6 messages as `all_messages()`, without rewriting anything. That is the pattern for a database: one `INSERT` per new message, never a full rewrite (lecture 60). `new_messages_json()` returns the same messages as JSON bytes.' }
                @{ t = 'table'; widths = @(2800, 3113, 3113); rows = @(
                    ,@('', '`all_messages()`', '`new_messages()`')
                    ,@('Contains', 'History passed in + this run', 'Only this run')
                    ,@('Use it to', 'Continue the chat in memory', 'Append to storage')
                    ,@('JSON version', '`all_messages_json()`', '`new_messages_json()`')
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Run both scripts
python course_code\s07_conversations\p118_all_messages.py
python course_code\s07_conversations\p119_new_messages.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('Messages appear twice in your saved history', 'You appended `all_messages()` instead of `new_messages()`.')
                    ,@('`new` is more than 2', 'The model called a tool in that turn. That is correct.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Add the `today()` tool from lecture 37 and ask "What day is it?". How many new messages does that turn add?'
                    '**2.** In Prompt #119, use `saved.extend(result.all_messages())` instead and print `len(saved)`.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`all_messages()` is the whole conversation so far.'
                    '`new_messages()` is only what the latest run added.'
                    'Append `new_messages()` to storage; continue with `all_messages()` in memory.'
                ) }
            )
        }

        @{
            n = 58
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Put `input()`, `run_sync` and `message_history` in a loop and you have a chatbot in the terminal. The loop is the easy part; a good chatbot also **ends** well: it stops on "quit", ignores empty lines, survives Ctrl+C, and tells the user what the chat cost.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #120: a ten-line chat loop, and the ugly traceback when it stops.'
                    'Prompt #121: the same loop with a clean exit and a usage summary.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I build a simple terminal chatbot with a Pydantic AI agent, using input() in a loop and keeping the message history?'
                   label = 'course_code/s07_conversations/p120_chat_loop.py'
                   code = @'
from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5",
              instructions="You are a friendly cooking assistant. Answer in at most 2 sentences.")

history = []
while True:
    question = input("you> ")
    result = agent.run_sync(question, message_history=history)
    history = result.all_messages()
    print("bot>", result.output)
'@
                   run = 'Typed: I have eggs, spinach and feta. What can I make?  /  How long does it take?  (then the input ends)'
                   output = @'
you> I have eggs, spinach and feta. What can I make?
bot> A simple spinach and feta omelette or frittata would work well: wilt the spinach, crumble in the feta, pour in beaten eggs, and cook until set. You could also make spinach and feta scrambled eggs for a quicker option.
you> How long does it take?
bot> About 10 to 15 minutes: a few minutes to wilt the spinach, then roughly 5 to 8 minutes for the eggs to set in the pan. A frittata may take a few minutes longer if you finish it under the grill.
you> Traceback (most recent call last):
  File "...\p120_chat_loop.py", line 14, in <module>
    question = input("you> ")
EOFError: EOF when reading a line
'@ }
                @{ t = 'p'; x = 'The chat works: "How long does it take?" was understood as "how long does the omelette take", thanks to the history. Then it ended badly. `input()` raises `EOFError` when the input ends (Ctrl+Z then Enter on Windows, Ctrl+D on macOS and Linux) and `KeyboardInterrupt` on Ctrl+C. The loop also has no way to say goodbye, and an empty line would still be sent to the model, and paid for.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I end a Pydantic AI terminal chat cleanly: a quit command, Ctrl+C, empty lines, and a summary of the tokens and cost at the end?'
                   label = 'course_code/s07_conversations/p121_end_chat_cleanly.py'
                   code = @'
from pydantic_ai import Agent
from pydantic_ai.usage import RunUsage

agent = Agent("anthropic:claude-haiku-5-5",
              instructions="You are a friendly cooking assistant. Answer in at most 2 sentences.")

history = []
total = RunUsage()
try:
    while True:
        question = input("you> ").strip()
        if not question:  # empty line: ask again, don't pay for a request
            continue
        if question.lower() in {"quit", "exit", "bye"}:
            break
        result = agent.run_sync(question, message_history=history)
        history = result.all_messages()
        total = total + result.usage  # add up the whole chat
        print("bot>", result.output)
except (KeyboardInterrupt, EOFError):  # Ctrl+C, or the input ran out
    print()

print(f"Chat ended: {total.requests} requests, {total.total_tokens} tokens, ${total.cost:.5f}")
'@
                   run = 'Typed: the same question, an empty line, How long does it take?, quit'
                   output = @'
you> I have eggs, spinach and feta. What can I make?
bot> A spinach and feta omelette or frittata is an easy choice: wilt the spinach in a pan, pour in the beaten eggs, sprinkle crumbled feta on top, and cook until set. For a heartier option, bake the same mixture in a dish for a quick spinach and feta frittata.
you>
you> How long does it take?
bot> A stovetop omelette takes about 5 to 7 minutes, while a baked frittata takes about 15 to 20 minutes at 180°C (350°F) plus a few minutes to prep.
you> quit
Chat ended: 2 requests, 375 tokens, $0.00010
'@ }
                @{ t = 'p'; x = 'The empty line was skipped without a request, "quit" ended the loop, and the summary shows the whole chat: 2 requests, 375 tokens, a hundredth of a cent. We also ran it and let the input end instead of typing "quit": the `except` caught the `EOFError` and the same summary appeared. `RunUsage` objects can be added with `+`, which makes totals easy.' }
                @{ t = 'callout'; kind = 'tip'; title = 'About the outputs in this lecture'; lines = @(
                    'We typed the messages shown after `you>`; in your terminal they appear as you type them. Your answers will differ, because the model writes new text every time.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Chat, then stop with Ctrl+C (Prompt #120) or "quit" (Prompt #121)
python course_code\s07_conversations\p120_chat_loop.py
python course_code\s07_conversations\p121_end_chat_cleanly.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`KeyboardInterrupt` traceback in Prompt #120', 'Expected: that is what Prompt #121 fixes.')
                    ,@('`Chat ended: 0 requests`', 'You typed "quit" before asking anything, so nothing was sent or paid for.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Add a `/reset` command that empties `history` and says "New chat started."'
                    '**2.** Show the tokens after every answer, not only at the end.'
                    '**3.** Add the `today()` tool from lecture 37 and ask "What should I cook this Sunday?"'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'A chatbot is `input()`, `run_sync` and `message_history` in a loop.'
                    'Handle "quit", empty lines, Ctrl+C and end of input.'
                    'Add up `result.usage` to show what the chat cost.'
                ) }
            )
        }

        @{
            n = 59
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'A chat kept in a Python list disappears when the program stops. To keep it, save the messages as JSON with `result.all_messages_json()`, and load them back with `ModelMessagesTypeAdapter.validate_json()`. Loading rebuilds the real message objects, so you can pass them to `message_history=` and carry on as if the program had never stopped.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #122: two turns about a trip, saved to `chat.json`.'
                    'Prompt #123: a new program loads the file and continues the chat.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I save a Pydantic AI conversation to a JSON file? What does the JSON contain?'
                   label = 'course_code/s07_conversations/p122_save_json.py'
                   code = @'
from pathlib import Path

from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one short sentence.")

first = agent.run_sync("I'm planning 10 days in Japan in April, with a budget of 3000 euros.")
second = agent.run_sync("I'm vegetarian, keep that in mind.", message_history=first.all_messages())
print("bot:", second.output)

path = Path(__file__).with_name("chat.json")
path.write_bytes(second.all_messages_json())  # bytes of JSON: every message, every part
print(f"saved {len(second.all_messages())} messages to {path.name} ({path.stat().st_size} bytes)")
print(path.read_text(encoding="utf-8")[:150], "...")
'@
                   run = 'I''m planning 10 days in Japan in April, with a budget of 3000 euros.  /  I''m vegetarian, keep that in mind.'
                   output = @'
bot: Noted, and vegetarian travel in Japan is manageable with planning since dashi, bonito flakes, and meat broths appear in many dishes, so I'll factor in vegetarian-friendly restaurants and ask about your departure city and interests so I can build the itinerary.
saved 4 messages to chat.json (6416 bytes)
[{"parts":[{"content":"I'm planning 10 days in Japan in April, with a budget of 3000 euros.","timestamp":"2026-12-10T07:17:10.994669Z","part_kind":"us ...
'@ }
                @{ t = 'p'; x = 'Four messages took 6.4 KB, because the JSON keeps everything: the text, timestamps, part kinds, the model name, token usage and the instructions of each request. Nothing is lost, so a loaded conversation is identical to the original. `Path(__file__).with_name(...)` puts the file next to the script, wherever you run it from.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I load a saved Pydantic AI conversation from JSON with ModelMessagesTypeAdapter and continue it?'
                   label = 'course_code/s07_conversations/p123_load_json.py'
                   code = @'
from pathlib import Path

from pydantic_ai import Agent, ModelMessagesTypeAdapter

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one short sentence.")

# JSON -> a list of real message objects (ModelRequest, ModelResponse), validated by Pydantic
history = ModelMessagesTypeAdapter.validate_json(Path(__file__).with_name("chat.json").read_bytes())
print("loaded:", [type(m).__name__ for m in history])

result = agent.run_sync("What's my budget, and is there anything I don't eat?", message_history=history)
print("bot:", result.output)
'@
                   run = 'What''s my budget, and is there anything I don''t eat? (after Prompt #122)'
                   output = @'
loaded: ['ModelRequest', 'ModelResponse', 'ModelRequest', 'ModelResponse']
bot: Your budget is 3,000 euros, and you've told me you're vegetarian, but not whether you also avoid fish, eggs, or dairy, so please let me know if any of those are off the table.
'@ }
                @{ t = 'p'; x = 'A separate program, started later, remembered both facts. `ModelMessagesTypeAdapter` is a Pydantic `TypeAdapter` for `list[ModelMessage]`: it reads the `part_kind` and `kind` fields in the JSON and rebuilds the right classes. It also validates the file, so a damaged file fails with a clear `ValidationError` instead of a confusing error later.' }
                @{ t = 'callout'; kind = 'warn'; title = 'Treat saved chats as private data'; lines = @(
                    'The JSON contains everything the user wrote, in plain text. Keep chat files out of version control (this course''s `.gitignore` excludes `chat.json`), and store them where only your app can read them.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Save first, then load (Prompt #123 reads the file Prompt #122 wrote)
python course_code\s07_conversations\p122_save_json.py
python course_code\s07_conversations\p123_load_json.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`FileNotFoundError: chat.json`', 'Run Prompt #122 first.')
                    ,@('`ValidationError` when loading', 'The file is not a saved message list, or it was edited by hand.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Open `chat.json` in your editor and find the token usage of the first answer.'
                    '**2.** Make Prompt #123 save the longer conversation back to `chat.json`, and run it twice.'
                    '**3.** Save with `new_messages_json()` instead. What is missing when you load it?'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`all_messages_json()` turns a conversation into JSON bytes.'
                    '`ModelMessagesTypeAdapter.validate_json()` turns them back into messages.'
                    'A loaded history works with `message_history=` exactly like the original.'
                ) }
            )
        }

        @{
            n = 60
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'One JSON file per chat does not scale to many users. A database does: one row per message, tagged with the conversation it belongs to. Every run reports a `conversation_id`, so it is the natural key. Save each run''s `new_messages()`, and load a conversation by selecting its rows in order.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #124: two conversations stored side by side in `chats.db`.'
                    'Prompt #125: a separate program lists them and continues one by its ID.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I store Pydantic AI conversations in a SQLite database, one row per message, keyed by conversation_id?'
                   label = 'course_code/s07_conversations/p124_save_sqlite.py'
                   code = @'
import sqlite3
from pathlib import Path

from pydantic_ai import Agent, ModelMessagesTypeAdapter

db = sqlite3.connect(Path(__file__).with_name("chats.db"))
db.execute("""CREATE TABLE IF NOT EXISTS messages (
    conversation_id TEXT, position INTEGER, message_json TEXT)""")

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one short sentence.")


def load(conversation_id: str) -> list:
    rows = db.execute("SELECT message_json FROM messages WHERE conversation_id = ? ORDER BY position",
                      [conversation_id]).fetchall()
    return ModelMessagesTypeAdapter.validate_json("[" + ",".join(r[0] for r in rows) + "]")


def chat(question: str, conversation_id: str | None = None) -> str:
    history = load(conversation_id) if conversation_id else []
    result = agent.run_sync(question, message_history=history)
    start = len(history)
    for i, msg in enumerate(result.new_messages()):  # store only what this run added
        json_text = ModelMessagesTypeAdapter.dump_json([msg]).decode()[1:-1]  # one message, no [ ]
        db.execute("INSERT INTO messages VALUES (?, ?, ?)", [result.conversation_id, start + i, json_text])
    db.commit()
    print(f"[{result.conversation_id[-8:]}] {question} -> {result.output}")
    return result.conversation_id  # every run reports the id of its conversation (a UUIDv7: it starts with a timestamp)


a = chat("My dog is called Rufus.")
b = chat("I'm learning to play the cello.")
chat("What's my dog's name?", a)
chat("Which instrument am I learning?", b)

for cid, n in db.execute("SELECT conversation_id, COUNT(*) FROM messages GROUP BY conversation_id"):
    print(f"conversation {cid[-8:]}: {n} messages")
'@
                   run = 'Two conversations, two turns each, interleaved'
                   output = @'
[4d4edb49] My dog is called Rufus. -> That's a great name for a dog! Rufus is a classic choice.
[a3db248a] I'm learning to play the cello. -> That's wonderful! Learning the cello is a rewarding journey, and I'd be happy to help with tips, practice routines, technique questions, or repertoire suggestions, so what would you like to focus on?
[4d4edb49] What's my dog's name? -> Your dog's name is Rufus.
[a3db248a] Which instrument am I learning? -> You're learning the cello.
conversation 4d4edb49: 4 messages
conversation a3db248a: 4 messages
'@ }
                @{ t = 'p'; x = 'The two conversations were mixed in time but never in content: each follow-up found its own history by ID. A run without history starts a new conversation with a new ID; a run with history keeps the ID of that history. We print the **last** 8 characters because these IDs are UUIDv7, which start with a timestamp: two IDs created in the same second begin with the same characters.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I load a stored Pydantic AI conversation by its ID from SQLite and continue it in a new program?'
                   label = 'course_code/s07_conversations/p125_load_by_id.py'
                   code = @'
import sqlite3
import sys
from pathlib import Path

from pydantic_ai import Agent, ModelMessagesTypeAdapter

db = sqlite3.connect(Path(__file__).with_name("chats.db"))
ids = [row[0] for row in db.execute("SELECT DISTINCT conversation_id FROM messages")]
print("stored conversations:", [i[-8:] for i in ids])

conversation_id = sys.argv[1] if len(sys.argv) > 1 else ids[0]  # the id from the command line
rows = db.execute("SELECT message_json FROM messages WHERE conversation_id = ? ORDER BY position",
                  [conversation_id]).fetchall()
if not rows:
    sys.exit(f"No conversation with id {conversation_id!r}")
history = ModelMessagesTypeAdapter.validate_json("[" + ",".join(r[0] for r in rows) + "]")

agent = Agent("anthropic:claude-haiku-5-5")
result = agent.run_sync("Remind me what we talked about, in one sentence.", message_history=history)
print(f"[{conversation_id[-8:]}] loaded {len(history)} messages")
print("bot:", result.output)
print("same conversation id:", result.conversation_id == conversation_id)
'@
                   run = 'Remind me what we talked about, in one sentence. (after Prompt #124)'
                   output = @'
stored conversations: ['4d4edb49', 'a3db248a']
[4d4edb49] loaded 4 messages
bot: You told me your dog is called Rufus, and I responded that it's a great name, then confirmed your dog's name is Rufus.
same conversation id: True
'@ }
                @{ t = 'p'; x = 'The new program found both conversations, loaded the first, and continued it: the summary mentions only Rufus, not the cello. The continued run kept the same `conversation_id`, so its new messages would go to the same rows. Pass a full ID on the command line to pick another conversation.' }
                @{ t = 'callout'; kind = 'tip'; title = 'Ready-made storage'; lines = @(
                    'Pydantic AI also ships a `ConversationStore` (in `pydantic_ai.conversation_store`) that saves and loads conversations, checks for two writers at once, and can branch a chat. Building the table yourself, as here, shows what such a store does; for a real app, look at the store before writing your own.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Store two conversations, then continue one
python course_code\s07_conversations\p124_save_sqlite.py
python course_code\s07_conversations\p125_load_by_id.py

# 3. Or choose one by its full ID
python course_code\s07_conversations\p125_load_by_id.py 01a25ed0-...
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`IndexError: list index out of range` in Prompt #125', '`chats.db` is empty. Run Prompt #124 first.')
                    ,@('More conversations each time you run Prompt #124', 'Correct: it adds two new ones every run. Delete `chats.db` to start over.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Add a `user` column, and list only the conversations of one user.'
                    '**2.** Combine Prompt #121 and Prompt #124: a terminal chat that saves every turn.'
                    '**3.** Open `chats.db` in a SQLite viewer and read one `message_json` row.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Store one row per message, keyed by `result.conversation_id`.'
                    'Insert `new_messages()` after each run; load the rows in order.'
                    'A run with loaded history keeps the same conversation ID.'
                ) }
            )
        }

        @{
            n = 61
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Long chats get slow and expensive, because every turn resends the whole history (lecture 56). A **history processor** is a function that runs before each model request and returns the messages to send. It can drop old messages, or replace them with a short summary. You add it with `capabilities=[ProcessHistory(fn)]`.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #126: keep only the last 5 messages, and watch the agent forget a name.'
                    'Prompt #127: replace old messages with a summary written by a cheaper model.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I write a history processor in Pydantic AI that keeps only the last N messages? What does the model lose?'
                   label = 'course_code/s07_conversations/p126_keep_last_n.py'
                   code = @'
from pydantic_ai import Agent, ModelMessage
from pydantic_ai.capabilities import ProcessHistory


def keep_last_5(messages: list[ModelMessage]) -> list[ModelMessage]:
    # Called before every model request. The list ends with the new question, so an odd
    # number keeps whole question/answer pairs: request, response, request, response, request
    kept = messages[-5:]
    print(f"  [history] {len(messages)} messages -> sending {len(kept)}")
    return kept


agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one short sentence.",
              capabilities=[ProcessHistory(keep_last_5)])

history = []
for question in ["Hi, I'm Lucía.", "What's 2 + 2?", "Name a planet.", "Name a colour.",
                 "What's my name?"]:
    result = agent.run_sync(question, message_history=history)
    history = result.all_messages()
    print(f"{question:<16} -> {result.output}  (input tokens: {result.usage.input_tokens})")
'@
                   run = 'Five turns: the name in turn 1, asked for in turn 5'
                   output = @'
  [history] 1 messages -> sending 1
Hi, I'm Lucía.   -> Hi Lucía, nice to meet you! How can I help you today?  (input tokens: 31)
  [history] 3 messages -> sending 3
What's 2 + 2?    -> 2 + 2 = 4.  (input tokens: 66)
  [history] 5 messages -> sending 5
Name a planet.   -> Mars.  (input tokens: 86)
  [history] 7 messages -> sending 5
Name a colour.   -> Blue.  (input tokens: 62)
  [history] 7 messages -> sending 5
What's my name?  -> I don't know your name. You haven't told me, and I can't see any information about you in our conversation. What is it?  (input tokens: 52)
'@ }
                @{ t = 'p'; x = 'The input tokens stopped growing: from turn 4 the processor sent only 5 messages. But "Hi, I''m Lucía" was among the dropped ones, so in turn 5 the agent had no way to know the name. Notice that the history stayed at 7 messages: the processor''s result also replaces the stored history, so trimmed messages are gone for good. That is the trade-off of trimming: cheap and simple, but old facts disappear.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I summarize old messages with a cheaper model in a Pydantic AI history processor, so the agent keeps the important facts but sends fewer tokens?'
                   label = 'course_code/s07_conversations/p127_summarize_old.py'
                   code = @'
from pydantic_ai import Agent, ModelMessage, ModelRequest
from pydantic_ai.capabilities import ProcessHistory
from pydantic_ai.messages import CompactionPart

# The cheap, fast model only writes summaries
summarizer = Agent("anthropic:claude-haiku-5-5",
                   instructions="Summarize the conversation in at most 50 words. "
                                "Keep every name, number, date and preference.")


async def summarize_old(messages: list[ModelMessage]) -> list[ModelMessage]:
    if len(messages) <= 5:
        return messages
    old, recent = messages[:-3], messages[-3:]  # recent = question, answer, new question
    summary = await summarizer.run("Summarize our conversation so far.", message_history=old)
    print(f"  [summary of {len(old)} messages] {summary.output}")
    # The summary replaces the old messages; CompactionPart tells the model a summarizer wrote it
    return [ModelRequest(parts=[CompactionPart(content=summary.output)]), *recent]


# The main agent can use a bigger model: it only ever sees a short history
agent = Agent("anthropic:claude-sonnet-5-5", instructions="You are a travel planner. Answer in one sentence.",
              capabilities=[ProcessHistory(summarize_old)])

history = []
for question in ["I'm planning 10 days in Japan in April with 3000 euros.",
                 "I'm vegetarian.",
                 "I prefer trains to planes.",
                 "Which city should I start in?",
                 "Remind me: what's my budget, and what don't I eat?"]:
    result = agent.run_sync(question, message_history=history)
    history = result.all_messages()
    print(f"> {question}\n  {result.output}  [{len(history)} messages kept]")
'@
                   run = 'Five turns planning a trip to Japan'
                   output = @'
> I'm planning 10 days in Japan in April with 3000 euros.
  With 3,000 euros for 10 days in April (cherry blossom season), I'd suggest splitting your time between Tokyo (4 nights), Kyoto (3 nights), and Osaka/Nara (3 nights), budgeting roughly €900-1,000 for flights, €900 for mid-range hotels or ryokan, €300 for rail passes and local transport, and €700-800 for food, sights, and extras, while booking flights and accommodation as early as possible since April is peak season.  [2 messages kept]
> I'm vegetarian.
  Being vegetarian in Japan is manageable with planning: stay within your same Tokyo-Kyoto-Osaka route, but lean on Kyoto's shojin ryori (Buddhist temple cuisine) and the HappyCow app for vegetarian restaurants, stock up on convenience-store staples like onigiri with plum or kelp, and learn to say "niku to sakana nuki de onegaishimasu" (without meat or fish), since dashi (fish stock) hides in many dishes like miso soup and noodle broths, which may mean budgeting a bit more (around €10-15 extra per day) for dedicated vegetarian restaurants.  [4 messages kept]
> I prefer trains to planes.
  Good news: Japan's rail network is ideal for that, so you can skip domestic flights entirely and ride the Shinkansen from Tokyo to Kyoto (about 2h15, roughly €90) and then use local trains to Osaka and Nara (all under an hour), but since the nationwide JR Pass is now so expensive (about €300 for 7 days) it likely won't pay off on this route, so buy individual tickets via the SmartEX app and an IC card like Suica instead, which frees up budget for an optional day trip by train to Hiroshima or Himeji (you'll still need a return flight from Europe, since the overland route isn't realistic in 10 days).  [6 messages kept]
  [summary of 4 messages] You're planning 10 days in Japan in April with a €3,000 budget, and you're vegetarian. Suggested route: Tokyo (4 nights), Kyoto (3), Osaka/Nara (3). Budget: €900–1,000 flights, €900 accommodation, €300 transport, €700–800 food and sights. Vegetarian tips: HappyCow app, shojin ryori, konbini onigiri, dashi caution, €10–15 extra daily.
> Which city should I start in?
  Start in Tokyo and finish in Osaka, flying into Tokyo (Haneda or Narita) and home from Kansai Airport (KIX) on an open-jaw ticket so you never backtrack by train, which also follows the April cherry blossom front westward since Tokyo typically peaks first and Kyoto and Osaka a few days later.  [5 messages kept]
> Remind me: what's my budget, and what don't I eat?
  Your budget is €3,000 for the 10 days (roughly €900-1,000 flights, €900 accommodation, €300 transport, €700-800 food and sights), and you're vegetarian, so no meat or fish, with dashi (fish-based stock) being the hidden ingredient to watch for.  [6 messages kept]
'@ }
                @{ t = 'p'; x = 'In turn 4 the history passed the limit, so Haiku summarized the first four messages in 50 words. Sonnet never saw those messages again, yet in turn 5 it still knew the budget and that the user is vegetarian, because both were in the summary. Compare with Prompt #126, where the name was simply lost. The summary costs one extra, cheap request, but every later turn sends a short summary instead of a long history.' }
                @{ t = 'table'; widths = @(2600, 3213, 3213); rows = @(
                    ,@('', 'Keep the last N', 'Summarize the old part')
                    ,@('Extra cost', 'None', 'One cheap request when it summarizes')
                    ,@('Old facts', 'Lost', 'Kept, if the summary includes them')
                    ,@('Good for', 'Short tasks, chit-chat', 'Long planning or support chats')
                ) }
                @{ t = 'callout'; kind = 'warn'; title = 'Do not cut a tool call from its result'; lines = @(
                    'With tools, a tool call and its tool return are separate messages, and providers reject a history that has one without the other. Pydantic AI repairs a broken pair automatically before each request, but it is cleaner to cut at a user question, as both processors here do. For production, look at the ready-made compaction capabilities before writing your own.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Trimming, then summarizing (Prompt #127 uses Claude Sonnet: a few cents)
python course_code\s07_conversations\p126_keep_last_n.py
python course_code\s07_conversations\p127_summarize_old.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`TypeError: Agent.__init__() got an unexpected keyword argument ''history_processors''`', 'Older tutorials use that argument. In this version, use `capabilities=[ProcessHistory(fn)]`.')
                    ,@('The summary loses a fact', 'Tell the summarizer exactly what to keep, as its instructions do here.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #126, change 5 to 9 and run it again. Does the agent remember the name now?'
                    '**2.** Make the processor in Prompt #126 always keep the **first** message plus the last 4.'
                    '**3.** In Prompt #127, print `result.usage` for each turn and compare with a version without the processor.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'A history processor decides which messages each request sends.'
                    'Trimming is simple and cheap, but forgets old facts.'
                    'Summarizing with a cheaper model keeps the facts and keeps requests short.'
                ) }
            )
        }

        @{
            n = 62
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Every message in a history is either a `ModelRequest` (what your program sent, the "user" side) or a `ModelResponse` (what the model sent back, the "assistant" side). Each message holds a list of **parts**: a user prompt, text, a tool call, a tool return, thinking. Knowing these classes lets you inspect, filter, log or build histories yourself.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #128: the fields of a request and a response.'
                    'Prompt #129: every part of a run with a tool call.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'What are ModelRequest and ModelResponse in Pydantic AI? Which fields do they have, and which roles do they map to?'
                   label = 'course_code/s07_conversations/p128_request_response.py'
                   code = @'
from pydantic_ai import Agent, ModelRequest, ModelResponse

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one short sentence.")
result = agent.run_sync("What is the boiling point of water in Fahrenheit?")

for msg in result.all_messages():
    if isinstance(msg, ModelRequest):  # what your program sent: role "user" (and instructions)
        print(f"ModelRequest  kind={msg.kind!r}")
        print(f"  instructions: {msg.instructions!r}")
        print(f"  parts:        {[p.part_kind for p in msg.parts]}")
    elif isinstance(msg, ModelResponse):  # what the model sent back: role "assistant"
        print(f"ModelResponse kind={msg.kind!r}")
        print(f"  model:        {msg.model_name} ({msg.provider_name})")
        print(f"  parts:        {[p.part_kind for p in msg.parts]}")
        print(f"  usage:        {msg.usage.input_tokens} in, {msg.usage.output_tokens} out")
        print(f"  finish:       {msg.finish_reason!r}, at {msg.timestamp:%H:%M:%S} UTC")
'@
                   run = 'What is the boiling point of water in Fahrenheit?'
                   output = @'
ModelRequest  kind='request'
  instructions: 'Answer in one short sentence.'
  parts:        ['user-prompt']
ModelResponse kind='response'
  model:        claude-haiku-5-5 (anthropic)
  parts:        ['text']
  usage:        37 in, 27 out
  finish:       'stop', at 07:19:18 UTC
'@ }
                @{ t = 'p'; x = 'The request records the instructions it was sent with, which is why a saved history can show later exactly what the model was told. The response records which model and provider answered, its own token usage, and why it stopped: `stop` means the model finished; `length` would mean it hit `max_tokens` (lecture 22). The `kind` field is what `ModelMessagesTypeAdapter` reads to rebuild the right class from JSON.' }

                @{ t = 'prompt'; k = 2
                   learn = 'Which kinds of parts can a Pydantic AI message contain? Show a user prompt, a tool call, a tool return and a text answer, and how they are linked.'
                   label = 'course_code/s07_conversations/p129_message_parts.py'
                   code = @'
from datetime import date

from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one short sentence.")


@agent.tool_plain
def today() -> str:
    """Today's date in ISO format."""
    return date.today().isoformat()


result = agent.run_sync("How many days until New Year's Eve?")

for i, msg in enumerate(result.all_messages(), 1):
    print(f"message {i}: {type(msg).__name__}")
    for part in msg.parts:
        if part.part_kind == "tool-call":
            detail = f"{part.tool_name}({part.args_as_dict()})  id={part.tool_call_id[:12]}"
        elif part.part_kind == "tool-return":
            detail = f"{part.tool_name} -> {part.content!r}  id={part.tool_call_id[:12]}"
        elif part.part_kind == "thinking":
            detail = f"({len(part.content)} characters of thinking)"
        else:
            detail = repr(part.content)
        print(f"   {part.part_kind:<12} {detail}")
'@
                   run = 'How many days until New Year''s Eve?'
                   output = @'
message 1: ModelRequest
   user-prompt  "How many days until New Year's Eve?"
message 2: ModelResponse
   tool-call    today({})  id=toolu_019Miv
message 3: ModelRequest
   tool-return  today -> '2026-12-10'  id=toolu_019Miv
message 4: ModelResponse
   thinking     (0 characters of thinking)
   text         "There are 21 days until New Year's Eve (December 31, 2026) from today, December 10, 2026."
'@ }
                @{ t = 'p'; x = 'The tool return travels in a `ModelRequest`: from the model''s point of view, your program is the one answering the tool call. The call and its return share the same `tool_call_id`, which is how the model matches them when it asks for several tools at once. The last response holds a thinking part and the text. Here the thinking part was empty: the model decided this answer needed no visible thinking.' }
                @{ t = 'table'; widths = @(2600, 2400, 4026); rows = @(
                    ,@('part_kind', 'Found in', 'Holds')
                    ,@('`user-prompt`', '`ModelRequest`', 'The user''s message')
                    ,@('`tool-return`', '`ModelRequest`', 'Your tool''s result, linked by `tool_call_id`')
                    ,@('`retry-feedback`', '`ModelRequest`', 'A rejected output: your validator''s `ModelRetry` or a validation error')
                    ,@('`text`', '`ModelResponse`', 'The model''s answer')
                    ,@('`tool-call`', '`ModelResponse`', 'Tool name and arguments')
                    ,@('`thinking`', '`ModelResponse`', 'The model''s reasoning, when it shows it')
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Run both scripts
python course_code\s07_conversations\p128_request_response.py
python course_code\s07_conversations\p129_message_parts.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('No `thinking` part', 'Normal: the model does not always produce one.')
                    ,@('A `tool-return` with `outcome=''retried''`, or a `retry-feedback` part', 'A tool raised `ModelRetry`, or the output failed validation; the model was asked to try again (lecture 77). Older versions called both `retry-prompt`.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #129, also print `msg.timestamp` for each message. How long did the tool round trip take?'
                    '**2.** Build a history by hand: a `ModelRequest` with a `UserPromptPart` and a `ModelResponse` with a `TextPart`, then pass it to `message_history=`.'
                    '**3.** Run Prompt #87 from lecture 42 and find the `tool-return` part whose `outcome` is `''retried''`.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`ModelRequest` is the user side; `ModelResponse` is the model''s side.'
                    'Each message is a list of parts, told apart by `part_kind`.'
                    'Tool calls and their returns are linked by `tool_call_id`.'
                ) }
            )
        }

        @{
            n = 63
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Most of an agent''s time is spent **waiting**: for the model, for an API, for a database. Async Python lets one program wait for many things at once. You mark a function with `async def`, and inside it you write `await` wherever it waits. While one task waits, the event loop runs the others. This lecture needs no API key: it uses `asyncio.sleep` to stand in for slow work.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #130: two slow jobs, first one after the other, then at the same time.'
                    'Prompt #131: what calling an async function returns, and how `asyncio.run` runs it.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'Explain async def and await in Python with a simple example that shows two slow tasks running one after the other and then at the same time.'
                   label = 'course_code/s08_async_streaming/p130_async_await.py'
                   code = @'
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
'@
                   run = 'No model call: boil water (2 s) and make toast (1 s)'
                   output = @'
 0.0s  kettle on
 2.0s  water boiled
 2.0s  toast in
 3.0s  toast ready
---
 0.0s  kettle on
 0.0s  toast in
 1.0s  toast ready
 2.0s  water boiled
 2.0s  breakfast: hot water + toast
'@ }
                @{ t = 'p'; x = 'One after the other, breakfast took 3 seconds: the toast only went in when the water had boiled. With `asyncio.gather`, both jobs started at 0.0 s and breakfast was ready after 2 seconds, the time of the slowest job. Nothing ran faster; the program simply did not sit idle while it waited. That is exactly the situation of an agent waiting for a model.' }

                @{ t = 'prompt'; k = 2
                   learn = 'What does calling an async function return in Python, and how do I run it with asyncio.run? When do I use await instead?'
                   label = 'course_code/s08_async_streaming/p131_asyncio_run.py'
                   code = @'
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
'@
                   run = 'No model call: greet(''Ana'') three ways'
                   output = @'
1. greet('Ana') returned: <coroutine object greet at 0x00000236A2F06500>
2. asyncio.run(greet('Ana')): Hello, Ana!
3. await inside main(): Hello, Ben!
'@ }
                @{ t = 'p'; x = 'Calling `greet("Ana")` did not greet anyone: it returned a **coroutine**, a paused piece of work. `asyncio.run` starts an event loop, runs the coroutine to the end and returns its result. Inside async code you use `await` instead. The usual shape of a script is one `async def main()` with all the work, and one `asyncio.run(main())` at the bottom.' }
                @{ t = 'table'; widths = @(2600, 6426); rows = @(
                    ,@('Word', 'Meaning')
                    ,@('`async def`', 'Defines a coroutine function: calling it returns a coroutine, it does not run it')
                    ,@('`await x`', 'Run `x` and wait for its result; other tasks may run meanwhile')
                    ,@('`asyncio.run(main())`', 'Start the event loop and run `main()`; once per program')
                    ,@('`asyncio.gather(a, b)`', 'Run several coroutines at the same time and collect their results')
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. No API key needed for these two
python course_code\s08_async_streaming\p130_async_await.py
python course_code\s08_async_streaming\p131_asyncio_run.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`RuntimeWarning: coroutine ''greet'' was never awaited`', 'You called an async function without `await` or `asyncio.run`. Add the missing `await`.')
                    ,@('`RuntimeError: asyncio.run() cannot be called from a running event loop`', 'You are in Jupyter, which already runs a loop. Write `await main()` instead.')
                    ,@('Everything still runs one after the other', 'You used `time.sleep` or another blocking call. In async code, use `await asyncio.sleep` and async libraries.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #130, replace `await asyncio.sleep(2)` with `time.sleep(2)`. What happens to the "same time" version, and why?'
                    '**2.** Add a third job, `make_coffee` (1.5 s), to the `gather` call. How long does breakfast take now?'
                    '**3.** In Prompt #131, remove `result.close()`. Which warning appears?'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`async def` functions return coroutines; nothing runs until you `await` them.'
                    '`asyncio.run(main())` starts the loop once, at the bottom of the script.'
                    'Async saves time only when tasks wait at the same time.'
                ) }
            )
        }

        @{
            n = 64
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Every Pydantic AI agent has an async heart. `run_sync` is a convenience wrapper: it starts an event loop and calls `await agent.run(...)` for you. In async code, such as a web server or a bot, you call `await agent.run(...)` directly. Tools can be async too, and then they should use async libraries such as `httpx.AsyncClient`, so their network waits do not block anything else.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #132: the same agent, run with `await agent.run`.'
                    'Prompt #133: two async tools that call real web APIs, running at the same time.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I run a Pydantic AI agent asynchronously with await agent.run instead of run_sync?'
                   label = 'course_code/s08_async_streaming/p132_await_agent_run.py'
                   code = @'
import asyncio

from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one sentence.")


async def main() -> None:
    result = await agent.run("Give me one tip for learning Python faster.")  # the async version
    print(result.output)
    print("requests:", result.usage.requests)


asyncio.run(main())  # run_sync() does this for you: it is agent.run() inside an event loop
'@
                   run = 'Give me one tip for learning Python faster.'
                   output = @'
Build small projects you care about and look up concepts as you need them, since applying Python to real problems learns faster than passively reading tutorials.
requests: 1
'@ }
                @{ t = 'p'; x = 'The result is the same `AgentRunResult` you know from `run_sync`: `.output`, `.usage`, `.all_messages()`. Only the call changed. Use `run_sync` in plain scripts; use `await agent.run` whenever you are already inside async code, because `run_sync` cannot start a second event loop inside a running one.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I write async tools in Pydantic AI that call web APIs with httpx? Do they run at the same time when the model asks for two tools?'
                   label = 'course_code/s08_async_streaming/p133_async_tools.py'
                   code = @'
import asyncio
import time

import httpx
from pydantic_ai import Agent


def log(msg: str) -> None:
    print(f"  {time.perf_counter() - start:4.1f}s  {msg}")


agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one sentence.")


@agent.tool_plain
async def weather(city: str) -> dict:
    """Current temperature (°C) in a city."""
    log(f"weather({city!r}) starts")
    async with httpx.AsyncClient(timeout=10) as http:  # await network calls in async tools
        place = (await http.get("https://geocoding-api.open-meteo.com/v1/search",
                                params={"name": city, "count": 1})).json()["results"][0]
        current = (await http.get("https://api.open-meteo.com/v1/forecast", params={
            "latitude": place["latitude"], "longitude": place["longitude"],
            "current": "temperature_2m"})).json()["current"]
    log(f"weather({city!r}) done")
    return current


@agent.tool_plain
async def euro_rate(currency: str) -> float:
    """How many units of a currency (ISO code) one euro buys today."""
    log(f"euro_rate({currency!r}) starts")
    async with httpx.AsyncClient(timeout=10) as http:
        r = await http.get("https://api.frankfurter.dev/v1/latest", params={"symbols": currency})
    log(f"euro_rate({currency!r}) done")
    return r.json()["rates"][currency]


async def main() -> None:
    result = await agent.run("What's the weather in Lisbon, and how many US dollars is one euro today?")
    log("run finished")
    print(result.output)


start = time.perf_counter()  # the clock starts when the run starts
asyncio.run(main())
'@
                   run = 'What''s the weather in Lisbon, and how many US dollars is one euro today?'
                   output = @'
   0.8s  weather('Lisbon') starts
   0.9s  euro_rate('USD') starts
   1.1s  euro_rate('USD') done
   1.5s  weather('Lisbon') done
   2.1s  run finished
In Lisbon it's currently 6.9°C, and one euro buys 1.088 US dollars today.
'@ }
                @{ t = 'p'; x = 'The model asked for both tools in one response, and Pydantic AI started them together: `euro_rate` began 0.1 s after `weather` and finished first, while `weather` was still waiting for its second request. The whole run, two model requests and three HTTP calls, took about 2 seconds. Both APIs (Open-Meteo and Frankfurter) are free and need no key.' }
                @{ t = 'table'; widths = @(2600, 3213, 3213); rows = @(
                    ,@('', 'Sync tool (`def`)', 'Async tool (`async def`)')
                    ,@('Runs in', 'A worker thread', 'The event loop')
                    ,@('HTTP library', '`httpx.Client`, `requests`', '`httpx.AsyncClient`')
                    ,@('Never call', '-', '`time.sleep`, `requests.get`: they freeze every task')
                ) }
                @{ t = 'callout'; kind = 'warn'; title = 'Do not block the event loop'; lines = @(
                    'Inside an `async def` tool, a blocking call such as `requests.get` or `time.sleep` stops **every** task until it returns. If a library has no async version, keep that tool a normal `def`: Pydantic AI then runs it in a worker thread for you.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Run both (Prompt #133 also calls two free web APIs)
python course_code\s08_async_streaming\p132_await_agent_run.py
python course_code\s08_async_streaming\p133_async_tools.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`KeyError: ''results''`', 'The geocoding API did not find the city. Check its spelling.')
                    ,@('`httpx.ConnectTimeout`', 'No internet access, or a proxy blocks the APIs. Try again on another network.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #133, ask for the weather in three cities. Do all three tool calls start together?'
                    '**2.** Turn `euro_rate` into a sync tool using `httpx.Client`. Does the output change?'
                    '**3.** Rewrite Prompt #132 with `run_sync`, and compare the two programs line by line.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`run_sync` is `await agent.run` inside an event loop.'
                    'Use `await agent.run` whenever you are already in async code.'
                    'Async tools must use async libraries; tools the model asks for together run together.'
                ) }
            )
        }

        @{
            n = 65
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Async pays off when you have **many** independent runs: translating into five languages, classifying a batch of reviews. `asyncio.gather` starts all of them at once, so the total time is close to the slowest single run. But providers have rate limits, so for big batches you cap how many run at once with an `asyncio.Semaphore`.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #134: five translations, one after the other and then with `gather`.'
                    'Prompt #135: eight reviews, never more than three requests at a time.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I run several Pydantic AI agent runs at the same time with asyncio.gather? How much faster is it?'
                   label = 'course_code/s08_async_streaming/p134_gather.py'
                   code = @'
import asyncio
import time

from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5", instructions="Reply with the translation only.")
LANGUAGES = ["Spanish", "French", "German", "Japanese", "Portuguese"]


async def translate(language: str) -> str:
    result = await agent.run(f"Translate 'Good morning, how are you?' into {language}.")
    return f"{language:<11} {result.output}"


async def main() -> None:
    t0 = time.perf_counter()
    for language in LANGUAGES:  # one after the other
        await translate(language)
    sequential = time.perf_counter() - t0

    t0 = time.perf_counter()
    lines = await asyncio.gather(*(translate(lang) for lang in LANGUAGES))  # all at once
    concurrent = time.perf_counter() - t0

    print("\n".join(lines))  # gather keeps the order of its inputs
    print(f"one after the other: {sequential:.1f} s | with gather: {concurrent:.1f} s")


asyncio.run(main())
'@
                   run = 'Translate ''Good morning, how are you?'' into 5 languages'
                   output = @'
Spanish     Buenos días, ¿cómo estás?
French      Bonjour, comment allez-vous ?
German      Guten Morgen, wie geht es Ihnen?
Japanese    おはようございます、お元気ですか？
Portuguese  Bom dia, como você está?
one after the other: 2.9 s | with gather: 0.7 s
'@ }
                @{ t = 'p'; x = 'The same ten requests took 2.9 seconds in a loop and 0.7 seconds with `gather`: five runs for the price of one. `gather` returns the results in the order of its inputs, not in the order they finished, so the lines are always Spanish, French, German, Japanese, Portuguese. One agent object served all five runs at once; that is safe, because the agent keeps no state between runs (lecture 55).' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I limit how many Pydantic AI agent runs happen at the same time with asyncio.Semaphore, to stay under rate limits?'
                   label = 'course_code/s08_async_streaming/p135_semaphore.py'
                   code = @'
import asyncio
import time
from typing import Literal

from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5", output_type=Literal["positive", "negative", "mixed"])

REVIEWS = [
    "Works perfectly, arrived early.", "Broke after two days.", "Great sound, terrible battery.",
    "Exactly as described.", "Never arrived, no refund yet.", "Cheap, but it does the job.",
    "Best purchase this year!", "The colour is wrong and support ignores me.",
]
limit = asyncio.Semaphore(3)  # at most 3 runs inside the "async with" block at once
running = 0
start = time.perf_counter()


async def classify(i: int, review: str) -> str:
    global running
    async with limit:  # waits here while 3 others are running
        running += 1
        print(f"{time.perf_counter() - start:4.1f}s  start #{i} (running now: {running})")
        result = await agent.run(review)
        running -= 1
    return f"#{i} {result.output:<8} {review}"


async def main() -> None:
    lines = await asyncio.gather(*(classify(i, r) for i, r in enumerate(REVIEWS, 1)))
    print("\n".join(lines))
    print(f"total: {time.perf_counter() - start:.1f} s")


asyncio.run(main())
'@
                   run = '8 product reviews, classified with at most 3 requests at a time'
                   output = @'
 0.0s  start #1 (running now: 1)
 0.0s  start #2 (running now: 2)
 0.0s  start #3 (running now: 3)
 0.8s  start #4 (running now: 3)
 0.8s  start #5 (running now: 3)
 1.1s  start #6 (running now: 3)
 1.7s  start #7 (running now: 3)
 1.7s  start #8 (running now: 3)
#1 positive Works perfectly, arrived early.
#2 negative Broke after two days.
#3 mixed    Great sound, terrible battery.
#4 positive Exactly as described.
#5 negative Never arrived, no refund yet.
#6 mixed    Cheap, but it does the job.
#7 positive Best purchase this year!
#8 negative The colour is wrong and support ignores me.
total: 2.7 s
'@ }
                @{ t = 'p'; x = 'Reviews 1 to 3 started at once; review 4 had to wait until a slot was free, at 0.8 s. "Running now" never went above 3, and all eight were done in 2.7 seconds. Without the semaphore all eight would start together, which is fine for 8 but not for 8,000: the provider would answer with `429 Too Many Requests`. Choose the limit from your provider''s rate limits.' }
                @{ t = 'table'; widths = @(2600, 6426); rows = @(
                    ,@('Tool', 'Use it to')
                    ,@('`asyncio.gather(*coros)`', 'Run many coroutines at once and get their results in order')
                    ,@('`asyncio.Semaphore(n)`', 'Let at most `n` tasks into an `async with` block at the same time')
                    ,@('`return_exceptions=True`', 'Option of `gather`: one failed run returns its error instead of cancelling the rest')
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Both scripts send several requests (Haiku: a fraction of a cent)
python course_code\s08_async_streaming\p134_gather.py
python course_code\s08_async_streaming\p135_semaphore.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`ModelHTTPError: status_code: 429`', 'Too many requests at once. Lower the semaphore limit.')
                    ,@('One error stops the whole batch', 'Pass `return_exceptions=True` to `gather` and check each result.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #134, translate into 15 languages. Does the `gather` time grow much?'
                    '**2.** In Prompt #135, change the semaphore to 1. How long does it take now, and why?'
                    '**3.** Add `return_exceptions=True` to the `gather` in Prompt #135 and print the type of each result.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`asyncio.gather` runs independent agent runs at the same time.'
                    'Results come back in input order.'
                    'A semaphore caps concurrency so you stay under rate limits.'
                ) }
            )
        }

        @{
            n = 66
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Waiting several seconds for a long answer feels slow, even when it is not. **Streaming** shows the answer while the model writes it. `agent.run_stream(...)` is an async context manager; inside it, `result.stream_text()` gives you the text as it arrives. You choose between the whole text so far (the default) and only the new piece (`delta=True`).'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #136: print an answer piece by piece and measure when the first text arrives.'
                    'Prompt #137: the same stream, as full text and as deltas.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I stream a text answer from a Pydantic AI agent with run_stream and stream_text, printing it as it arrives?'
                   label = 'course_code/s08_async_streaming/p136_stream_text.py'
                   code = @'
import asyncio
import time

from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5")


async def main() -> None:
    start = time.perf_counter()
    first = None
    chunks = 0
    async with agent.run_stream("Explain in three sentences why the sky is blue.") as result:
        async for piece in result.stream_text(delta=True):  # each new piece as it arrives
            first = first or time.perf_counter() - start
            chunks += 1
            print(piece, end="", flush=True)  # flush: show it now, not at the end of the line
    print(f"\n\nfirst text after {first:.1f} s, finished after {time.perf_counter() - start:.1f} s, "
          f"{chunks} chunks")


asyncio.run(main())
'@
                   run = 'Explain in three sentences why the sky is blue.'
                   output = @'
Sunlight contains all colors of the visible spectrum, but as it enters Earth's atmosphere, it collides with gas molecules, mainly nitrogen and oxygen. These molecules scatter shorter wavelengths of light, like blue, much more strongly than longer wavelengths like red, a process called Rayleigh scattering. Because blue light is scattered in all directions across the sky, we see the sky as blue when we look up.

first text after 1.1 s, finished after 1.5 s, 5 chunks
'@ }
                @{ t = 'p'; x = 'The first words appeared after 1.1 seconds; the full answer took 1.5. For a long answer the difference is much bigger, and the user reads while the model writes. `end=""` keeps the pieces on one line, and `flush=True` sends them to the screen immediately. Only 5 chunks arrived because `stream_text` groups the updates that arrive within 0.1 seconds (`debounce_by=0.1`).' }

                @{ t = 'prompt'; k = 2
                   learn = 'What is the difference between stream_text() and stream_text(delta=True) in Pydantic AI? Show both on the same prompt.'
                   label = 'course_code/s08_async_streaming/p137_deltas_vs_full.py'
                   code = @'
import asyncio

from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5", instructions="Reply with the list only.")
PROMPT = "Name the planets of the solar system, separated by commas."


async def main() -> None:
    print("delta=False (default): the whole text so far, every time")
    async with agent.run_stream(PROMPT) as result:
        async for text in result.stream_text(debounce_by=None):  # None: every update, no grouping
            print(f"  {text!r}")

    print("delta=True: only the new piece")
    async with agent.run_stream(PROMPT) as result:
        async for piece in result.stream_text(delta=True, debounce_by=None):
            print(f"  {piece!r}")


asyncio.run(main())
'@
                   run = 'Name the planets of the solar system, separated by commas.'
                   output = @'
delta=False (default): the whole text so far, every time
  'Mercury, Ven'
  'Mercury, Venus, Earth, M'
  'Mercury, Venus, Earth, Mars, Jupiter,'
  'Mercury, Venus, Earth, Mars, Jupiter, Saturn, Uran'
  'Mercury, Venus, Earth, Mars, Jupiter, Saturn, Uranus, Neptune'
delta=True: only the new piece
  'Mercury, Venus'
  ', Earth, M'
  'ars, Jupiter,'
  ' Saturn, Uran'
  'us, Neptune'
'@ }
                @{ t = 'p'; x = 'Without `delta`, every update is the complete text so far, which is ideal when you redraw a whole area, such as a web page or a Rich panel (lecture 70). With `delta=True`, each update is only the new piece, which is ideal when you append, such as printing to a terminal or sending over a WebSocket. The pieces cut through words ("M" + "ars"): never process a delta as if it were a word.' }
                @{ t = 'table'; widths = @(2800, 3113, 3113); rows = @(
                    ,@('', '`stream_text()`', '`stream_text(delta=True)`')
                    ,@('Each item is', 'The whole text so far', 'Only the new piece')
                    ,@('Use it to', 'Redraw a whole area', 'Append to what is shown')
                    ,@('Full text at the end', 'The last item', 'Join the pieces yourself')
                ) }
                @{ t = 'callout'; kind = 'tip'; title = 'Streaming needs async'; lines = @(
                    '`run_stream` only exists as an async context manager. In a plain script, wrap the code in `async def main()` and finish with `asyncio.run(main())`, as all the scripts in this section do.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Watch the text arrive piece by piece
python course_code\s08_async_streaming\p136_stream_text.py
python course_code\s08_async_streaming\p137_deltas_vs_full.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('All the text appears at once', 'Add `flush=True` to `print`; some terminals buffer output until a new line.')
                    ,@('`TypeError: ... object is not iterable`', 'Use `async for`, not `for`: the stream is asynchronous.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #136, set `debounce_by=None`. How many chunks arrive now?'
                    '**2.** Ask for a 300-word story and compare the time of the first text with the total time.'
                    '**3.** In Prompt #137, rebuild the full text from the deltas with `"".join(...)`.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`run_stream` shows the answer while the model writes it.'
                    '`stream_text()` gives the full text so far; `delta=True` gives only new pieces.'
                    'Updates are grouped every 0.1 s unless you change `debounce_by`.'
                ) }
            )
        }

        @{
            n = 67
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Structured output can stream too. `result.stream_output()` yields your Pydantic model again and again, each time with more fields filled in, while the JSON arrives. Pydantic validates each partial object, and your output validators run on it as well, with `ctx.partial_output` set to `True`, so they can wait for the final object before they judge it.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #138: a packing list that grows item by item.'
                    'Prompt #139: an output validator that skips partial objects and checks the final one.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I stream structured output in Pydantic AI, so I get a partially filled Pydantic model while the response is arriving?'
                   label = 'course_code/s08_async_streaming/p138_stream_model.py'
                   code = @'
import asyncio

from pydantic import BaseModel
from pydantic_ai import Agent


class PackingList(BaseModel):
    trip: str
    items: list[str]


agent = Agent("anthropic:claude-haiku-5-5", output_type=PackingList)


async def main() -> None:
    async with agent.run_stream("A packing list for a weekend of hiking in the mountains.") as result:
        async for partial in result.stream_output():  # a PackingList that grows as JSON arrives
            last = partial.items[-1] if partial.items else ""
            print(f"{len(partial.items):>2} items so far, last: {last!r}")
        final = await result.get_output()  # the complete, fully validated object
    print(f"\nfinal: {final.trip!r} with {len(final.items)} items")


asyncio.run(main())
'@
                   run = 'A packing list for a weekend of hiking in the mountains.'
                   output = @'
 6 items so far, last: 'Waterproof r'
 9 items so far, last: 'Gloves'
12 items so far, last: 'Water fil'
13 items so far, last: 'Trail snacks and energ'
15 items so far, last: 'Breakfast sup'
17 items so far, last: 'Fully charged phone and portable char'
20 items so far, last: 'S'
23 items so far, last: 'Multi-tool or'
26 items so far, last: 'Tr'
28 items so far, last: 'Sleeping bag r'
30 items so far, last: 'Camp stove and'
33 items so far, last: 'Extra cl'
35 items so far, last: 'Camp shoes'
37 items so far, last: 'Emergency whistle'
39 items so far, last: 'Personal medications'
40 items so far, last: 'Identification and permits'
40 items so far, last: 'Identification and permits'

final: 'Weekend mountain hiking' with 40 items
'@ }
                @{ t = 'p'; x = 'Every update was a real `PackingList`, so `partial.items` was always a list you could show. The last item is often cut short ("Waterproof r") because its string is still arriving. When the stream ends, `get_output()` returns the complete, fully validated object, here with 40 items. The last line appears twice because the final update repeats the finished object.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do output validators behave while streaming structured output in Pydantic AI? How do I skip checks on partial output?'
                   label = 'course_code/s08_async_streaming/p139_partial_validation.py'
                   code = @'
import asyncio

from pydantic import BaseModel
from pydantic_ai import Agent, ModelRetry, RunContext


class Product(BaseModel):
    name: str
    price_eur: float
    description: str  # last: the long field that grows while streaming


agent = Agent("anthropic:claude-haiku-5-5", output_type=Product,
              instructions="Keep the description under 150 characters.")
calls = {"partial": 0, "final": 0}


@agent.output_validator
def check(ctx: RunContext, product: Product) -> Product:
    if ctx.partial_output:  # while streaming, the object is incomplete: don't judge it yet
        calls["partial"] += 1
        return product
    calls["final"] += 1
    if product.price_eur <= 0:
        raise ModelRetry("The price must be positive.")
    return product


async def main() -> None:
    async with agent.run_stream("Write a short product description for noise-cancelling headphones.") as result:
        async for partial in result.stream_output(debounce_by=None):  # every update
            print(f"{partial.name[:25]!r:<28} description: {len(partial.description):>3} chars, "
                  f"price: {partial.price_eur}")
    print("validator calls:", calls)


asyncio.run(main())
'@
                   run = 'Write a short product description for noise-cancelling headphones.'
                   output = @'
'NoiseShield Pro Wireless '  description:   0 chars, price: 199.99
'NoiseShield Pro Wireless '  description:   5 chars, price: 199.99
'NoiseShield Pro Wireless '  description:  33 chars, price: 199.99
'NoiseShield Pro Wireless '  description:  49 chars, price: 199.99
'NoiseShield Pro Wireless '  description:  70 chars, price: 199.99
'NoiseShield Pro Wireless '  description:  82 chars, price: 199.99
'NoiseShield Pro Wireless '  description:  94 chars, price: 199.99
'NoiseShield Pro Wireless '  description: 101 chars, price: 199.99
'NoiseShield Pro Wireless '  description: 107 chars, price: 199.99
'NoiseShield Pro Wireless '  description: 111 chars, price: 199.99
'NoiseShield Pro Wireless '  description: 126 chars, price: 199.99
'NoiseShield Pro Wireless '  description: 128 chars, price: 199.99
'NoiseShield Pro Wireless '  description: 130 chars, price: 199.99
'NoiseShield Pro Wireless '  description: 134 chars, price: 199.99
'NoiseShield Pro Wireless '  description: 154 chars, price: 199.99
'NoiseShield Pro Wireless '  description: 158 chars, price: 199.99
'NoiseShield Pro Wireless '  description: 166 chars, price: 199.99
'NoiseShield Pro Wireless '  description: 166 chars, price: 199.99
validator calls: {'partial': 17, 'final': 1}
'@ }
                @{ t = 'p'; x = 'The validator ran 17 times on partial objects and once on the final one. Thanks to `if ctx.partial_output: return product`, the price check only ran on the complete object. Without that line, an expensive check (a database lookup, another model call) would run on every update, and a check such as "the description must end with a full stop" would fail on text that is simply not finished yet.' }
                @{ t = 'callout'; kind = 'warn'; title = 'Field order matters'; lines = @(
                    'A partial object is only produced once every required field is present; only the field still arriving may be incomplete. In a first version of Prompt #139, `price_eur` was the **last** field, so no partial object passed validation until the end and the stream showed just two updates. Put the long, growing field (description, items) last.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Watch a model fill in field by field
python course_code\s08_async_streaming\p138_stream_model.py
python course_code\s08_async_streaming\p139_partial_validation.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('Only one or two updates arrive', 'A required field comes after the long one. Move the long field to the end of the model.')
                    ,@('Your validator raises errors during streaming', 'Return early when `ctx.partial_output` is `True`.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #139, move `price_eur` back to the end of `Product` and run again. How many updates do you get?'
                    '**2.** In Prompt #138, print `partial.trip` on each update. When does it appear?'
                    '**3.** Make the price check stricter (`price_eur < 500`) and see when it runs.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`stream_output()` yields a validated, growing copy of your model.'
                    '`get_output()` returns the final, complete object.'
                    'Output validators see partial objects too; check `ctx.partial_output`.'
                ) }
            )
        }

        @{
            n = 68
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Text streaming only shows the final answer. An agent with tools does more: it calls tools, gets results and calls the model again. **Events** let you see every step as it happens: a part starts, grows and ends; a tool is called; a tool returns; the final result is ready. You can read them with `run_stream_events`, or pass an `event_stream_handler` to a normal run.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #140: list every event of a run with two tool calls.'
                    'Prompt #141: show "calling..." and "returned..." lines while the tools run.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I stream all events of a Pydantic AI agent run, including tool calls and results, with run_stream_events?'
                   label = 'course_code/s08_async_streaming/p140_stream_events.py'
                   code = @'
import asyncio
import random

from pydantic_ai import Agent, AgentRunResultEvent, PartDeltaEvent

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one sentence.")


@agent.tool_plain
def roll_die(sides: int) -> int:
    """Roll one die with the given number of sides."""
    return random.randint(1, sides)


async def main() -> None:
    deltas = 0
    async with agent.run_stream_events("Roll a 6-sided die twice and tell me the total.") as events:
        async for event in events:  # the run starts on the first iteration
            if isinstance(event, PartDeltaEvent):  # many small text/argument pieces: just count them
                deltas += 1
                continue
            if deltas:
                print(f"   ... {deltas} PartDeltaEvent")
                deltas = 0
            if isinstance(event, AgentRunResultEvent):  # always the last event
                print(f"{type(event).__name__}: {event.result.output}")
            else:
                print(type(event).__name__)


asyncio.run(main())
'@
                   run = 'Roll a 6-sided die twice and tell me the total.'
                   output = @'
PartStartEvent
   ... 3 PartDeltaEvent
PartEndEvent
PartStartEvent
   ... 3 PartDeltaEvent
PartEndEvent
FunctionToolCallEvent
FunctionToolCallEvent
FunctionToolResultEvent
FunctionToolResultEvent
PartStartEvent
FinalResultEvent
   ... 3 PartDeltaEvent
PartEndEvent
AgentRunResultEvent: The two rolls came up 3 and 5, for a total of 8.
'@ }
                @{ t = 'p'; x = 'The first response contained two parts, one for each `roll_die` call; each part started, grew through small `PartDeltaEvent`s (the JSON arguments arriving) and ended. Then both tools were called and both returned. In the second response, `FinalResultEvent` marks the moment Pydantic AI knew this text was the final answer, right after the text part started and before most of it had arrived. `AgentRunResultEvent` always comes last and carries the finished result.' }
                @{ t = 'table'; widths = @(3200, 5826); rows = @(
                    ,@('Event', 'Happens when')
                    ,@('`PartStartEvent`', 'A new part (text, tool call, thinking) begins in a response')
                    ,@('`PartDeltaEvent`', 'A part grows: more text, or more tool arguments')
                    ,@('`PartEndEvent`', 'A part is complete')
                    ,@('`FunctionToolCallEvent`', 'Pydantic AI is about to run one of your tools')
                    ,@('`FunctionToolResultEvent`', 'A tool has returned; `event.part` holds its result')
                    ,@('`FinalResultEvent`', 'The final answer has started')
                    ,@('`AgentRunResultEvent`', 'The run is over; `event.result` is the result')
                ) }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I show tool calls and their results while a Pydantic AI agent is running, for example to update a progress UI?'
                   label = 'course_code/s08_async_streaming/p141_tool_calls_live.py'
                   code = @'
import asyncio
import time
from collections.abc import AsyncIterable

import httpx
from pydantic_ai import (Agent, AgentStreamEvent, FunctionToolCallEvent, FunctionToolResultEvent,
                         RunContext)

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one sentence.")
start = time.perf_counter()


@agent.tool_plain
async def temperature(city: str) -> float:
    """Current temperature (°C) in a city."""
    async with httpx.AsyncClient(timeout=10) as http:
        place = (await http.get("https://geocoding-api.open-meteo.com/v1/search",
                                params={"name": city, "count": 1})).json()["results"][0]
        current = (await http.get("https://api.open-meteo.com/v1/forecast", params={
            "latitude": place["latitude"], "longitude": place["longitude"],
            "current": "temperature_2m"})).json()["current"]
    return current["temperature_2m"]


async def show_progress(ctx: RunContext, events: AsyncIterable[AgentStreamEvent]) -> None:
    # Called with the events of each step of the run; your app can update a UI here
    async for event in events:
        t = f"{time.perf_counter() - start:4.1f}s"
        if isinstance(event, FunctionToolCallEvent):
            print(f"{t}  calling {event.part.tool_name}({event.part.args_as_dict()}) ...")
        elif isinstance(event, FunctionToolResultEvent):
            print(f"{t}  {event.part.tool_name} returned {event.part.content!r}")


async def main() -> None:
    result = await agent.run("Compare the temperature in Oslo and in Seville right now.",
                             event_stream_handler=show_progress)
    print(f"{time.perf_counter() - start:4.1f}s  answer: {result.output}")


asyncio.run(main())
'@
                   run = 'Compare the temperature in Oslo and in Seville right now.'
                   output = @'
 0.8s  calling temperature({'city': 'Oslo'}) ...
 0.8s  calling temperature({'city': 'Seville'}) ...
 1.4s  temperature returned -2.1
 1.4s  temperature returned 5.3
 2.1s  answer: Seville is currently warmer than Oslo, at 5.3°C compared with Oslo's -2.1°C, a difference of 7.4°C.
'@ }
                @{ t = 'p'; x = 'An `event_stream_handler` is an async function that receives the events of each step of the run. Here it prints only the two tool events, but in an app it could update a spinner or a list of steps. The run itself is a normal `await agent.run(...)`, so you still get a complete result at the end. Both temperature calls started at 0.8 s and returned at 1.4 s: async tools again ran together.' }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Watch every step of a run
python course_code\s08_async_streaming\p140_stream_events.py
python course_code\s08_async_streaming\p141_tool_calls_live.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`TypeError: ''async for'' requires an object with __aiter__ method, got _RunStreamEventsContext`', 'Older examples iterate `run_stream_events` directly. In this version, enter it first: `async with agent.run_stream_events(...) as events:`.')
                    ,@('`AttributeError: ''FunctionToolResultEvent'' object has no attribute ''result''`', 'Older examples use `event.result`. In this version, the tool''s result is `event.part`.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #140, print `event.part` for each `PartEndEvent`. What did the tool-call parts contain?'
                    '**2.** In Prompt #141, print how long each tool took, using `event.tool_call_id` to match calls and results.'
                    '**3.** Pass the same `show_progress` handler to `agent.run_sync`. Does it work?'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Events show every step of a run, not only the final text.'
                    '`run_stream_events` gives the events; `event_stream_handler` lets a normal run report them.'
                    'Tool events are the basis of "calling tool..." progress in a UI.'
                ) }
            )
        }

        @{
            n = 69
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Under the hood, an agent run is a small graph: a user prompt node, a model request node, a node that calls tools, and an end node. `agent.iter(...)` gives you that run one node at a time. You can log each step, count requests, or stop early with `break`. It is the most detailed view of a run Pydantic AI offers.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #142: the names of the nodes of a run with one tool call.'
                    'Prompt #143: what each node contains, and the usage after each step.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'What does agent.iter do in Pydantic AI? Show the nodes of a simple run with one tool call.'
                   label = 'course_code/s08_async_streaming/p142_agent_iter.py'
                   code = @'
import asyncio

from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one sentence.")


@agent.tool_plain
def multiply(a: int, b: int) -> int:
    """Multiply two integers."""
    return a * b


async def main() -> None:
    async with agent.iter("What is 17 times 23? Use the tool.") as run:
        async for node in run:  # the run moves one step each time the loop asks for the next node
            print(type(node).__name__)
    print("output:", run.result.output)


asyncio.run(main())
'@
                   run = 'What is 17 times 23? Use the tool.'
                   output = @'
UserPromptNode
ModelRequestNode
CallToolsNode
ModelRequestNode
CallToolsNode
End
output: 17 times 23 is 391.
'@ }
                @{ t = 'p'; x = 'The run went through six nodes: the user prompt, a model request, the tool call, a second model request with the tool result, a final `CallToolsNode` that found no tool calls, and `End`. The loop drives the run: each time it asks for the next node, the run executes one step. After the loop, `run.result` holds the same result `agent.run` would have returned.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I inspect each node of a Pydantic AI run with agent.iter: the request parts, the tool calls the model asked for and the final output?'
                   label = 'course_code/s08_async_streaming/p143_inspect_nodes.py'
                   code = @'
import asyncio

from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one sentence.")


@agent.tool_plain
def multiply(a: int, b: int) -> int:
    """Multiply two integers."""
    return a * b


@agent.tool_plain
def add(a: int, b: int) -> int:
    """Add two integers."""
    return a + b


async def main() -> None:
    async with agent.iter("What is 17 times 23, plus 100? Use the tools.") as run:
        async for node in run:
            if Agent.is_user_prompt_node(node):
                print(f"UserPromptNode    prompt: {node.user_prompt!r}")
            elif Agent.is_model_request_node(node):
                kinds = [p.part_kind for p in node.request.parts]
                print(f"ModelRequestNode  sending: {kinds}")
            elif Agent.is_call_tools_node(node):
                calls = [f"{p.tool_name}{p.args_as_dict()}" for p in node.model_response.tool_calls]
                print(f"CallToolsNode     model asked for: {calls or 'no tools (final answer)'}")
            elif Agent.is_end_node(node):
                print(f"End               output: {node.data.output!r}")
            print(f"                  requests so far: {run.usage.requests}")


asyncio.run(main())
'@
                   run = 'What is 17 times 23, plus 100? Use the tools.'
                   output = @'
UserPromptNode    prompt: 'What is 17 times 23, plus 100? Use the tools.'
                  requests so far: 0
ModelRequestNode  sending: ['user-prompt']
                  requests so far: 0
CallToolsNode     model asked for: ["multiply{'a': 17, 'b': 23}"]
                  requests so far: 1
ModelRequestNode  sending: ['tool-return']
                  requests so far: 1
CallToolsNode     model asked for: ["add{'a': 391, 'b': 100}"]
                  requests so far: 2
ModelRequestNode  sending: ['tool-return']
                  requests so far: 2
CallToolsNode     model asked for: no tools (final answer)
                  requests so far: 3
End               output: '17 times 23 is 391, and adding 100 gives 491.'
                  requests so far: 3
'@ }
                @{ t = 'p'; x = '`Agent.is_model_request_node(...)` and its siblings tell the node types apart. A node is shown **before** it runs: the first `ModelRequestNode` prints "requests so far: 0" because its request has not been sent yet; the request happens when the loop asks for the next node, which is why the following `CallToolsNode` reports 1. The model needed three requests: one per tool, then one for the final sentence.' }
                @{ t = 'table'; widths = @(2800, 6226); rows = @(
                    ,@('Node', 'What it holds')
                    ,@('`UserPromptNode`', '`user_prompt`: the question that starts the run')
                    ,@('`ModelRequestNode`', '`request`: the `ModelRequest` about to be sent')
                    ,@('`CallToolsNode`', '`model_response`: the model''s answer, with any tool calls')
                    ,@('`End`', '`data.output`: the final output')
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Step through two runs
python course_code\s08_async_streaming\p142_agent_iter.py
python course_code\s08_async_streaming\p143_inspect_nodes.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`PydanticAIDeprecationWarning: usage is a property, not a method`', 'Write `run.usage` instead of `run.usage()`.')
                    ,@('`run.result` is `None`', 'You left the loop early with `break`; the run did not reach `End`.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #143, stop the loop with `break` after the first `CallToolsNode`. Was the tool run?'
                    '**2.** Print `node.model_response.usage` in each `CallToolsNode`.'
                    '**3.** Use `agent.iter` to stop a run as soon as it has made 2 requests.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`agent.iter` runs an agent one node at a time.'
                    'Four node types: user prompt, model request, call tools, end.'
                    'Use it for detailed logging, custom stopping rules and debugging.'
                ) }
            )
        }

        @{
            n = 70
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Time to put the section together. **Rich** is a Python library for beautiful terminal output: colours, panels, tables and Markdown. Its `Live` display redraws an area of the screen as often as you like. Combine it with `run_stream` and you get a chat whose answers appear in place, as formatted Markdown, while the model writes them.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #144: stream a Markdown answer and render it live with Rich.'
                    'Prompt #145: a complete chat screen with history, streaming and a cost line.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I stream a Pydantic AI answer as rendered Markdown in the terminal with Rich Live?'
                   label = 'course_code/s08_async_streaming/p144_rich_markdown.py'
                   code = @'
import asyncio

from pydantic_ai import Agent
from rich.console import Console
from rich.live import Live
from rich.markdown import Markdown

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in Markdown. Be concise.")
console = Console()


async def main() -> None:
    prompt = "Give me a short Markdown cheat sheet for Python list methods, with a table."
    with Live(console=console, vertical_overflow="visible") as live:  # a region Rich redraws
        async with agent.run_stream(prompt) as result:
            async for text in result.stream_text():  # the full text so far...
                live.update(Markdown(text))  # ...rendered again as Markdown each time


asyncio.run(main())
'@
                   run = 'Give me a short Markdown cheat sheet for Python list methods, with a table.'
                   output = @'
                        Python List Methods Cheat Sheet


 Method                       Description                 Example
 ─────────────────────────────────────────────────────────────────────────────
 append(x)                    Adds x to the end           a.append(4)
 extend(iterable)             Adds all items from an      a.extend([5, 6])
                              iterable
 insert(i, x)                 Inserts x at index i        a.insert(0, 9)
 remove(x)                    Removes first occurrence    a.remove(3)
                              of x
 pop(i=-1)                    Removes and returns item    a.pop()
                              at index i
 clear()                      Removes all items           a.clear()
 index(x)                     Returns index of first      a.index(2)
                              occurrence of x
 count(x)                     Returns number of           a.count(2)
                              occurrences of x
 sort(key=None,               Sorts the list in place     a.sort(reverse=True)
 reverse=False)
 reverse()                    Reverses the list in place  a.reverse()
 copy()                       Returns a shallow copy      b = a.copy()
'@ }
                @{ t = 'p'; x = '`Live` keeps an area of the terminal and redraws it on every `update`. Because Markdown must be rendered as a whole (a table only makes sense with all its rows), this script uses `stream_text()` **without** `delta`: each update is the full text so far, rendered again. On screen the heading and table grow line by line; the output above is the final picture. `vertical_overflow="visible"` lets long answers scroll instead of being cut.' }

                @{ t = 'prompt'; k = 2
                   learn = 'Build a terminal chat with Pydantic AI and Rich: streamed Markdown answers in a panel, conversation history and a token and cost summary at the end.'
                   label = 'course_code/s08_async_streaming/p145_rich_chat.py'
                   code = @'
import asyncio

from pydantic_ai import Agent
from pydantic_ai.usage import RunUsage
from rich.console import Console
from rich.live import Live
from rich.markdown import Markdown
from rich.panel import Panel

agent = Agent("anthropic:claude-haiku-5-5",
              instructions="You are a helpful Python tutor. Answer in short Markdown.")
console = Console()


async def main() -> None:
    console.print(Panel("Python tutor  ·  type [bold]quit[/bold] to leave", style="cyan"))
    history, total = [], RunUsage()
    while True:
        try:
            question = console.input("[bold green]you>[/] ").strip()
        except (KeyboardInterrupt, EOFError):
            break
        if question.lower() in {"quit", "exit"}:
            break
        if not question:
            continue
        with Live(console=console, vertical_overflow="visible") as live:
            async with agent.run_stream(question, message_history=history) as result:
                async for text in result.stream_text():
                    live.update(Panel(Markdown(text), title="tutor", border_style="blue"))
        history = result.all_messages()
        total = total + result.usage
    console.print(f"[dim]{total.requests} requests · {total.total_tokens} tokens · ${total.cost:.5f}[/dim]")


asyncio.run(main())
'@
                   run = 'What is a list comprehension?  /  Show one with a condition.  /  quit'
                   output = @'
┌─────────────────────────────────────────────────────────────────────────────┐
│ Python tutor  ·  type quit to leave                                         │
└─────────────────────────────────────────────────────────────────────────────┘
you> What is a list comprehension?
┌─────────────────────────────────── tutor ───────────────────────────────────┐
│ A list comprehension is a concise way to create a list in Python by         │
│ applying an expression to each item in an iterable, optionally filtering    │
│ items with a condition.                                                     │
│                                                                             │
│ Syntax:                                                                     │
│                                                                             │
│                                                                             │
│  [expression for item in iterable if condition]                             │
│                                                                             │
│                                                                             │
│ Examples:                                                                   │
│                                                                             │
│                                                                             │
│  # Squares of numbers 0-4                                                   │
│  squares = [x**2 for x in range(5)]                                         │
│  # [0, 1, 4, 9, 16]                                                         │
│                                                                             │
│  # Even numbers only                                                        │
│  evens = [x for x in range(10) if x % 2 == 0]                               │
│  # [0, 2, 4, 6, 8]                                                          │
│                                                                             │
│  # Equivalent loop                                                          │
│  squares = []                                                               │
│  for x in range(5):                                                         │
│      squares.append(x**2)                                                   │
│                                                                             │
│                                                                             │
│ Why use them: They're shorter and often more readable than a for loop that  │
│ builds a list step by step.                                                 │
└─────────────────────────────────────────────────────────────────────────────┘
you> Show one with a condition.
┌─────────────────────────────────── tutor ───────────────────────────────────┐
│                                                                             │
│  # Keep only words longer than 3 characters                                 │
│  words = ["hi", "hello", "yes", "python"]                                   │
│  long_words = [w for w in words if len(w) > 3]                              │
│  # ['hello', 'python']                                                      │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
you> quit
2 requests · 662 tokens · $0.00020
'@ }
                @{ t = 'p'; x = 'This is the chat loop of lecture 58 with three upgrades. Answers stream into a `Panel` as Markdown. `message_history=history` keeps the conversation, so "Show one with a condition" was understood as a list comprehension. And the usage of every run is added up with `+`, so the last line shows requests, tokens and cost for the whole session: two questions on Haiku cost a fiftieth of a cent.' }
                @{ t = 'callout'; kind = 'idea'; title = 'End of Section 8'; lines = @(
                    'You can now run agents concurrently, stream text, structured output and events, and step through a run node by node. Section 9 adds new kinds of input: images, documents, audio and reasoning models.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Rich comes with pydantic-ai; if it is missing, run pip install rich
python course_code\s08_async_streaming\p144_rich_markdown.py
python course_code\s08_async_streaming\p145_rich_chat.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`ModuleNotFoundError: No module named ''rich''`', 'Run `pip install rich` inside the activated environment.')
                    ,@('The answer is printed many times instead of in place', 'Your terminal does not support redrawing. Use Windows Terminal or the VS Code terminal.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Add a `/clear` command to Prompt #145 that empties the history.'
                    '**2.** Show the cost of each answer under its panel, using `result.usage`.'
                    '**3.** Give the chat the `temperature` tool from Prompt #141, and print a line for each tool call with an `event_stream_handler`.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Rich `Live` redraws an area; render the full text each time.'
                    '`run_stream` plus `message_history` makes a streaming chat.'
                    'Add up `result.usage` to show the cost of a whole session.'
                ) }
            )
        }

        @{
            n = 71
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'A prompt does not have to be only text. Pass `run_sync` a **list** instead of a string, and each item becomes part of the same user message: text, an image from the web (`ImageUrl`), or the bytes of a file on your disk (`BinaryContent`). The model reads them all together, and everything you learned about structured output still works.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #146: ask about a photo on the web with `ImageUrl`.'
                    'Prompt #147: read the numbers of a local chart into a list of Pydantic models.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I send an image URL to a Pydantic AI agent together with a question?'
                   label = 'course_code/s09_multimodal/p146_image_url.py'
                   code = @'
from pydantic_ai import Agent, ImageUrl

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in two sentences.")

photo = ImageUrl("https://storage.googleapis.com/download.tensorflow.org/example_images/YellowLabradorLooking_new.jpg")
result = agent.run_sync(["What breed is this dog, and what is it doing?", photo])  # a list: text + image

print(result.output)
print("input tokens:", result.usage.input_tokens)  # the image counts as input tokens too
'@
                   run = 'What breed is this dog, and what is it doing? (+ a photo from the web)'
                   output = @'
This appears to be a yellow Labrador Retriever, recognizable by its short coat, broad head, and sturdy build. The dog is standing still on grass, looking off to the left with its tail raised, as if alert to something outside the frame.
input tokens: 561
'@ }
                @{ t = 'p'; x = 'The prompt was a list: a question and an `ImageUrl`. Claude can fetch images itself, so Pydantic AI sent it only the URL; for a provider that cannot, Pydantic AI downloads the image first and sends the bytes. The image was not free: together with the question it came to 561 input tokens. Larger images cost more.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I send a local image file to a Pydantic AI agent with BinaryContent, and extract data from it into Pydantic models?'
                   label = 'course_code/s09_multimodal/p147_local_image.py'
                   code = @'
from pathlib import Path

from pydantic import BaseModel
from pydantic_ai import Agent, BinaryContent


class MonthSales(BaseModel):
    month: str
    sales_k_eur: float


agent = Agent("anthropic:claude-haiku-5-5", output_type=list[MonthSales])

chart = BinaryContent.from_path(Path(__file__).parent / "files" / "sales_chart.png")  # bytes + media type
print("sending", chart.media_type, f"{len(chart.data):,} bytes")

result = agent.run_sync(["Read the monthly sales from this chart.", chart])
for m in result.output:
    print(f"{m.month:<4} {m.sales_k_eur:>5.1f}  {'#' * round(m.sales_k_eur / 4)}")
best = max(result.output, key=lambda m: m.sales_k_eur)
print(f"best month: {best.month}, total: {sum(m.sales_k_eur for m in result.output):.0f}k EUR")
'@
                   run = 'Read the monthly sales from files/sales_chart.png'
                   output = @'
sending image/png 14,035 bytes
Jan   42.0  ##########
Feb   47.0  ############
Mar   55.0  ##############
Apr   38.0  ##########
May   61.0  ###############
Jun   74.0  ##################
best month: Jun, total: 317k EUR
'@ }
                @{ t = 'p'; x = '`BinaryContent.from_path` reads the bytes and guesses the media type from the file extension (`image/png`). The output type was `list[MonthSales]`, so the chart came back as six validated objects, ready for your own code: here a text bar chart, the best month and the total. Every value matches the chart, because the numbers are printed on the bars; on a chart without labels, the model can only estimate from the bar heights.' }
                @{ t = 'table'; widths = @(2900, 6126); rows = @(
                    ,@('Class', 'Use it for')
                    ,@('`ImageUrl(url)`', 'An image on the web')
                    ,@('`BinaryContent.from_path(path)`', 'Any local file: image, PDF, audio...')
                    ,@('`BinaryContent(data=..., media_type=...)`', 'Bytes you already have, from a database or an upload')
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Both scripts use Claude Haiku (images cost input tokens)
python course_code\s09_multimodal\p146_image_url.py
python course_code\s09_multimodal\p147_local_image.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`FileNotFoundError: File not found`', 'Run the script from the course folder, or check that `files/sales_chart.png` exists.')
                    ,@('The model says it cannot see an image', 'Make sure the image is an item of the list, not inside the text string.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #146, use the URL of any photo you like and ask the model to count something in it.'
                    '**2.** Add a field `trend: str` and change the output type of Prompt #147 to a model with `months` and `trend`.'
                    '**3.** Send two images in one prompt and ask what they have in common.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Pass a list to `run_sync`: text and files in one user message.'
                    '`ImageUrl` for web images, `BinaryContent.from_path` for local files.'
                    'Structured output works with images: read charts, forms and screenshots into models.'
                ) }
            )
        }

        @{
            n = 72
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'PDFs work like images: a `DocumentUrl` for a file on the web, or `BinaryContent` for a file on your disk. Claude reads every page, both the text and the page as an image, so it understands tables and layout too. That makes it easy to ask questions about contracts, papers and policies, but a long PDF means many input tokens.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #148: three questions about a 15-page research paper on arxiv.org.'
                    'Prompt #149: a question and a follow-up about a local company policy.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I send a PDF from a URL to a Pydantic AI agent with DocumentUrl and ask questions about it?'
                   label = 'course_code/s09_multimodal/p148_document_url.py'
                   code = @'
from pydantic_ai import Agent, DocumentUrl

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in three short bullet points.")

# "Attention Is All You Need", 15 pages. The URL has no .pdf ending, so say what the file is
paper = DocumentUrl("https://arxiv.org/pdf/1706.03762", media_type="application/pdf")
result = agent.run_sync([
    "What problem does this paper solve, what is the new architecture called, "
    "and what BLEU score did it reach on English-to-German translation?",
    paper,
])

print(result.output)
u = result.usage
print(f"\n{u.input_tokens:,} input tokens, ${u.cost:.4f}")  # every page is read: PDFs are not free
'@
                   run = 'Three questions about "Attention Is All You Need" (arxiv.org)'
                   output = @'
- **Problem:** Dominant sequence transduction models (e.g., RNNs/LSTMs and CNNs with encoder-decoder attention) rely on sequential computation, which limits parallelization and makes long-range dependencies hard to learn and slow to train.
- **Architecture:** The Transformer, a network based solely on attention mechanisms (multi-head self-attention), with no recurrence or convolutions.
- **BLEU score:** 28.4 on WMT 2014 English-to-German (the big Transformer model), beating previous best results, including ensembles, by over 2 BLEU.

38,408 input tokens, $0.0039
'@ }
                @{ t = 'p'; x = 'All three answers are right, including the exact BLEU score (28.4) from one of its tables. Reading 15 pages took 38,408 input tokens, which on Haiku cost less than half a cent; on a larger model the same PDF costs several times more. Pydantic AI guesses the media type from the end of the URL, and this one has no `.pdf` ending, so the script says it explicitly with `media_type="application/pdf"`.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I send a local PDF to a Pydantic AI agent with BinaryContent, and ask follow-up questions without sending the file again?'
                   label = 'course_code/s09_multimodal/p149_local_pdf.py'
                   code = @'
from pathlib import Path

from pydantic_ai import Agent, BinaryContent

agent = Agent("anthropic:claude-haiku-5-5",
              instructions="Answer only from the policy. Quote the section number you used.")

policy = BinaryContent.from_path(Path(__file__).parent / "files" / "travel_policy.pdf")

history = []
for question in ["Can I claim a hotel night in Berlin that cost 190 EUR?",
                 "And a taxi in London at 23:15?"]:
    # The PDF is sent once, in the first message; follow-ups reuse it through the history
    prompt = [question, policy] if not history else question
    result = agent.run_sync(prompt, message_history=history)
    history = result.all_messages()
    print(f"> {question}\n  {result.output}\n")
'@
                   run = 'Can I claim a hotel night in Berlin that cost 190 EUR? / And a taxi in London at 23:15?'
                   output = @'
> Can I claim a hotel night in Berlin that cost 190 EUR?
  No, not in full. Section 2 sets the maximum hotel rate for Berlin at 160 EUR per night, including taxes. A 190 EUR night is 30 EUR over that limit, so the policy supports claiming at most 160 EUR. The policy doesn't say what happens to the excess, so check with expenses@northwind.example before submitting.

> And a taxi in London at 23:15?
  Yes, under Section 4, taxis are reimbursed between 22:00 and 06:00, and 23:15 falls within that window. Section 4 also says to use public transport where possible, so the taxi should be justified by the time of day, not just convenience.

Submit the receipt within 30 days of the trip, with the date, merchant, amount, and currency, as Section 5 requires.
'@ }
                @{ t = 'p'; x = 'Both answers came from the two-page `travel_policy.pdf` and quote the section they used, as the instructions asked. The follow-up "And a taxi..." only made sense with the first turn, so it went with `message_history` (lecture 56). The script attaches the PDF only to the first question, but remember that the history contains it: every later turn sends the PDF again, and pays its tokens again.' }
                @{ t = 'callout'; kind = 'tip'; title = 'Keep long documents cheap'; lines = @(
                    'For many questions about one long PDF, look at prompt caching for your provider, or extract the text once and send only the relevant pages. A history processor (lecture 61) can also drop the document from old turns.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Prompt #148 downloads a 15-page paper (about half a cent on Haiku)
python course_code\s09_multimodal\p148_document_url.py
python course_code\s09_multimodal\p149_local_pdf.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`ValueError: Could not infer media type from document URL`', 'The URL does not end in `.pdf`. Add `media_type="application/pdf"`.')
                    ,@('The answer is not in the document', 'Tell the agent to answer **only** from the document and to quote where it found the answer.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Ask Prompt #148 for the number of attention heads in the base model. Check the answer in the paper.'
                    '**2.** In Prompt #149, print `result.usage.input_tokens` for each turn. How much does the second turn cost?'
                    '**3.** Give Prompt #149 an output type with `allowed: bool`, `max_amount_eur: float | None` and `section: str`.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`DocumentUrl` for PDFs on the web, `BinaryContent` for local ones.'
                    'Set `media_type` when the URL does not end in `.pdf`.'
                    'Every page costs input tokens, and a PDF in the history is sent again each turn.'
                ) }
            )
        }

        @{
            n = 73
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Audio and video work the same way, with `AudioUrl` and `VideoUrl`. The difference is the provider: Claude reads text, images and PDFs, but not audio or video. For audio you can use an OpenAI audio model; for video you need Gemini. Because Pydantic AI hides those differences, the code stays the same and only the model string changes.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #150: a voicemail turned into a `CallBack` model by an OpenAI audio model.'
                    'Prompt #151: a question about a YouTube video, answered by Gemini.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I send an audio file to a Pydantic AI agent with AudioUrl, and get structured data out of a voice message?'
                   label = 'course_code/s09_multimodal/p150_audio_url.py'
                   code = @'
from pydantic import BaseModel
from pydantic_ai import Agent, AudioUrl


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
'@
                   run = 'Who called me, and what do I need to do? (+ files/voicemail.wav)'
                   output = @'
caller           Marta Ruiz
company          Bright Smile Dental
reason           Calling to confirm your check-up on Thursday, the 3rd of December at 3:30 PM
phone            020 7946 0518
call_back_before Wednesday
'@ }
                @{ t = 'p'; x = 'The model listened to a 20-second voicemail and filled every field of `CallBack`, even turning the spoken "0 2 0, 7 9 4 6, 0 5 1 8" into a phone number. The model string starts with `openai-chat:` because OpenAI accepts audio only through its Chat Completions API; plain `openai:` uses the newer Responses API, which does not. The WAV file lives in this courses GitHub repository, so the URL works for everybody.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I send a video to a Pydantic AI agent with VideoUrl? Which providers support video input?'
                   label = 'course_code/s09_multimodal/p151_video_url.py'
                   code = @'
from pydantic_ai import Agent, VideoUrl

# Video input needs a Gemini model: Claude and OpenAI raise NotImplementedError for VideoUrl
agent = Agent("google:gemini-3.8-flash", instructions="Answer in three short sentences.")

video = VideoUrl("https://www.youtube.com/watch?v=aqz-KE-bpKQ")  # "Big Buck Bunny", Blender Foundation
result = agent.run_sync(["Describe what happens in the first minute of this video.", video])

print(result.output)
print("input tokens:", result.usage.input_tokens)
'@
                   run = 'Describe what happens in the first minute of this video.' }
                @{ t = 'p'; x = 'Gemini is the provider that accepts video, including YouTube links, so this prompt needs a `GOOGLE_API_KEY` in your `.env` file (free from Google AI Studio, see lecture 23). We show no output because this course runs on Claude and OpenAI; run it with your own key. Video is expensive: Gemini samples the frames and the soundtrack, so even a short clip uses thousands of tokens.' }
                @{ t = 'table'; widths = @(2400, 1656, 1656, 1656, 1658); rows = @(
                    ,@('Input', 'Claude', 'OpenAI', 'Gemini', 'Class')
                    ,@('Images', 'Yes', 'Yes', 'Yes', '`ImageUrl`')
                    ,@('PDFs', 'Yes', 'Yes', 'Yes', '`DocumentUrl`')
                    ,@('Audio', 'No', 'Audio models only', 'Yes', '`AudioUrl`')
                    ,@('Video', 'No', 'No', 'Yes', '`VideoUrl`')
                ) }
                @{ t = 'callout'; kind = 'warn'; title = 'Check the provider first'; lines = @(
                    'Sending audio or video to a model that cannot read it fails before any request is made: `NotImplementedError: Unsupported binary content type in Anthropic user prompts: audio/wav`. If one agent must handle every kind of file, choose the model per run with `model=`, as in lecture 23.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (OPENAI_API_KEY and GOOGLE_API_KEY are read from .env)
.venv\Scripts\Activate.ps1

# 2. Prompt #150 needs OPENAI_API_KEY and Prompt #151 needs GOOGLE_API_KEY in .env
python course_code\s09_multimodal\p150_audio_url.py
python course_code\s09_multimodal\p151_video_url.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`NotImplementedError: AudioUrl is not supported in Anthropic`', 'Claude does not read audio. Use `openai-chat:gpt-audio-1.5` or a Gemini model.')
                    ,@('`Content blocks are expected to be either text or image_url type`', 'That OpenAI model does not accept audio. Use an audio model such as `gpt-audio-1.5`.')
                    ,@('`UserError: Set the GOOGLE_API_KEY environment variable`', 'Add your Gemini key to `.env`, or skip Prompt #151.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Record your own voice message as WAV or MP3 and send it with `BinaryContent.from_path`.'
                    '**2.** Add a field `urgent: bool` to `CallBack`. Does the model think this call is urgent?'
                    '**3.** With a Gemini key, ask Prompt #151 for a list of the characters in the video as a Pydantic model.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`AudioUrl` and `VideoUrl` work like images, but fewer providers support them.'
                    'Audio: OpenAI audio models (with `openai-chat:`) or Gemini. Video: Gemini.'
                    'The code stays the same; only the model string changes.'
                ) }
            )
        }

        @{
            n = 74
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Reasoning models can **think** before they answer: they write a private chain of reasoning, then the final answer. Lecture 22 set how hard Claude thinks. Here you turn thinking on and off with the `thinking` key of `ModelSettings`, which Pydantic AI translates for every provider, and you read what the model thought from its `ThinkingPart`.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #152: one puzzle, two providers, thinking off and on.'
                    'Prompt #153: print the thinking summary and the answer separately.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I turn thinking on and off in Pydantic AI model settings, so that it works the same way for Claude and OpenAI?'
                   label = 'course_code/s09_multimodal/p152_thinking_settings.py'
                   code = @'
import time

from pydantic_ai import Agent
from pydantic_ai.settings import ModelSettings

# thinking=True is set once, on the agent, and works the same way on every provider
agent = Agent("anthropic:claude-haiku-5-5", instructions="Give only the final answer, in one sentence.",
              model_settings=ModelSettings(thinking=True, max_tokens=8000))

puzzle = ("Ana, Ben and Carla each have one meeting: at 9, 10 or 11. Ben's meeting is not at 9. "
          "Carla's meeting is right after Ana's. Who meets at 11?")

for model in ["anthropic:claude-haiku-5-5", "openai:gpt-5.6-luna"]:
    for thinking in [False, True]:
        t0 = time.perf_counter()
        result = agent.run_sync(puzzle, model=model, model_settings=ModelSettings(thinking=thinking))
        u = result.usage
        print(f"{model:<27} thinking={thinking!s:<5} {time.perf_counter() - t0:4.1f}s  "
              f"thinking tokens: {u.output_reasoning_tokens:>4}  -> {result.output}")
'@
                   run = 'Ana, Ben and Carla each have one meeting... Who meets at 11?'
                   output = @'
anthropic:claude-haiku-5-5  thinking=False  1.9s  thinking tokens:    0  -> Ana meets at 11 (her meeting is at 11 with Carla at... wait, let me check).

Carla's meeting is right after Ana's, so Ana and Carla occupy consecutive slots: either Ana at 9 and Carla at 10, or Ana at 10 and Carla at 11. Ben cannot be at 9.

If Ana is at 9 and Carla at 10, Ben is at 11, which fits.
If Ana is at 10 and Carla at 11, Ben is at 9, which violates the condition.

So Ben meets at 11.
anthropic:claude-haiku-5-5  thinking=True   2.7s  thinking tokens:  150  -> Ben meets at 11.
openai:gpt-5.6-luna         thinking=False  9.6s  thinking tokens:    0  -> Carla meets at 11.
openai:gpt-5.6-luna         thinking=True   2.1s  thinking tokens:   80  -> Ben meets at 11.
'@ }
                @{ t = 'p'; x = 'The right answer is Ben. Without thinking, Haiku "thought out loud" in its answer: it started with a wrong guess, corrected itself and ignored the instruction to give only the final answer. OpenAI simply answered wrong. With `thinking=True`, both models reasoned first (150 and 80 thinking tokens) and gave a clean, correct sentence. The agent set `thinking=True` and `max_tokens=8000`; each run overrode only `thinking`, and kept `max_tokens`.' }
                @{ t = 'table'; widths = @(2600, 6426); rows = @(
                    ,@('`thinking=`', 'Meaning')
                    ,@('`True`', 'Think, with the providers default effort')
                    ,@('`False`', 'Do not think (or as little as the model allows)')
                    ,@('`"low"` ... `"max"`', 'Think with a given effort (lecture 22)')
                ) }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I read the thinking of a reasoning model in Pydantic AI? Show the ThinkingPart separately from the answer.'
                   label = 'course_code/s09_multimodal/p153_thinking_parts.py'
                   code = @'
import textwrap

from pydantic_ai import Agent, TextPart, ThinkingPart

agent = Agent("anthropic:claude-haiku-5-5", model_settings={"thinking": True, "max_tokens": 8000})

result = agent.run_sync(
    "Three boxes are labelled 'apples', 'oranges' and 'mixed', and every label is wrong. "
    "You may take one fruit from one box. Which box do you pick from, and why? Answer in two sentences."
)

for part in result.response.parts:  # the last ModelResponse: thinking first, then the answer
    if isinstance(part, ThinkingPart):
        print(f"THINKING ({len(part.content)} characters, a summary written by the model):")
        print(textwrap.indent(textwrap.shorten(part.content, 700), "  "))
    elif isinstance(part, TextPart):
        print("ANSWER:")
        print(textwrap.indent(textwrap.fill(part.content, 100), "  "))
print("\nresult.output has only the answer:", result.output == result.response.text)
'@
                   run = 'The three mislabelled boxes puzzle'
                   output = @'
THINKING (339 characters, a summary written by the model):
  I'm working through the classic box puzzle: the box labeled "mixed" must actually hold only one kind of fruit, so I'm checking what a single draw would reveal about the other labels. I'm checking the remaining labels: since the "apples" label is also wrong, that box must hold oranges, which leaves the "oranges" label as the mixed box.
ANSWER:
  Pick from the box labelled 'mixed'. Since its label is wrong, it must contain only apples or only
  oranges, so one fruit tells you its contents, and the other two boxes' labels then identify the
  remaining contents.

result.output has only the answer: True
'@ }
                @{ t = 'p'; x = '`result.response` is the last `ModelResponse` of the run, and its parts came in order: a `ThinkingPart`, then a `TextPart` with the answer. `result.output` contains only the answer. Claude does not return its raw thinking but a summary written by the model, here 339 characters; you are still billed for every thinking token. With `thinking=True`, Pydantic AI asks for that summary automatically; `thinking_summary=False` turns it off.' }
                @{ t = 'callout'; kind = 'tip'; title = 'When to turn thinking on'; lines = @(
                    'Use it for logic, maths, planning and multi-step tool use. Leave it off for simple chat, translation or extraction, where it only adds time and tokens. Show thinking to developers when debugging, not usually to end users.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Prompt #152 also uses OPENAI_API_KEY
python course_code\s09_multimodal\p152_thinking_settings.py
python course_code\s09_multimodal\p153_thinking_parts.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('The answer is cut off when thinking is on', 'Thinking tokens count toward `max_tokens`. Give thinking runs a larger limit, such as 8000.')
                    ,@('The `ThinkingPart` is empty', 'The model chose not to think for an easy question, or `thinking_summary` is `False`.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #152, try `thinking="high"`. Do the answers or the token counts change?'
                    '**2.** Stream Prompt #153 with `run_stream_events` and print the thinking deltas as they arrive.'
                    '**3.** Find a question that Haiku gets wrong without thinking but right with it.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`ModelSettings(thinking=True)` turns thinking on for any provider.'
                    'Run settings override only the keys they set.'
                    'Thinking arrives as a `ThinkingPart` before the answer; `result.output` holds only the answer.'
                ) }
            )
        }

        @{
            n = 75
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Time for a project: an expense assistant. You take a photo of a receipt, and the agent turns it into a validated `Expense` record: merchant, date, amount, currency and category. Then you process a whole folder of receipts at once and save them in a CSV file that any spreadsheet can open. It combines images (lecture 71), structured output (Section 4) and concurrency (lecture 65).'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #154: one receipt photo into an `Expense` model.'
                    'Prompt #155: every receipt in a folder, read at the same time and appended to `expenses.csv`.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I extract a receipt photo into a validated Pydantic model with Pydantic AI: merchant, date, total, currency and category?'
                   label = 'course_code/s09_multimodal/p154_receipt_to_expense.py'
                   code = @'
from datetime import date
from pathlib import Path
from typing import Literal

from pydantic import BaseModel, Field
from pydantic_ai import Agent, BinaryContent


class Expense(BaseModel):
    merchant: str
    date: date
    total: float = Field(gt=0, description="The amount actually paid, tip included")
    currency: str = Field(pattern=r"^[A-Z]{3}$", description="ISO 4217 code, e.g. EUR")
    category: Literal["meals", "transport", "lodging", "other"]
    note: str = Field(description="Anything an expense reviewer should know, in a few words")


agent = Agent("anthropic:claude-haiku-5-5", output_type=Expense,
              instructions="Extract the expense from the receipt photo.")

receipt = BinaryContent.from_path(Path(__file__).parent / "files" / "receipts" / "receipt_2.png")
expense = agent.run_sync(["Here is my receipt.", receipt]).output

print(repr(expense))
print(f"\n{expense.date:%d %b %Y}  {expense.merchant}: {expense.total:.2f} {expense.currency} ({expense.category})")
'@
                   run = 'files/receipts/receipt_2.png (a London taxi receipt)'
                   output = @'
Expense(merchant='City Cabs London', date=datetime.date(2026, 11, 18), total=27.6, currency='GBP', category='transport', note='Taxi Paddington Stn to Hotel Russell WC1, 4.2 mi; fare £24.60 plus £3.00 tip, paid by card')

18 Nov 2026  City Cabs London: 27.60 GBP (transport)
'@ }
                @{ t = 'p'; x = 'The model read a London taxi receipt and filled every field. Pydantic did the checking: `date` became a real `datetime.date`, `total` had to be positive, `currency` had to match three capital letters, and `category` had to be one of four words. The `description` of `total` told the model to include the tip, so it chose £27.60 rather than the £24.60 fare. If any rule had failed, the model would have been asked to try again (lecture 32).' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I process a folder of receipt photos with Pydantic AI at the same time and save the expenses to a CSV file?'
                   label = 'course_code/s09_multimodal/p155_expenses_csv.py'
                   code = @'
import asyncio
import csv
from datetime import date
from pathlib import Path
from typing import Literal

from pydantic import BaseModel, Field
from pydantic_ai import Agent, BinaryContent

HERE = Path(__file__).parent
CSV_FILE = HERE / "expenses.csv"


class Expense(BaseModel):
    merchant: str
    date: date
    total: float = Field(gt=0, description="The amount actually paid, tip included")
    currency: str = Field(pattern=r"^[A-Z]{3}$", description="ISO 4217 code, e.g. EUR")
    category: Literal["meals", "transport", "lodging", "other"]
    note: str = Field(description="Anything an expense reviewer should know, in a few words")


agent = Agent("anthropic:claude-haiku-5-5", output_type=Expense,
              instructions="Extract the expense from the receipt photo.")


async def read_receipt(path: Path) -> dict:
    result = await agent.run(["Here is my receipt.", BinaryContent.from_path(path)])
    return {"file": path.name, **result.output.model_dump()}  # a flat dict: one CSV row


async def main() -> None:
    files = sorted((HERE / "files" / "receipts").glob("*.png"))
    rows = await asyncio.gather(*(read_receipt(f) for f in files))  # all receipts at once

    new_file = not CSV_FILE.exists()
    with CSV_FILE.open("a", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=rows[0].keys())
        if new_file:
            writer.writeheader()  # the header only once, when the file is created
        writer.writerows(rows)

    for r in rows:
        print(f"{r['file']:<14} {r['date']}  {r['merchant'][:18]:<18} {r['total']:>8.2f} {r['currency']}"
              f"  {r['category']:<9} {r['note']}")
    print(f"\n{len(rows)} rows appended to {CSV_FILE.name}")


asyncio.run(main())
'@
                   run = 'All three receipts in files/receipts/'
                   output = @'
receipt_1.png  2026-11-14  Café Aurora           28.20 EUR  meals     Lunch for one or more: 2x Prato do dia, 1x Água 0.5L, 1x Café; paid by Visa; IVA 13% included
receipt_2.png  2026-11-18  City Cabs London      27.60 GBP  transport Taxi Paddington Stn to Hotel Russell WC1, 4.2 mi; fare £24.60 plus £3.00 tip, paid by card
receipt_3.png  2026-11-21  Hotel Konig          333.50 EUR  lodging   2 nights plus breakfast and minibar; paid by Mastercard, total 333,50 EUR incl. 21,82 VAT

3 rows appended to expenses.csv
'@ }
                @{ t = 'p'; x = 'Three receipts in three languages and two currencies, read at the same time with `asyncio.gather`. The German hotel receipt writes decimals with commas ("333,50"), yet the total arrived as the number 333.5. `model_dump()` turned each `Expense` into a dict, and `csv.DictWriter` wrote one row per receipt, with the header only when the file is new. Open `expenses.csv` in Excel or Google Sheets to see the result.' }
                @{ t = 'callout'; kind = 'warn'; title = 'Running it twice adds the rows twice'; lines = @(
                    'The script appends to `expenses.csv`, so every run adds three more rows. In a real app, skip receipts that are already in the file, for example by keeping the file name as a key, or delete `expenses.csv` before running again.'
                ) }
                @{ t = 'callout'; kind = 'idea'; title = 'End of Section 9'; lines = @(
                    'Your agents now read images, PDFs, audio and video, and think before they answer. Section 10 is about reliability: handling errors, retries, rate limits and costs, and keeping a human in the loop.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. One receipt, then the whole folder (Prompt #155 creates expenses.csv)
python course_code\s09_multimodal\p154_receipt_to_expense.py
python course_code\s09_multimodal\p155_expenses_csv.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`UnexpectedModelBehavior: Exceeded maximum retries`', 'The model kept breaking a rule, such as the currency pattern. Make the field description clearer (lecture 29).')
                    ,@('Rows appear twice in `expenses.csv`', 'You ran the script twice. Delete the file and run once.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Photograph a real receipt with your phone, put it in `files/receipts/` and run Prompt #155 again.'
                    '**2.** Add the travel policy PDF of Prompt #149 to the prompt and a field `policy_issue: str | None`. Does the agent notice the beer on the hotel bill?'
                    '**3.** Convert every total to euros with a tool that calls the Frankfurter API from Prompt #133.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'A receipt photo plus an output type gives a validated record.'
                    'Field descriptions and constraints guide the model and check its answer.'
                    '`gather` reads many files at once; `model_dump()` plus `csv.DictWriter` saves them.'
                ) }
            )
        }

        @{
            n = 76
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Real agents fail: a model cannot produce a valid answer, a provider rejects a request, a key is wrong. Pydantic AI turns these problems into a few exception classes you can catch. Two matter most: `UnexpectedModelBehavior` when the model did not do what the run needed, and `ModelHTTPError` when the provider answered with an error. When something goes wrong, `capture_run_messages` shows you exactly what happened.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #156: an output check that can never pass, and the error it ends with.'
                    'Prompt #157: a wrong model name and a wrong API key, caught as `ModelHTTPError`.'
                    'Prompt #158: the messages of the failed run, captured for debugging.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'What is UnexpectedModelBehavior in Pydantic AI, when is it raised, and how do I catch it?'
                   label = 'course_code/s10_reliability/p156_unexpected_model_behavior.py'
                   code = @'
from pydantic import BaseModel
from pydantic_ai import Agent, ModelRetry, UnexpectedModelBehavior

ORDERS = {"ORD-55120": "shipped", "ORD-55121": "in the warehouse"}  # A-1001 is not here


class OrderStatus(BaseModel):
    order_id: str
    status: str


agent = Agent("anthropic:claude-haiku-5-5", output_type=OrderStatus)


@agent.output_validator
def known_order(order: OrderStatus) -> OrderStatus:
    print(f"  checking {order.order_id!r}")
    if order.order_id not in ORDERS:
        raise ModelRetry(f"Order {order.order_id!r} does not exist.")  # ask the model to try again
    return order


try:
    print(agent.run_sync("Where is my order A-1001?").output)
except UnexpectedModelBehavior as e:  # the model could not produce a valid answer in time
    print(f"{type(e).__name__}: {e}")
'@
                   run = 'Where is my order A-1001? (A-1001 is not in ORDERS)'
                   output = @'
  checking 'A-1001'
  checking 'A-1001'
UnexpectedModelBehavior: Exceeded maximum output retries (1)
'@ }
                @{ t = 'p'; x = 'The validator rejected `A-1001` because it is not in `ORDERS`. The model was asked to try again, but it had no better order ID to give, so it answered `A-1001` a second time. By default an agent allows **one** output retry, so the run stopped with `UnexpectedModelBehavior: Exceeded maximum output retries (1)`. Without the `try`, the script would crash with a traceback; with it, your app can show a friendly message instead.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I catch provider errors such as a wrong model name or a wrong API key in Pydantic AI with ModelHTTPError?'
                   label = 'course_code/s10_reliability/p157_model_http_error.py'
                   code = @'
from pydantic_ai import Agent, ModelHTTPError
from pydantic_ai.models.anthropic import AnthropicModel
from pydantic_ai.providers.anthropic import AnthropicProvider

agents = {
    "wrong model name": Agent("anthropic:claude-haiku-9-9"),
    "wrong API key": Agent(AnthropicModel("claude-haiku-5-5", provider=AnthropicProvider(api_key="sk-ant-wrong"))),
    "all correct": Agent("anthropic:claude-haiku-5-5"),
}

for label, agent in agents.items():
    try:
        print(f"{label:<17} OK: {agent.run_sync('Say hi in three words.').output}")
    except ModelHTTPError as e:  # the provider answered with an HTTP error status
        print(f"{label:<17} {type(e).__name__}  status={e.status_code}  model={e.model_name}")
        print(f"{'':<17} provider says: {e.body['error']['message']}")  # the response body, as a dict
'@
                   run = 'Say hi in three words. (wrong model name, wrong API key, all correct)'
                   output = @'
wrong model name  ModelNotFoundError  status=404  model=claude-haiku-9-9
                  provider says: model: claude-haiku-9-9
wrong API key     ModelAuthenticationError  status=401  model=claude-haiku-5-5
                  provider says: invalid x-api-key
all correct       OK: Hello there, friend!
'@ }
                @{ t = 'p'; x = 'Both failures were caught by one `except ModelHTTPError`, but each has its own class: `ModelNotFoundError` (404) and `ModelAuthenticationError` (401). The error keeps the HTTP status, the model name and the providers response body as a dict, so you can log it or decide what to do. The third agent shows that nothing is wrong with the code itself.' }
                @{ t = 'table'; widths = @(3400, 1200, 4426); rows = @(
                    ,@('Class', 'Status', 'Meaning')
                    ,@('`ModelAuthenticationError`', '401', 'Wrong or missing API key')
                    ,@('`ModelNotFoundError`', '404', 'No such model, or no access to it')
                    ,@('`ModelRequestRejectedError`', '400', 'The request is invalid, for example unsupported content')
                    ,@('`ModelRateLimitError`', '429', 'Too many requests: wait and retry (lecture 78)')
                    ,@('`ModelServerError`', '5xx', 'A problem on the providers side: retry, or fall back (lecture 79)')
                ) }

                @{ t = 'prompt'; k = 3
                   learn = 'How do I see the messages of a Pydantic AI run that failed with an exception? Show capture_run_messages.'
                   label = 'course_code/s10_reliability/p158_capture_run_messages.py'
                   code = @'
from pydantic import BaseModel
from pydantic_ai import Agent, ModelRetry, UnexpectedModelBehavior, capture_run_messages

ORDERS = {"ORD-55120": "shipped", "ORD-55121": "in the warehouse"}


class OrderStatus(BaseModel):
    order_id: str
    status: str


agent = Agent("anthropic:claude-haiku-5-5", output_type=OrderStatus)


@agent.output_validator
def known_order(order: OrderStatus) -> OrderStatus:
    if order.order_id not in ORDERS:
        raise ModelRetry(f"Order {order.order_id!r} does not exist.")
    return order


with capture_run_messages() as messages:  # filled in while the run happens, even if it fails
    try:
        agent.run_sync("Where is my order A-1001?")
    except UnexpectedModelBehavior as e:
        print(f"run failed: {e}\n")

for i, msg in enumerate(messages, 1):  # every message of the run, up to the failure
    for part in msg.parts:
        if part.part_kind == "tool-call":
            detail = f"{part.tool_name}({part.args_as_dict()})"
        elif part.part_kind == "retry-feedback":
            detail = f"{part.content}  <- your validator's ModelRetry"
        else:
            detail = str(part.content)[:60]
        print(f"{i}. {type(msg).__name__:<14} {part.part_kind:<15} {detail}")
'@
                   run = 'The failing run of Prompt #156'
                   output = @'
run failed: Exceeded maximum output retries (1)

1. ModelRequest   user-prompt     Where is my order A-1001?
2. ModelResponse  text            {"order_id": "A-1001", "status": "Unable to look up order st
3. ModelRequest   retry-feedback  Order 'A-1001' does not exist.  <- your validator's ModelRetry
4. ModelResponse  text            {"order_id": "A-1001", "status": "Order A-1001 does not exis
'@ }
                @{ t = 'p'; x = '`capture_run_messages()` fills the list while the run happens, so it still holds the messages after an exception. They explain the failure: the model answered honestly that it could not find the order, the validators `ModelRetry` came back as a `retry-feedback` part, and the second answer was the same. The model behaved well; the design was the problem, because no answer could ever pass the check.' }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Run the three scripts
python course_code\s10_reliability\p156_unexpected_model_behavior.py
python course_code\s10_reliability\p157_model_http_error.py
python course_code\s10_reliability\p158_capture_run_messages.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`ModelNotFoundError ... Did you mean anthropic:claude-haiku-5-5?`', 'A typo in the model name. The error suggests the closest known name.')
                    ,@('`ModelAuthenticationError: status_code: 401`', 'Check the API key in `.env`, and that `load_dotenv()` runs before the agent is created.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #156, add "A-1001" to `ORDERS`. What does the run return now?'
                    '**2.** In Prompt #157, catch `ModelAuthenticationError` separately and print "Check your API key".'
                    '**3.** In Prompt #158, also print `msg.timestamp` for each message.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`UnexpectedModelBehavior`: the model could not give the run what it needed.'
                    '`ModelHTTPError` and its subclasses: the provider answered with an error status.'
                    '`capture_run_messages` shows what happened in a failed run.'
                ) }
            )
        }

        @{
            n = 77
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'A retry gives the model another chance. When a tool raises `ModelRetry`, or the output fails validation, Pydantic AI sends the problem back to the model and lets it try again, until a **retry budget** runs out. The budget is 1 by default. `retries=` on the agent sets it: an `int` for tools and output together, or a dict such as `{"output": 3}` for each one separately.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #159: a flaky warehouse tool, with 1 and with 3 retries.'
                    'Prompt #160: an output check that rejects names that are too long.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do agent-level retries work in Pydantic AI? Show a flaky tool that raises ModelRetry, with retries=1 and retries=3.'
                   label = 'course_code/s10_reliability/p159_agent_retries.py'
                   code = @'
from pydantic_ai import Agent, ModelRetry, RunContext, UnexpectedModelBehavior

calls = 0


def stock_level(ctx: RunContext, item_id: int) -> int:
    """Units of an item in the warehouse."""
    global calls
    calls += 1
    print(f"  attempt {ctx.retry + 1} of stock_level({item_id})")  # ctx.retry: retries so far
    if calls % 3 != 0:  # the first two calls of every three fail
        raise ModelRetry("The warehouse API timed out. Please try again.")
    return 17


for retries in [1, 3]:
    calls = 0
    agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one sentence. If a tool fails, call it again.",
                  tools=[stock_level], retries=retries)  # retries: per tool, and for the output
    print(f"retries={retries}")
    try:
        print("  ->", agent.run_sync("What's the stock level of item 42?").output)
    except UnexpectedModelBehavior as e:
        print("  ->", e)
'@
                   run = 'Whats the stock level of item 42? (the tool fails twice, then works)'
                   output = @'
retries=1
  attempt 1 of stock_level(42)
  attempt 2 of stock_level(42)
  -> Tool 'stock_level' exceeded max retries count of 1. Consider raising the retry limit, or see the docs on tool retries: https://pydantic.dev/docs/ai/tools-toolsets/tools-advanced/#tool-retries
retries=3
  attempt 1 of stock_level(42)
  attempt 2 of stock_level(42)
  attempt 3 of stock_level(42)
  -> Item 42 has 17 units in stock.
'@ }
                @{ t = 'p'; x = 'With `retries=1`, the tool failed twice: the first failure used the one retry, the second ended the run with `Tool stock_level exceeded max retries count of 1`. With `retries=3`, the third attempt worked and the agent answered. `ctx.retry` tells the tool which attempt it is on. Note the instructions: without "If a tool fails, call it again", Haiku gave up after the first failure and asked the user whether to try again. The model decides whether to call a tool again; the budget only sets the maximum.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I give a Pydantic AI agent more output retries, so it can fix an answer that fails validation?'
                   label = 'course_code/s10_reliability/p160_output_retries.py'
                   code = @'
from pydantic import BaseModel
from pydantic_ai import Agent, ModelRetry
from pydantic_ai.messages import is_retry


class ShopName(BaseModel):
    name: str


# retries={"output": 3}: up to 3 extra tries when the output is rejected (tools keep the default of 1)
agent = Agent("anthropic:claude-haiku-5-5", output_type=ShopName, retries={"output": 3},
              instructions="Suggest long, descriptive names.")  # a bad instruction: names get too long


@agent.output_validator
def fits_the_sign(shop: ShopName) -> ShopName:
    if len(shop.name) > 12:
        raise ModelRetry(f"{shop.name!r} has {len(shop.name)} characters; the sign fits 12.")
    return shop


result = agent.run_sync("Suggest a name for a coffee shop next to a library.")

for msg in result.all_messages():
    for part in msg.parts:
        if is_retry(part):  # a rejection Pydantic AI sent back to the model
            print(f"  rejected: {part.content}")
print("final name:", result.output.name, "| requests:", result.usage.requests)
'@
                   run = 'Suggest a name for a coffee shop next to a library. (the sign fits 12 characters)'
                   output = @'
  rejected: 'The Quiet Page Coffee House & Reading Nook, Where Espresso Meets Chapter and Verse' has 82 characters; the sign fits 12.
  rejected: 'The Bookmark Brew: A Cozy Espresso Bar and Reading Room Beside the Public Library, Serving Hand-Pulled Lattes, Fresh Pastries, and Quiet Corners for Readers and Writers' has 168 characters; the sign fits 12.
final name: The Bookmark | requests: 3
'@ }
                @{ t = 'p'; x = 'The instructions asked for long names, so the first two answers (82 and 168 characters) were rejected. Each rejection went back to the model with the reason, and the third answer, "The Bookmark", has exactly 12 characters. That took 3 requests, the first answer plus 2 retries, inside the budget of `retries={"output": 3}`. With the default budget of 1, this run would have failed.' }
                @{ t = 'table'; widths = @(3700, 5326); rows = @(
                    ,@('Setting', 'Effect')
                    ,@('`Agent(..., retries=3)`', 'Tools and output: 3 retries each')
                    ,@('`Agent(..., retries={"output": 3})`', 'Only the output budget; tools keep 1')
                    ,@('`@agent.tool_plain(retries=5)`', 'A budget for one tool')
                    ,@('`agent.run_sync(..., retries={"tools": 2})`', 'A budget for one run')
                ) }
                @{ t = 'callout'; kind = 'warn'; title = 'output_retries is gone'; lines = @(
                    'Older tutorials write `Agent(..., output_retries=3)`. In this version that raises `TypeError: Agent.__init__() got an unexpected keyword argument output_retries`. Use `retries={"output": 3}`.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Both scripts make several requests on purpose
python course_code\s10_reliability\p159_agent_retries.py
python course_code\s10_reliability\p160_output_retries.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`exceeded max retries count of 1`', 'Raise the budget with `retries=`, or fix the reason the tool keeps failing.')
                    ,@('`Exceeded maximum output retries`', 'Raise `retries={"output": N}`, or make the instructions and the checks agree.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #159, remove "If a tool fails, call it again." from the instructions. What does the agent do now?'
                    '**2.** In Prompt #160, change the instructions to "Suggest short names." How many requests are needed now?'
                    '**3.** Give `stock_level` its own budget with `@agent.tool(retries=5)` and set the agent to `retries=1`.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Retries give the model another chance after `ModelRetry` or a validation error.'
                    'The default budget is 1; set it with `retries=` as an `int` or a dict.'
                    'Every retry is another request: retries cost tokens and time.'
                ) }
            )
        }

        @{
            n = 78
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Lecture 77 retried the **models** mistakes. This lecture retries **network** problems: a provider that answers `429 Too Many Requests` or `503 Service Unavailable`. These retries happen below the agent, in the HTTP client: the request is simply sent again after a pause, and the agent never notices. The provider SDKs do this by default; a retrying transport gives you full control, including respecting the `Retry-After` header.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #161: the SDKs own retries absorb two rate-limit errors.'
                    'Prompt #162: a retrying transport that waits exactly as long as `Retry-After` says.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How does Pydantic AI retry requests that fail with 429 rate limit errors? How do I change the number of retries?'
                   label = 'course_code/s10_reliability/p161_rate_limit_retries.py'
                   code = @'
import time

import httpx2
from pydantic_ai import Agent, ModelRateLimitError
from pydantic_ai.models.anthropic import AnthropicModel
from pydantic_ai.providers.anthropic import AnthropicProvider

start = time.perf_counter()


class BusyServer(httpx2.AsyncBaseTransport):
    """Answers the first `fail` requests with 429 Too Many Requests, then lets requests through."""

    def __init__(self, fail: int):
        self.fail, self.real = fail, httpx2.AsyncHTTPTransport()

    async def handle_async_request(self, request: httpx2.Request) -> httpx2.Response:
        if self.fail > 0:
            self.fail -= 1
            print(f"  {time.perf_counter() - start:4.1f}s  429 Too Many Requests")
            return httpx2.Response(429, json={"type": "error", "error": {
                "type": "rate_limit_error", "message": "Simulated rate limit"}})
        print(f"  {time.perf_counter() - start:4.1f}s  request sent to Anthropic")
        return await self.real.handle_async_request(request)


def make_agent(fail: int) -> Agent:
    provider = AnthropicProvider(http_client=httpx2.AsyncClient(transport=BusyServer(fail)))
    return Agent(AnthropicModel("claude-haiku-5-5", provider=provider))


for max_retries in [2, 0]:  # 2 is the SDK's default
    start = time.perf_counter()
    print(f"max_retries={max_retries}")
    try:
        result = make_agent(fail=2).run_sync("Say hello in one short sentence.",
                                             model_settings={"max_retries": max_retries})
        print("  ->", result.output)
    except ModelRateLimitError as e:
        print(f"  -> {type(e).__name__}: status {e.status_code}")
'@
                   run = 'Say hello in one short sentence. (the first two requests get a 429)'
                   output = @'
max_retries=2
   0.1s  429 Too Many Requests
   0.5s  429 Too Many Requests
   1.5s  request sent to Anthropic
  -> Hello, nice to meet you!
max_retries=0
   0.0s  429 Too Many Requests
  -> ModelRateLimitError: status 429
'@ }
                @{ t = 'p'; x = 'A real rate limit is hard to trigger on purpose, so `BusyServer`, a small transport, answers the first two requests with `429` itself and lets the third one through to Anthropic. With the default `max_retries=2`, the Anthropic SDK waited a moment (0.4 s, then 1 s), tried again and succeeded: the agent saw nothing but the answer. With `max_retries=0`, the first 429 reached your code as `ModelRateLimitError`.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I make Pydantic AI respect the Retry-After header when a provider rate-limits my requests? Show AsyncHTTPX2TenacityTransport with wait_retry_after.'
                   label = 'course_code/s10_reliability/p162_retry_after.py'
                   code = @'
import time

import httpx2
from pydantic_ai import Agent
from pydantic_ai.models.anthropic import AnthropicModel
from pydantic_ai.providers.anthropic import AnthropicProvider
from pydantic_ai.retries import AsyncHTTPX2TenacityTransport, RetryConfig, wait_retry_after
from tenacity import retry_if_exception_type, stop_after_attempt

start = time.perf_counter()


class BusyServer(httpx2.AsyncBaseTransport):
    """Answers the first `fail` requests with 429 and a Retry-After header, then lets requests through."""

    def __init__(self, fail: int):
        self.fail, self.real = fail, httpx2.AsyncHTTPTransport()

    async def handle_async_request(self, request: httpx2.Request) -> httpx2.Response:
        if self.fail > 0:
            self.fail -= 1
            print(f"  {time.perf_counter() - start:4.1f}s  429, Retry-After: 3")
            return httpx2.Response(429, headers={"retry-after": "3"}, json={"type": "error", "error": {
                "type": "rate_limit_error", "message": "Simulated rate limit"}})
        print(f"  {time.perf_counter() - start:4.1f}s  request sent to Anthropic")
        return await self.real.handle_async_request(request)


transport = AsyncHTTPX2TenacityTransport(
    RetryConfig(
        retry=retry_if_exception_type(httpx2.HTTPStatusError),  # retry on HTTP error statuses...
        wait=wait_retry_after(max_wait=60),  # ...waiting as long as Retry-After says (at most 60 s)
        stop=stop_after_attempt(5),  # ...and give up after 5 attempts
        reraise=True,
    ),
    wrapped=BusyServer(fail=2),
    validate_response=lambda r: r.raise_for_status() if r.status_code == 429 else None,
)
provider = AnthropicProvider(http_client=httpx2.AsyncClient(transport=transport))
agent = Agent(AnthropicModel("claude-haiku-5-5", provider=provider),
              model_settings={"max_retries": 0})  # the transport does the retrying, not the SDK

result = agent.run_sync("Say hello in one short sentence.")
print(f"  {time.perf_counter() - start:4.1f}s  answer: {result.output}")
'@
                   run = 'Say hello in one short sentence. (two 429s with Retry-After: 3)'
                   output = @'
   0.1s  429, Retry-After: 3
   3.2s  429, Retry-After: 3
   6.2s  request sent to Anthropic
   6.9s  answer: Hello, how are you today?
'@ }
                @{ t = 'p'; x = 'This time the 429 responses carried `Retry-After: 3`, the providers way of saying "come back in 3 seconds". `wait_retry_after` read the header and waited exactly 3 seconds before each new attempt; without the header it would use exponential backoff. `stop_after_attempt(5)` caps the attempts. The SDKs own retries are off (`max_retries: 0`) so that only one layer retries.' }
                @{ t = 'table'; widths = @(2700, 6326); rows = @(
                    ,@('Piece', 'Role')
                    ,@('`AsyncHTTPX2TenacityTransport`', 'Sends each request, and retries it following the `RetryConfig`')
                    ,@('`validate_response`', 'Turns a response you want to retry (here 429) into an exception')
                    ,@('`retry_if_exception_type(...)`', 'Which exceptions to retry')
                    ,@('`wait_retry_after(max_wait=60)`', 'Wait as long as `Retry-After` says, at most 60 s')
                    ,@('`stop_after_attempt(5)`', 'Give up after 5 attempts')
                ) }
                @{ t = 'callout'; kind = 'warn'; title = 'Retry in one layer'; lines = @(
                    'Retries multiply: 2 SDK retries inside 5 transport attempts can send the same request 15 times. Choose one layer, the SDKs `max_retries` for simple cases or a transport for full control, and turn the other off.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env; the 429s are simulated)
.venv\Scripts\Activate.ps1

# 2. Prompt #162 waits about 6 seconds on purpose
python course_code\s10_reliability\p161_rate_limit_retries.py
python course_code\s10_reliability\p162_retry_after.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`ModuleNotFoundError: No module named tenacity`', 'Run `pip install "pydantic-ai-slim[retries]"`.')
                    ,@('The run waits for minutes', 'The server sent a long `Retry-After`. Lower `max_wait` and handle the error yourself.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #161, make `BusyServer` fail 3 times with `max_retries=2`. What happens?'
                    '**2.** In Prompt #162, remove the `retry-after` header. How long are the pauses now?'
                    '**3.** Add `before_sleep=lambda s: print("retrying...")` to the `RetryConfig`.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Network errors such as 429 and 503 are retried in the HTTP layer, below the agent.'
                    'The SDKs retry twice by default; `max_retries` in model settings changes it.'
                    'A tenacity transport with `wait_retry_after` respects the providers `Retry-After`.'
                ) }
            )
        }

        @{
            n = 79
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Even with retries, a provider can be down for minutes. A `FallbackModel` holds a list of models: it uses the first one, and when that one fails, it moves on to the next. Your agent keeps answering, through another provider if needed. With `fallback_on` you choose which problems count as a failure.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #163: Claude is "down", so OpenAI answers.'
                    'Prompt #164: fall back only on temporary errors, or when an answer is cut off.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I use FallbackModel in Pydantic AI to switch to another provider when the first one fails?'
                   label = 'course_code/s10_reliability/p163_fallback_model.py'
                   code = @'
from pydantic_ai import Agent
from pydantic_ai.models.anthropic import AnthropicModel
from pydantic_ai.models.fallback import FallbackModel
from pydantic_ai.providers.anthropic import AnthropicProvider

# To simulate an outage, the first model gets a wrong key: every request to it fails
broken_claude = AnthropicModel("claude-haiku-5-5", provider=AnthropicProvider(api_key="sk-ant-wrong"))

model = FallbackModel(broken_claude, "openai:gpt-5.6-luna")  # try in order, move on when one fails
agent = Agent(model, instructions="Answer in one sentence.")

result = agent.run_sync("What is the capital of Australia?")
print(result.output)
print("answered by:", result.response.model_name)  # the failed attempt leaves no trace in the history
'@
                   run = 'What is the capital of Australia? (Claude has a wrong API key)'
                   output = @'
The capital of Australia is Canberra.
answered by: gpt-5.6-luna
'@ }
                @{ t = 'p'; x = 'To simulate an outage, the Claude model got a wrong API key. Its request failed with a 401, so the `FallbackModel` sent the same request to OpenAI, which answered. Nothing in the agent changed: a `FallbackModel` is used wherever a model is. The history records only the successful response. If every model fails, you get a `FallbackExceptionGroup` with all the errors.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I choose which errors make a Pydantic AI FallbackModel switch to the next model, with fallback_on?'
                   label = 'course_code/s10_reliability/p164_fallback_on.py'
                   code = @'
from pydantic_ai import Agent, ModelHTTPError, ModelRateLimitError, OutputTokenLimitExceeded
from pydantic_ai.exceptions import ModelUnavailableError
from pydantic_ai.models.anthropic import AnthropicModel
from pydantic_ai.models.fallback import FallbackModel
from pydantic_ai.providers.anthropic import AnthropicProvider

question = "List the planets of the solar system with one fact about each."

# 1. Fall back only on temporary problems. A wrong API key is our bug: we want to see it, not hide it
broken_claude = AnthropicModel("claude-haiku-5-5", provider=AnthropicProvider(api_key="sk-ant-wrong"))
only_temporary = FallbackModel(broken_claude, "openai:gpt-5.6-luna",
                               fallback_on=(ModelRateLimitError, ModelUnavailableError))
try:
    Agent(only_temporary).run_sync(question)
except ModelHTTPError as e:
    print(f"1. no fallback: {type(e).__name__} (status {e.status_code})")

# 2. Also fall back when an answer is cut off by the token limit
short_claude = AnthropicModel("claude-haiku-5-5", settings={"max_tokens": 40})  # far too short
with_cutoff = FallbackModel(short_claude, "openai:gpt-5.6-luna",
                            fallback_on=(ModelRateLimitError, ModelUnavailableError, OutputTokenLimitExceeded))
result = Agent(with_cutoff).run_sync(question)
print(f"2. answered by {result.response.model_name}: {len(result.output)} characters, "
      f"finish reason {result.response.finish_reason!r}")
'@
                   run = 'List the planets of the solar system with one fact about each.'
                   output = @'
1. no fallback: ModelAuthenticationError (status 401)
2. answered by gpt-5.6-luna: 589 characters, finish reason 'stop'
'@ }
                @{ t = 'p'; x = 'By default, any `ModelAPIError` triggers a fallback, even a wrong API key, which is a bug you would rather see. In case 1, `fallback_on` lists only temporary problems, so the 401 was raised as `ModelAuthenticationError`. In case 2, the Claude model was limited to 40 output tokens (settings on one model), its answer was cut off, and `OutputTokenLimitExceeded` in `fallback_on` sent the request to OpenAI, which finished it.' }
                @{ t = 'table'; widths = @(3300, 5726); rows = @(
                    ,@('`fallback_on=`', 'Falls back when')
                    ,@('(default)', 'Any `ModelAPIError`: rate limits, server errors, wrong keys...')
                    ,@('`(ModelRateLimitError, ModelUnavailableError)`', 'Only temporary problems')
                    ,@('`OutputTokenLimitExceeded`', 'A response was cut off by the token limit')
                    ,@('A function `(exc) -> bool`', 'Your own rule')
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (ANTHROPIC_API_KEY and OPENAI_API_KEY are read from .env)
.venv\Scripts\Activate.ps1

# 2. Both scripts need OPENAI_API_KEY as the fallback
python course_code\s10_reliability\p163_fallback_model.py
python course_code\s10_reliability\p164_fallback_on.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`FallbackExceptionGroup`', 'Every model failed. Print the group: it holds one error per model.')
                    ,@('A fallback hides a bug', 'Leave errors such as `ModelAuthenticationError` out of `fallback_on`.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Give both models in Prompt #163 a wrong key and print the `FallbackExceptionGroup`.'
                    '**2.** Add a third model to Prompt #163: `"anthropic:claude-sonnet-5-5"`. Which one answers?'
                    '**3.** In Prompt #164, write `fallback_on=lambda e: isinstance(e, ModelHTTPError) and e.status_code >= 500`.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'A `FallbackModel` tries its models in order until one works.'
                    'By default any API error falls back; narrow it with `fallback_on`.'
                    'Combine it with HTTP retries: retry a little, then fall back.'
                ) }
            )
        }

        @{
            n = 80
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'An agent that loops can make many requests and spend real money. `UsageLimits` sets hard limits for one run: requests, tool calls, input, output or total tokens, even cost. When a limit is reached, the run stops with `UsageLimitExceeded`. Every run already has one limit: at most 50 requests.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #165: a dice game stopped after 4 requests.'
                    'Prompt #166: output, input and total token limits, and when each is checked.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I limit the number of model requests in a Pydantic AI run with UsageLimits(request_limit=...)?'
                   label = 'course_code/s10_reliability/p165_request_limit.py'
                   code = @'
import random

from pydantic_ai import Agent, UsageLimitExceeded, UsageLimits

agent = Agent("anthropic:claude-haiku-5-5", instructions="Roll one die at a time.")
random.seed(3)  # the same rolls every time, so the run is repeatable


@agent.tool_plain
def roll_die() -> int:
    """Roll one six-sided die."""
    value = random.randint(1, 6)
    print(f"  rolled {value}")
    return value


try:
    result = agent.run_sync("Roll the die until you get a six.",
                            usage_limits=UsageLimits(request_limit=4))  # default: 50
    print(result.output)
except UsageLimitExceeded as e:
    print(f"stopped: {str(e).split('.')[0]}")
'@
                   run = 'Roll the die until you get a six.'
                   output = @'
  rolled 2
  rolled 5
  rolled 5
  rolled 2
stopped: The next request would exceed the request_limit of 4
'@ }
                @{ t = 'p'; x = 'Each roll needed a model request, and no six came up in four rolls (`random.seed(3)` makes the rolls repeatable). Before sending the fifth request, Pydantic AI checked the limit and stopped the run. The check happens **before** the request, so the stopped request cost nothing. The default limit of 50 is a safety net; set a lower one for agents that should finish in a few steps.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I limit tokens in a Pydantic AI run with UsageLimits? What is the difference between input, output and total token limits?'
                   label = 'course_code/s10_reliability/p166_token_limits.py'
                   code = @'
from pydantic_ai import Agent, UsageLimitExceeded, UsageLimits, capture_run_messages

agent = Agent("anthropic:claude-haiku-5-5")
prompt = "Write a 1000-word story about a lighthouse keeper."
long_prompt = "Summarize this report in one sentence:\n" + "Sales grew in every region. " * 400

tests = [
    ("output_tokens_limit=300", prompt, UsageLimits(output_tokens_limit=300)),
    ("input_tokens_limit=500, checked before sending", long_prompt,
     UsageLimits(input_tokens_limit=500, count_tokens_before_request=True)),
    ("total_tokens_limit=5000", prompt, UsageLimits(total_tokens_limit=5000)),
]

for label, text, limits in tests:
    with capture_run_messages() as messages:
        try:
            result = agent.run_sync(text, usage_limits=limits)
            print(f"{label}\n  OK: {result.usage.total_tokens} tokens, ${result.usage.cost:.5f}")
        except UsageLimitExceeded as e:
            responses = sum(1 for m in messages if m.kind == "response")
            print(f"{label}\n  stopped: {str(e).split('.')[0]} (responses received: {responses})")
'@
                   run = 'Write a 1000-word story about a lighthouse keeper. (three kinds of limits)'
                   output = @'
output_tokens_limit=300
  stopped: Exceeded the output_tokens_limit of 300 (output_tokens=2198) (responses received: 1)
input_tokens_limit=500, checked before sending
  stopped: The next request would exceed the input_tokens_limit of 500 (input_tokens=3621) (responses received: 0)
total_tokens_limit=5000
  OK: 3413 tokens, $0.00170
'@ }
                @{ t = 'p'; x = 'Token limits are checked at different moments. The output limit is checked **after** the response: the model had already written 2,198 tokens when the run stopped, and you pay for them. To stop a model while it writes, use the `max_tokens` setting. With `count_tokens_before_request=True`, the input limit is checked **before** sending: the provider counted 3,621 tokens and no response was ever requested. The total limit of 5,000 was not reached, so that run finished normally.' }
                @{ t = 'table'; widths = @(3300, 5726); rows = @(
                    ,@('`UsageLimits(...)`', 'Stops the run when')
                    ,@('`request_limit=4`', 'The next request would be number 5 (default limit: 50)')
                    ,@('`tool_calls_limit=10`', 'The model asks for more than 10 tool calls')
                    ,@('`input_tokens_limit`, `output_tokens_limit`, `total_tokens_limit`', 'The runs tokens pass the limit')
                    ,@('`cost_limit=Decimal("0.05")`', 'The runs estimated cost passes the limit')
                    ,@('`count_tokens_before_request=True`', 'Check input tokens before sending, not after')
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Prompt #166 writes a long story once (a fraction of a cent)
python course_code\s10_reliability\p165_request_limit.py
python course_code\s10_reliability\p166_token_limits.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`UsageLimitExceeded: The next request would exceed the request_limit of 50`', 'The agent loops. Check its tools and instructions, or raise the limit on purpose.')
                    ,@('You paid for tokens after the limit', 'Output limits are checked after a response. Also set `max_tokens` in the model settings.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #165, change the seed until the agent gets a six within the limit.'
                    '**2.** Add `UsageLimits(cost_limit=Decimal("0.001"))` to the story in Prompt #166.'
                    '**3.** Pass the same `usage_limits` to every run of the chat loop from lecture 58.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`UsageLimits` caps requests, tool calls, tokens and cost for one run.'
                    'Request limits are checked before sending; output limits after the response.'
                    'Every run has a default limit of 50 requests.'
                ) }
            )
        }

        @{
            n = 81
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Some actions should never happen without a human: deleting files, sending money, emailing customers. Mark such a tool with `requires_approval=True` (or raise `ApprovalRequired` inside it), add `DeferredToolRequests` to the output type, and the run **pauses** instead of running the tool. Your app asks a person, then resumes the run with their decisions.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #167: a delete tool that only runs with approval.'
                    'Prompt #168: refunds that need approval only above 100 EUR.'
                    'Prompt #169: a manager approves or rejects in the terminal, and the run resumes.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I make a Pydantic AI tool require human approval before it runs, with requires_approval=True?'
                   label = 'course_code/s10_reliability/p167_requires_approval.py'
                   code = @'
from pydantic_ai import Agent, DeferredToolRequests

# DeferredToolRequests in the output type: the run may end with "waiting for approval"
agent = Agent("anthropic:claude-haiku-5-5", output_type=[str, DeferredToolRequests])


@agent.tool_plain(requires_approval=True)  # never runs without a yes from a human
def delete_file(path: str) -> str:
    """Delete a file."""
    print(f"  !!! deleting {path}")
    return f"{path} deleted"


result = agent.run_sync("Clean up: delete the files old_report.pdf and notes.txt.")

print("output type:", type(result.output).__name__)
if isinstance(result.output, DeferredToolRequests):
    for call in result.output.approvals:  # the calls the model wants to make, not yet run
        print(f"  waiting for approval: {call.tool_name}({call.args_as_dict()})  id={call.tool_call_id[:12]}")
'@
                   run = 'Clean up: delete the files old_report.pdf and notes.txt.'
                   output = @'
output type: DeferredToolRequests
  waiting for approval: delete_file({'path': 'old_report.pdf'})  id=toolu_013xE1
  waiting for approval: delete_file({'path': 'notes.txt'})  id=toolu_01EBaH
'@ }
                @{ t = 'p'; x = 'The model asked to delete both files, but `delete_file` never ran: the line "!!! deleting" does not appear. Instead, the run ended early and its output was a `DeferredToolRequests` whose `approvals` list holds the two pending calls, with their arguments and IDs. `DeferredToolRequests` must be one of the output types; that is how the agent can say "I am waiting for approval".' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I require approval for a Pydantic AI tool only in some cases, with ApprovalRequired, and read the DeferredToolRequests output?'
                   label = 'course_code/s10_reliability/p168_conditional_approval.py'
                   code = @'
from pydantic_ai import Agent, ApprovalRequired, DeferredToolRequests, RunContext

agent = Agent("anthropic:claude-haiku-5-5", output_type=[str, DeferredToolRequests])


@agent.tool
def refund(ctx: RunContext, order_id: str, amount_eur: float) -> str:
    """Refund an amount to the customer of an order."""
    if amount_eur > 100 and not ctx.tool_call_approved:  # big refunds need a manager
        raise ApprovalRequired(metadata={"reason": f"{amount_eur:.0f} EUR is over the 100 EUR limit"})
    print(f"  refunded {amount_eur:.2f} EUR for {order_id}")
    return f"Refunded {amount_eur:.2f} EUR for {order_id}"


result = agent.run_sync("Refund 25 EUR for order A-17 and 480 EUR for order B-90.")

requests = result.output
assert isinstance(requests, DeferredToolRequests)
for call in requests.approvals:
    args = requests.validated_args[call.tool_call_id]  # the arguments the tool will receive
    print(f"needs approval: refund({args})  because {requests.metadata[call.tool_call_id]['reason']}")
'@
                   run = 'Refund 25 EUR for order A-17 and 480 EUR for order B-90.'
                   output = @'
  refunded 25.00 EUR for A-17
needs approval: refund({'order_id': 'B-90', 'amount_eur': 480.0})  because 480 EUR is over the 100 EUR limit
'@ }
                @{ t = 'p'; x = 'The tool decides for itself: 25 EUR is below the limit, so that refund ran at once. For 480 EUR it raised `ApprovalRequired` with a reason in its metadata, so only that call waits. `validated_args` holds exactly the arguments the tool will receive if someone approves, which is what an approver should see.' }

                @{ t = 'prompt'; k = 3
                   learn = 'How do I resume a Pydantic AI run after a human approves or denies the tool calls, with DeferredToolResults and ToolDenied?'
                   label = 'course_code/s10_reliability/p169_resume_after_approval.py'
                   code = @'
from pydantic_ai import (Agent, ApprovalRequired, DeferredToolRequests, DeferredToolResults, RunContext,
                         ToolDenied)

agent = Agent("anthropic:claude-haiku-5-5", output_type=[str, DeferredToolRequests],
              instructions="Report what was refunded and what was not, in one sentence.")


@agent.tool
def refund(ctx: RunContext, order_id: str, amount_eur: float) -> str:
    """Refund an amount to the customer of an order."""
    if amount_eur > 100 and not ctx.tool_call_approved:
        raise ApprovalRequired()
    print(f"  refunded {amount_eur:.2f} EUR for {order_id}")
    return f"Refunded {amount_eur:.2f} EUR for {order_id}"


result = agent.run_sync("Refund 25 EUR for order A-17, 480 EUR for B-90 and 150 EUR for C-31.")

while isinstance(result.output, DeferredToolRequests):  # the run paused: ask a human
    decisions = DeferredToolResults()
    for call in result.output.approvals:
        args = result.output.validated_args[call.tool_call_id]
        answer = input(f"Approve refund of {args['amount_eur']:.0f} EUR for {args['order_id']}? [y/n] ")
        decisions.approvals[call.tool_call_id] = (
            True if answer.strip().lower() == "y" else ToolDenied("The manager rejected this refund."))
    # Resume: the same history plus the decisions. No new prompt
    result = agent.run_sync(message_history=result.all_messages(), deferred_tool_results=decisions)

print("final answer:", result.output)
'@
                   run = 'Refund 25 EUR for A-17, 480 EUR for B-90 and 150 EUR for C-31. (manager: y, n)'
                   output = @'
  refunded 25.00 EUR for A-17
Approve refund of 480 EUR for B-90? [y/n] y
Approve refund of 150 EUR for C-31? [y/n] n
  refunded 480.00 EUR for B-90
final answer: Refunded 25 EUR for order A-17 and 480 EUR for order B-90, but the 150 EUR refund for order C-31 was rejected by a manager and was not processed.
'@ }
                @{ t = 'p'; x = 'Two refunds needed approval. The manager approved B-90 and rejected C-31; `True` approves, `ToolDenied(message)` rejects and tells the model why. The second `run_sync` has no prompt: it continues the same history with `deferred_tool_results`. Only then did the approved refund run, and the final answer reports all three outcomes. The `while` loop handles a resumed run that pauses again.' }
                @{ t = 'callout'; kind = 'tip'; title = 'Approvals can take days'; lines = @(
                    'Between the two runs, nothing has to stay in memory. Save `result.all_messages()` (lectures 59 and 60) and the pending calls, show them in a web page or a Slack message, and resume when someone answers.'
                ) }
                @{ t = 'callout'; kind = 'idea'; title = 'End of Section 10'; lines = @(
                    'Your agents now handle errors, retry wisely, fall back to another provider, respect a budget and ask before risky actions. Section 11 combines several agents and controls complex flows with graphs.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Prompt #169 asks you to type y or n for each refund
python course_code\s10_reliability\p167_requires_approval.py
python course_code\s10_reliability\p168_conditional_approval.py
python course_code\s10_reliability\p169_resume_after_approval.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('The tool runs without approval', 'Check `requires_approval=True`, or that `ApprovalRequired` is raised before the action.')
                    ,@('An error that the output type needs `DeferredToolRequests`', 'Use `output_type=[str, DeferredToolRequests]`.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #167, approve `notes.txt` and deny `old_report.pdf` with a reason.'
                    '**2.** In Prompt #169, show the approver the reason from `metadata`, as in Prompt #168.'
                    '**3.** Save the messages of Prompt #169 to JSON before asking, and resume from the file in a second script.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`requires_approval=True` or `ApprovalRequired` pauses a run before a tool runs.'
                    'The paused run returns `DeferredToolRequests` with the pending calls.'
                    'Resume with `message_history` plus `DeferredToolResults`: `True` or `ToolDenied`.'
                ) }
            )
        }

        @{
            n = 82
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'So far, every program had one agent. Some jobs are too varied for one: different instructions, different tools, different models, work that can run in parallel. Then a team of agents is clearer and often cheaper. But more agents also mean more requests, more cost and more places for mistakes. This lecture gives you a checklist to decide, and the rest of the section shows the patterns to build a team.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #170: an advisor agent applies the checklist to three app ideas.'
                    'The four patterns of this section: delegation, hand-off, routing and graphs.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'When should I split a Pydantic AI application into several agents instead of one? Give me a checklist and apply it to some app ideas.'
                   label = 'course_code/s11_multi_agent/p170_one_or_several.py'
                   code = @'
from typing import Literal

from pydantic import BaseModel, Field
from pydantic_ai import Agent

CHECKLIST = """Split into several agents only if at least one of these is true:
1. The jobs need very different instructions or personalities.
2. The jobs need different models (a cheap one for easy steps, a strong one for hard ones).
3. One agent would need more than about 10 tools.
4. Parts of the work can run in parallel.
5. Each part must be tested or improved on its own.
Otherwise, keep one agent: it is simpler, faster and cheaper."""


class Advice(BaseModel):
    verdict: Literal["one agent", "several agents"]
    checklist_items: list[int] = Field(description="Numbers of the checklist items that apply")
    agents: list[str] = Field(description="Name of each agent you suggest, with its job in a few words")


advisor = Agent("anthropic:claude-haiku-5-5", output_type=Advice, instructions=CHECKLIST)

IDEAS = [
    "A bot that answers questions about our 20-page employee handbook.",
    "A support desk that must handle billing, technical problems and sales questions, each with its own tools.",
    "A tool that researches a topic on the web from several angles and writes a long report.",
]

for idea in IDEAS:
    advice = advisor.run_sync(idea).output
    print(f"> {idea}\n  {advice.verdict}  (checklist items: {advice.checklist_items or 'none'})")
    for agent in advice.agents:
        print(f"    - {agent}")
'@
                   run = 'Three app ideas, each checked against the checklist'
                   output = @'
> A bot that answers questions about our 20-page employee handbook.
  one agent  (checklist items: none)
    - Handbook Q&A agent: answers employee questions using only the content of the 20-page employee handbook and says when the handbook doesn't cover a question
> A support desk that must handle billing, technical problems and sales questions, each with its own tools.
  several agents  (checklist items: [1, 3, 5])
    - Triage agent: reads each incoming message and routes it to billing, technical, or sales
    - Billing agent: handles invoices, payments, refunds, and subscription changes using billing tools
    - Technical support agent: diagnoses and resolves product problems using technical diagnostic tools
    - Sales agent: answers pre-sale questions about plans, pricing, and features using sales and catalog tools
> A tool that researches a topic on the web from several angles and writes a long report.
  several agents  (checklist items: [1, 2, 4, 5])
    - Planner: breaks the topic into several research angles and search queries
    - Researcher (one per angle, run in parallel): searches the web, reads sources, and returns cited notes for its angle
    - Fact checker: verifies key claims across the notes and flags conflicts or weak sources
    - Report writer: combines the verified notes into a long, structured report with citations
'@ }
                @{ t = 'p'; x = 'The handbook bot needs one agent: one job, one set of instructions, no tools to speak of. The support desk matches items 1, 3 and 5: three very different jobs, each with its own tools. The research tool matches four items, including 2 (a cheap model to plan, a strong one to write) and 4 (research several angles in parallel). You will build that research team in lecture 89.' }
                @{ t = 'table'; widths = @(2300, 3500, 3226); rows = @(
                    ,@('Pattern', 'How it works', 'Lecture')
                    ,@('Delegation', 'An agent calls another agent inside a tool', '83, 84')
                    ,@('Programmatic hand-off', 'Your code runs agent A, then agent B', '85')
                    ,@('Router', 'One agent chooses which specialist answers', '86')
                    ,@('Graph', 'Nodes and edges control a longer workflow', '87, 88')
                ) }
                @{ t = 'callout'; kind = 'tip'; title = 'Start with one agent'; lines = @(
                    'Most apps should start with a single agent and split only when the checklist says so. A second agent is easy to add later; a team that is too complex is hard to debug.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Run the advisor
python course_code\s11_multi_agent\p170_one_or_several.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('The advisor always says "several agents"', 'Make the checklist in the instructions stricter, or give it examples of "one agent" cases.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Describe an app idea of your own and run the advisor on it.'
                    '**2.** Add a sixth checklist item, such as "Parts need different permissions", and run again.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'One agent is simpler, faster and cheaper; split only for a clear reason.'
                    'Reasons to split: different instructions, models or tools, parallel work, separate testing.'
                    'Four patterns: delegation, hand-off, routing and graphs.'
                ) }
            )
        }

        @{
            n = 83
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    '**Delegation** is the simplest team: an agent calls another agent from inside a tool. The parent stays in charge of the conversation; the delegate is a specialist with its own instructions, and maybe its own model and tools. To the parent, the delegate looks like any other tool.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #171: a planner asks a food expert agent for a restaurant.'
                    'Prompt #172: the food expert returns validated `Restaurant` objects.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I call one Pydantic AI agent from inside a tool of another agent (agent delegation)?'
                   label = 'course_code/s11_multi_agent/p171_agent_as_tool.py'
                   code = @'
from pydantic_ai import Agent

# The delegate: a specialist with its own instructions
food_expert = Agent("anthropic:claude-haiku-5-5",
                    instructions="You are a local food critic. Recommend exactly one restaurant, in one sentence.")

# The parent: plans the evening and asks the specialist when it needs food advice
planner = Agent("anthropic:claude-haiku-5-5",
                instructions="Plan short evenings out in three sentences. Use the food expert for restaurants.")


@planner.tool_plain
async def ask_food_expert(city: str, wishes: str) -> str:
    """Ask a local food expert for one restaurant in a city."""
    print(f"  [planner -> food_expert] {city}: {wishes}")
    result = await food_expert.run(f"A restaurant in {city}. Wishes: {wishes}")  # always await inside tools
    print(f"  [food_expert -> planner] {result.output}")
    return result.output


result = planner.run_sync("Plan an evening in Porto: one sight and where to eat. I love seafood.")
print(result.output)
print("planner requests:", result.usage.requests)  # the expert's request is not counted here (lecture 84)
'@
                   run = 'Plan an evening in Porto: one sight and where to eat. I love seafood.'
                   output = @'
  [planner -> food_expert] Porto: I love seafood. Please recommend one restaurant for dinner in Porto that is known for excellent seafood, ideally near the Ribeira or city centre.
  [food_expert -> planner] For a seafood dinner near the Ribeira, try **Taberna dos Mercadores** on Rua dos Mercadores in the Baixa, where the fresh fish and grilled catches are a good match for your tastes, though I'd check its current hours and book ahead, since I can't confirm today's details.
Start with a sunset walk along the Ribeira riverfront and across the Dom Luís I Bridge, where you can see the Douro and the port lodges of Vila Nova de Gaia. For dinner, go to Taberna dos Mercadores on Rua dos Mercadores in the Baixa, which the food expert recommends for fresh fish and grilled catches. Check its current hours and book ahead, since I couldn't confirm today's details.
planner requests: 2
'@ }
                @{ t = 'p'; x = 'The planner decided it needed food advice and called `ask_food_expert`; the tool ran the food expert and returned its answer, which the planner used in its plan. Delegating tools must be `async def` and use `await food_expert.run(...)`, never `run_sync`, because the parent run is already inside an event loop. Note "planner requests: 2": the food experts request is not counted in the planners usage. Lecture 84 fixes that.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I get structured output from a delegate agent in Pydantic AI and return it to the parent agent?'
                   label = 'course_code/s11_multi_agent/p172_structured_delegate.py'
                   code = @'
from pydantic import BaseModel
from pydantic_ai import Agent


class Restaurant(BaseModel):
    name: str
    neighbourhood: str
    price_level: int  # 1 (cheap) to 4 (expensive)
    good_for_groups: bool


food_expert = Agent("anthropic:claude-haiku-5-5", output_type=list[Restaurant],
                    instructions="You are a Lisbon food critic. Suggest real places.")
planner = Agent("anthropic:claude-haiku-5-5",
                instructions="Help plan group dinners. Answer in at most four sentences.")


@planner.tool_plain
async def find_restaurants(request: str) -> list[Restaurant]:
    """Find restaurants that match a request."""
    restaurants = (await food_expert.run(request)).output  # validated Restaurant objects
    for r in restaurants:
        print(f"  {r.name:<28} {r.neighbourhood:<14} {'€' * r.price_level:<4} groups: {r.good_for_groups}")
    return restaurants  # the parent receives them as JSON


result = planner.run_sync("Three vegetarian restaurants for a group of 8 in Lisbon, please.")
print(result.output)
'@
                   run = 'Three vegetarian restaurants for a group of 8 in Lisbon, please.'
                   output = @'
  Cantinho Vegetariano         Baixa          €    groups: True
  Prato Verde                  Príncipe Real  €€   groups: True
  Happy Season                 Chiado         €€   groups: True
Here are three vegetarian restaurants in Lisbon that are listed as good for groups:

1. **Cantinho Vegetariano** (Baixa), price level 1
2. **Prato Verde** (Príncipe Real), price level 2
3. **Happy Season** (Chiado), price level 2

The listings don't confirm capacity for 8, so call ahead to check availability and whether they take group bookings.
'@ }
                @{ t = 'p'; x = 'The food expert has `output_type=list[Restaurant]`, so the tool receives validated objects it can print, filter or store. Returning them sends them to the planner as JSON, which it turned into a friendly answer. The planner even pointed out what the data could not confirm (capacity for 8). Structured output between agents keeps each agents job clear and the data reliable.' }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Run both scripts
python course_code\s11_multi_agent\p171_agent_as_tool.py
python course_code\s11_multi_agent\p172_structured_delegate.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`RuntimeError: ... event loop is already running`', 'You used `run_sync` inside a tool. Make the tool `async def` and `await delegate.run(...)`.')
                    ,@('The parent never calls the delegate', 'Mention the delegate in the parents instructions and give the tool a clear docstring.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Give the food expert a different model, such as `anthropic:claude-sonnet-5-5`.'
                    '**2.** In Prompt #172, filter the list in the tool so only `good_for_groups` restaurants reach the planner.'
                    '**3.** Add a second delegate, a "sights expert", and see which tools the planner calls.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Delegation: an agent inside an `async` tool of another agent.'
                    'The parent keeps control; the delegate is a specialist.'
                    'Structured output from the delegate keeps the data between agents reliable.'
                ) }
            )
        }

        @{
            n = 84
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Two agents, but one job: the costs and the limits should be counted together, and the delegate often needs the same dependencies as the parent. Pass `usage=ctx.usage` and the delegate adds its requests and tokens to the parents usage, so usage limits cover the whole team. Pass `deps=ctx.deps` and the delegate sees the same user, database or HTTP client.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #173: the same run with and without `usage=ctx.usage`.'
                    'Prompt #174: a user profile shared with the delegate through `deps`.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I count the usage of a delegate agent in the parent run in Pydantic AI, with usage=ctx.usage?'
                   label = 'course_code/s11_multi_agent/p173_shared_usage.py'
                   code = @'
from pydantic_ai import Agent, RunContext, UsageLimitExceeded, UsageLimits

food_expert = Agent("anthropic:claude-haiku-5-5",
                    instructions="You are a local food critic. Recommend exactly one restaurant, in one sentence.")
planner = Agent("anthropic:claude-haiku-5-5",
                instructions="Plan short evenings out in three sentences. Use the food expert for restaurants.")
share_usage = False


@planner.tool
async def ask_food_expert(ctx: RunContext, city: str, wishes: str) -> str:
    """Ask a local food expert for one restaurant in a city."""
    if share_usage:
        result = await food_expert.run(f"{city}: {wishes}", usage=ctx.usage)  # add to the parent's usage
    else:
        result = await food_expert.run(f"{city}: {wishes}")  # separate usage: invisible to the parent
    return result.output


question = "Plan an evening in Porto: one sight and where to eat. I love seafood."
for share_usage in [False, True]:
    u = planner.run_sync(question).usage
    print(f"usage=ctx.usage {'on ' if share_usage else 'off'}: {u.requests} requests, "
          f"{u.total_tokens} tokens, ${u.cost:.5f}")

# With shared usage, one limit covers the whole team
try:
    planner.run_sync(question, usage_limits=UsageLimits(request_limit=2))
except UsageLimitExceeded as e:
    print("limit of 2 requests for the whole team:", str(e).split(".")[0])
'@
                   run = 'The Porto evening of Prompt #171, with and without shared usage'
                   output = @'
usage=ctx.usage off: 2 requests, 1708 tokens, $0.00037
usage=ctx.usage on : 3 requests, 2511 tokens, $0.00074
limit of 2 requests for the whole team: The next request would exceed the request_limit of 2
'@ }
                @{ t = 'p'; x = 'Without `usage=ctx.usage`, the planner reported 2 requests and a cost that left out the food expert. With it, the report shows the true total: 3 requests and about twice the tokens. Shared usage also means shared limits: with `request_limit=2` for the whole team, the run stopped because the delegates request would have been the third.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I pass dependencies from a parent agent to a delegate agent in Pydantic AI?'
                   label = 'course_code/s11_multi_agent/p174_shared_deps.py'
                   code = @'
from dataclasses import dataclass

from pydantic_ai import Agent, RunContext


@dataclass
class User:
    name: str
    city: str
    diet: str
    budget_eur: int


food_expert = Agent("anthropic:claude-haiku-5-5", deps_type=User,
                    instructions="Recommend exactly one real restaurant, in one sentence.")


@food_expert.instructions
def user_profile(ctx: RunContext[User]) -> str:  # the delegate reads the same deps
    u = ctx.deps
    return f"The diner is in {u.city}, eats {u.diet} food, and spends at most {u.budget_eur} EUR per person."


planner = Agent("anthropic:claude-haiku-5-5", deps_type=User,
                instructions="Answer in two sentences. Use the food expert for restaurants; "
                         "it already knows the diner's city, diet and budget.")


@planner.tool
async def ask_food_expert(ctx: RunContext[User], wishes: str) -> str:
    """Ask a local food expert for one restaurant."""
    result = await food_expert.run(wishes, deps=ctx.deps, usage=ctx.usage)  # same user, same usage
    return result.output


for user in [User("Ana", "Seville", "vegan", 25), User("Ben", "Edinburgh", "any", 80)]:
    result = planner.run_sync("Where should we eat tonight?", deps=user)
    print(f"{user.name}: {result.output}\n")
'@
                   run = 'Where should we eat tonight? (for Ana and for Ben)'
                   output = @'
Ana: I'd suggest **Teresa Vegana** in Seville, a plant-based restaurant that should come in around 25 EUR per person. Please check its current hours and prices before you go, since I couldn't confirm them.

Ben: The food expert recommends **Ondine** in Edinburgh's New Town, a seafood restaurant where a full meal with a drink should come to under 80 EUR per person. I haven't checked its current hours or availability, so you may want to book ahead for tonight.
'@ }
                @{ t = 'p'; x = 'The question was the same, but each user got a different answer: a vegan place in Seville for Ana, a seafood restaurant in Edinburgh for Ben. The planner passed `deps=ctx.deps` to the food expert, whose dynamic instructions (lecture 21) read the profile. In a first version, the planner did not know that the expert had the profile and told Ana that she "never mentioned" being vegan; one sentence in its instructions fixed that. Each agent only knows what you tell it.' }
                @{ t = 'callout'; kind = 'warn'; title = 'Delegates need compatible deps'; lines = @(
                    'The delegates `deps_type` must accept what the parent passes: the same type, or a part of it, such as `deps=ctx.deps.http_client`.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Run both scripts
python course_code\s11_multi_agent\p173_shared_usage.py
python course_code\s11_multi_agent\p174_shared_deps.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('The parents usage looks too small', 'Pass `usage=ctx.usage` to every delegate run.')
                    ,@('`AttributeError` on `ctx.deps` in the delegate', 'Pass `deps=ctx.deps` (or the part it needs) to `delegate.run`.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #173, set `request_limit=3`. Does the run finish now?'
                    '**2.** Add a field `allergies: list[str]` to `User` and use it in the food experts instructions.'
                    '**3.** Give the delegate a tool that reads `ctx.deps`, instead of dynamic instructions.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`usage=ctx.usage` counts the delegates requests and tokens in the parent run.'
                    'Shared usage means usage limits apply to the whole team.'
                    '`deps=ctx.deps` gives the delegate the same dependencies.'
                ) }
            )
        }

        @{
            n = 85
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'In a **programmatic hand-off**, no agent calls another: your Python code runs agent A, looks at its result, and decides what agent B should do. You keep full control of the order, and you can put plain `if` statements, database lookups or human checks between the agents. You can even pass the whole conversation from one agent to the next.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #175: an extractor turns an email into a `Ticket`; your code picks the writers task.'
                    'Prompt #176: a receptionist hands a guests conversation over to a concierge.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I run one Pydantic AI agent after another in my own code, using the first agents structured output to decide what the second does?'
                   label = 'course_code/s11_multi_agent/p175_hand_off.py'
                   code = @'
from typing import Literal

from pydantic import BaseModel
from pydantic_ai import Agent


class Ticket(BaseModel):
    customer: str
    product: str
    problem: str
    mood: Literal["calm", "annoyed", "angry"]
    wants_refund: bool


extractor = Agent("anthropic:claude-haiku-5-5", output_type=Ticket)  # agent A: reads
writer = Agent("anthropic:claude-haiku-5-5",  # agent B: writes
               instructions="Write a short, kind reply (max 60 words). Match the tone to the customer's mood.")

email = """Hi, this is Jonas Weber. The coffee grinder I bought last month (GrindMaster 200)
stopped working after two weeks. Honestly I'm fed up, I want my money back. Jonas"""

ticket = extractor.run_sync(email).output
print("Ticket:", ticket)

# Your code decides what happens next: here, a rule instead of a model
if ticket.wants_refund and ticket.mood != "calm":
    task = f"Apologise and confirm a full refund. Ticket: {ticket.model_dump_json()}"
else:
    task = f"Offer troubleshooting help. Ticket: {ticket.model_dump_json()}"

print("\nReply:", writer.run_sync(task).output)
'@
                   run = 'A customer email about a broken coffee grinder'
                   output = @'
Ticket: customer='Jonas Weber' product='GrindMaster 200 coffee grinder' problem='The coffee grinder stopped working after two weeks of use.' mood='annoyed' wants_refund=True

Reply: Dear Jonas,

I'm truly sorry the GrindMaster 200 stopped working after just two weeks. That's frustrating, and I understand your annoyance. I've confirmed a full refund for your order, and you should see it within 5-7 business days.

Kind regards,
Customer Support
'@ }
                @{ t = 'p'; x = 'Agent A only reads: it turned an informal email into a `Ticket` with the mood and the refund wish. The decision between "refund" and "troubleshooting" was made by a plain `if`, not by a model: cheap, fast and easy to test. Agent B only writes, with a task built from the ticket. Each agent has one small job, and the business rule lives in your code where you can see it.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I pass the message history from one Pydantic AI agent to another, so the second agent continues the same conversation?'
                   label = 'course_code/s11_multi_agent/p176_pass_history.py'
                   code = @'
from pydantic_ai import Agent

receptionist = Agent("anthropic:claude-haiku-5-5",
                     instructions="You are a hotel receptionist. Answer in one sentence.")
concierge = Agent("anthropic:claude-haiku-5-5",
                  instructions="You are the hotel concierge, expert in local tours. Answer in two sentences.")

history = []
for question in ["Hi, I'm Priya, room 412. I'm here until Sunday with my two kids.",
                 "Can someone help me book a boat tour?"]:
    result = receptionist.run_sync(question, message_history=history)
    history = result.all_messages()
    print(f"guest:        {question}\nreceptionist: {result.output}\n")

# Hand-off: the concierge continues the SAME conversation, with its own instructions
question = "Which tour would you suggest for us, and on which day?"
result = concierge.run_sync(question, message_history=history)
print(f"guest:        {question}\nconcierge:    {result.output}")
'@
                   run = 'A hotel guest talks to the receptionist, then to the concierge'
                   output = @'
guest:        Hi, I'm Priya, room 412. I'm here until Sunday with my two kids.
receptionist: Welcome, Priya, and thank you for staying with us in room 412 until Sunday; please let us know if there's anything we can do to make your stay with the kids more comfortable.

guest:        Can someone help me book a boat tour?
receptionist: I'd be happy to help you arrange a boat tour, Priya; I can connect you with our concierge desk, who can check availability and book one for you and your children.

guest:        Which tour would you suggest for us, and on which day?
concierge:    For a family with kids, a short harbor or sunset cruise is usually a good choice because it's relaxed and not too long. Which day works best for you, and how old are your children? Our concierge desk can check what's running and book it once you've decided.
'@ }
                @{ t = 'p'; x = 'The concierge got `message_history=history` from the receptionists runs, so it knew about the guests two kids without being told again, and suggested a family-friendly tour. It answered with **its own** instructions: instructions are not stored in the history and sent again (lecture 20), so each agent brings its own role. That is the clean way to transfer a chat to a specialist.' }
                @{ t = 'table'; widths = @(2800, 3113, 3113); rows = @(
                    ,@('', 'Delegation', 'Programmatic hand-off')
                    ,@('Who decides the next step', 'The parent agent', 'Your code')
                    ,@('The second agent runs', 'Inside a tool', 'After the first one ends')
                    ,@('Good for', 'Help on a sub-task', 'Fixed pipelines, transfers between roles')
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Run both scripts
python course_code\s11_multi_agent\p175_hand_off.py
python course_code\s11_multi_agent\p176_pass_history.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('The second agent repeats questions already answered', 'Pass `message_history=result.all_messages()` from the first agent.')
                    ,@('The second agent behaves like the first one', 'Use `instructions=`, which each agent applies itself, rather than a `system_prompt`, which stays in the history.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Change the email in Prompt #175 to a calm question. Which branch runs?'
                    '**2.** In Prompt #176, pass only `result.new_messages()` of the last turn. What does the concierge still know?'
                    '**3.** Add a third agent to Prompt #175 that checks the replys tone before it is sent.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Programmatic hand-off: your code runs agent A, then agent B.'
                    'Put business rules between agents in plain Python.'
                    'Pass `message_history` to let a second agent continue the same conversation.'
                ) }
            )
        }

        @{
            n = 86
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'A **router** is a small, cheap agent whose only job is to choose: which team, which specialist, which workflow should handle a request. Its output is a `Literal` of possible routes, so your code can dispatch with a simple dictionary. Each specialist then has short, focused instructions, and you can add a specialist without touching the others.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #177: a router that sends four messages to four teams.'
                    'Prompt #178: the router plus three specialist agents.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I build a router agent in Pydantic AI that classifies a message into a fixed set of routes?'
                   label = 'course_code/s11_multi_agent/p177_router.py'
                   code = @'
from typing import Literal

from pydantic import BaseModel
from pydantic_ai import Agent


class Route(BaseModel):
    team: Literal["billing", "technical", "sales", "human"]
    reason: str


router = Agent("anthropic:claude-haiku-5-5", output_type=Route,
               instructions="Choose the team for a customer message. Use 'human' for complaints, "
                            "threats or anything you are unsure about. Keep the reason under 10 words.")

MESSAGES = [
    "I was charged twice for my subscription this month.",
    "The app crashes when I upload a photo larger than 10 MB.",
    "Do you offer a discount for 50 licences?",
    "This is the third time I write. I'm calling my lawyer.",
]

for message in MESSAGES:
    route = router.run_sync(message).output
    print(f"{route.team:<10} {message}\n           ({route.reason})")
'@
                   run = 'Four customer messages'
                   output = @'
billing    I was charged twice for my subscription this month.
           (Duplicate subscription charge is a billing issue.)
technical  The app crashes when I upload a photo larger than 10 MB.
           (App crashes when uploading large photos; a bug report.)
sales      Do you offer a discount for 50 licences?
           (Customer asking about volume discount for 50 licences.)
human      This is the third time I write. I'm calling my lawyer.
           (Customer threatens legal action after repeated contacts; escalate.)
'@ }
                @{ t = 'p'; x = '`Literal["billing", "technical", "sales", "human"]` means the router can only answer one of four words, validated by Pydantic. The `reason` field makes each decision easy to check in your logs. The fourth message, a legal threat, went to `human` as the instructions asked: a router is a good place for safety rules, because every request passes through it.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I dispatch a message to the right specialist agent after a router agent chooses the route?'
                   label = 'course_code/s11_multi_agent/p178_dispatch.py'
                   code = @'
from typing import Literal

from pydantic import BaseModel
from pydantic_ai import Agent


class Route(BaseModel):
    team: Literal["billing", "technical", "sales"]


router = Agent("anthropic:claude-haiku-5-5", output_type=Route,
               instructions="Choose the team for a customer message.")

SPECIALISTS = {  # each specialist: its own instructions (and could have its own tools and model)
    "billing": Agent("anthropic:claude-haiku-5-5", instructions=(
        "You are in billing. Refunds take 5 working days. Answer in two sentences.")),
    "technical": Agent("anthropic:claude-haiku-5-5", instructions=(
        "You are in tech support. Ask for the app version if it is missing. Answer in two sentences.")),
    "sales": Agent("anthropic:claude-haiku-5-5", instructions=(
        "You are in sales. Volume discounts: 10% from 20 licences, 20% from 50. Answer in two sentences.")),
}


def handle(message: str) -> str:
    team = router.run_sync(message).output.team  # 1. decide
    answer = SPECIALISTS[team].run_sync(message).output  # 2. dispatch
    return f"[{team}] {answer}"


for message in ["I was charged twice for my subscription this month.",
                "The app crashes when I upload a big photo.",
                "Do you offer a discount for 50 licences?"]:
    print(f"> {message}\n  {handle(message)}\n")
'@
                   run = 'Three customer messages, routed and answered'
                   output = @'
> I was charged twice for my subscription this month.
  [billing] I'm sorry you were charged twice for your subscription this month. Refunds for duplicate charges take 5 working days to process, so the extra payment should be returned within that time.

> The app crashes when I upload a big photo.
  [technical] I'm sorry the app is crashing during uploads. Could you tell me which app version you're using (found under Settings > About, or in the app store listing) and what device and OS you're on?

> Do you offer a discount for 50 licences?
  [sales] Yes, we offer a 20% discount for orders of 50 licences or more. Orders of 20 or more licences receive a 10% discount.
'@ }
                @{ t = 'p'; x = '`handle()` is two lines: the router decides, then `SPECIALISTS[team]` answers. Each specialist knows only its own facts: billing knows the refund time, sales knows the discount levels, tech support asks for the app version. Because the dictionary keys are the same words as the `Literal`, a route without a specialist is impossible.' }
                @{ t = 'callout'; kind = 'tip'; title = 'Keep the router cheap'; lines = @(
                    'The router runs on every request, so use a small, fast model and short instructions. Spend the money on the specialists that write the answers.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Run both scripts
python course_code\s11_multi_agent\p177_router.py
python course_code\s11_multi_agent\p178_dispatch.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`KeyError` in `SPECIALISTS[team]`', 'The `Literal` has a route without an agent. Add the agent, or remove the route.')
                    ,@('Messages go to the wrong team', 'Describe each team in the routers instructions, with one example each.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Add a "returns" team to both the `Literal` and the `SPECIALISTS` dictionary.'
                    '**2.** Print `result.usage` for the router and for the specialist. Which costs more?'
                    '**3.** Make the router return a list of teams, for messages that need two of them.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'A router agent returns a route as a `Literal`.'
                    'A dictionary maps each route to a specialist agent.'
                    'Use a small, cheap model for the router.'
                ) }
            )
        }

        @{
            n = 87
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'When a workflow has many steps, loops and branches, writing it as a chain of `if`s gets messy. **pydantic-graph**, the library that runs Pydantic AIs own agent loop, lets you write each step as a **node**: a dataclass with a `run` method that returns the next node, or `End` with the result. The return types define the edges, so the graph can even draw itself. This lecture uses no model at all, to show the mechanics.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #179: an order workflow with three nodes and two ways to end.'
                    'Prompt #180: the same graph drawn as a diagram and run step by step.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I build a graph with pydantic-graph? Show BaseNode subclasses that return the next node or End.'
                   label = 'course_code/s11_multi_agent/p179_nodes_and_end.py'
                   code = @'
from __future__ import annotations

from dataclasses import dataclass

from pydantic_graph import BaseNode, End, GraphBuilder, GraphRunContext

STOCK = {"lamp": 3, "sofa": 0}


@dataclass
class CheckStock(BaseNode[None, None, str]):  # a node is a dataclass with a run() method
    item: str

    async def run(self, ctx: GraphRunContext) -> TakePayment | End[str]:  # the return type = the edges
        print(f"  CheckStock({self.item!r})")
        if STOCK.get(self.item, 0) > 0:
            return TakePayment(self.item)
        return End(f"sorry, no {self.item} in stock")  # End stops the graph with a result


@dataclass
class TakePayment(BaseNode[None, None, str]):
    item: str

    async def run(self, ctx: GraphRunContext) -> Ship:
        print(f"  TakePayment({self.item!r})")
        return Ship(self.item)


@dataclass
class Ship(BaseNode[None, None, str]):
    item: str

    async def run(self, ctx: GraphRunContext) -> End[str]:
        print(f"  Ship({self.item!r})")
        return End(f"{self.item} shipped")


builder = GraphBuilder(input_type=CheckStock, output_type=str)
builder.add_reachable(CheckStock)  # finds TakePayment and Ship from the return types
builder.add(builder.edge_from(builder.start_node).to(CheckStock))  # the graph starts at CheckStock
graph = builder.build()

for item in ["lamp", "sofa"]:
    print(f"order: {item}")
    print("result:", graph.run_sync(inputs=CheckStock(item)))
'@
                   run = 'No model call: order a lamp (in stock) and a sofa (out of stock)'
                   output = @'
order: lamp
  CheckStock('lamp')
  TakePayment('lamp')
  Ship('lamp')
result: lamp shipped
order: sofa
  CheckStock('sofa')
result: sorry, no sofa in stock
'@ }
                @{ t = 'p'; x = 'Each node is a dataclass: its fields are the data it needs. `CheckStock.run` returns either `TakePayment` or `End`, and its return type says exactly that: `TakePayment | End[str]`. `GraphBuilder` reads those types: `add_reachable(CheckStock)` finds every node that can be reached from `CheckStock`, and `edge_from(start_node).to(CheckStock)` sets the entry point. The lamp went through three nodes; the sofa ended at the first.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I run a pydantic-graph graph step by step, and draw it as a Mermaid diagram?'
                   label = 'course_code/s11_multi_agent/p180_running_a_graph.py'
                   code = @'
from __future__ import annotations

import asyncio
from dataclasses import dataclass

from pydantic_graph import BaseNode, End, EndMarker, GraphBuilder, GraphRunContext

STOCK = {"lamp": 3, "sofa": 0}


@dataclass
class CheckStock(BaseNode[None, None, str]):
    item: str

    async def run(self, ctx: GraphRunContext) -> TakePayment | End[str]:
        if STOCK.get(self.item, 0) > 0:
            return TakePayment(self.item)
        return End(f"sorry, no {self.item} in stock")


@dataclass
class TakePayment(BaseNode[None, None, str]):
    item: str

    async def run(self, ctx: GraphRunContext) -> Ship:
        return Ship(self.item)


@dataclass
class Ship(BaseNode[None, None, str]):
    item: str

    async def run(self, ctx: GraphRunContext) -> End[str]:
        return End(f"{self.item} shipped")


builder = GraphBuilder(input_type=CheckStock, output_type=str)
builder.add_reachable(CheckStock)
builder.add(builder.edge_from(builder.start_node).to(CheckStock))
graph = builder.build()

print(graph.render())  # a Mermaid diagram: paste it into mermaid.live to see it


async def main() -> None:
    async with graph.iter(inputs=CheckStock("lamp")) as run:  # one step at a time
        async for event in run:
            if isinstance(event, EndMarker):
                print("end:", event.value)
            else:
                for task in event:  # the node(s) about to run
                    print("next:", task.inputs)


asyncio.run(main())
'@
                   run = 'No model call: the order graph, drawn and run for a lamp'
                   output = @'
stateDiagram-v2
  CheckStock
  state decision <<choice>>
  TakePayment
  Ship

  [*] --> CheckStock
  CheckStock --> decision
  decision --> TakePayment
  decision --> [*]
  TakePayment --> Ship
  Ship --> [*]
next: CheckStock(item='lamp')
next: TakePayment(item='lamp')
next: Ship(item='lamp')
end: lamp shipped
'@ }
                @{ t = 'p'; x = '`graph.render()` returned a Mermaid diagram built from the return types; the `decision` is the branch after `CheckStock`. Paste it into mermaid.live to see the picture. `graph.iter(...)` runs the graph one step at a time, like `agent.iter` in lecture 69: each event lists the node about to run, and the `EndMarker` holds the result. That is where you log progress or stop a run.' }
                @{ t = 'table'; widths = @(2900, 6126); rows = @(
                    ,@('Piece', 'Role')
                    ,@('`BaseNode[State, Deps, Output]`', 'A step; `run()` returns the next node or `End`')
                    ,@('`End(value)`', 'Stops the graph; `value` is the result')
                    ,@('`GraphBuilder(...)`', 'Collects nodes and edges; `build()` makes the graph')
                    ,@('`graph.run_sync(inputs=Node(...))`', 'Runs from the first node to `End`')
                    ,@('`graph.iter(...)`', 'Runs step by step')
                    ,@('`graph.render()`', 'A Mermaid diagram of the graph')
                ) }
                @{ t = 'callout'; kind = 'warn'; title = 'Return types are required'; lines = @(
                    'The graph is built from the return type of each `run` method. Write every possible next node in it, as in `TakePayment | End[str]`; a plain `BaseNode` raises `GraphSetupError`. Add `from __future__ import annotations` so a node can name a class defined below it.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. No API key needed
python course_code\s11_multi_agent\p179_nodes_and_end.py
python course_code\s11_multi_agent\p180_running_a_graph.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`NameError` on a node class', 'Add `from __future__ import annotations` at the top of the file.')
                    ,@('A node is missing from the diagram', 'It is not reachable: check the return types, and the class passed to `add_reachable`.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Add a node `ApplyDiscount` between `TakePayment` and `Ship` for orders over 100 EUR.'
                    '**2.** Paste the diagram of Prompt #180 into mermaid.live.'
                    '**3.** In Prompt #180, stop the run after `TakePayment` with `break`.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'A node is a dataclass with a `run` method that returns the next node or `End`.'
                    'Return types define the edges; `GraphBuilder` reads them.'
                    '`run_sync` runs the whole graph, `iter` runs it step by step, `render` draws it.'
                ) }
            )
        }

        @{
            n = 88
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Real workflows remember things: the drafts so far, the number of attempts, the results of earlier steps. In pydantic-graph that memory is the **state**: one object you create, pass to the run, and every node can read and change through `ctx.state`. Nodes can also run agents, which turns a graph into an agent workflow. And because the state is plain data, you can save it and resume later.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #181: a guessing game that keeps its guesses in the state.'
                    'Prompt #182: a writer agent and a reviewer agent in a loop.'
                    'Prompt #183: a pipeline that crashes, saves its state and resumes.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I use state in a pydantic-graph graph, so all nodes can read and change shared data?'
                   label = 'course_code/s11_multi_agent/p181_graph_state.py'
                   code = @'
from __future__ import annotations

from dataclasses import dataclass, field

from pydantic_graph import BaseNode, End, GraphBuilder, GraphRunContext

SECRET = 37


@dataclass
class Game:  # the state: one object that every node can read and change
    low: int = 1
    high: int = 100
    guesses: list[int] = field(default_factory=list)


@dataclass
class Guess(BaseNode[Game, None, int]):
    async def run(self, ctx: GraphRunContext[Game]) -> Check:
        guess = (ctx.state.low + ctx.state.high) // 2  # halfway between what we know
        ctx.state.guesses.append(guess)
        return Check(guess)


@dataclass
class Check(BaseNode[Game, None, int]):
    guess: int

    async def run(self, ctx: GraphRunContext[Game]) -> Guess | End[int]:
        if self.guess == SECRET:
            return End(len(ctx.state.guesses))
        if self.guess < SECRET:
            ctx.state.low = self.guess + 1
        else:
            ctx.state.high = self.guess - 1
        return Guess()


builder = GraphBuilder(state_type=Game, input_type=Guess, output_type=int)
builder.add_reachable(Guess)
builder.add(builder.edge_from(builder.start_node).to(Guess))
graph = builder.build()

game = Game()
tries = graph.run_sync(state=game, inputs=Guess())  # you create the state and pass it in
print(f"found {SECRET} in {tries} guesses: {game.guesses}")
print("final state:", game)
'@
                   run = 'No model call: guess the number 37 between 1 and 100'
                   output = @'
found 37 in 3 guesses: [50, 25, 37]
final state: Game(low=26, high=49, guesses=[50, 25, 37])
'@ }
                @{ t = 'p'; x = '`Game` is the state: a dataclass created by your code and passed with `state=game`. `Guess` read the current range from `ctx.state`, `Check` narrowed it, and both appended to the same list. After the run, the `game` object you passed in still holds everything: the state is how a graph returns more than one value.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I run Pydantic AI agents inside pydantic-graph nodes, for example a writer and a reviewer in a loop?'
                   label = 'course_code/s11_multi_agent/p182_agent_in_node.py'
                   code = @'
from __future__ import annotations

from dataclasses import dataclass, field

from pydantic import BaseModel
from pydantic_ai import Agent
from pydantic_graph import BaseNode, End, GraphBuilder, GraphRunContext


class Review(BaseModel):
    approved: bool
    feedback: str


writer = Agent("anthropic:claude-haiku-5-5", instructions="Write one slogan. Reply with the slogan only.")
reviewer = Agent("anthropic:claude-haiku-5-5", output_type=Review, instructions=(
    "You are a strict marketing reviewer. Approve a slogan only if it has fewer than 8 words, contains "
    "the word 'Amsterdam' and a word about speed (fast, quick, minutes...). "
    "Give feedback in one short sentence."))


@dataclass
class SloganState:
    brief: str
    drafts: list[str] = field(default_factory=list)


@dataclass
class Write(BaseNode[SloganState, None, str]):
    feedback: str | None = None

    async def run(self, ctx: GraphRunContext[SloganState]) -> ReviewDraft:
        prompt = ctx.state.brief if self.feedback is None else (
            f"{ctx.state.brief}\nYour last slogan: {ctx.state.drafts[-1]}\nFeedback: {self.feedback}")
        slogan = (await writer.run(prompt)).output
        ctx.state.drafts.append(slogan)
        print(f"draft {len(ctx.state.drafts)}: {slogan}")
        return ReviewDraft(slogan)


@dataclass
class ReviewDraft(BaseNode[SloganState, None, str]):
    slogan: str

    async def run(self, ctx: GraphRunContext[SloganState]) -> Write | End[str]:
        review = (await reviewer.run(self.slogan)).output
        print(f"  review: {'approved' if review.approved else 'rejected'}: {review.feedback}")
        if review.approved or len(ctx.state.drafts) >= 4:  # stop after 4 drafts, approved or not
            return End(self.slogan)
        return Write(feedback=review.feedback)


builder = GraphBuilder(state_type=SloganState, input_type=Write, output_type=str)
builder.add_reachable(Write)
builder.add(builder.edge_from(builder.start_node).to(Write))
graph = builder.build()

state = SloganState(brief="A slogan for 'Pedal Fix', a bike repair shop in Amsterdam.")
print("final slogan:", graph.run_sync(state=state, inputs=Write()))
'@
                   run = 'A slogan for Pedal Fix, a bike repair shop in Amsterdam'
                   output = @'
draft 1: Get rolling again, Amsterdam.
  review: rejected: The slogan contains 'Amsterdam' and has fewer than 8 words, but it lacks any word about speed such as fast, quick, or minutes.
draft 2: Fast fixes, back on the road in minutes, Amsterdam.
  review: approved: Approved: it has 7 words, includes 'Amsterdam', and uses speed language with 'Fast' and 'minutes'.
final slogan: Fast fixes, back on the road in minutes, Amsterdam.
'@ }
                @{ t = 'p'; x = '`Write` ran the writer agent; `ReviewDraft` ran the reviewer, whose `Review` output decided the edge: `End` when approved, otherwise back to `Write` with the feedback. The loop stops after 4 drafts in any case, a guard every loop needs. Look closely: the reviewer said the final slogan has 7 words, but it has 9. Models are poor at counting; check measurable rules such as length in Python, and leave the reviewer the judgment.' }

                @{ t = 'prompt'; k = 3
                   learn = 'How do I persist the state of a pydantic-graph run, so a long workflow can resume after a crash?'
                   label = 'course_code/s11_multi_agent/p183_persist_state.py'
                   code = @'
from __future__ import annotations

import asyncio
import json
from dataclasses import asdict, dataclass
from pathlib import Path

from pydantic_ai import Agent
from pydantic_graph import BaseNode, End, EndMarker, GraphBuilder, GraphRunContext

SAVE_FILE = Path(__file__).parent / "pipeline_state.json"
writer = Agent("anthropic:claude-haiku-5-5")


@dataclass
class Article:  # the state: everything the pipeline has produced so far
    topic: str
    outline: str = ""
    draft: str = ""


@dataclass
class MakeOutline(BaseNode[Article, None, str]):
    async def run(self, ctx: GraphRunContext[Article]) -> WriteDraft:
        ctx.state.outline = (await writer.run(f"A 3-point outline about: {ctx.state.topic}. Points only.")).output
        return WriteDraft()


@dataclass
class WriteDraft(BaseNode[Article, None, str]):
    async def run(self, ctx: GraphRunContext[Article]) -> MakeTitle:
        ctx.state.draft = (await writer.run(f"Write 60 words following this outline:\n{ctx.state.outline}")).output
        return MakeTitle()


@dataclass
class MakeTitle(BaseNode[Article, None, str]):
    async def run(self, ctx: GraphRunContext[Article]) -> End[str]:
        title = (await writer.run(f"A title of at most 6 words for:\n{ctx.state.draft}\nTitle only.")).output
        return End(title)


NODES = {cls.__name__: cls for cls in (MakeOutline, WriteDraft, MakeTitle)}
builder = GraphBuilder(state_type=Article, input_type=MakeOutline | WriteDraft | MakeTitle, output_type=str)
builder.add_reachable(MakeOutline)
start = builder.decision()  # the graph can start at ANY node: that is what makes resuming possible
for node_type in NODES.values():
    start = start.branch(builder.match_node(node_type))
builder.add(builder.edge_from(builder.start_node).to(start))
graph = builder.build()


async def run(state: Article, first: BaseNode, crash_after: str | None = None) -> None:
    async with graph.iter(state=state, inputs=first) as graph_run:
        async for event in graph_run:
            if isinstance(event, EndMarker):
                print(f"  done. title: {event.value}")
                SAVE_FILE.unlink(missing_ok=True)
                return
            if event[0].node_id not in NODES:  # skip the start decision: only real nodes are saved
                continue
            next_node = event[0].inputs
            # Save after every step: the state, and the node that runs next
            SAVE_FILE.write_text(json.dumps({"state": asdict(state), "next": type(next_node).__name__}))
            print(f"  saved: next is {type(next_node).__name__}")
            if type(next_node).__name__ == crash_after:
                print("  *** crash! ***")
                return


print("run 1:")
asyncio.run(run(Article(topic="why cities plant trees"), MakeOutline(), crash_after="WriteDraft"))

print("run 2, from the file:")
saved = json.loads(SAVE_FILE.read_text())
state = Article(**saved["state"])
print(f"  outline already done: {state.outline[:60]!r}...")
asyncio.run(run(state, NODES[saved["next"]]()))
'@
                   run = 'A three-step article pipeline about why cities plant trees'
                   output = @'
run 1:
  saved: next is MakeOutline
  saved: next is WriteDraft
  *** crash! ***
run 2, from the file:
  outline already done: '- **Cooling and health:** Tree canopy shades streets and bui'...
  saved: next is WriteDraft
  saved: next is MakeTitle
  done. title: Urban Trees: Cooler, Cleaner, Healthier Cities
'@ }
                @{ t = 'p'; x = 'After every node, the script saved two things to JSON: the state and the name of the node to run next. Run 1 "crashed" before `WriteDraft`. Run 2 loaded the file and started the graph at `WriteDraft`, with the outline already in the state, so the outline was not paid for twice. To start at any node, the graph begins with a decision that has one `match_node` branch per node type. This version of pydantic-graph has no built-in persistence, so saving is your codes job, and it is only a few lines.' }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Prompts #182 and #183 call the model several times
python course_code\s11_multi_agent\p181_graph_state.py
python course_code\s11_multi_agent\p182_agent_in_node.py
python course_code\s11_multi_agent\p183_persist_state.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('The loop never ends', 'Add a counter to the state and a limit, as `len(ctx.state.drafts) >= 4` does.')
                    ,@('`RuntimeError: No branch matched inputs`', 'The graph cannot start at that node. Add a `match_node` branch for it.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #181, change `SECRET` to 1 and count the guesses.'
                    '**2.** In Prompt #182, add a Python check: reject any slogan with 8 or more words before the reviewer sees it.'
                    '**3.** In Prompt #183, crash before `MakeTitle` instead and resume.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'The state is one object shared by all nodes through `ctx.state`.'
                    'Nodes can run agents; their output decides the next node.'
                    'Save the state and the next node after each step to resume later.'
                ) }
            )
        }

        @{
            n = 89
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Time for the section project: a **research team**. A planner splits a question into a few sub-questions; researchers search the web for each one at the same time; a writer turns their findings into a sourced report. Each agent lives in its own file and has one job, and a small orchestrator connects them with one shared usage and one budget.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #184: the planner, with a `ResearchPlan` output.'
                    'Prompt #185: the researcher, with web search and a `Findings` output.'
                    'Prompt #186: the writer, on a stronger model.'
                    'Prompt #187: the orchestrator runs the team.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I build a planner agent in Pydantic AI that splits a research topic into independent questions?'
                   label = 'course_code/s11_multi_agent/p184_planner.py'
                   code = @'
from pydantic import BaseModel, Field
from pydantic_ai import Agent


class ResearchPlan(BaseModel):
    goal: str = Field(description="What the final report must answer, in one sentence")
    questions: list[str] = Field(min_length=2, max_length=3,
                                 description="Independent questions of at most 15 words, each answerable by one web search")


planner = Agent("anthropic:claude-haiku-5-5", output_type=ResearchPlan, instructions=(
    "You plan research for a team. Split the topic into 2 or 3 independent questions "
    "that can be researched at the same time."))

if __name__ == "__main__":  # runs only when you start this file, not when p187 imports it
    plan = planner.run_sync("Is it worth switching from pip to uv for Python projects?").output
    print("goal:", plan.goal)
    for i, q in enumerate(plan.questions, 1):
        print(f"  {i}. {q}")
'@
                   run = 'Is it worth switching from pip to uv for Python projects?'
                   output = @'
goal: Determine whether switching from pip to uv for Python project dependency and environment management is worthwhile, and under what circumstances.
  1. What are uv's speed benefits over pip in benchmarks?
  2. What features does uv offer beyond pip, like lockfiles?
  3. What are known drawbacks or compatibility issues of uv versus pip?
'@ }
                @{ t = 'p'; x = '`ResearchPlan` limits the plan to 2 or 3 questions of at most 15 words. The limit on length matters: in a first version the questions were long, and the researchers sent them almost word for word as search queries. The code under `if __name__ == "__main__":` runs only when you start this file; when Prompt #187 imports `planner`, it does not.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I give a Pydantic AI agent web search, and get its findings with sources as structured output?'
                   label = 'course_code/s11_multi_agent/p185_researcher.py'
                   code = @'
from pydantic import BaseModel, Field
from pydantic_ai import Agent
from pydantic_ai.capabilities import WebSearch


class Findings(BaseModel):
    question: str
    answer: str = Field(description="What the sources say, in at most 3 sentences, with numbers if any")
    sources: list[str] = Field(description="URLs you used")


researcher = Agent("anthropic:claude-sonnet-5-5", output_type=Findings,
                   capabilities=[WebSearch(max_uses=4)],  # the provider searches the web; at most 4 searches
                   instructions="Research the question on the web with short search queries (3 to 6 words). "
                                "Only state what your sources say.")

if __name__ == "__main__":
    result = researcher.run_sync("How much faster is uv than pip when installing packages?")
    f = result.output
    print(f.answer)
    for url in f.sources:
        print("  source:", url)
    print(f"web searches: {result.usage.details.get('web_search_requests', 0)}, cost: ${result.usage.cost:.4f}")
'@
                   run = 'How much faster is uv than pip when installing packages?'
                   output = @'
Astral, uv's developer, claims it is 10–100x faster than pip. Real-world tests vary: Real Python measured JupyterLab installing in 2.618s with uv versus 21.409s with pip (about 8x), and one blog saw 45s versus 3s (15x). Pythonspeed notes that uv is still faster than pip with optimized setups, but by a much smaller margin, and one CI report found only about 10x.
  source: https://realpython.com/uv-vs-pip/
  source: https://pythonspeed.com/articles/faster-pip-installs/
  source: https://www.raulcarini.dev/blog/why-use-uv-over-pip
  source: https://www.kunalganglani.com/blog/uv-vs-pip-python
  source: https://tsv.one/articles/uv-in-production-caveats
web searches: 3, cost: $0.0929
'@ }
                @{ t = 'p'; x = '`WebSearch(max_uses=4)` lets the provider search the web for the agent: no API of your own, and the search results stay on the providers side. Search costs extra (here about 9 cents for 3 searches on Sonnet). We chose Sonnet because in our tests Haiku sometimes sent badly formed search requests that the provider rejected; this is exactly checklist item 2 of lecture 82: the right model for each job. The answer quotes numbers and lists the sources it used.' }

                @{ t = 'prompt'; k = 3
                   learn = 'How do I build a writer agent in Pydantic AI that turns research findings into a short Markdown report?'
                   label = 'course_code/s11_multi_agent/p186_writer.py'
                   code = @'
from pydantic_ai import Agent

# A stronger model for the final text: the team can mix models
writer = Agent("anthropic:claude-sonnet-5-5", instructions=(
    "You write short research reports in Markdown: a title, a 2-sentence answer, one section per finding, "
    "and a 'Sources' list. Use only the findings you are given. Max 200 words."))

if __name__ == "__main__":
    findings = """Goal: Should a small team use SQLite or PostgreSQL for a new internal app?
Finding 1: SQLite needs no server and handles many read-heavy apps well (source: https://sqlite.org/whentouse.html).
Finding 2: PostgreSQL handles many concurrent writers and has more data types (source: https://www.postgresql.org/about/)."""
    print(writer.run_sync(findings).output)
'@
                   run = 'Two hand-written findings about SQLite and PostgreSQL'
                   output = @'
# SQLite vs. PostgreSQL for a New Internal App

**Answer:** A small team building a read-heavy internal app should consider SQLite, since it needs no server and is simple to run. If the app will have many concurrent writers or need richer data types, PostgreSQL is the better fit.

## Finding 1: SQLite is serverless and suits read-heavy apps

SQLite requires no separate database server, and it handles many read-heavy applications well. This lowers setup and maintenance overhead for a small team.

## Finding 2: PostgreSQL supports concurrent writes and richer types

PostgreSQL handles many concurrent writers and offers a wider range of data types. This matters if the app expects heavy simultaneous updates or more complex data.

## Sources

- SQLite, "Appropriate Uses For SQLite": https://sqlite.org/whentouse.html
- PostgreSQL, "About": https://www.postgresql.org/about/
'@ }
                @{ t = 'p'; x = 'The writer is tested here on its own, with two findings written by hand: no planner and no web search needed. Testing each agent alone is one of the main benefits of a team (checklist item 5). It followed the format in its instructions: title, short answer, one section per finding and a sources list.' }

                @{ t = 'prompt'; k = 4
                   learn = 'How do I orchestrate a team of Pydantic AI agents: a planner, parallel researchers with web search, and a writer, with shared usage and limits?'
                   label = 'course_code/s11_multi_agent/p187_research_team.py'
                   code = @'
import asyncio
import time

from pydantic_ai import UsageLimits
from pydantic_ai.usage import RunUsage

from p184_planner import planner  # the three agents from the previous prompts
from p185_researcher import researcher
from p186_writer import writer

TOPIC = "Is it worth switching from pip to uv for Python projects?"


async def main() -> None:
    t0 = time.perf_counter()
    usage = RunUsage()  # one usage object for the whole team
    limits = UsageLimits(request_limit=25)  # and one budget

    plan = (await planner.run(TOPIC, usage=usage, usage_limits=limits)).output
    print(f"[planner] {len(plan.questions)} questions ({time.perf_counter() - t0:.0f}s)")

    # The researchers work at the same time, one per question
    results = await asyncio.gather(*(researcher.run(q, usage=usage, usage_limits=limits) for q in plan.questions))
    findings = [r.output for r in results]
    for f in findings:
        print(f"[researcher] {f.question} -> {len(f.sources)} sources")
    print(f"[researchers] done ({time.perf_counter() - t0:.0f}s)")

    notes = f"Goal: {plan.goal}\n" + "\n".join(
        f"Finding {i}: {f.question} {f.answer} (sources: {', '.join(f.sources)})" for i, f in enumerate(findings, 1))
    report = (await writer.run(notes, usage=usage, usage_limits=limits)).output
    print(f"[writer] done ({time.perf_counter() - t0:.0f}s)\n")

    print(report)
    print(f"\nteam total: {usage.requests} requests, {usage.details.get('web_search_requests', 0)} web searches, "
          f"{usage.total_tokens:,} tokens, ${usage.cost:.4f}")


asyncio.run(main())
'@
                   run = 'Is it worth switching from pip to uv for Python projects?'
                   output = @'
[planner] 3 questions (1s)
[researcher] What are the speed benchmarks of uv versus pip for installs? -> 1 sources
[researcher] Does uv fully support pip workflows, requirements files, and virtual environments? -> 4 sources
[researcher] What are known drawbacks or limitations of uv compared to pip? -> 5 sources
[researchers] done (20s)
[writer] done (27s)

# Is Switching from pip to uv Worth It?

**Answer:** Probably yes for most projects, since uv is much faster in the one benchmark source found and mostly works as a drop-in replacement for pip. Legacy projects and setups that depend on pip-specific config should be tested first, because uv is stricter and not an exact pip clone.

## Speed
One third-party article (pip 24.0 vs uv 0.1.0) reports uv installing pandas in 1.22s vs 2.62s, numpy+scipy+torch in 3.5s vs 14.8s (4.2×), and resolving a 50+ package file in 5.1s vs 28.4s (5.6×). These figures are unverified against Astral's own benchmarks.

## Compatibility and migration effort
`uv pip install`, `uv pip install -r requirements.txt`, `uv pip compile`, and virtual environments all work. Differences that affect migration:
- It ignores pip.conf and PIP_INDEX_URL.
- It supports only some pip options and subcommands.
- It requires a virtual environment by default.
- Compiled requirements files may not be portable across platforms or Python versions.

## Drawbacks
uv's docs say it is stricter than pip and may reject packages pip accepts. It doesn't compile .pyc files by default, requires opt-in for pre-releases, and can resolve differently depending on requirement order. Other write-ups report no .egg support, partial plugin support, trouble with legacy projects, and a larger cache.

## Sources
- https://medium.com/@surendhan10/uv-vs-pip-a-professional-comparison-of-python-package-managers-8af6ab180cb1
- https://docs.astral.sh/uv/pip/compatibility/
- https://docs.astral.sh/uv/pip/environments/
- https://pypi.org/project/uv/0.1.16/
- https://scrapbox.io/nikkie-memos/Compatibility_with_pip_and_pip-tools_(uv_docs)
- https://keyholesoftware.com/uv-python-package-manager-features-setup/
- https://medium.com/@VidhyaES/uv-vs-pip-pythons-newest-package-manager-takes-on-its-oldest-32b88dfe6847
- https://blog.kusho.ai/uv-pip-killer-or-yet-another-package-manager/
- https://www.kunalganglani.com/blog/uv-vs-pip-python

team total: 5 requests, 12 web searches, 107,253 tokens, $0.3643
'@ }
                @{ t = 'p'; x = 'The orchestrator is plain Python: plan, then `asyncio.gather` for the researchers (lecture 65), then write. All runs share one `RunUsage` and one `UsageLimits`, so the last line is the true cost of the team: 5 requests, 12 web searches, about 36 cents. The three researchers worked at the same time, so the whole report took less than 30 seconds. The report keeps the sources of each finding and says which figures it could not verify.' }
                @{ t = 'table'; widths = @(2200, 2600, 4226); rows = @(
                    ,@('Agent', 'Model', 'Why')
                    ,@('Planner', 'Haiku', 'A short, structured plan: a cheap model is enough')
                    ,@('Researcher', 'Sonnet + web search', 'Reliable tool use matters more than price')
                    ,@('Writer', 'Sonnet', 'The text the reader sees')
                ) }
                @{ t = 'callout'; kind = 'idea'; title = 'End of Section 11'; lines = @(
                    'You can now build agent teams with delegation, hand-off, routing and graphs. Section 12 connects agents to the outside world through protocols: MCP for tools, A2A for agent-to-agent calls, and AG-UI for frontends.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. The team run uses web search on Sonnet (about 35 cents)
python course_code\s11_multi_agent\p184_planner.py
python course_code\s11_multi_agent\p185_researcher.py
python course_code\s11_multi_agent\p186_writer.py
python course_code\s11_multi_agent\p187_research_team.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`ModuleNotFoundError: No module named p184_planner`', 'Run Prompt #187 as a file (`python course_code\s11_multi_agent\p187_research_team.py`), so Python finds the files next to it.')
                    ,@('A finding has no sources', 'The researcher ran out of searches. Raise `max_uses`, or make the question narrower.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Research a topic of your own with Prompt #187.'
                    '**2.** Add a fact-checker agent between the researchers and the writer.'
                    '**3.** Turn the team into a graph (lecture 88) that saves its state after every step.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'A team: planner, parallel researchers, writer, each in its own file.'
                    'Plain Python orchestrates them, with shared usage and one budget.'
                    'Choose the model per agent: cheap where you can, strong where it matters.'
                ) }
            )
        }

        @{
            n = 90
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Every tool so far was a Python function inside your program. The **Model Context Protocol (MCP)** is an open standard that moves tools out of the program: an **MCP server** offers tools, and any **MCP client** can list them and call them. Write a tool once as a server, and Claude Desktop, an IDE, or your own Pydantic AI agent can all use it. In Pydantic AI, `MCPToolset` is the client: it turns a server into a toolset for your agent.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'The words of MCP: host, client, server, tool, transport.'
                    'Install FastMCP, the library for writing MCP servers.'
                    'Prompt #188: one server, seen first by a plain client and then by an agent.'
                ) }

                @{ t = 'table'; widths = @(1800, 4200, 3026); rows = @(
                    ,@('Word', 'What it is', 'In this section')
                    ,@('Server', 'A program that offers tools (and data, called resources)', '`FastMCP` (lectures 93, 96)')
                    ,@('Client', 'Connects to one server, lists its tools and calls them', '`MCPToolset`, `fastmcp.Client`')
                    ,@('Host', 'The application the user talks to; it owns the clients', 'Your agent, Claude Desktop, an IDE')
                    ,@('Tool', 'A function with a name, a description and a JSON Schema', 'Same idea as `@agent.tool`')
                    ,@('Transport', 'How client and server talk', 'stdio (lecture 91), HTTP (lecture 92)')
                ) }
                @{ t = 'p'; x = '`pip install pydantic-ai` installs the MCP **client** only. To write **servers**, install FastMCP once in the activated environment: `pip install fastmcp`.' }

                @{ t = 'prompt'; k = 1
                   learn = 'What is MCP (Model Context Protocol)? Explain servers, clients and tools, and show me a tiny MCP server used by a Pydantic AI agent.'
                   label = 'course_code/s12_mcp/p188_mcp_basics.py'
                   code = @'
import asyncio

from fastmcp import Client, FastMCP
from pydantic_ai import Agent
from pydantic_ai.mcp import MCPToolset

# 1. The SERVER offers tools (lecture 93 shows how to write one; here it runs inside this script)
server = FastMCP("weather")


@server.tool
def get_forecast(city: str) -> str:
    """Get today's weather forecast for a city."""
    return f"{city}: sunny, 24 °C, light wind, 0% chance of rain"


async def main():
    # 2. A CLIENT speaks the protocol: it lists the tools and calls one, with no model involved
    async with Client(server) as client:
        for tool in await client.list_tools():
            print(f"tool: {tool.name}  {tool.description!r}  params: {list(tool.input_schema['properties'])}")
        result = await client.call_tool("get_forecast", {"city": "Valencia"})
        print("call:", result.data)

    # 3. An AGENT uses the same server: MCPToolset is the MCP client, and the model decides when to call
    agent = Agent("anthropic:claude-haiku-5-5", toolsets=[MCPToolset(server)],
                  instructions="Answer in one sentence.")
    result = await agent.run("Is it a good day for a picnic in Valencia?")
    print("agent:", result.output)


asyncio.run(main())
'@
                   run = 'Is it a good day for a picnic in Valencia?'
                   output = @'
tool: get_forecast  "Get today's weather forecast for a city."  params: ['city']
call: Valencia: sunny, 24 °C, light wind, 0% chance of rain
agent: Yes, it looks like a great day for a picnic in Valencia: it's sunny, 24 °C, with light wind and no chance of rain.
'@ }
                @{ t = 'p'; x = 'The script shows the three roles. The **server** has one tool, written like a Pydantic AI tool: the name, docstring and type hints become its definition. A plain **client** lists the tools and calls `get_forecast` with no model involved; that is all the protocol does. Then an **agent** gets the same server through `MCPToolset(server)`, and the model decides by itself to call the tool. Passing the `FastMCP` object runs the server inside the script, which is handy for learning and tests; the next lectures run servers as separate programs.' }
                @{ t = 'callout'; kind = 'warn'; title = 'Older tutorials use other class names'; lines = @(
                    'Pydantic AI 2 replaced `MCPServerStdio`, `MCPServerSSE` and `MCPServerStreamableHTTP` with one class, `MCPToolset`, which chooses the transport from what you pass: a server object, a `.py` file or a URL. If you see the old names in a tutorial, use `MCPToolset`.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Install FastMCP once, for the MCP servers of this section
pip install fastmcp

# 3. Run the prompt
python course_code\s12_mcp\p188_mcp_basics.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`ImportError: FastMCP server support is not installed`', 'Run `pip install fastmcp` in the activated environment.')
                    ,@('`ImportError: cannot import name MCPServerStdio`', 'The class was removed in Pydantic AI 2. Use `MCPToolset`.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Add a second tool, `get_sunset(city: str) -> str`, and ask the agent when to start the picnic.'
                    '**2.** Print `tool.input_schema` in the client loop and compare it with the tool schemas of lecture 38.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'MCP is a standard way to offer tools to any AI application.'
                    'A server offers tools; a client lists and calls them; the host is the app that uses them.'
                    '`MCPToolset` is the Pydantic AI client; FastMCP (`pip install fastmcp`) builds servers.'
                ) }
            )
        }

        @{
            n = 91
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Most MCP servers you install run on your own computer. The client starts the server as a child process and talks to it through standard input and output: the **stdio transport**. Give `MCPToolset` the path of a server file and it does the rest. To your agent, the server is then just a toolset: you can filter it, prefix it and mix it with your own tools.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'The weather server: a small file with two tools.'
                    'Prompt #189: `MCPToolset` starts the server and the agent uses its tools.'
                    'Prompt #190: filter the server tools, add your own, and keep the server running with `async with agent`.'
                ) }

                @{ t = 'p'; x = 'Both prompts use this server. You never start it yourself: the client does.' }
                @{ t = 'code'; label = 'course_code/s12_mcp/weather_server.py'; x = @'
from fastmcp import FastMCP

mcp = FastMCP("weather")

FORECASTS = {
    "bilbao": "rain all day, 14 °C, strong wind from the north-west",
    "seville": "sunny, 31 °C, no wind",
    "valencia": "sunny, 24 °C, light wind",
}
ALERTS = {"bilbao": ["Yellow alert: coastal winds up to 70 km/h from 14:00 to 22:00"]}


@mcp.tool
def get_forecast(city: str) -> str:
    """Get tomorrow's weather forecast for a Spanish city."""
    return FORECASTS.get(city.lower(), f"No forecast available for {city}")


@mcp.tool
def get_alerts(city: str) -> list[str]:
    """Get the active weather alerts for a Spanish city."""
    return ALERTS.get(city.lower(), [])


if __name__ == "__main__":
    mcp.run(show_banner=False)  # stdio is the default transport
'@ }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I connect a Pydantic AI agent to a local MCP server that runs over stdio, with MCPToolset?'
                   label = 'course_code/s12_mcp/p189_stdio_server.py'
                   code = @'
import asyncio
from pathlib import Path

from pydantic_ai import Agent, ToolCallPart
from pydantic_ai.mcp import MCPToolset

# A path to a .py file means: start "python weather_server.py" and talk to it over stdio
weather = MCPToolset(Path(__file__).with_name("weather_server.py"),
                     init_timeout=30)  # Python servers can take a few seconds to start

agent = Agent("anthropic:claude-haiku-5-5", toolsets=[weather],
              instructions="You help people plan trips. Answer in two sentences.")


async def main():
    async with agent:  # starts the server process; it stops when the block ends
        print("connected to:", weather.server_info.name)
        print("tools:", [tool.name for tool in await weather.list_tools()])

        result = await agent.run("I'm going to Bilbao tomorrow. Do I need an umbrella?")
        for message in result.new_messages():
            for part in message.parts:
                if isinstance(part, ToolCallPart):
                    print(f"  tool call: {part.tool_name}({part.args})")
        print(result.output)


asyncio.run(main())
'@
                   run = 'I''m going to Bilbao tomorrow. Do I need an umbrella?'
                   output = @'
[12/10/26 14:37:14] INFO     Starting MCP server 'weather' with transport 'stdio'
connected to: weather
tools: ['get_forecast', 'get_alerts']
  tool call: get_forecast({"city": "Bilbao"})
  tool call: get_alerts({"city": "Bilbao"})
Yes, bring an umbrella, since rain is forecast all day in Bilbao tomorrow at about 14 °C. A yellow wind alert for coastal winds up to 70 km/h runs from 14:00 to 22:00, so a waterproof rain jacket may be more practical than an umbrella in the afternoon and evening.
'@ }
                @{ t = 'p'; x = 'A path to a `.py` file tells `MCPToolset` to run `python weather_server.py` and talk to it over stdio. The first line comes from the server itself: its log messages go to the same terminal. `async with agent` starts the server, so `server_info` and `list_tools()` work, and stops it at the end of the block. The model called both tools, and its answer used the alert as well as the forecast.' }
                @{ t = 'callout'; kind = 'warn'; title = 'Python servers can be slow to start'; lines = @(
                    '`MCPToolset` waits 5 seconds by default for a server to start. A Python server must first import its libraries, which took about 10 seconds on our Windows test machine, so the connection failed with `Failed to initialize server session`. `init_timeout=30` gives the server more time.'
                ) }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I use an MCP server as a toolset in Pydantic AI: filter its tools, combine it with my own tools, and keep the connection open across runs?'
                   label = 'course_code/s12_mcp/p190_mcp_toolset.py'
                   code = @'
import asyncio
import time
from pathlib import Path

from pydantic_ai import Agent, ToolCallPart
from pydantic_ai.mcp import MCPToolset

weather = MCPToolset(Path(__file__).with_name("weather_server.py"), init_timeout=30)

# An MCP server is a toolset like any other (lecture 44): filter it, prefix it, combine it
forecasts_only = weather.filtered(lambda ctx, tool_def: tool_def.name != "get_alerts")

agent = Agent("anthropic:claude-haiku-5-5", toolsets=[forecasts_only],
              instructions="Always check the forecast before you give packing advice. Answer in two short sentences.")


@agent.tool_plain  # your own Python tools sit next to the server's tools
def suitcase_size(days: int) -> str:
    """Recommend a suitcase size for a trip of a number of days."""
    return "cabin bag" if days <= 4 else "large suitcase"


async def ask(question: str):
    start = time.perf_counter()
    result = await agent.run(question)
    calls = [p.tool_name for m in result.new_messages() for p in m.parts if isinstance(p, ToolCallPart)]
    print(f"[{time.perf_counter() - start:.1f} s] tools: {calls}\n{result.output}\n")


async def main():
    await ask("What should I pack for 3 days in Bilbao?")  # starts the server, then stops it
    async with agent:  # keeps one server process for every run inside the block
        await ask("What should I pack for 3 days in Seville?")
        await ask("And for a week in Valencia?")


asyncio.run(main())
'@
                   run = 'What should I pack for 3 days in Bilbao? (then Seville and Valencia)'
                   output = @'
[8.1 s] tools: ['get_forecast', 'suitcase_size']
Tomorrow in Bilbao looks wet and windy at 14 °C, so pack a waterproof jacket, an umbrella, and layers. A cabin bag will fit everything for a 3-day trip.

[2.0 s] tools: ['get_forecast', 'suitcase_size']
Tomorrow in Seville looks sunny and hot at 31 °C with no wind, so pack light, breathable clothes, sunscreen, a hat, and sunglasses. A cabin bag is the right size for a 3-day trip.

[2.1 s] tools: ['get_forecast', 'suitcase_size']
Tomorrow in Valencia looks sunny, 24 °C, with light wind, so pack light summer clothes and sunscreen. For a week away, a large suitcase should cover it.
'@ }
                @{ t = 'p'; x = 'Three things happened. `filtered` hid `get_alerts`, so the model only saw `get_forecast` (no wind alert for Bilbao this time). Your own tool `suitcase_size` sat next to the server tools; the model does not know which tools are local and which are remote. And the times: the first run, outside `async with agent`, started the server and stopped it again (8 seconds). Inside the block, the runs reused the running server and took about 2 seconds each. In an application, enter `async with agent` once and keep it open.' }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Run both prompts (they start weather_server.py themselves)
python course_code\s12_mcp\p189_stdio_server.py
python course_code\s12_mcp\p190_mcp_toolset.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`RuntimeError: Client failed to connect: Failed to initialize server session`', 'The server did not start in time, or crashed. Run `python course_code\s12_mcp\weather_server.py` to see its errors (stop it with Ctrl+C), and raise `init_timeout`.')
                    ,@('`AttributeError: MCPToolset.server_info is only available after initialization`', 'Read it inside `async with agent:`, when the server is running.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Remove the filter in Prompt #190. Does the model mention the Bilbao wind alert now?'
                    '**2.** Add a tool `get_humidity` to `weather_server.py` and run Prompt #189 again: the client finds it with no change.'
                    '**3.** Prefix the server with `.prefixed("weather")` and look at the tool names in the output.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`MCPToolset("server.py")` starts a local server and talks to it over stdio.'
                    'An MCP server is a toolset: filter it, prefix it, mix it with your own tools.'
                    '`async with agent` keeps the server running across runs; give slow servers a longer `init_timeout`.'
                ) }
            )
        }

        @{
            n = 92
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Some MCP servers run on the internet, not on your computer: a company offers its product as tools, and you connect with a URL. The transport is **Streamable HTTP**, and with Pydantic AI the only change is the argument: a URL instead of a file. When you connect to several servers, two of them may use the same tool name; **prefixes** keep the names apart.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #191: an agent uses DeepWiki, a public MCP server on the internet.'
                    'Prompt #192: two servers with a tool called `search`, and the prefixes that fix the clash.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I connect a Pydantic AI agent to a remote MCP server over HTTP with MCPToolset and a URL?'
                   label = 'course_code/s12_mcp/p191_remote_http.py'
                   code = @'
from pydantic_ai import Agent, ToolCallPart
from pydantic_ai.mcp import MCPToolset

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
'@
                   run = 'In the pydantic/pydantic-ai repository, what is MCPToolset and which transports can it use?'
                   output = @'
tool call: ask_wiki_question({"repoName": "pydantic/pydantic-ai", "question": "What is MCPToolset and which transports can it use?"})
`MCPToolset` is Pydantic AI's toolset for connecting an agent to an MCP server, wrapping a FastMCP `Client` so the server's tools become available to the agent. It can use Streamable HTTP (recommended for remote servers), SSE (deprecated for new deployments), and stdio transports, plus in-process FastMCP servers. For multi-server JSON configurations, use `load_mcp_toolsets()`.
requests: 2, tokens: 2329
'@ }
                @{ t = 'p'; x = 'DeepWiki offers three tools that answer questions about GitHub repositories. The agent chose `ask_wiki_question`, and DeepWiki answered from the Pydantic AI source code, so the answer describes the library you are using. Note that `run_sync` works here: the agent connects to the server when the run starts and disconnects at the end. A URL means HTTP; for a local HTTP server you would write `MCPToolset("http://localhost:8000/mcp")`, as in the next lecture.' }
                @{ t = 'callout'; kind = 'warn'; title = 'Only connect to servers you trust'; lines = @(
                    'The tool descriptions of a server are sent to your model, and the tool results become part of the conversation. A bad server can try to give your agent instructions this way. Use servers from people you trust, keep the tools of an agent to the ones it needs (`filtered`), and ask for approval before tools that change things (lecture 81).'
                    'Most real servers also need a key: pass `headers={"Authorization": "Bearer ..."}` or `auth="..."` to `MCPToolset`, and read the key from `.env`.'
                ) }

                @{ t = 'prompt'; k = 2
                   learn = 'Two MCP servers have tools with the same name. How do I use both in one Pydantic AI agent with tool prefixes?'
                   label = 'course_code/s12_mcp/p192_tool_prefixes.py'
                   code = @'
from fastmcp import FastMCP
from pydantic_ai import Agent, ToolCallPart, UserError
from pydantic_ai.mcp import MCPToolset

# Two servers from two different teams: both call their tool "search"
hotels = FastMCP("hotels")
restaurants = FastMCP("restaurants")


@hotels.tool
def search(city: str) -> list[str]:
    """Search hotels in a city."""
    return ["Hotel Alhambra Palace (4 stars)", "Casa Morisca (3 stars)"]


@restaurants.tool
def search(city: str) -> list[str]:
    """Search restaurants in a city."""
    return ["Bodegas Castañeda (tapas)", "Carmen Mirador de Aixa (Andalusian)"]


question = "I need a hotel and a restaurant in Granada."

# Without prefixes: two tools called "search" -> the agent refuses to start
clash = Agent("anthropic:claude-haiku-5-5", toolsets=[MCPToolset(hotels), MCPToolset(restaurants)])
try:
    clash.run_sync(question)
except UserError as e:
    print("UserError: name clash on", str(e).split(": ", 1)[-1])

# With prefixes: hotels_search and restaurants_search
agent = Agent("anthropic:claude-haiku-5-5",
              toolsets=[MCPToolset(hotels).prefixed("hotels"), MCPToolset(restaurants).prefixed("restaurants")],
              instructions="Answer in two short sentences.")
result = agent.run_sync(question)
print("tool calls:", [p.tool_name for m in result.new_messages() for p in m.parts if isinstance(p, ToolCallPart)])
print(result.output)
'@
                   run = 'I need a hotel and a restaurant in Granada.'
                   output = @'
UserError: name clash on 'search'. Wrap the toolset with `.prefixed("...")` to disambiguate tool names from multiple MCP servers.
tool calls: ['hotels_search', 'restaurants_search']
For a hotel in Granada, try Hotel Alhambra Palace (4 stars) or Casa Morisca (3 stars). For a restaurant, consider Bodegas Castañeda for tapas or Carmen Mirador de Aixa for Andalusian cuisine.
'@ }
                @{ t = 'p'; x = 'Tool names must be unique in an agent. With two tools called `search`, Pydantic AI stopped before calling the model, with an error that even says how to fix it. `.prefixed("hotels")` renames the tools to `hotels_search` and `restaurants_search`, and the model called each one. The servers do not change: the prefix only exists on the client side. The two servers run inside the script here, but prefixes work the same for stdio and HTTP servers.' }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Prompt #191 needs an internet connection; Prompt #192 does not
python course_code\s12_mcp\p191_remote_http.py
python course_code\s12_mcp\p192_tool_prefixes.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`httpx.ConnectError` or a timeout', 'Check your internet connection and the URL; it usually ends in `/mcp`.')
                    ,@('`401 Unauthorized`', 'The server needs a key: pass `headers=` or `auth=` to `MCPToolset`.')
                    ,@('`UserError: ... conflicts with existing tool`', 'Add `.prefixed("...")` to one of the toolsets, or to both.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Ask DeepWiki about another repository you use, such as `pydantic/pydantic` or `fastapi/fastapi`.'
                    '**2.** Allow only `read_wiki_structure` with `.filtered(...)` and ask for the main topics of a repository.'
                    '**3.** In Prompt #192, use `.renamed({"find_hotel": "search"})` on the hotels server instead of a prefix.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'A URL in `MCPToolset` means a remote server over Streamable HTTP.'
                    'Only connect to servers you trust; most need a key in `headers` or `auth`.'
                    '`.prefixed()` keeps tool names unique when several servers are used together.'
                ) }
            )
        }

        @{
            n = 93
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Now you write the server. **FastMCP** builds MCP servers the way Pydantic AI builds tools: decorate a function with `@mcp.tool`, and its name, docstring and type hints become the tool definition. A server can run over stdio for local clients or over HTTP for clients anywhere. And a tool can do anything Python can, including running a Pydantic AI agent: your agent becomes a tool that any MCP application can use.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #193: a dice server over HTTP, used by an agent in a second terminal.'
                    'Prompt #194: a review-analysis agent inside an MCP tool, called by a plain MCP client.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I build an MCP server with FastMCP that has one tool, serve it over HTTP, and use it from a Pydantic AI agent?'
                   label = 'course_code/s12_mcp/p193_dice_server.py'
                   code = @'
import random

from fastmcp import FastMCP
from pydantic import BaseModel, Field

mcp = FastMCP("dice", instructions="Fair dice for board games and role-playing games.")


class DiceRoll(BaseModel):
    rolls: list[int]
    total: int


@mcp.tool  # the name, docstring and type hints become the tool definition, as in Pydantic AI
def roll_dice(sides: int = Field(6, ge=2, le=100, description="Number of sides of each die"),
              count: int = Field(1, ge=1, le=10, description="How many dice to roll")) -> DiceRoll:
    """Roll fair dice and return the result of each die."""
    rolls = [random.randint(1, sides) for _ in range(count)]
    print(f"roll_dice(sides={sides}, count={count}) -> {rolls}")  # appears in the server terminal
    return DiceRoll(rolls=rolls, total=sum(rolls))


if __name__ == "__main__":
    mcp.run(transport="http", port=8000)  # serves MCP at http://localhost:8000/mcp
'@
                   run = 'Roll for my character''s strength: 3 six-sided dice. (from p193_use_dice.py)'
                   output = @'
Your character's strength roll came up 2, 4, and 5, for a total of 11. That's a solid, middling result, so your character is steady but not exceptionally strong.
'@ }
                @{ t = 'p'; x = 'The agent that used the server, in a second terminal:' }
                @{ t = 'code'; label = 'course_code/s12_mcp/p193_use_dice.py'; x = @'
from pydantic_ai import Agent
from pydantic_ai.mcp import MCPToolset

dice = MCPToolset("http://localhost:8000/mcp")
agent = Agent("anthropic:claude-haiku-5-5", toolsets=[dice],
              instructions="You are a game master. Always roll real dice with your tool. Answer in two sentences.")

result = agent.run_sync("Roll for my character's strength: 3 six-sided dice.")
print(result.output)
'@ }
                @{ t = 'code'; label = 'Server terminal'; x = @'
INFO     Starting MCP server 'dice' with transport 'http' on http://127.0.0.1:8000/mcp
INFO:     Uvicorn running on http://127.0.0.1:8000 (Press CTRL+C to quit)
roll_dice(sides=6, count=3) -> [2, 4, 5]
'@ }
                @{ t = 'p'; x = 'The server terminal proves that the dice were real: the model asked for 3 dice with 6 sides, and the server rolled 2, 4 and 5. `Field(...)` gives the parameters limits and descriptions, exactly as in Pydantic models, and FastMCP checks them before your function runs. `mcp.run(transport="http", port=8000)` serves the tools at `http://localhost:8000/mcp`; without arguments, `mcp.run()` uses stdio, as in lecture 91.' }
                @{ t = 'callout'; kind = 'tip'; title = 'Return an object, not a bare list'; lines = @(
                    'In a first version, `roll_dice` returned `list[int]`. The model then read the three dice as one string, "544". A small Pydantic model with named fields (`rolls` and `total`) is clearer for the model, and for any other client.'
                ) }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I run a Pydantic AI agent inside an MCP tool, so any MCP client can use my agent?'
                   label = 'course_code/s12_mcp/p194_review_server.py'
                   code = @'
from typing import Literal

from dotenv import load_dotenv
from fastmcp import FastMCP
from pydantic import BaseModel
from pydantic_ai import Agent

load_dotenv()  # the server runs the agent, so the server needs the API key


class Review(BaseModel):
    sentiment: Literal["positive", "mixed", "negative"]
    summary: str
    action: str  # what the shop should do next


reviewer = Agent("anthropic:claude-haiku-5-5", output_type=Review,
                 instructions="You analyse customer reviews for a small online shop.")

mcp = FastMCP("reviews")


@mcp.tool
async def analyse_review(review: str) -> Review:
    """Analyse a customer review: sentiment, a one-line summary and the next action for the shop."""
    result = await reviewer.run(review)  # an agent with its own model, instructions and output type
    return result.output  # FastMCP sends the Pydantic model as structured content


if __name__ == "__main__":
    mcp.run(show_banner=False)
'@
                   run = 'The mug arrived quickly and looks great, but the handle came off after two weeks. (from p194_use_review.py)'
                   output = @'
[12/10/26 14:18:33] INFO     Starting MCP server 'reviews' with transport 'stdio'
structured content: {'sentiment': 'mixed', 'summary': "The customer praised the fast delivery and the mug's appearance, but the handle detached after two weeks of use.", 'action': 'Check the handle attachment and build quality with the supplier, and offer the customer a replacement or refund.'}
as text: {"sentiment":"mixed","summary":"The customer praised the fast delivery and the mug's appearance, but the handle detached after two weeks of use.","action":"Check the handle attachment and build quality with the supplier, and offer the customer a replacement or refund."}
'@ }
                @{ t = 'p'; x = 'The client that called the tool has no model and no API key: a few lines of `fastmcp.Client`.' }
                @{ t = 'code'; label = 'course_code/s12_mcp/p194_use_review.py'; x = @'
import asyncio
from pathlib import Path

from fastmcp import Client

REVIEW = "The mug arrived quickly and looks great, but the handle came off after two weeks."


async def main():
    # Any MCP client works: Claude Desktop, an IDE, another agent... or these few lines
    async with Client(Path(__file__).with_name("p194_review_server.py"), init_timeout=30) as client:
        result = await client.call_tool("analyse_review", {"review": REVIEW})
        print("structured content:", result.structured_content)
        print("as text:", result.content[0].text)


asyncio.run(main())
'@ }
                @{ t = 'p'; x = 'The tool is `async` and awaits the agent, as in lecture 83. It returns the agent''s `Review`, and FastMCP sends it twice: as **structured content** (a dict that matches the output schema of the tool) and as JSON text for clients that only read text. The server loads `.env` itself, because the agent runs on the server; the client needs no key. Add this server to Claude Desktop or your IDE, and they can analyse reviews with your agent.' }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal 1 (PowerShell)'; x = @'
# Start the dice server and leave it running (Ctrl+C stops it)
.venv\Scripts\Activate.ps1
python course_code\s12_mcp\p193_dice_server.py
'@ }
                @{ t = 'code'; label = 'Terminal 2 (PowerShell)'; x = @'
.venv\Scripts\Activate.ps1
python course_code\s12_mcp\p193_use_dice.py

# Prompt #194 starts its server itself (stdio)
python course_code\s12_mcp\p194_use_review.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`httpx.ConnectError` in terminal 2', 'Start the dice server in terminal 1 first, and wait for "Uvicorn running".')
                    ,@('The server stops at once with an error about port 8000', 'Another program uses port 8000. Stop it, or use another port in both files.')
                    ,@('Prompt #194 fails with an authentication error', 'The server needs `ANTHROPIC_API_KEY`: check that `.env` is in the course folder.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Ask the dice agent for 2 dice with 20 sides, then for 15 dice. What happens with the limit `le=10`?'
                    '**2.** Add a second tool to the dice server, `flip_coin() -> str`.'
                    '**3.** Connect Prompt #190 style to the review server: give an agent `MCPToolset` for `p194_review_server.py` and paste it three reviews.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`@mcp.tool` turns a typed, documented function into an MCP tool.'
                    '`mcp.run()` serves over stdio; `mcp.run(transport="http")` serves at a URL.'
                    'An agent inside an MCP tool makes your agent usable from any MCP application.'
                ) }
            )
        }

        @{
            n = 94
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'MCP connects an agent to **tools**. The **Agent-to-Agent (A2A)** protocol connects an agent to **other agents**, which may be written with another framework and run by another team. An A2A server publishes an **agent card** that says who it is, receives messages, and works on them as **tasks** with a status. The `fasta2a` package turns a Pydantic AI agent into an A2A server with one call to `agent_to_a2a()`.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'MCP or A2A: tools or agents.'
                    'Prompt #195: a translator agent served with `agent_to_a2a()`, and its agent card.'
                    'Prompt #196: a client discovers the agent, sends two messages in one conversation and waits for the tasks.'
                ) }

                @{ t = 'table'; widths = @(2000, 3500, 3526); rows = @(
                    ,@('', 'MCP', 'A2A')
                    ,@('Connects', 'An agent to tools and data', 'An agent to another agent')
                    ,@('The other side', 'Runs a function and returns a result', 'Thinks, may take long, keeps its own history')
                    ,@('Discovery', '`list_tools`', 'The agent card at `/.well-known/agent-card.json`')
                    ,@('Unit of work', 'A tool call', 'A task with a status: submitted, working, completed...')
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I expose a Pydantic AI agent as an A2A server with agent_to_a2a() from fasta2a?'
                   label = 'course_code/s12_mcp/p195_a2a_server.py'
                   code = @'
import uvicorn
from fasta2a.pydantic_ai import agent_to_a2a
from pydantic_ai import Agent

translator = Agent("anthropic:claude-haiku-5-5", name="translator",
                   instructions="You are a translation service. The user sends English text to translate into "
                                "Spanish, or asks you to adjust your last translation (for example: more formal, "
                                "shorter). Reply with the Spanish text only.")

# One line turns the agent into an A2A server (an ASGI app), with an agent card that describes it
app = agent_to_a2a(translator, url="http://localhost:8001",
                   description="Translates English text into Spanish.")

if __name__ == "__main__":
    uvicorn.run(app, port=8001)
'@
                   run = 'Open http://localhost:8001/.well-known/agent-card.json in a browser'
                   output = @'
{
  "name": "translator",
  "description": "Translates English text into Spanish.",
  "version": "1.0.0",
  "supportedInterfaces": [{"protocolBinding": "JSONRPC", "url": "http://localhost:8001", "protocolVersion": "1.0"}],
  "skills": [],
  "defaultInputModes": ["application/json"],
  "defaultOutputModes": ["application/json"],
  "capabilities": {"streaming": true, "pushNotifications": false}
}
'@ }
                @{ t = 'p'; x = '`agent_to_a2a()` returns an ASGI application, the same kind of web app that FastAPI builds, and `uvicorn` serves it. The agent card is the public description of the agent: its name, what it does, where to reach it and what it can do (here: streaming). Other agents read it before they send work.' }
                @{ t = 'callout'; kind = 'warn'; title = 'agent.to_a2a() was removed'; lines = @(
                    'Pydantic AI 2 removed `Agent.to_a2a()`. The replacement is `agent_to_a2a(agent, ...)` from `fasta2a.pydantic_ai`. If the import fails, run `pip install "fasta2a[pydantic-ai]"`.'
                ) }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I call an A2A agent from Python: read its agent card, send a message, and get the result of the task?'
                   label = 'course_code/s12_mcp/p196_a2a_client.py'
                   code = @'
import asyncio
import uuid

from fasta2a.client import A2AClient
from fasta2a.schema import Message, Part


async def ask(client: A2AClient, text: str, context_id: str) -> None:
    message = Message(role="user", parts=[Part(text=text)], message_id=str(uuid.uuid4()),
                      context_id=context_id)  # same context_id = same conversation
    task = (await client.send_message(message))["result"]["task"]  # the server answers with a task at once
    print(f"> {text}\n  task {task['id'][:8]}: {task['status']['state']}")

    while task["status"]["state"] not in ("completed", "failed"):  # the agent works in the background
        await asyncio.sleep(0.5)
        task = (await client.get_task(task["id"]))["result"]
    print(f"  task {task['id'][:8]}: {task['status']['state']} -> {task['artifacts'][-1]['parts'][0]['text']}")


async def main():
    # Discovery: every A2A server publishes an agent card at a well-known URL
    client = A2AClient("http://localhost:8001", fetch_card=True)
    card = client.agent_card
    print(f"agent card: {card['name']} - {card['description']} (version {card['version']})")

    context_id = str(uuid.uuid4())
    await ask(client, "Can you send me the report tomorrow?", context_id)
    await ask(client, "Now make it formal.", context_id)


asyncio.run(main())
'@
                   run = 'Can you send me the report tomorrow? / Now make it formal.'
                   output = @'
agent card: translator - Translates English text into Spanish. (version 1.0.0)
> Can you send me the report tomorrow?
  task 635e613f: submitted
  task 635e613f: completed -> ¿Puedes enviarme el informe mañana?
> Now make it formal.
  task 1d406122: submitted
  task 1d406122: completed -> ¿Podría enviarme el informe mañana, por favor?
'@ }
                @{ t = 'p'; x = 'The client found the agent through its card, then sent a message. The server did not wait for the model: it answered at once with a task in the state `submitted`, and the agent worked in the background until the task was `completed`, with the translation as an **artifact**. The second message used the same `context_id`, so the server added it to the same conversation: "make it formal" changed *puedes* (informal) into *podría* (formal). The client code has no Pydantic AI in it: the translator could be written in any language.' }
                @{ t = 'callout'; kind = 'tip'; title = 'Tasks and conversations live in memory'; lines = @(
                    'By default, `agent_to_a2a()` keeps tasks and conversations in memory, so they are lost when the server stops. For production, pass a `storage=` that saves them in a database.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal 1 (PowerShell)'; x = @'
# Start the A2A server and leave it running (Ctrl+C stops it)
.venv\Scripts\Activate.ps1
python course_code\s12_mcp\p195_a2a_server.py
'@ }
                @{ t = 'code'; label = 'Terminal 2 (PowerShell)'; x = @'
.venv\Scripts\Activate.ps1
python course_code\s12_mcp\p196_a2a_client.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`ModuleNotFoundError: No module named fasta2a`', 'Run `pip install "fasta2a[pydantic-ai]"`.')
                    ,@('`httpx.ConnectError` in terminal 2', 'Start the server in terminal 1 first.')
                    ,@('A task ends as `failed`', 'Look at terminal 1: the agent error is there (often a missing API key).')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Send the second message with a new `context_id`. What does the translator do with "Now make it formal." now?'
                    '**2.** Change the translator into an agent with `output_type=` a Pydantic model and look at the artifact parts.'
                    '**3.** Give a Pydantic AI agent a tool that calls the translator over A2A: an agent team across two programs.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'MCP connects agents to tools; A2A connects agents to agents.'
                    '`agent_to_a2a()` serves an agent with an agent card, tasks and conversations.'
                    'A client sends messages, gets a task at once and reads the result from its artifacts.'
                ) }
            )
        }

        @{
            n = 95
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'A chat page needs more than the final answer: it wants to show the text as it arrives, which tools run, and data such as a shopping list that the user can see and edit. **AG-UI** (Agent-User Interaction) is an open protocol for exactly this: the frontend sends the conversation and its **state**, and the agent streams back typed **events**. Frontend libraries such as CopilotKit speak AG-UI, and `AGUIAdapter` makes any Pydantic AI agent speak it too.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #197: a bike shop agent behind an AG-UI endpoint, and a terminal "frontend" that prints the events.'
                    'Prompt #198: a shopping list shared by the frontend and the agent.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I expose a Pydantic AI agent to a frontend with the AG-UI protocol, using AGUIAdapter?'
                   label = 'course_code/s12_mcp/p197_ag_ui_server.py'
                   code = @'
import uvicorn
from pydantic_ai import Agent
from pydantic_ai.ui.ag_ui import AGUIAdapter
from starlette.applications import Starlette
from starlette.requests import Request
from starlette.routing import Route

agent = Agent("anthropic:claude-haiku-5-5",
              instructions="You are the assistant of a small bike shop. Answer in two short sentences.")


@agent.tool_plain
def check_stock(product: str) -> int:
    """Check how many units of a product are in stock."""
    return {"helmet": 4, "bell": 0}.get(product.lower().removesuffix("s"), 2)


async def run_agent(request: Request):
    # Reads the AG-UI request, runs the agent and streams AG-UI events back (server-sent events)
    return await AGUIAdapter.dispatch_request(request, agent=agent)


app = Starlette(routes=[Route("/", run_agent, methods=["POST"])])

if __name__ == "__main__":
    uvicorn.run(app, port=8002)
'@
                   run = 'Do you have helmets and bells? (from p197_ag_ui_client.py)'
                   output = @'
[RUN_STARTED]
[TEXT_MESSAGE_START]

[TEXT_MESSAGE_END]
[TOOL_CALL_START] check_stock {"product": "helmet"} [TOOL_CALL_END]
[TOOL_CALL_START] check_stock {"product": "bell"} [TOOL_CALL_END]
[TOOL_CALL_RESULT] 4
[TOOL_CALL_RESULT] 0
[TEXT_MESSAGE_START]
Yes, we have 4 helmets in stock, but we're currently out of bells. Let us know if you'd like us to check on restocking bells for you.
[TEXT_MESSAGE_END]
[RUN_FINISHED]
'@ }
                @{ t = 'p'; x = 'The "frontend" is a short script that sends what a web page would send and prints every event it receives:' }
                @{ t = 'code'; label = 'course_code/s12_mcp/p197_ag_ui_client.py'; x = @'
import json
import uuid

import httpx

run_input = {  # what a web frontend (for example CopilotKit) sends on every run
    "threadId": "thread-1",
    "runId": str(uuid.uuid4()),
    "messages": [{"id": "msg-1", "role": "user", "content": "Do you have helmets and bells?"}],
}

with httpx.stream("POST", "http://localhost:8002/", json=run_input, timeout=60,
                  headers={"Accept": "text/event-stream"}) as response:
    for line in response.iter_lines():
        if not line.startswith("data: "):
            continue
        event = json.loads(line[6:])  # one AG-UI event per server-sent event
        kind = event["type"]
        if kind in ("TEXT_MESSAGE_CONTENT", "TOOL_CALL_ARGS"):
            print(event["delta"], end="", flush=True)  # the answer (or tool arguments), piece by piece
        elif kind == "TOOL_CALL_START":
            print(f"[{kind}] {event['toolCallName']} ", end="")
        elif kind == "TOOL_CALL_RESULT":
            print(f"[{kind}] {event['content']}")
        elif kind in ("TEXT_MESSAGE_START", "TOOL_CALL_END"):
            print(f" [{kind}]" if kind == "TOOL_CALL_END" else f"[{kind}]")
        elif kind == "TEXT_MESSAGE_END":
            print(f"\n[{kind}]")
        else:
            print(f"[{kind}]")
'@ }
                @{ t = 'p'; x = 'The server is one route: `AGUIAdapter.dispatch_request` reads the AG-UI request, runs the agent and streams the events back as server-sent events. The client printed them in order: the run started, the model called `check_stock` twice (the arguments arrive in small `TOOL_CALL_ARGS` pieces), the results came back, and the answer streamed in `TEXT_MESSAGE_CONTENT` pieces. The first, empty text message is real too: the model began a text block before it decided to call tools. A web page would draw each event: a spinner for the tool call, the answer word by word.' }
                @{ t = 'callout'; kind = 'warn'; title = 'agent.to_ag_ui() was removed'; lines = @(
                    'Older tutorials call `agent.to_ag_ui()`. In Pydantic AI 2, put `AGUIAdapter.dispatch_request(request, agent=agent)` in a route of any Starlette or FastAPI app. In some runs you will also see `REASONING_*` events: they carry the model''s thinking, encrypted, so the frontend can send it back on the next turn.'
                ) }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I share state between a frontend and a Pydantic AI agent with AG-UI, using StateDeps and state snapshot events?'
                   label = 'course_code/s12_mcp/p198_state_server.py'
                   code = @'
import uvicorn
from ag_ui.core import StateSnapshotEvent
from pydantic import BaseModel
from pydantic_ai import Agent, RunContext, ToolReturn
from pydantic_ai.ui import StateDeps
from pydantic_ai.ui.ag_ui import AGUIAdapter
from starlette.applications import Starlette
from starlette.requests import Request
from starlette.routing import Route


class ShoppingList(BaseModel):  # the state that the frontend and the agent share
    items: list[str] = []


agent = Agent("anthropic:claude-haiku-5-5", deps_type=StateDeps[ShoppingList],
              instructions="You manage the user's shopping list. Check the list before you add items. "
                           "Answer in one short sentence.")


@agent.tool
def get_list(ctx: RunContext[StateDeps[ShoppingList]]) -> list[str]:
    """Get the items on the shopping list."""
    return list(ctx.deps.state.items)  # a copy of the state that the frontend sent


@agent.tool
def add_items(ctx: RunContext[StateDeps[ShoppingList]], items: list[str]) -> ToolReturn:
    """Add items to the shopping list."""
    new = [i for i in items if i not in ctx.deps.state.items]
    ctx.deps.state.items += new
    return ToolReturn(return_value=f"Added: {new}",
                      metadata=StateSnapshotEvent(snapshot=ctx.deps.state))  # the new state, for the frontend


async def run_agent(request: Request):
    # AGUIAdapter puts the state from the request into deps.state before the run starts
    return await AGUIAdapter.dispatch_request(request, agent=agent, deps=StateDeps(ShoppingList()))


app = Starlette(routes=[Route("/", run_agent, methods=["POST"])])

if __name__ == "__main__":
    uvicorn.run(app, port=8002)
'@
                   run = 'I''m making pancakes tomorrow. Add what I still need. (from p198_state_client.py)'
                   output = @'
state before: {'items': ['milk', 'eggs']}
STATE_SNAPSHOT: {'items': ['milk', 'eggs', 'flour', 'baking powder', 'sugar', 'butter']}
I added flour, baking powder, sugar, and butter to your list, since milk and eggs were already on it.
state after: {'items': ['milk', 'eggs', 'flour', 'baking powder', 'sugar', 'butter']}
'@ }
                @{ t = 'p'; x = 'The frontend sends its state with the request and replaces it when a snapshot arrives:' }
                @{ t = 'code'; label = 'course_code/s12_mcp/p198_state_client.py'; x = @'
import json
import uuid

import httpx

state = {"items": ["milk", "eggs"]}  # what the frontend shows right now
print("state before:", state)

run_input = {
    "threadId": "thread-1",
    "runId": str(uuid.uuid4()),
    "state": state,
    "messages": [{"id": "msg-1", "role": "user", "content": "I'm making pancakes tomorrow. Add what I still need."}],
}

with httpx.stream("POST", "http://localhost:8002/", json=run_input, timeout=60,
                  headers={"Accept": "text/event-stream"}) as response:
    for line in response.iter_lines():
        if line.startswith("data: "):
            event = json.loads(line[6:])
            if event["type"] == "STATE_SNAPSHOT":
                state = event["snapshot"]  # a real frontend would redraw the list here
                print("STATE_SNAPSHOT:", state)
            elif event["type"] == "TEXT_MESSAGE_CONTENT":
                print(event["delta"], end="", flush=True)

print("\nstate after:", state)
'@ }
                @{ t = 'p'; x = 'State travels both ways. **In:** the frontend sent `{"items": ["milk", "eggs"]}`; because the deps are a `StateDeps[ShoppingList]`, the adapter validated it and put it in `ctx.deps.state` before the run. **Out:** `add_items` changed the state and returned a `ToolReturn` whose `metadata` is a `StateSnapshotEvent`. The model only sees `return_value`; the adapter sends the metadata event to the frontend, which redrew the list. The agent did not add milk and eggs, because `get_list` showed they were there.' }
                @{ t = 'callout'; kind = 'warn'; title = 'State that changes during a run'; lines = @(
                    'In a first version, the list was in dynamic instructions (lecture 21). Instructions are written again before every model request, so after `add_items` ran, the instructions already listed the new items, and the model said they "were already on the list". Reading the state with a tool (`get_list`) keeps the order of events clear. Return a copy (`list(...)`), so later changes do not rewrite what the tool returned.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal 1 (PowerShell)'; x = @'
# Start one server at a time on port 8002 (Ctrl+C stops it)
.venv\Scripts\Activate.ps1
python course_code\s12_mcp\p197_ag_ui_server.py
# later: python course_code\s12_mcp\p198_state_server.py
'@ }
                @{ t = 'code'; label = 'Terminal 2 (PowerShell)'; x = @'
.venv\Scripts\Activate.ps1
python course_code\s12_mcp\p197_ag_ui_client.py
# later: python course_code\s12_mcp\p198_state_client.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`422` or a validation error', 'The request body is not a valid AG-UI `RunAgentInput`: it needs `threadId`, `runId` and `messages`.')
                    ,@('Warning: "State was provided but deps ... does not implement the StateHandler protocol"', 'Pass `deps=StateDeps(...)` to `dispatch_request` and use `deps_type=StateDeps[...]`.')
                    ,@('No `STATE_SNAPSHOT` event', 'Return a `ToolReturn` with `metadata=StateSnapshotEvent(...)` from the tool that changes the state.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Change the state in the client to `["flour", "butter"]` and run again.'
                    '**2.** Add a tool `remove_items` that also sends a `StateSnapshotEvent`.'
                    '**3.** Print every event type in the state client, as in Prompt #197, and find the `STATE_SNAPSHOT` between the tool events.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'AG-UI streams typed events from an agent to a frontend: text, tool calls, state.'
                    '`AGUIAdapter.dispatch_request` turns one web route into an AG-UI endpoint.'
                    '`StateDeps` receives the frontend state; a `StateSnapshotEvent` in `ToolReturn.metadata` sends it back.'
                ) }
            )
        }

        @{
            n = 96
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'The section project: a **notes server** of your own, and an agent that uses it. The server saves notes in a JSON file and offers three tools: add, search and delete. Because it is an MCP server, the same notes are available to your Pydantic AI agent, to Claude Desktop and to any other MCP application. The notes live in the server, not in the chat history, so a new conversation still finds them.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #199: the notes server, and a quick check with a plain client.'
                    'Prompt #200: a notes agent, in two separate chats.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I build an MCP server with FastMCP that saves, searches and deletes notes in a JSON file, with Pydantic models and tool errors?'
                   label = 'course_code/s12_mcp/p199_notes_server.py'
                   code = @'
import json
import os
from datetime import date
from pathlib import Path

from fastmcp import FastMCP
from fastmcp.exceptions import ToolError
from pydantic import BaseModel, Field

NOTES_FILE = Path(os.environ.get("NOTES_FILE", Path(__file__).with_name("notes.json")))


class Note(BaseModel):
    id: int
    title: str
    text: str
    tags: list[str] = []
    created: date


def load() -> list[Note]:
    if not NOTES_FILE.exists():
        return []
    return [Note(**n) for n in json.loads(NOTES_FILE.read_text(encoding="utf-8"))]


def save(notes: list[Note]) -> None:
    NOTES_FILE.write_text(json.dumps([n.model_dump(mode="json") for n in notes], indent=2), encoding="utf-8")


mcp = FastMCP("notes", instructions="Personal notes. Search before you say a note does not exist.")


@mcp.tool
def add_note(title: str, text: str,
             tags: list[str] = Field(default=[], description="Lowercase single words")) -> Note:
    """Save a new note."""
    notes = load()
    note = Note(id=max((n.id for n in notes), default=0) + 1, title=title, text=text,
                tags=tags, created=date.today())
    save(notes + [note])
    return note


@mcp.tool
def search_notes(query: str = "", tag: str = "") -> list[Note]:
    """Find notes whose title or text contains the query, and that have the tag. Empty values match all."""
    return [n for n in load()
            if query.lower() in f"{n.title} {n.text}".lower() and (not tag or tag in n.tags)]


@mcp.tool
def delete_note(note_id: int) -> str:
    """Delete a note by its id."""
    notes = load()
    if note_id not in [n.id for n in notes]:
        raise ToolError(f"There is no note with id {note_id}")  # the client receives an error result
    save([n for n in notes if n.id != note_id])
    return f"Deleted note {note_id}"


if __name__ == "__main__":
    mcp.run(show_banner=False)
'@
                   run = 'Add two notes, search by tag, delete one, delete a note that does not exist (from p199_test_notes.py)'
                   output = @'
tools: ['add_note', 'search_notes', 'delete_note']
search tag=ideas: {'result': [{'id': 2, 'title': 'Book idea', 'text': 'A detective who is a cat', 'tags': ['ideas'], 'created': '2026-12-10'}]}
Deleted note 1
ToolError: There is no note with id 99
'@ }
                @{ t = 'p'; x = 'Before an agent uses the server, check it without a model. This test uses the server in-process and a temporary notes file, so it is fast, free and never touches your real notes:' }
                @{ t = 'code'; label = 'course_code/s12_mcp/p199_test_notes.py'; x = @'
import asyncio
import os
import tempfile
from pathlib import Path

from fastmcp import Client
from fastmcp.exceptions import ToolError

# Test with a temporary notes file, so your real notes.json is never touched
os.environ["NOTES_FILE"] = str(Path(tempfile.mkdtemp()) / "notes.json")
from p199_notes_server import mcp  # noqa: E402  (imported after NOTES_FILE is set)


async def main():
    async with Client(mcp) as client:  # in-process: fast, no subprocess
        print("tools:", [t.name for t in await client.list_tools()])

        await client.call_tool("add_note", {"title": "Dentist", "text": "Thursday 10:30", "tags": ["health"]})
        await client.call_tool("add_note", {"title": "Book idea", "text": "A detective who is a cat",
                                            "tags": ["ideas"]})
        found = await client.call_tool("search_notes", {"tag": "ideas"})
        print("search tag=ideas:", found.structured_content)

        print((await client.call_tool("delete_note", {"note_id": 1})).data)
        try:
            await client.call_tool("delete_note", {"note_id": 99})
        except ToolError as e:
            print("ToolError:", e)


asyncio.run(main())
'@ }
                @{ t = 'p'; x = 'The tools return `Note` objects, so clients get structured content with every field, including the date. `search_notes` covers "list all", "search" and "by tag" in one tool, which keeps the tool list short for the model. `delete_note` raises `ToolError` for an id that does not exist; the client received it as an error result, and an agent receives it as a message it can react to. The `NOTES_FILE` environment variable lets the test use another file.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I build a Pydantic AI notes assistant that uses my own MCP notes server, in several conversations?'
                   label = 'course_code/s12_mcp/p200_notes_agent.py'
                   code = @'
import asyncio
from pathlib import Path

from pydantic_ai import Agent, ToolCallPart
from pydantic_ai.mcp import MCPToolset

notes = MCPToolset(Path(__file__).with_name("p199_notes_server.py"), init_timeout=30,
                   include_instructions=True)  # add the server's own instructions (a server you trust)

agent = Agent("anthropic:claude-haiku-5-5", toolsets=[notes],
              instructions="You are a personal notes assistant. Answer in one or two short sentences.")

CHATS = [
    ["Note this: the plumber comes on Monday at 9, his number is 600 123 456. Tag it home.",
     "Also save my packing list for Lisbon: passport, charger, sunglasses. Tag it travel."],
    ["When does the plumber come, and what was his number?",  # a new chat: the history is empty
     "The plumber came. Delete that note and tell me which notes are left."],
]


async def main():
    async with agent:  # one server process for both chats
        for number, chat in enumerate(CHATS, start=1):
            print(f"--- chat {number} (starts with an empty history)")
            history = []
            for turn in chat:
                result = await agent.run(turn, message_history=history)
                history = result.all_messages()
                calls = [p.tool_name for m in result.new_messages() for p in m.parts if isinstance(p, ToolCallPart)]
                print(f"> {turn}\n  tools: {calls}\n  {result.output}\n")


asyncio.run(main())
'@
                   run = 'Two chats; the second finds the notes saved in the first'
                   output = @'
--- chat 1 (starts with an empty history)
> Note this: the plumber comes on Monday at 9, his number is 600 123 456. Tag it home.
  tools: ['add_note']
  Saved your note "Plumber visit Monday 9:00" with the plumber's number, 600 123 456, tagged "home".

> Also save my packing list for Lisbon: passport, charger, sunglasses. Tag it travel.
  tools: ['add_note']
  I saved your "Lisbon packing list" note with passport, charger, and sunglasses, tagged "travel".

--- chat 2 (starts with an empty history)
> When does the plumber come, and what was his number?
  tools: ['search_notes']
  The plumber is coming Monday at 9:00, and his number is 600 123 456.

> The plumber came. Delete that note and tell me which notes are left.
  tools: ['delete_note', 'search_notes']
  I deleted the plumber note. The only note left is "Lisbon packing list," which covers passport, charger, and sunglasses.
'@ }
                @{ t = 'p'; x = 'Chat 2 started with an empty history, so the agent knew nothing about the plumber, and it called `search_notes` to find him. That is the difference between **memory** (Section 7: the messages of one conversation) and **data** behind a tool, which every conversation can reach. In the last turn, the agent took the id from the search result in its history, deleted the note and searched again to list what was left. `include_instructions=True` adds the server''s own instructions ("Search before you say a note does not exist") to the agent; only do this for servers you trust.' }
                @{ t = 'callout'; kind = 'idea'; title = 'End of Section 12'; lines = @(
                    'Your agents can now use tools from any MCP server, offer their own tools and agents as servers, work with other agents through A2A, and talk to frontends through AG-UI. Section 13 gives agents knowledge: RAG, to answer questions from your own documents.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Check the server (no API key needed), then run the agent
python course_code\s12_mcp\p199_test_notes.py
python course_code\s12_mcp\p200_notes_agent.py

# 3. Your notes are in course_code\s12_mcp\notes.json
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`ModuleNotFoundError: No module named p199_notes_server`', 'Run the test as a file from the course folder, as shown above, so Python finds the server next to it.')
                    ,@('Old notes in the answers', 'Notes are kept between runs. Delete `notes.json` to start again.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Turn Prompt #200 into a real chat with `input()`, as in lecture 58.'
                    '**2.** Add a tool `update_note(note_id, text)` to the server, with a `ToolError` for unknown ids.'
                    '**3.** Store the notes in SQLite instead of JSON (lecture 60). The agent does not change at all.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Test an MCP server with a plain client before you give it to an agent.'
                    'Pydantic models as tool results give clients structured data; `ToolError` reports problems.'
                    'Data behind an MCP server outlives a conversation and can be shared by every MCP application.'
                ) }
            )
        }

        @{
            n = 97
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'A model knows nothing about your shop, your contracts or your manuals. **RAG (Retrieval-Augmented Generation)** fixes that in three steps: **retrieve** the parts of your documents that match the question, **augment** the conversation with them, and let the model **generate** an answer from them. With Pydantic AI, retrieval is just a tool. This section builds RAG step by step for a fictional bike shop, Ridgeway Cycles, starting with the simplest retrieval of all: a keyword search.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'The documents: five Markdown pages and a PDF manual in `course_code/s13_rag/docs`.'
                    'Retrieve, augment, generate: the three steps of RAG.'
                    'Prompt #201: an agent with a keyword search tool, and where keywords fail.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'What is RAG (Retrieval-Augmented Generation)? Show me the simplest version in Pydantic AI: an agent with a keyword search tool over a folder of documents.'
                   label = 'course_code/s13_rag/p201_keyword_search.py'
                   code = @'
from pathlib import Path

from pydantic_ai import Agent

DOCS = Path(__file__).with_name("docs")

agent = Agent("anthropic:claude-haiku-5-5", instructions=(
    "You are the customer assistant of Ridgeway Cycles. Answer only with facts from the documents "
    "you find with search_docs. If they do not answer the question, say so. Answer in two sentences."))


@agent.tool_plain
def search_docs(keyword: str) -> list[str]:
    """Search the shop's documents for one keyword. Returns the paragraphs that contain it."""
    hits = [paragraph for file in sorted(DOCS.glob("*.md"))
            for paragraph in file.read_text(encoding="utf-8").split("\n\n")
            if keyword.lower() in paragraph.lower()]
    print(f"  search_docs({keyword!r}) -> {len(hits)} paragraphs")
    return hits[:5]  # Retrieval: the matching text goes into the conversation...


for question in ["How many days do I have to send a bike back?", "Can I pay for a bike month by month?"]:
    print(question)
    print(agent.run_sync(question).output, "\n")  # ...and Generation: the model answers from it
'@
                   run = 'How many days do I have to send a bike back? / Can I pay for a bike month by month?'
                   output = @'
How many days do I have to send a bike back?
  search_docs('return') -> 8 paragraphs
You can return most products within 30 days of delivery. Bikes and e-bikes must also have fewer than 50 km on the odometer and no damage, and helmets can only be returned unopened.

Can I pay for a bike month by month?
  search_docs('monthly') -> 1 paragraphs
  search_docs('installment') -> 0 paragraphs
Yes, for orders over 400 GBP you can pay in 3, 6 or 12 monthly instalments with no interest. Approval takes about two minutes at checkout.
'@ }
                @{ t = 'p'; x = 'Both answers are right, and both come from the documents: the model searched, read the paragraphs and answered from them. But look at the second question. The model guessed the keywords: "monthly" found one paragraph, and "installment" (American spelling) found nothing, because the document says "instalments". Keyword search only finds the exact words. People ask "Can I get my money back?" when the document says "refund". The next lecture searches by **meaning** instead.' }
                @{ t = 'table'; widths = @(2600, 3400, 3026); rows = @(
                    ,@('Approach', 'How it works', 'Good for')
                    ,@('All documents in the prompt', 'Paste everything into the instructions', 'A few pages; costs tokens on every run')
                    ,@('Keyword search', 'Find paragraphs that contain a word', 'Codes, names, exact terms (E07, invoice numbers)')
                    ,@('Vector search', 'Find paragraphs with a similar meaning', 'Questions in the user''s own words (lectures 98 to 102)')
                ) }
                @{ t = 'callout'; kind = 'tip'; title = 'Do you need RAG?'; lines = @(
                    'The five Markdown files have about 850 words, roughly 1,100 tokens: you could put them all in the instructions. RAG pays off when the documents are too many or too long for the prompt, change often, or when you need to show which document an answer came from.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. The documents are in course_code\s13_rag\docs; run the keyword agent
python course_code\s13_rag\p201_keyword_search.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`search_docs(...) -> 0 paragraphs` and "I don''t know"', 'That is the weakness of keywords. Try another wording, or wait for vector search.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Ask "Can I get my money back?" and watch which keywords the model tries.'
                    '**2.** Add a sixth document to `docs` with your own policy and ask about it.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'RAG: retrieve relevant text, add it to the conversation, answer from it.'
                    'In Pydantic AI, retrieval is a tool; the model decides what to search for.'
                    'Keyword search misses answers written with other words.'
                ) }
            )
        }

        @{
            n = 98
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'An **embedding** is a list of numbers that represents the meaning of a text. An embedding model turns "We refund the full price" and "How do I get my money back?" into two lists that point in almost the same direction, even though they share no important word. **Cosine similarity** measures that direction: close to 1 means similar meaning. Pydantic AI creates embeddings with the `Embedder` class, for local and cloud models.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Download a free local embedding model with Ollama.'
                    'Prompt #202: three sentences become three vectors of 768 numbers.'
                    'Prompt #203: cosine similarity finds the refund sentence for "money back".'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'What are embeddings? Show me how to create embeddings in Pydantic AI with the Embedder class and a local Ollama model.'
                   label = 'course_code/s13_rag/p202_create_embeddings.py'
                   code = @'
from pydantic_ai import Embedder
from pydantic_ai.embeddings.openai import OpenAIEmbeddingModel
from pydantic_ai.providers.ollama import OllamaProvider

# A small local embedding model in Ollama: free, and your documents never leave your computer
embedder = Embedder(OpenAIEmbeddingModel("nomic-embed-text",
                                         provider=OllamaProvider(base_url="http://localhost:11434/v1")))
# Or a cloud model (needs OPENAI_API_KEY in .env):  embedder = Embedder("openai:text-embedding-3-small")

if __name__ == "__main__":  # the next prompts import `embedder` without running this demo
    sentences = ["We refund the full price within 14 days.",
                 "Bikes arrive in 3 to 5 working days.",
                 "Our workshop services any brand of bike."]
    result = embedder.embed_documents_sync(sentences)  # one call, one vector per text

    print(f"model: {result.model_name}, tokens: {result.usage.input_tokens}")
    for text, vector in zip(result.inputs, result.embeddings):
        print(f"{len(vector)} numbers {[round(x, 3) for x in vector[:4]]}...  <- {text}")
'@
                   run = 'Three sentences from the shop documents'
                   output = @'
model: nomic-embed-text, tokens: 33
768 numbers [0.09, 0.054, -0.159, -0.002]...  <- We refund the full price within 14 days.
768 numbers [-0.037, 0.068, -0.206, 0.029]...  <- Bikes arrive in 3 to 5 working days.
768 numbers [-0.063, 0.048, -0.164, -0.019]...  <- Our workshop services any brand of bike.
'@ }
                @{ t = 'p'; x = 'One call to `embed_documents_sync` returned one vector per sentence, each with 768 numbers. One number alone means nothing; together they place the sentence in a "meaning space". The model runs in Ollama (lecture 24), so it costs nothing and the text stays on your computer. `nomic-embed-text` is not a chat model, and Pydantic AI reaches it through Ollama''s OpenAI-compatible API, as in lecture 24.' }
                @{ t = 'table'; widths = @(3200, 2600, 3226); rows = @(
                    ,@('Embedding model', 'Vector size', 'Notes')
                    ,@('`nomic-embed-text` in Ollama', '768', 'Free and local; `ollama pull nomic-embed-text` (270 MB)')
                    ,@('`openai:text-embedding-3-small`', '1536', 'Cloud, very cheap; needs `OPENAI_API_KEY`')
                    ,@('`voyageai:voyage-3.5`', '1024', 'Cloud; Anthropic has no embedding API of its own and points to Voyage AI')
                ) }

                @{ t = 'prompt'; k = 2
                   learn = 'What is cosine similarity, and how do I use it to compare a question with sentences using embeddings?'
                   label = 'course_code/s13_rag/p203_cosine_similarity.py'
                   code = @'
import math

from p202_create_embeddings import embedder


def cosine(a: list[float], b: list[float]) -> float:
    """1.0 = same direction (same meaning), around 0 = unrelated."""
    dot = sum(x * y for x, y in zip(a, b))
    return dot / (math.sqrt(sum(x * x for x in a)) * math.sqrt(sum(y * y for y in b)))


if __name__ == "__main__":
    sentences = ["We refund the full price within 14 days.",
                 "Bikes arrive in 3 to 5 working days.",
                 "Our workshop services any brand of bike.",
                 "You can pay in 3, 6 or 12 monthly instalments."]
    question = "How do I get my money back?"  # shares no important word with the refund sentence

    docs = embedder.embed_documents_sync(sentences).embeddings
    query = embedder.embed_query_sync(question).embeddings[0]

    print(question)
    for score, text in sorted(((cosine(query, d), s) for d, s in zip(docs, sentences)), reverse=True):
        print(f"  {score:.3f}  {text}")
'@
                   run = 'How do I get my money back?'
                   output = @'
How do I get my money back?
  0.594  We refund the full price within 14 days.
  0.422  You can pay in 3, 6 or 12 monthly instalments.
  0.392  Bikes arrive in 3 to 5 working days.
  0.353  Our workshop services any brand of bike.
'@ }
                @{ t = 'p'; x = 'The refund sentence won clearly (0.594 against 0.422 for the next one), without a single shared keyword: this is the search the keyword tool of lecture 97 could not do. The question was embedded with `embed_query` and the sentences with `embed_documents`; some models treat questions and documents differently, so use the right method for each. The scores are only meaningful compared with each other, and with the same model: unrelated texts score about 0.35 here, not 0.' }
                @{ t = 'callout'; kind = 'warn'; title = 'One model for documents and questions'; lines = @(
                    'Vectors from different embedding models cannot be compared: they live in different spaces, often with a different size. If you change the embedding model, embed all your documents again.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Download the embedding model once (Ollama must be installed, lecture 24)
ollama pull nomic-embed-text

# 2. Activate the environment and run both prompts (no API key needed)
.venv\Scripts\Activate.ps1
python course_code\s13_rag\p202_create_embeddings.py
python course_code\s13_rag\p203_cosine_similarity.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`ModelNotFoundError: status_code: 404, model_name: nomic-embed-text`', 'Run `ollama pull nomic-embed-text`.')
                    ,@('`httpx.ConnectError`', 'Ollama is not running. Start the Ollama app, or run `ollama serve`.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Switch to `Embedder("openai:text-embedding-3-small")` (with `OPENAI_API_KEY` in `.env`). Is the ranking the same? The scores?'
                    '**2.** Add the sentence "Refunds are not possible on Sundays." Does it beat the real refund sentence?'
                    '**3.** Ask in Spanish: "¿Cómo recupero mi dinero?"'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'An embedding is a vector that represents meaning; `Embedder` creates them.'
                    'Cosine similarity compares two vectors: higher means closer in meaning.'
                    'Use the same embedding model for documents and questions.'
                ) }
            )
        }

        @{
            n = 99
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'To search real documents by meaning, you first prepare them once: cut them into **chunks** small enough to be precise, embed every chunk, and store text and vectors in a **vector store**. Then each question needs only one new embedding and a comparison with the stored vectors. Here the store is a plain SQLite table, so you can see exactly what a vector database does.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #204: chunks by Markdown section, with the title and heading in every chunk.'
                    'Prompt #205: 20 chunks and their vectors in a SQLite table.'
                    'Prompt #206: the 3 nearest chunks for a question.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I split documents into chunks for RAG? Show me a simple chunker for Markdown files that keeps the title and heading with each chunk.'
                   label = 'course_code/s13_rag/p204_chunking.py'
                   code = @'
from dataclasses import dataclass
from pathlib import Path

DOCS = Path(__file__).with_name("docs")


@dataclass
class Chunk:
    source: str   # the file the chunk comes from
    heading: str  # the section it belongs to
    text: str     # what gets embedded and shown to the model


def chunk_markdown(path: Path, max_chars: int = 800) -> list[Chunk]:
    """One chunk per '## ' section; long sections are split at paragraph breaks."""
    title, *sections = path.read_text(encoding="utf-8").split("\n## ")
    title = title.strip().removeprefix("# ").splitlines()[0]
    chunks = []
    for section in sections:
        heading, _, body = section.partition("\n")
        piece = ""
        for paragraph in body.strip().split("\n\n"):
            if piece and len(piece) + len(paragraph) > max_chars:
                chunks.append(Chunk(path.name, heading, f"{title} > {heading}\n{piece.strip()}"))
                piece = ""
            piece += paragraph + "\n\n"
        chunks.append(Chunk(path.name, heading, f"{title} > {heading}\n{piece.strip()}"))  # title + heading: context
    return chunks


if __name__ == "__main__":
    chunks = [c for file in sorted(DOCS.glob("*.md")) for c in chunk_markdown(file)]
    print(f"{len(chunks)} chunks from {len(list(DOCS.glob('*.md')))} files, "
          f"{min(len(c.text) for c in chunks)} to {max(len(c.text) for c in chunks)} characters")
    for c in chunks[:4]:
        print(f"  {c.source:<12} {c.heading:<38} {len(c.text):>4} chars")
    small = chunk_markdown(DOCS / "repairs.md", max_chars=250)  # a smaller limit splits long sections
    print(f"repairs.md: {len(chunk_markdown(DOCS / 'repairs.md'))} chunks with max_chars=800, "
          f"{len(small)} with max_chars=250")
    print("\nOne chunk, as the model will see it:\n" + chunks[10].text)
'@
                   run = 'Chunk the five Markdown documents'
                   output = @'
20 chunks from 5 files, 148 to 465 characters
  faq.md       Do you have a physical shop?            177 chars
  faq.md       Can I pay in instalments?               197 chars
  faq.md       Do you price match?                     170 chars
  faq.md       How do I choose the right frame size?   258 chars
repairs.md: 3 chunks with max_chars=800, 4 with max_chars=250

One chunk, as the model will see it:
Returns and refunds > Refunds
We refund the full price to the original payment method within 14 days after the return arrives at our warehouse. The original delivery cost is refunded only if the product was faulty or we sent the wrong item. Gift cards are refunded as a new gift card.
'@ }
                @{ t = 'p'; x = 'Each `##` section became one chunk, and long sections are split at paragraph breaks (with a smaller limit, the price list of `repairs.md` became two chunks). Every chunk starts with "Returns and refunds > Refunds": without that line, a chunk such as "Gift cards are refunded as a new gift card." would lose its context, both for the embedding and for the model that reads it. Good chunks follow the structure of the document.' }
                @{ t = 'table'; widths = @(2400, 6626); rows = @(
                    ,@('Chunk size', 'Effect')
                    ,@('Too small', 'A sentence without its context; the answer is spread over many chunks.')
                    ,@('Too large', 'Several topics in one vector, so the meaning is blurred, and more tokens per answer.')
                    ,@('A section or a few paragraphs', 'A good start: one topic per chunk, with its heading.')
                ) }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I store document chunks and their embeddings in a database, such as SQLite, for vector search?'
                   label = 'course_code/s13_rag/p205_vector_store.py'
                   code = @'
import sqlite3
from array import array
from pathlib import Path

from p202_create_embeddings import embedder
from p204_chunking import DOCS, chunk_markdown

DB = Path(__file__).with_name("rag.db")


def connect() -> sqlite3.Connection:
    db = sqlite3.connect(DB, check_same_thread=False)  # tools may run in another thread (lecture 52)
    db.execute("""CREATE TABLE IF NOT EXISTS chunks (
        id INTEGER PRIMARY KEY, source TEXT, heading TEXT, text TEXT, embedding BLOB)""")
    return db


def index_docs(db: sqlite3.Connection) -> int:
    chunks = [c for file in sorted(DOCS.glob("*.md")) for c in chunk_markdown(file)]
    vectors = embedder.embed_documents_sync([c.text for c in chunks]).embeddings  # one call for all chunks
    db.execute("DELETE FROM chunks")  # simple: rebuild the whole index
    db.executemany("INSERT INTO chunks (source, heading, text, embedding) VALUES (?, ?, ?, ?)",
                   [(c.source, c.heading, c.text, array("f", v).tobytes())  # 768 floats -> 3072 bytes
                    for c, v in zip(chunks, vectors)])
    db.commit()
    return len(chunks)


if __name__ == "__main__":
    db = connect()
    print("indexed chunks:", index_docs(db))
    for row in db.execute("SELECT id, source, heading, length(text), length(embedding) FROM chunks LIMIT 3"):
        print(" ", row)
    print(f"{DB.name}: {DB.stat().st_size / 1024:.0f} KB")
'@
                   run = 'Index the five Markdown documents'
                   output = @'
indexed chunks: 20
  (1, 'faq.md', 'Do you have a physical shop?', 177, 3072)
  (2, 'faq.md', 'Can I pay in instalments?', 197, 3072)
  (3, 'faq.md', 'Do you price match?', 170, 3072)
rag.db: 88 KB
'@ }
                @{ t = 'p'; x = 'All 20 chunks were embedded in **one** call and stored with their source and heading. A vector of 768 floats is saved as 3,072 bytes with `array("f", ...)`, so the whole store is 88 KB. `check_same_thread=False` is the setting from lecture 52: the agent of the next lecture may use the connection from another thread.' }

                @{ t = 'prompt'; k = 3
                   learn = 'How do I find the chunks nearest to a question in my vector store, with embeddings and cosine similarity?'
                   label = 'course_code/s13_rag/p206_nearest_chunks.py'
                   code = @'
import asyncio
import sqlite3
from array import array
from dataclasses import dataclass

from p202_create_embeddings import embedder
from p203_cosine_similarity import cosine
from p205_vector_store import connect


@dataclass
class Hit:
    id: int
    source: str
    heading: str
    text: str
    score: float


async def search(db: sqlite3.Connection, query: str, k: int = 3) -> list[Hit]:
    """Embed the query, compare it with every stored chunk, return the k most similar."""
    q = (await embedder.embed_query(query)).embeddings[0]  # async: agents call it from inside their run
    hits = [Hit(id, source, heading, text, cosine(q, array("f", blob)))
            for id, source, heading, text, blob in db.execute("SELECT id, source, heading, text, embedding FROM chunks")]
    return sorted(hits, key=lambda h: h.score, reverse=True)[:k]


async def main():
    db = connect()  # the index built by Prompt #205
    for question in ["How do I get my money back?", "Who can fix my old bike from another brand?"]:
        print(question)
        for hit in await search(db, question):
            print(f"  {hit.score:.3f}  #{hit.id:<3} {hit.source} > {hit.heading}")


if __name__ == "__main__":
    asyncio.run(main())  # one event loop for all searches
'@
                   run = 'How do I get my money back? / Who can fix my old bike from another brand?'
                   output = @'
How do I get my money back?
  0.647  #10  returns.md > How to start a return
  0.643  #11  returns.md > Refunds
  0.595  #9   returns.md > Return period
Who can fix my old bike from another brand?
  0.699  #6   repairs.md > Booking a service
  0.627  #8   repairs.md > Collection and delivery
  0.627  #17  warranty.md > What the warranty covers
'@ }
                @{ t = 'p'; x = '`search` embeds the question, compares it with every stored vector and keeps the best `k`. Both questions found the right sections: three chunks about returns for "money back", and "Booking a service" ("our workshops service any brand") for the old bike. `search` is `async` because the agents of the next lectures call it from inside their run; `asyncio.run(main())` runs both searches in one event loop.' }
                @{ t = 'callout'; kind = 'tip'; title = 'When you need a real vector database'; lines = @(
                    'Comparing with every chunk in Python is fine up to a few tens of thousands of chunks. Beyond that, use a store with a vector index, which finds the nearest vectors without comparing all of them: `sqlite-vec` (an SQLite extension), PostgreSQL with `pgvector`, Chroma or Qdrant. The steps stay the same: chunk, embed, store, search.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (Ollama must be running with nomic-embed-text)
.venv\Scripts\Activate.ps1

# 2. Chunk, index (creates rag.db), then search
python course_code\s13_rag\p204_chunking.py
python course_code\s13_rag\p205_vector_store.py
python course_code\s13_rag\p206_nearest_chunks.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`ModuleNotFoundError: No module named p202_create_embeddings`', 'Run the scripts as files from the course folder, as above, so Python finds the files next to them.')
                    ,@('`RuntimeError: Event loop is closed`', 'Run all searches inside one `asyncio.run(main())`, not one `asyncio.run` per search.')
                    ,@('Prompt #206 prints nothing', 'The store is empty: run Prompt #205 first.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Remove the "title > heading" line from the chunks, index again and compare the scores in Prompt #206.'
                    '**2.** Search with `k=5` and look at where the scores drop.'
                    '**3.** Ask a question none of the documents answers. How high is the best score?'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Chunk by the structure of the document, and keep the title and heading in each chunk.'
                    'Embed all chunks once and store text, source and vector together.'
                    'Search: embed the question, compare, keep the `k` nearest chunks.'
                ) }
            )
        }

        @{
            n = 100
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Now the search becomes a **tool**. The agent writes its own search query, calls `retrieve`, and answers from the chunks it gets back. The database comes in through the dependencies, as in Section 6. Then we control how much text reaches the model: fewer chunks cost fewer tokens, and a **minimum score** keeps unrelated chunks out completely.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #207: a `retrieve` tool over the vector store.'
                    'Prompt #208: `k` and `min_score`, and what they do to tokens and to off-topic questions.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I give a Pydantic AI agent a retrieve tool that searches my vector store, with the database passed as a dependency?'
                   label = 'course_code/s13_rag/p207_retrieve_tool.py'
                   code = @'
import sqlite3
from dataclasses import dataclass

from pydantic_ai import Agent, RunContext

from p205_vector_store import connect
from p206_nearest_chunks import search


@dataclass
class Deps:
    db: sqlite3.Connection  # the vector store, injected like any dependency (lecture 49)


agent = Agent("anthropic:claude-haiku-5-5", deps_type=Deps, instructions=(
    "You are the customer assistant of Ridgeway Cycles. Use retrieve to find information, and answer "
    "only from what it returns. If it does not answer the question, say you don't know. Two sentences."))


@agent.tool
async def retrieve(ctx: RunContext[Deps], query: str) -> str:
    """Find the parts of the shop's documents that are most relevant to a search query."""
    hits = await search(ctx.deps.db, query, k=3)
    print(f"  retrieve({query!r}) -> {[f'#{h.id}' for h in hits]}")
    return "\n\n".join(h.text for h in hits)


if __name__ == "__main__":
    deps = Deps(db=connect())
    for question in ["Can I get my money back if I don't like my bike?", "Do you fix bikes from other brands?"]:
        print(question)
        print(agent.run_sync(question, deps=deps).output, "\n")
'@
                   run = 'Can I get my money back if I don''t like my bike? / Do you fix bikes from other brands?'
                   output = @'
Can I get my money back if I don't like my bike?
  retrieve('return policy refund for bikes') -> ['#9', '#10', '#11']
Yes, you can return a bike within 30 days of delivery if it has fewer than 50 km on the odometer and no damage. We'll refund the full price to your original payment method within 14 days after the return reaches our warehouse, though the original delivery cost is refunded only if the bike was faulty or we sent the wrong item.

Do you fix bikes from other brands?
  retrieve('Do you repair bikes from other brands?') -> ['#6', '#7', '#17']
Yes, our workshops in Leeds and York service any brand of bike, not just Ridgeway. You can book online or call 0113 496 0123, and most services are ready the next working day.
'@ }
                @{ t = 'p'; x = 'The model wrote its own queries ("return policy refund for bikes"), got three chunks each time and answered with the exact details: 30 days, 50 km, 14 days, the phone number. The tool is `async` and awaits `search`.' }
                @{ t = 'callout'; kind = 'warn'; title = 'Use await inside the tool'; lines = @(
                    'In a first version, the tool was a normal `def` and called `embed_query_sync`. The run never finished: the synchronous call waited for the event loop that was busy running the agent. Inside a tool, always use the async version, `await embedder.embed_query(...)`, in an `async def` tool.'
                ) }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I limit the retrieved context in a RAG agent: the number of chunks and a minimum similarity score?'
                   label = 'course_code/s13_rag/p208_limit_context.py'
                   code = @'
import sqlite3
from dataclasses import dataclass

from pydantic_ai import Agent, RunContext

from p205_vector_store import connect
from p206_nearest_chunks import search


@dataclass
class Deps:
    db: sqlite3.Connection
    k: int = 3              # at most k chunks...
    min_score: float = 0.0  # ...and only chunks at least this similar to the query


agent = Agent("anthropic:claude-haiku-5-5", deps_type=Deps, instructions=(
    "You are the customer assistant of Ridgeway Cycles. Use retrieve to find information, and answer "
    "only from what it returns. If it does not answer the question, say you don't know. One sentence."))


@agent.tool
async def retrieve(ctx: RunContext[Deps], query: str) -> str:
    """Find the parts of the shop's documents that are most relevant to a search query."""
    hits = [h for h in await search(ctx.deps.db, query, k=ctx.deps.k) if h.score >= ctx.deps.min_score]
    print(f"  retrieve({query!r}) -> {[f'#{h.id} {h.score:.2f}' for h in hits]}")
    return "\n\n".join(h.text for h in hits) or "No relevant documents found."


if __name__ == "__main__":
    db = connect()
    for deps in [Deps(db, k=20), Deps(db, k=3), Deps(db, k=3, min_score=0.6)]:
        print(f"--- k={deps.k}, min_score={deps.min_score}")
        for question in ["How much is an e-bike service?", "What is the capital of Australia?"]:
            result = agent.run_sync(question, deps=deps)
            print(f"  {result.output}  [input tokens: {result.usage.input_tokens}]")
'@
                   run = 'How much is an e-bike service? / What is the capital of Australia? (three settings)'
                   output = @'
--- k=20, min_score=0.0
  retrieve('e-bike service price') -> ['#7 0.77', '#14 0.69', '#8 0.64', '#6 0.62', '#17 0.61', '#9 0.59', '#15 0.56', '#10 0.56', '#5 0.53', '#13 0.52', '#19 0.51', '#1 0.51', '#2 0.46', '#11 0.46', '#18 0.45', '#3 0.44', '#12 0.43', '#20 0.42', '#4 0.41', '#16 0.40']
  An e-bike service at Ridgeway Cycles costs 149 GBP, which covers a full service plus a motor and battery check with software update (parts are charged separately).  [input tokens: 2638]
  retrieve('capital of Australia') -> ['#8 0.44', '#9 0.42', '#1 0.41', '#10 0.39', '#6 0.39', '#13 0.39', '#16 0.38', '#15 0.38', '#14 0.37', '#11 0.37', '#12 0.37', '#4 0.36', '#5 0.36', '#18 0.36', '#7 0.35', '#20 0.35', '#3 0.35', '#2 0.34', '#19 0.32', '#17 0.32']
  I can only answer from Ridgeway Cycles' documents, and they don't say anything about the capital of Australia, so I don't know. I can help with questions about our shops, deliveries, returns, repairs, warranties, or payment options.  [input tokens: 2701]
--- k=3, min_score=0.0
  retrieve('e-bike service price') -> ['#7 0.77', '#14 0.69', '#8 0.64']
  An e-bike service costs 149 GBP, which includes a full service plus a motor and battery check with a software update, and parts are charged separately.  [input tokens: 1336]
  retrieve('capital of Australia') -> ['#8 0.44', '#9 0.42', '#1 0.41']
  I'm sorry, but I don't know the capital of Australia, since my search only returned information about Ridgeway Cycles' services, returns, and shop locations. I can help with questions about those topics, such as collection and delivery for repairs, our return policy, or our Leeds and York shop hours.  [input tokens: 1241]
--- k=3, min_score=0.6
  retrieve('e-bike service price') -> ['#7 0.77', '#14 0.69', '#8 0.64']
  An e-bike service costs 149 GBP, which includes a full service plus a motor and battery check with a software update, and parts are charged separately.  [input tokens: 1336]
  retrieve('capital of Australia') -> []
  I don't know; the Ridgeway Cycles documents don't contain that information.  [input tokens: 1091]
'@ }
                @{ t = 'p'; x = 'With `k=20` the model received the whole library for every question: 2,638 input tokens, and the same answer as with `k=3` at 1,336 tokens. Half the cost, for nothing. The off-topic question shows the second problem: search always returns the *nearest* chunks, even when nothing is near. With `min_score=0.6`, no chunk passed (the best scored 0.44), the tool said "No relevant documents found", and the model gave a short "I don''t know" at the lowest cost.' }
                @{ t = 'table'; widths = @(2600, 3200, 3226); rows = @(
                    ,@('Setting', 'Input tokens, e-bike question', 'Off-topic question')
                    ,@('`k=20`', '2,638', '20 unrelated chunks sent')
                    ,@('`k=3`', '1,336', '3 unrelated chunks sent')
                    ,@('`k=3, min_score=0.6`', '1,336', 'nothing sent')
                ) }
                @{ t = 'callout'; kind = 'tip'; title = 'Choose min_score from your own data'; lines = @(
                    'Scores depend on the embedding model: here related chunks scored 0.6 to 0.8 and unrelated ones about 0.3 to 0.45. Print the scores for some real questions, as Prompt #208 does, before you choose a threshold.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (key in .env, Ollama running, rag.db from Prompt #205)
.venv\Scripts\Activate.ps1

# 2. Run both agents
python course_code\s13_rag\p207_retrieve_tool.py
python course_code\s13_rag\p208_limit_context.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('The run hangs after the first `retrieve`', 'The tool calls a `_sync` method. Make it `async def` and `await` the search.')
                    ,@('`sqlite3.ProgrammingError: SQLite objects created in a thread ...`', 'Open the database with `check_same_thread=False` (lecture 52).')
                    ,@('The model answers from its own knowledge', 'Make the instructions strict: "answer only from what retrieve returns".')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Set `min_score=0.75`. Which real questions now get "I don''t know"?'
                    '**2.** Print the `query` the model sends for five questions of your own. Is it better than your question?'
                    '**3.** Combine both tools: give the agent the keyword search of Prompt #201 for codes and names.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Retrieval is an `async` tool; the vector store comes in through the deps.'
                    'Fewer, better chunks: same answers, fewer tokens.'
                    'A minimum score keeps unrelated text out and makes "I don''t know" easy.'
                ) }
            )
        }

        @{
            n = 101
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'An answer from your documents is only useful if people can check it. So we ask for **structured output with sources**: the ids of the chunks the answer is based on. Then we go further: every citation must quote a sentence, and an output validator checks that the chunk was really retrieved and that the quote is really in it. If not, the model is asked to try again.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #209: an `Answer` model with the ids of its sources.'
                    'Prompt #210: citations with quotes, and a validator that checks them.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I make a Pydantic AI RAG agent return an answer with its sources as structured output?'
                   label = 'course_code/s13_rag/p209_answer_sources.py'
                   code = @'
import sqlite3
from dataclasses import dataclass

from pydantic import BaseModel, Field
from pydantic_ai import Agent, RunContext

from p205_vector_store import connect
from p206_nearest_chunks import search


class Answer(BaseModel):
    answer: str
    sources: list[int] = Field(description="The ids of the chunks that support the answer, such as [11]")


@dataclass
class Deps:
    db: sqlite3.Connection


agent = Agent("anthropic:claude-haiku-5-5", deps_type=Deps, output_type=Answer, instructions=(
    "You are the customer assistant of Ridgeway Cycles. Use retrieve, answer only from what it returns, "
    "in at most three sentences, and list the chunk ids you used."))


@agent.tool
async def retrieve(ctx: RunContext[Deps], query: str) -> str:
    """Find the parts of the shop's documents that are most relevant to a search query."""
    hits = await search(ctx.deps.db, query, k=3)
    return "\n\n".join(f"[chunk #{h.id}] {h.text}" for h in hits)  # each chunk carries its id


if __name__ == "__main__":
    db = connect()
    question = "I ordered a bike for 29 GBP delivery and want to send it back. What do I get back?"
    result = agent.run_sync(question, deps=Deps(db))
    print(result.output.answer)
    for chunk_id in result.output.sources:  # turn ids into readable sources
        source, heading = db.execute("SELECT source, heading FROM chunks WHERE id = ?", (chunk_id,)).fetchone()
        print(f"  source #{chunk_id}: {source} > {heading}")
'@
                   run = 'I ordered a bike for 29 GBP delivery and want to send it back. What do I get back?'
                   output = @'
You can return a bike within 30 days of delivery if it has fewer than 50 km on the odometer and no damage, and you get the full price refunded to your original payment method within 14 days after it reaches our warehouse. However, the original 29 GBP delivery cost is refunded only if the bike was faulty or we sent the wrong item, so for a standard return the 29 GBP would not come back.
  source #9: returns.md > Return period
  source #11: returns.md > Refunds
  source #14: shipping.md > Delivery costs
'@ }
                @{ t = 'p'; x = 'The tool labels each chunk with its id (`[chunk #11]`), and `Answer.sources` asks for the ids that support the answer. The model used three chunks from two files, and your code turned the ids into readable sources with one SQL query. Ids are short, easy for the model to copy, and you can always look them up: much safer than asking the model to write file names.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I check that the sources in a RAG answer really exist, with an output validator that verifies chunk ids and quotes?'
                   label = 'course_code/s13_rag/p210_check_sources.py'
                   code = @'
import re
import sqlite3
from dataclasses import dataclass, field

from pydantic import BaseModel, Field
from pydantic_ai import Agent, ModelRetry, RunContext

from p205_vector_store import connect
from p206_nearest_chunks import search


class Citation(BaseModel):
    chunk_id: int
    quote: str = Field(description="One sentence copied word for word from that chunk")


class Answer(BaseModel):
    answer: str
    citations: list[Citation]


@dataclass
class Deps:
    db: sqlite3.Connection
    retrieved: dict[int, str] = field(default_factory=dict)  # every chunk this run has seen, by id


agent = Agent("anthropic:claude-haiku-5-5", deps_type=Deps, output_type=Answer, instructions=(
    "You are the customer assistant of Ridgeway Cycles. Use retrieve, answer only from what it returns, "
    "in at most three sentences, and support the answer with citations."))


@agent.tool
async def retrieve(ctx: RunContext[Deps], query: str) -> str:
    """Find the parts of the shop's documents that are most relevant to a search query."""
    hits = await search(ctx.deps.db, query, k=3)
    ctx.deps.retrieved.update({h.id: h.text for h in hits})
    return "\n\n".join(f"[chunk #{h.id}] {h.text}" for h in hits)


def normalize(text: str) -> str:
    return re.sub(r"\s+", " ", text).strip().lower()


def find_problem(answer: Answer, retrieved: dict[int, str]) -> str | None:
    """Return what is wrong with the citations, or None if every citation is real."""
    for c in answer.citations:
        if c.chunk_id not in retrieved:  # an id the model never received: invented
            return f"Chunk #{c.chunk_id} was never retrieved. Cite only chunks returned by retrieve."
        if normalize(c.quote) not in normalize(retrieved[c.chunk_id]):  # not really in the chunk
            return f"The quote {c.quote!r} is not in chunk #{c.chunk_id}. Copy the sentence exactly."
    return None


@agent.output_validator
def check_citations(ctx: RunContext[Deps], output: Answer) -> Answer:
    if problem := find_problem(output, ctx.deps.retrieved):
        print("  rejected:", problem)
        raise ModelRetry(problem)  # the model gets the problem and tries again (lecture 32)
    return output


if __name__ == "__main__":
    question = ("My e-bike battery is 18 months old and only holds half its charge. "
                "Is that covered, and how do I claim?")
    deps = Deps(connect())
    result = agent.run_sync(question, deps=deps)
    print(result.output.answer)
    for c in result.output.citations:
        print(f"  #{c.chunk_id}: \"{c.quote}\"")

    # The check, tested on two bad answers (no model needed)
    for bad in [Citation(chunk_id=3, quote="Batteries have a 5-year warranty."),
                Citation(chunk_id=20, quote="Batteries under 60% capacity are replaced.")]:
        print("check:", find_problem(Answer(answer="...", citations=[bad]), deps.retrieved))
'@
                   run = 'My e-bike battery is 18 months old and only holds half its charge. Is that covered, and how do I claim?'
                   output = @'
Your battery is likely covered: at 18 months it is within the 2-year warranty, and holding half its charge is below the 60% threshold, though the warranty ends earlier if the battery reaches 500 full charge cycles first. To claim, email warranty@ridgeway-cycles.example with your order number, photos of the problem, and a short description; technicians reply within 3 working days.
  #17: "E-bike motors and batteries have a 2-year warranty, or 500 full charge cycles, whichever comes first."
  #20: "A battery that keeps less than 60 percent of its original capacity within the warranty period is considered faulty and is replaced."
  #19: "Email warranty@ridgeway-cycles.example with your order number, photos of the problem and a short description."
check: Chunk #3 was never retrieved. Cite only chunks returned by retrieve.
check: The quote 'Batteries under 60% capacity are replaced.' is not in chunk #20. Copy the sentence exactly.
'@ }
                @{ t = 'p'; x = 'The answer combined three facts from two chunks of the warranty page, and each citation quotes the exact sentence. `retrieve` records every chunk it returns in `deps.retrieved`, so the validator knows what the model has really seen. In our runs, Haiku quoted correctly the first time, so the validator never had to reject anything. That is why the last two lines test `find_problem` directly on two bad answers: an id that was never retrieved, and a quote that sounds right but is not in the chunk. Both were caught, and in a run each would become a `ModelRetry` with the reason (lecture 32).' }
                @{ t = 'callout'; kind = 'tip'; title = 'Keep checks in plain functions'; lines = @(
                    'Putting the logic in `find_problem` and calling it from the validator makes the check easy to test without a model. Section 14 builds on this idea.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (key in .env, Ollama running, rag.db from Prompt #205)
.venv\Scripts\Activate.ps1

# 2. Run both prompts
python course_code\s13_rag\p209_answer_sources.py
python course_code\s13_rag\p210_check_sources.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`TypeError: cannot unpack non-iterable NoneType object` in Prompt #209', 'The model cited an id that does not exist. Prompt #210 shows how to catch that.')
                    ,@('`UnexpectedModelBehavior: Exceeded maximum output retries`', 'The model could not fix its citations. Raise the retries (lecture 77) or relax the check, for example compare without punctuation.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Ask a question about two topics, such as returns and the warranty. Are both sources cited?'
                    '**2.** In `find_problem`, also reject answers with no citations at all.'
                    '**3.** Print `result.all_messages()` after a run and find the retrieved chunks.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Label chunks with ids and ask for the ids of the sources in the output model.'
                    'Your code, not the model, turns ids into file names and headings.'
                    'An output validator can check that every cited chunk and quote is real.'
                ) }
            )
        }

        @{
            n = 102
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'The section project puts everything together for a whole folder: the five Markdown pages and a 5-page PDF manual for the Volt 500 e-bike. The indexer stores the **page number** of every PDF chunk and skips files that have not changed. A chat agent answers follow-up questions, and the final agent cites its sources down to the page, so a customer can open the manual at the right place.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #211: index a folder of Markdown and PDF files, with page numbers and change detection.'
                    'Prompt #212: chat with the documents; follow-up questions become complete searches.'
                    'Prompt #213: answers that cite file and page.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I index a folder of Markdown and PDF documents for RAG, keep the page number of each PDF chunk, and skip files that have not changed?'
                   label = 'course_code/s13_rag/p211_index_folder.py'
                   code = @'
import asyncio
import hashlib
import sqlite3
from array import array
from dataclasses import dataclass
from pathlib import Path

from pypdf import PdfReader

from p202_create_embeddings import embedder
from p203_cosine_similarity import cosine
from p204_chunking import DOCS, chunk_markdown

LIBRARY = Path(__file__).with_name("library.db")


def connect() -> sqlite3.Connection:
    db = sqlite3.connect(LIBRARY, check_same_thread=False)
    db.executescript("""
        CREATE TABLE IF NOT EXISTS files (name TEXT PRIMARY KEY, sha256 TEXT);
        CREATE TABLE IF NOT EXISTS chunks (id INTEGER PRIMARY KEY, source TEXT, page INTEGER,
                                           heading TEXT, text TEXT, embedding BLOB);""")
    return db


def read_chunks(path: Path) -> list[tuple[int | None, str, str]]:
    """(page, heading, text) for each chunk. PDFs: one chunk per page, so every chunk knows its page."""
    if path.suffix == ".md":
        return [(None, c.heading, c.text) for c in chunk_markdown(path)]
    chunks = []
    for number, page in enumerate(PdfReader(path).pages, start=1):
        text = page.extract_text().strip()
        chunks.append((number, text.splitlines()[0], f"{path.name}, page {number}\n{text}"))
    return chunks


async def index_folder(db: sqlite3.Connection, folder: Path = DOCS) -> None:
    for path in sorted(p for p in folder.iterdir() if p.suffix in (".md", ".pdf")):
        sha = hashlib.sha256(path.read_bytes()).hexdigest()
        if db.execute("SELECT 1 FROM files WHERE name = ? AND sha256 = ?", (path.name, sha)).fetchone():
            print(f"  {path.name:<16} unchanged, skipped")  # no need to pay for embeddings again
            continue
        chunks = read_chunks(path)
        vectors = (await embedder.embed_documents([text for _, _, text in chunks])).embeddings
        db.execute("DELETE FROM chunks WHERE source = ?", (path.name,))  # replace the old version
        db.executemany("INSERT INTO chunks (source, page, heading, text, embedding) VALUES (?, ?, ?, ?, ?)",
                       [(path.name, page, heading, text, array("f", v).tobytes())
                        for (page, heading, text), v in zip(chunks, vectors)])
        db.execute("INSERT OR REPLACE INTO files VALUES (?, ?)", (path.name, sha))
        db.commit()
        print(f"  {path.name:<16} {len(chunks)} chunks indexed")


@dataclass
class Hit:
    id: int
    source: str
    page: int | None
    text: str
    score: float


async def search(db: sqlite3.Connection, query: str, k: int = 3) -> list[Hit]:
    q = (await embedder.embed_query(query)).embeddings[0]
    hits = [Hit(id, source, page, text, cosine(q, array("f", blob)))
            for id, source, page, text, blob in db.execute("SELECT id, source, page, text, embedding FROM chunks")]
    return sorted(hits, key=lambda h: h.score, reverse=True)[:k]


if __name__ == "__main__":
    db = connect()
    asyncio.run(index_folder(db))
    files, chunks = db.execute("SELECT (SELECT count(*) FROM files), (SELECT count(*) FROM chunks)").fetchone()
    print(f"library: {files} files, {chunks} chunks")
'@
                   run = 'Index course_code/s13_rag/docs, then run again'
                   output = @'
  faq.md           5 chunks indexed
  repairs.md       3 chunks indexed
  returns.md       4 chunks indexed
  shipping.md      4 chunks indexed
  volt_manual.pdf  5 chunks indexed
  warranty.md      4 chunks indexed
library: 6 files, 25 chunks
'@ }
                @{ t = 'code'; label = 'Output (second run)'; x = @'
  faq.md           unchanged, skipped
  repairs.md       unchanged, skipped
  returns.md       unchanged, skipped
  shipping.md      unchanged, skipped
  volt_manual.pdf  unchanged, skipped
  warranty.md      unchanged, skipped
library: 6 files, 25 chunks
'@ }
                @{ t = 'p'; x = '`pypdf` reads the text of each PDF page, and each page became one chunk with its number in the `page` column (pages longer than a few paragraphs should be split further, as in Prompt #204). The `files` table stores a SHA-256 fingerprint of every file: the second run found all six unchanged and embedded nothing. Edit one file and only that file is indexed again, its old chunks replaced. The indexer reuses the embedder, the cosine function and the Markdown chunker of the previous lectures.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I build a chat with my documents in Pydantic AI, where follow-up questions use the conversation history?'
                   label = 'course_code/s13_rag/p212_chat_docs.py'
                   code = @'
import sqlite3
from dataclasses import dataclass

from pydantic_ai import Agent, RunContext

from p211_index_folder import connect, search


@dataclass
class Deps:
    db: sqlite3.Connection


agent = Agent("anthropic:claude-haiku-5-5", deps_type=Deps, instructions=(
    "You are the assistant of Ridgeway Cycles. For every question, call retrieve with a complete search query "
    "(not 'and that?'), and answer only from what it returns. If it does not say, answer that you don't know. "
    "Two sentences at most."))


@agent.tool
async def retrieve(ctx: RunContext[Deps], query: str) -> str:
    """Search the shop's documents and the e-bike manual."""
    hits = await search(ctx.deps.db, query, k=3)
    print(f"  retrieve({query!r}) -> {[h.source + (f' p.{h.page}' if h.page else '') for h in hits]}")
    return "\n\n".join(h.text for h in hits)


if __name__ == "__main__":
    deps = Deps(connect())  # the library built by Prompt #211
    history = []
    for question in ["How long does it take to charge the Volt 500?",
                     "And if I only charge it to 80 percent?",
                     "Can I do that in my garage in winter?",
                     "Thanks! Is your York shop open on Sundays?"]:
        print(f"> {question}")
        result = agent.run_sync(question, deps=deps, message_history=history)
        history = result.all_messages()
        print(f"  {result.output}\n")
'@
                   run = 'Four chat turns about charging an e-bike'
                   output = @'
> How long does it take to charge the Volt 500?
  retrieve('How long does it take to fully charge the Volt 500 e-bike battery?') -> ['volt_manual.pdf p.2', 'volt_manual.pdf p.1', 'volt_manual.pdf p.5']
  A full charge from empty takes about 4.5 hours with the 4 A charger, and going from 0 to 80 percent takes about 2.5 hours. Charge indoors at 10 to 30 °C, and use only the Ridgeway charger.

> And if I only charge it to 80 percent?
  retrieve('How long does it take to charge the Volt 500 e-bike battery from empty to 80 percent with the 4 A charger?') -> ['volt_manual.pdf p.2', 'volt_manual.pdf p.1', 'volt_manual.pdf p.5']
  Charging from empty to 80 percent takes about 2.5 hours with the 4 A charger, according to the manual. The manual doesn't say how long the last 20 percent takes, so I don't know how long a full charge from 80 to 100 percent would add.

> Can I do that in my garage in winter?
  retrieve('Volt 500 e-bike battery charging in a garage in winter, temperature limits for charging indoors and storing below freezing') -> ['volt_manual.pdf p.2', 'volt_manual.pdf p.1', 'volt_manual.pdf p.3']
  Yes, if the garage stays between 10 and 30 °C, since the manual says to charge indoors within that range. The manual doesn't mention garages specifically, so if yours is unheated and colder than 10 °C, charge the battery indoors instead.

> Thanks! Is your York shop open on Sundays?
  retrieve('Ridgeway Cycles York shop opening hours on Sundays') -> ['faq.md', 'repairs.md', 'volt_manual.pdf p.5']
  No, the York shop is open Monday to Saturday from 9:00 to 18:00, so it is closed on Sundays. For anything else, you can call the Leeds and York workshops on 0113 496 0123.
'@ }
                @{ t = 'p'; x = 'Look at the queries. "And if I only charge it to 80 percent?" means nothing on its own, but with the history the model searched for "...the Volt 500 e-bike battery from empty to 80 percent...". "Can I do that in my garage in winter?" became a search about charging temperatures. The instructions ask for complete queries, and the message history (Section 7) gives the model what it needs to write them. The last question moved to the FAQ without trouble. The model also said clearly what the manual does not say.' }

                @{ t = 'prompt'; k = 3
                   learn = 'How do I make a RAG agent cite the file and the page number of each source, using the page numbers stored in my index?'
                   label = 'course_code/s13_rag/p213_page_numbers.py'
                   code = @'
import sqlite3
from dataclasses import dataclass

from pydantic import BaseModel, Field
from pydantic_ai import Agent, RunContext

from p211_index_folder import connect, search


class Answer(BaseModel):
    answer: str
    sources: list[int] = Field(description="The ids of the chunks that support the answer")


@dataclass
class Deps:
    db: sqlite3.Connection


agent = Agent("anthropic:claude-haiku-5-5", deps_type=Deps, output_type=Answer, instructions=(
    "You are the assistant of Ridgeway Cycles. Use retrieve once for each part of the question, answer only "
    "from what it returns, in at most three sentences, and list the chunk ids you used."))


@agent.tool
async def retrieve(ctx: RunContext[Deps], query: str) -> str:
    """Search the shop's documents and the e-bike manual."""
    hits = await search(ctx.deps.db, query, k=4)
    return "\n\n".join(f"[chunk #{h.id}] {h.text}" for h in hits)


def cite(db: sqlite3.Connection, chunk_id: int) -> str:
    """Your code, not the model, turns an id into a citation: the page numbers are always right."""
    source, page, heading = db.execute("SELECT source, page, heading FROM chunks WHERE id = ?",
                                       (chunk_id,)).fetchone()
    return f"{source}, page {page} ({heading})" if page else f"{source} ({heading})"


if __name__ == "__main__":
    deps = Deps(connect())
    for question in ["My display shows E07 halfway up a long hill. What should I do?",
                     "How often does my Volt 500 need a service, and what does it cost?"]:
        result = agent.run_sync(question, deps=deps)
        print(f"> {question}\n{result.output.answer}")
        for chunk_id in sorted(set(result.output.sources)):
            print(f"  [{chunk_id}] {cite(deps.db, chunk_id)}")
        print()
'@
                   run = 'My display shows E07 halfway up a long hill. What should I do? / How often does my Volt 500 need a service, and what does it cost?'
                   output = @'
> My display shows E07 halfway up a long hill. What should I do?
E07 means the motor has overheated. Stop and let it rest for 15 minutes; on long climbs, switch to a lower assistance mode to reduce the load. If the code returns after that, turn the system off and on again and follow the manual's error table.
  [20] volt_manual.pdf, page 4 (Error codes)

> How often does my Volt 500 need a service, and what does it cost?
The Volt 500 needs an e-bike service every 3,000 km or once a year, which includes a motor and battery check and software update, and it costs 149 GBP. Checks for brake pads and chain wear are due every 1,000 km or 6 months. Your first service is free at a Ridgeway workshop after the first 6 weeks, and parts are charged separately.
  [7] repairs.md (Service prices)
  [21] volt_manual.pdf, page 5 (Maintenance schedule)
'@ }
                @{ t = 'p'; x = 'The E07 answer points to page 4 of the manual, where the error table is. The second question needed two documents: the schedule is in the manual (page 5) and the price is in `repairs.md`. In a first version the agent searched once, found only the manual, and said the cost was not listed; "use retrieve once for each part of the question" fixed it. The model only returns chunk ids; `cite` reads the file, page and heading from the database, so a page number can never be invented.' }
                @{ t = 'callout'; kind = 'idea'; title = 'End of Section 13'; lines = @(
                    'Your agents can now answer from your own documents: chunked, embedded, stored, retrieved by meaning, and cited down to the page. Section 14 shows how to prove that agents like these work, with tests, evaluations and tracing.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment and install the PDF reader once
.venv\Scripts\Activate.ps1
pip install pypdf

# 2. Index the folder (creates library.db; Ollama must be running), then chat
python course_code\s13_rag\p211_index_folder.py
python course_code\s13_rag\p212_chat_docs.py
python course_code\s13_rag\p213_page_numbers.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`ModuleNotFoundError: No module named pypdf`', 'Run `pip install pypdf` in the activated environment.')
                    ,@('A PDF page gives no text', 'It is a scanned image. Use a PDF with real text, or send the page to a model as a document (lecture 72).')
                    ,@('The answer covers only part of a question', 'Tell the agent to call retrieve once for each part of the question.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Put a PDF of your own in `docs`, run Prompt #211 and ask about it in Prompt #212.'
                    '**2.** Turn Prompt #212 into a real chat with `input()` (lecture 58).'
                    '**3.** Add the quote check of Prompt #210 to Prompt #213.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Index a folder once; store the page of each PDF chunk and a fingerprint of each file.'
                    'With message history, the model turns follow-ups into complete search queries.'
                    'Ask for chunk ids and build citations with file and page in your own code.'
                ) }
            )
        }

        @{
            n = 103
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'A normal function returns the same result for the same input, so a test can compare it with one exact value. An agent does not: run the same email three times and you get three different replies. The answer is not to stop testing, but to test the right things: the **structure** of the output, the **decisions** (category, urgency), the **tool calls**, and the **facts** a reply must contain. This section tests one agent from every side: a ticket triage agent for Ridgeway Cycles, the bike shop of Section 13.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'The agent under test: a triage agent with two tools and a structured output.'
                    'Prompt #214: the same email three times, and what changed.'
                    'What to test, what not to test, and the three tools of this section: tests, evals and traces.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'Why is testing an AI agent different from testing normal code? Show me what changes and what stays the same when I run the same email through an agent three times.'
                   label = 'course_code/s14_testing/p214_triage_agent.py'
                   code = @'
from dataclasses import dataclass
from typing import Literal

from pydantic import BaseModel, Field
from pydantic_ai import Agent, RunContext

ORDERS = {"RC-1001": "delivered on 2 December", "RC-1002": "delayed at the warehouse, new delivery date 18 December"}
POLICIES = {
    "returns": "Returns are accepted within 30 days of delivery, with fewer than 50 km on the bike.",
    "repairs": "The workshop repairs any brand of bike; a standard service costs 65 GBP.",
    "delivery": "Bikes arrive in 3 to 5 working days; delayed orders can be cancelled for a full refund.",
}


@dataclass
class Deps:
    orders: dict[str, str]  # the order database, injected so that tests can use their own


class Triage(BaseModel):
    category: Literal["refund", "delivery", "repair", "other"]
    urgent: bool = Field(description="True if the customer is angry or needs the bike within a few days")
    reply: str = Field(description="A short, polite reply to the customer")


triage_agent = Agent("anthropic:claude-haiku-5-5", deps_type=Deps, output_type=Triage, instructions=(
    "You triage customer emails for Ridgeway Cycles, a bike shop. If the email mentions an order number, "
    "look it up with order_status before you reply. Use shop_policy when a rule of the shop applies. "
    "The reply has at most two sentences."))


@triage_agent.tool
def order_status(ctx: RunContext[Deps], order_id: str) -> str:
    """Get the status of an order, such as RC-1001."""
    return ctx.deps.orders.get(order_id.upper(), f"There is no order {order_id}.")


@triage_agent.tool_plain
def shop_policy(topic: Literal["returns", "repairs", "delivery"]) -> str:
    """Get the shop's rules about returns, repairs or delivery."""
    return POLICIES[topic]


def tool_calls(messages) -> list[str]:
    """The tool calls in a run, as text such as order_status(order_id='RC-1002')."""
    return [f"{p.tool_name}({', '.join(f'{k}={v!r}' for k, v in p.args_as_dict().items())})"
            for m in messages for p in m.parts if p.part_kind == "tool-call" and p.tool_name != "final_result"]


if __name__ == "__main__":
    email = "My order RC-1002 still hasn't arrived and I need the bike for a race on Saturday!"
    for i in range(3):  # the same email, three runs
        result = triage_agent.run_sync(email, deps=Deps(ORDERS))
        t = result.output
        print(f"Run {i + 1}: category={t.category} urgent={t.urgent} tools={tool_calls(result.all_messages())}")
        print(f"  {t.reply}")
'@
                   run = 'My order RC-1002 still hasn''t arrived and I need the bike for a race on Saturday! (three times)'
                   output = @'
Run 1: category=delivery urgent=True tools=["order_status(order_id='RC-1002')", "shop_policy(topic='delivery')"]
  Your order RC-1002 is delayed at our warehouse, with a new delivery date of 18 December, so unfortunately it won't arrive in time for Saturday's race. If you'd like, you can cancel it for a full refund under our delivery policy.
Run 2: category=delivery urgent=True tools=["order_status(order_id='RC-1002')"]
  I'm sorry, order RC-1002 has been delayed at our warehouse and its new delivery date is 18 December, which is likely too late for your Saturday race. Please reply to this email or contact us so we can look at options for getting you a bike in time.
Run 3: category=delivery urgent=True tools=["order_status(order_id='RC-1002')", "shop_policy(topic='delivery')"]
  Order RC-1002 is delayed at our warehouse, with a new delivery date of 18 December, so it will not arrive before Saturday's race. If you need the bike sooner, you can cancel the order for a full refund under our delivery policy.
'@ }
                @{ t = 'p'; x = 'Three runs, three different replies: a test that compares the reply with one exact sentence would fail on almost every run. Even the tools changed: `shop_policy` was called in runs 1 and 3, not in run 2, so run 2 did not offer the refund. But several things stayed the same in every run: the category, the urgency, the `order_status` call with the right order number, and the fact "18 December" in the reply. Those are what you test.' }
                @{ t = 'table'; widths = @(3000, 2400, 3626); rows = @(
                    ,@('What to check', 'Stable?', 'How (lecture)')
                    ,@('Your code around the agent: routing, tools, deps', 'Yes, it is normal code', 'Unit tests with a fake model (104 to 107)')
                    ,@('Structure of the output', 'Yes, Pydantic validates it', 'Free with `output_type`')
                    ,@('Decisions: category, urgency, tool calls', 'Mostly', 'Evals over many cases, as a percentage (108)')
                    ,@('Facts in the reply', 'Mostly', '`"18 December" in reply`, or an evaluator (109)')
                    ,@('Tone and helpfulness', 'No exact answer', 'An LLM as a judge (109)')
                    ,@('Exact wording', 'No', 'Do not test it')
                ) }
                @{ t = 'callout'; kind = 'tip'; title = 'Tests, evals and traces'; lines = @(
                    '**Tests** (lectures 104 to 107) replace the model with a fake one: they are fast, free and always give the same result, and they test your code. **Evals** (108 and 109) run the real model on many cases and measure how often it is right. **Traces** (110 and 111) show what happened in each real run, in development and in production.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Activate the environment (the key is read from .env)
.venv\Scripts\Activate.ps1

# 2. Run the same email three times
python course_code\s14_testing\p214_triage_agent.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('Your three runs are the same', 'That happens with short answers. Run it again, or ask for a longer reply in the instructions.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Run it with `model_settings={"temperature": 0}`. Are the three replies the same now? Are they always?'
                    '**2.** Write down three facts that any good reply to this email must contain. You will check facts like these in lecture 109.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'The same input gives different outputs: never test the exact wording.'
                    'Test structure, decisions, tool calls and facts, and your own code around the agent.'
                    'Fake models for tests, real models for evals, traces to see what happened.'
                ) }
            )
        }

        @{
            n = 104
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    '`TestModel` is a fake model that comes with Pydantic AI. It needs no API key and makes no network call: it calls your tools with valid arguments, then returns an output that matches your `output_type`. It does not understand anything, so it cannot test whether the agent is smart. It tests everything else: that the agent runs, that the tools work, that the output validates, and that your code handles the result.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #215: the triage agent with `TestModel`, and `custom_output_args` to choose the output.'
                    'Prompt #216: what `TestModel` does with the tools, and the tool schemas it receives.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I test a Pydantic AI agent without calling a real model? Show me TestModel, and how to choose the output it returns.'
                   label = 'course_code/s14_testing/p215_test_model.py'
                   code = @'
import time

from pydantic_ai.models.test import TestModel

from p214_triage_agent import ORDERS, Deps, triage_agent

start = time.perf_counter()
result = triage_agent.run_sync("My order RC-1002 is late.", deps=Deps(ORDERS), model=TestModel())  # no API call
print(f"output:  {result.output!r}")
print(f"usage:   {result.usage}")
print(f"time:    {(time.perf_counter() - start) * 1000:.0f} ms")

# custom_output_args: choose the output, to test the code that uses it
model = TestModel(custom_output_args={"category": "refund", "urgent": True, "reply": "We are sorry."})
print(f"custom:  {triage_agent.run_sync('Refund please!', deps=Deps(ORDERS), model=model).output!r}")
'@
                   run = 'My order RC-1002 is late. (with TestModel)'
                   output = @'
output:  Triage(category='refund', urgent=False, reply='a')
usage:   RunUsage(input_tokens=135, output_tokens=29, requests=2, tool_calls=2)
time:    178 ms
custom:  Triage(category='refund', urgent=True, reply='We are sorry.')
'@ }
                @{ t = 'p'; x = 'The run took 178 milliseconds and cost nothing. The output is valid but meaningless: `TestModel` picked the first allowed category and the string "a". The token counts are estimates made by `TestModel`, not real tokens. `custom_output_args` sets the output, so you can test what your code does with a refund, an urgent email or any other case. The model is passed with `model=` here; lecture 106 replaces it without touching the code that runs the agent.' }

                @{ t = 'prompt'; k = 2
                   learn = 'Does TestModel call my agent''s tools? Show me which tools it calls, with which arguments, and how to see the tool schemas it received.'
                   label = 'course_code/s14_testing/p216_test_model_tools.py'
                   code = @'
from pydantic_ai.models.test import TestModel

from p214_triage_agent import ORDERS, Deps, triage_agent

model = TestModel()  # call_tools="all" by default: every tool is called once, with valid arguments
result = triage_agent.run_sync("Hi", deps=Deps(ORDERS), model=model)

for message in result.all_messages():
    for part in message.parts:
        if part.part_kind == "tool-call":
            print(f"call    {part.tool_name}({part.args})")
        elif part.part_kind == "tool-return":
            print(f"return  {part.tool_name} -> {part.content!r}")

print("\nWhat the model was offered:")
for tool in model.last_model_request_parameters.function_tools:  # the schemas sent to a real model
    print(f"  {tool.name}: {tool.description!r}  {tool.parameters_json_schema['properties']}")

only_policy = TestModel(call_tools=["shop_policy"])  # call only the tools you name
result = triage_agent.run_sync("Hi", deps=Deps(ORDERS), model=only_policy)
print("\ncall_tools=['shop_policy'] ->", [p.tool_name for m in result.all_messages() for p in m.parts
                                          if p.part_kind == "tool-call"])
'@
                   run = 'Hi (with TestModel)'
                   output = @'
call    order_status({'order_id': 'a'})
call    shop_policy({'topic': 'returns'})
return  order_status -> 'There is no order a.'
return  shop_policy -> 'Returns are accepted within 30 days of delivery, with fewer than 50 km on the bike.'
call    final_result({'category': 'refund', 'urgent': False, 'reply': 'a'})
return  final_result -> 'Final result processed.'

What the model was offered:
  order_status: 'Get the status of an order, such as RC-1001.'  {'order_id': {'type': 'string'}}
  shop_policy: "Get the shop's rules about returns, repairs or delivery."  {'topic': {'enum': ['returns', 'repairs', 'delivery'], 'type': 'string'}}

call_tools=['shop_policy'] -> ['shop_policy', 'final_result']
'@ }
                @{ t = 'p'; x = 'By default `TestModel` calls every tool once, with arguments built from the tool''s schema: "a" for a string, the first value of a `Literal`. Both tools ran, so a crash in any tool would make the test fail. Then it called `final_result`, the output tool for `Triage`. `last_model_request_parameters` shows exactly what a real model would receive: names, docstrings and JSON schemas (lecture 38). A test can check that a docstring or a parameter did not disappear. `call_tools` limits the calls to the tools you name.' }
                @{ t = 'table'; widths = @(3400, 5626); rows = @(
                    ,@('TestModel option', 'Effect')
                    ,@('`call_tools="all"` (default)', 'Call every tool once with generated arguments')
                    ,@('`call_tools=["shop_policy"]` or `[]`', 'Call only these tools, or none')
                    ,@('`custom_output_args={...}`', 'The structured output to return')
                    ,@('`custom_output_text="..."`', 'The text to return, for agents with text output')
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# No API key and no internet needed
.venv\Scripts\Activate.ps1
python course_code\s14_testing\p215_test_model.py
python course_code\s14_testing\p216_test_model_tools.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`UnexpectedModelBehavior: Exceeded maximum output retries (1)`', '`custom_output_args` does not match the output model, for example `"category": "lost"`. Use valid values.')
                    ,@('`ModuleNotFoundError: No module named ''p214_triage_agent''`', 'Run the scripts from the course folder as shown; they import the agent from the same folder.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Add `raise ValueError("database down")` to `order_status` and run Prompt #216. What do you see?'
                    '**2.** Use `TestModel(call_tools=[])` and check that `result.usage.tool_calls` is 0.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`TestModel` runs an agent with no API key, in milliseconds.'
                    'It calls all tools with valid arguments and returns a valid output.'
                    '`custom_output_args` and `call_tools` let you choose what it does.'
                ) }
            )
        }

        @{
            n = 105
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    '`TestModel` makes its own choices. When a test needs exact control, use `FunctionModel`: you write a Python function that plays the model. It receives the conversation and the available tools, and returns the model''s response: some text, a tool call, or the final output. With it you can script a whole run step by step, such as "call `order_status` with a lower-case id, then answer with what it returned", and test how your tools and deps behave.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #217: a function in place of the model that returns the structured output.'
                    'Prompt #218: a two-step script: a tool call, then an answer built from the tool''s result.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'What is FunctionModel in Pydantic AI? Show me how to write a function that plays the model and returns a structured output.'
                   label = 'course_code/s14_testing/p217_function_model.py'
                   code = @'
from pydantic_ai import ModelMessage, ModelResponse, ToolCallPart
from pydantic_ai.models.function import AgentInfo, FunctionModel

from p214_triage_agent import ORDERS, Deps, triage_agent


def fake_model(messages: list[ModelMessage], info: AgentInfo) -> ModelResponse:
    """Called instead of the model: it receives the conversation and returns the model's response."""
    email = messages[-1].parts[-1].content  # the last part of the last request: the user's email
    print(f"  fake_model: {len(messages)} message(s), tools {[t.name for t in info.function_tools]}, "
          f"output tool {info.output_tools[0].name!r}")
    triage = {"category": "refund" if "money back" in email else "other",
              "urgent": email.endswith("!"), "reply": "Thank you, we will answer within a day."}
    return ModelResponse(parts=[ToolCallPart(info.output_tools[0].name, triage)])  # the structured output


for email in ["I want my money back!", "Do you sell gloves?"]:
    result = triage_agent.run_sync(email, deps=Deps(ORDERS), model=FunctionModel(fake_model))
    print(f"{email:<22} -> {result.output!r}")
'@
                   run = 'I want my money back! / Do you sell gloves?'
                   output = @'
  fake_model: 1 message(s), tools ['order_status', 'shop_policy'], output tool 'final_result'
I want my money back!  -> Triage(category='refund', urgent=True, reply='Thank you, we will answer within a day.')
  fake_model: 1 message(s), tools ['order_status', 'shop_policy'], output tool 'final_result'
Do you sell gloves?    -> Triage(category='other', urgent=False, reply='Thank you, we will answer within a day.')
'@ }
                @{ t = 'p'; x = 'The function received the same two things a real model gets: the messages, and an `AgentInfo` with the function tools and the output tools. Structured output is returned by "calling" the output tool, `final_result`, with the fields of `Triage`. Here the fake model is a few rules, so each email gets a predictable answer. Pydantic AI still validates the output: a missing field would cause a retry, exactly as with a real model.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I script a tool call with FunctionModel, so that the fake model calls a tool first and then answers using the tool''s result?'
                   label = 'course_code/s14_testing/p218_scripted_tool_call.py'
                   code = @'
from pydantic_ai import ModelMessage, ModelResponse, ToolCallPart
from pydantic_ai.models.function import AgentInfo, FunctionModel

from p214_triage_agent import Deps, triage_agent


def script(messages: list[ModelMessage], info: AgentInfo) -> ModelResponse:
    last = messages[-1].parts[-1]
    if last.part_kind == "user-prompt":  # step 1: ask for the tool, with a lower-case order id
        return ModelResponse(parts=[ToolCallPart("order_status", {"order_id": "rc-1002"})])
    # step 2: the last part is now the tool's return; answer with it
    print(f"  the tool returned: {last.content!r}")
    reply = f"Your order is {last.content}."
    return ModelResponse(parts=[ToolCallPart(info.output_tools[0].name,
                                             {"category": "delivery", "urgent": False, "reply": reply})])


test_orders = {"RC-1002": "on its way"}  # the test's own data, through deps
result = triage_agent.run_sync("Where is order rc-1002?", deps=Deps(test_orders), model=FunctionModel(script))
print(result.output.reply)
assert result.output.reply == "Your order is on its way."  # the tool found the order despite the lower case
print(f"OK in {result.usage.requests} model requests")
'@
                   run = 'Where is order rc-1002?'
                   output = @'
  the tool returned: 'on its way'
Your order is on its way.
OK in 2 model requests
'@ }
                @{ t = 'p'; x = 'The function is called once per model request. The first time, the last part is the user prompt, so the script asks for `order_status` with "rc-1002" in lower case. Pydantic AI runs the real tool with the test''s own orders, and calls the function again with the tool''s return as the last part. The assert proves something about **your** code: `order_status` finds an order even when the id is written in lower case. A real model would usually write "RC-1002" and never test that path.' }
                @{ t = 'table'; widths = @(2600, 3200, 3226); rows = @(
                    ,@('', 'TestModel', 'FunctionModel')
                    ,@('Setup', 'One line', 'A function to write')
                    ,@('Tool calls', 'All tools, generated arguments', 'Exactly the calls you script')
                    ,@('Best for', 'Smoke tests: everything runs', 'One specific path through your code')
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# No API key needed
.venv\Scripts\Activate.ps1
python course_code\s14_testing\p217_function_model.py
python course_code\s14_testing\p218_scripted_tool_call.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`UnexpectedModelBehavior: Exceeded maximum output retries (1)`', 'The function returned text, but the agent needs structured output. Return a `ToolCallPart` for `info.output_tools[0].name`.')
                    ,@('`AssertionError` in Prompt #218', 'The tool did not find the order. Check the `.upper()` in `order_status`.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Remove `.upper()` from `order_status` and run Prompt #218. The test catches the bug.'
                    '**2.** Script a call with an order that does not exist and check the reply.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`FunctionModel` runs your function in place of the model, once per request.'
                    'Return a `ToolCallPart` to call a tool, or to give the structured output.'
                    'Script tool calls to test specific paths through your tools and deps.'
                ) }
            )
        }

        @{
            n = 106
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Real applications do not pass a model to every run: a function like `route_email()` runs the agent inside, with the model set when the agent was created. `agent.override(model=...)` replaces the model for a block of code, without changing the application. You met `override(deps=...)` in lecture 53; it works the same way. And to be sure that no test calls a real model by mistake, and spends money, Pydantic AI can block real model requests completely.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #219: `route_email()` with `override(model=...)`, then with `override(deps=...)`.'
                    'Prompt #220: `ALLOW_MODEL_REQUESTS = False` stops a test that forgot the override.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I test application code that runs a Pydantic AI agent inside it, when I cannot pass it a model? Show me agent.override.'
                   label = 'course_code/s14_testing/p219_override.py'
                   code = @'
from pydantic_ai.models.test import TestModel

from p214_triage_agent import ORDERS, Deps, triage_agent


def route_email(email: str) -> str:
    """Application code: it runs the agent inside, and you cannot pass it a model."""
    triage = triage_agent.run_sync(email, deps=Deps(ORDERS)).output
    team = {"refund": "billing", "delivery": "logistics", "repair": "workshop"}.get(triage.category, "front desk")
    return f"{team} team" + (" (urgent)" if triage.urgent else "")


if __name__ == "__main__":
    fake = TestModel(custom_output_args={"category": "refund", "urgent": True, "reply": "Sorry!"})
    with triage_agent.override(model=fake):  # every run inside this block uses TestModel
        print("with override:   ", route_email("I want my money back!"))
        assert route_email("I want my money back!") == "billing team (urgent)"

    print("without override:", route_email("I want my money back!"))  # the real model again

    # override(deps=...) works the same way: the tools read the test data (TestModel asks for order "a")
    test_deps = Deps({"A": "lost in the post"})
    with triage_agent.override(model=TestModel(call_tools=["order_status"]), deps=test_deps):
        result = triage_agent.run_sync("Where is my order?", deps=Deps(ORDERS))
        print("tool returned:   ", [p.content for m in result.all_messages() for p in m.parts
                                    if p.part_kind == "tool-return" and p.tool_name == "order_status"])
'@
                   run = 'route_email("I want my money back!") with and without override'
                   output = @'
with override:    billing team (urgent)
without override: billing team (urgent)
tool returned:    ['lost in the post']
'@ }
                @{ t = 'p'; x = 'Inside the `with` block every run of `triage_agent` used `TestModel`, even though `route_email` knows nothing about tests. That tested the routing logic: refund and urgent become "billing team (urgent)". After the block the agent used Claude again, which happened to agree. The last block overrides the deps too: `TestModel` asked for order "a", the tool upper-cased it and found "A" in the test''s orders. The deps passed to `run_sync` were ignored, because an override wins.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I make sure my tests never call a real model by mistake?'
                   label = 'course_code/s14_testing/p220_block_model_requests.py'
                   code = @'
from pydantic_ai import models
from pydantic_ai.models.test import TestModel

from p214_triage_agent import triage_agent
from p219_override import route_email

models.ALLOW_MODEL_REQUESTS = False  # from now on, any request to a real model raises an error

try:
    route_email("I want my money back!")  # a test that forgot the override
except RuntimeError as e:
    print(f"{type(e).__name__}: {e}")

with triage_agent.override(model=TestModel()):  # TestModel and FunctionModel are always allowed
    print("with TestModel:", route_email("I want my money back!"))
'@
                   run = 'route_email("I want my money back!") with real requests blocked'
                   output = @'
RuntimeError: Model requests are not allowed, since ALLOW_MODEL_REQUESTS is False
with TestModel: billing team
'@ }
                @{ t = 'p'; x = 'With `ALLOW_MODEL_REQUESTS = False`, the first call failed at once with a clear error, before anything was sent to Anthropic. Without it, the forgotten override would have called Claude: the test would pass, slowly, cost money, and fail on a computer without an API key (such as a build server). The second call used `TestModel`, which is always allowed. `TestModel` returned `urgent=False`, so the route is "billing team" without "(urgent)".' }
                @{ t = 'callout'; kind = 'warn'; title = 'Block real requests in every test file'; lines = @(
                    'Put `models.ALLOW_MODEL_REQUESTS = False` at the top of your test files (or in `conftest.py`, next lecture). A real model in a unit test makes it slow, costly and unpredictable. Real models belong in evals (lecture 108).'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
.venv\Scripts\Activate.ps1
python course_code\s14_testing\p219_override.py
python course_code\s14_testing\p220_block_model_requests.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`RuntimeError: Model requests are not allowed, since ALLOW_MODEL_REQUESTS is False`', 'A run used the real model. Wrap it in `agent.override(model=TestModel())`.')
                    ,@('The override has no effect', 'Override the agent the code really uses: the same object, imported from the same module.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** In Prompt #219, override the instructions too: `override(instructions="...")`.'
                    '**2.** Use a `FunctionModel` from lecture 105 inside the override.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`agent.override(model=..., deps=...)` replaces them for a block of code.'
                    'The application code does not change to be tested.'
                    '`ALLOW_MODEL_REQUESTS = False` turns a forgotten override into a clear error.'
                ) }
            )
        }

        @{
            n = 107
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    '**pytest** is the standard test runner for Python: it finds functions whose names start with `test_`, runs them and reports what passed. Two pytest features fit agent tests well. A **fixture** prepares something for a test and cleans up after it, such as an agent override. **Parametrize** runs one test with many inputs. And with the messages of a run you can test every step the agent took, not just the final output.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Install pytest.'
                    'Prompt #221: a fixture that overrides the model, and one test for four routes.'
                    'Prompt #222: asserting on the messages of a run, step by step.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I organize Pydantic AI agent tests with pytest? Show me a fixture that overrides the agent''s model for each test.'
                   label = 'course_code/s14_testing/p221_test_fixture.py'
                   code = @'
import pytest
from pydantic_ai import models
from pydantic_ai.models.test import TestModel

from p214_triage_agent import triage_agent
from p219_override import route_email

models.ALLOW_MODEL_REQUESTS = False  # no test in this file may call a real model


@pytest.fixture
def fake_model():
    """Replace the agent's model with TestModel for one test, and give the test the model to configure."""
    model = TestModel(call_tools=[])
    with triage_agent.override(model=model):
        yield model  # the test runs here; the override ends after it


@pytest.mark.parametrize("category, urgent, team", [
    ("refund", True, "billing team (urgent)"),
    ("delivery", False, "logistics team"),
    ("repair", False, "workshop team"),
    ("other", False, "front desk team"),
])
def test_route_email(fake_model, category, urgent, team):
    fake_model.custom_output_args = {"category": category, "urgent": urgent, "reply": "OK"}
    assert route_email("any email") == team
'@
                   run = 'pytest course_code\s14_testing\p221_test_fixture.py -v'
                   output = @'
collecting ... collected 4 items

course_code/s14_testing/p221_test_fixture.py::test_route_email[refund-True-billing team (urgent)] PASSED [ 25%]
course_code/s14_testing/p221_test_fixture.py::test_route_email[delivery-False-logistics team] PASSED [ 50%]
course_code/s14_testing/p221_test_fixture.py::test_route_email[repair-False-workshop team] PASSED [ 75%]
course_code/s14_testing/p221_test_fixture.py::test_route_email[other-False-front desk team] PASSED [100%]

============================= 4 passed in 19.56s ==============================
'@ }
                @{ t = 'p'; x = 'The fixture `fake_model` runs before each test: it starts the override and gives the test the `TestModel`. The test then sets `custom_output_args` and checks the route. After the test, the code after `yield` runs and the override ends, so no test affects the next one. `parametrize` turned one test function into four tests, one per category, each with its own name in the report.' }
                @{ t = 'callout'; kind = 'tip'; title = 'Where do the 19 seconds go?'; lines = @(
                    'Not to the tests. `pytest --durations=3` lists the slowest tests: each one took 0.03 to 0.04 seconds. The rest is starting Python and importing Pydantic AI and its dependencies, once per pytest run. Add a hundred tests and the total hardly changes.'
                ) }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I write pytest assertions on the messages of an agent run, to check the instructions, the tool calls and the tool results?'
                   label = 'course_code/s14_testing/p222_assert_messages.py'
                   code = @'
from pydantic_ai import models
from pydantic_ai.models.test import TestModel

from p214_triage_agent import Deps, triage_agent

models.ALLOW_MODEL_REQUESTS = False


def test_order_lookup_messages():
    with triage_agent.override(model=TestModel(call_tools=["order_status"])):
        result = triage_agent.run_sync("Where is my order?", deps=Deps({"A": "delivered"}))
    messages = result.all_messages()
    assert [m.kind for m in messages] == ["request", "response", "request", "response", "request"]

    first = messages[0]  # 1. the request: instructions and the user prompt
    assert "Ridgeway Cycles" in first.instructions
    assert first.parts[0].content == "Where is my order?"

    call = messages[1].parts[0]  # 2. the model asked for the tool
    assert (call.tool_name, call.args) == ("order_status", {"order_id": "a"})

    returned = messages[2].parts[0]  # 3. the tool answered from the test's deps
    assert (returned.tool_name, returned.content) == ("order_status", "delivered")

    assert messages[3].parts[0].tool_name == "final_result"  # 4. the structured output


def test_unknown_order_message():
    with triage_agent.override(model=TestModel(call_tools=["order_status"])):
        result = triage_agent.run_sync("Where is my order?", deps=Deps({}))
    returns = [p.content for m in result.all_messages() for p in m.parts if p.part_kind == "tool-return"]
    assert returns[0] == "There is no order a."
'@
                   run = 'pytest course_code\s14_testing\p222_assert_messages.py -v'
                   output = @'
collecting ... collected 2 items

course_code/s14_testing/p222_assert_messages.py::test_order_lookup_messages PASSED [ 50%]
course_code/s14_testing/p222_assert_messages.py::test_unknown_order_message PASSED [100%]

============================= 2 passed in 17.77s ==============================
'@ }
                @{ t = 'p'; x = 'The first test reads the run like a log. The first request carried the instructions and the email. The model asked for `order_status` with `{"order_id": "a"}`. The tool answered "delivered" from the test''s deps. The fourth message is the structured output. The fifth is the request that confirmed the output tool (you saw "Final result processed." in lecture 104). If someone changes the instructions, renames a tool or breaks the deps, one of these lines fails and tells you which step changed. `capture_run_messages` (lecture 76) gives you the same messages when a run fails with an error.' }
                @{ t = 'table'; widths = @(3400, 5626); rows = @(
                    ,@('Assert on', 'Example')
                    ,@('The output', '`result.output.category == "refund"`')
                    ,@('The instructions sent', '`"Ridgeway Cycles" in messages[0].instructions`')
                    ,@('A tool call and its arguments', '`(call.tool_name, call.args) == ("order_status", {...})`')
                    ,@('A tool result', '`returned.content == "delivered"`')
                    ,@('The number of requests or tool calls', '`result.usage.requests == 2`')
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# 1. Install pytest once, in the activated environment
.venv\Scripts\Activate.ps1
pip install pytest

# 2. Run one file, or several files with the slowest tests listed
pytest course_code\s14_testing\p221_test_fixture.py -v
pytest course_code\s14_testing\p221_test_fixture.py course_code\s14_testing\p222_assert_messages.py --durations=3
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`No module named pytest`', 'Activate the environment and run `pip install pytest`.')
                    ,@('`no tests ran` when you give the folder', 'In a folder, pytest only collects files named `test_*.py`. Name the files on the command line, or rename them. Test functions must start with `test_`.')
                    ,@('A test fails only when run with others', 'An override or a global leaked from another test. Use a fixture with `yield`, as in Prompt #221.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Add a fifth case to the parametrize list that should fail, and read the pytest report.'
                    '**2.** Move `models.ALLOW_MODEL_REQUESTS = False` and the fixture into a `conftest.py` file in the same folder: pytest shares it with every test file there.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'A fixture with `yield` starts an override before a test and ends it after.'
                    '`parametrize` runs one test with many inputs.'
                    'Assert on messages to test each step: instructions, tool calls, results.'
                ) }
            )
        }

        @{
            n = 108
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Tests prove that your code works; they cannot tell you how often the **model** is right. That is the job of an **eval**: run the real agent on many example inputs, compare each output with what you expected, and get a score. **Pydantic Evals** (installed with Pydantic AI) gives you `Case` (one example), `Dataset` (a list of cases) and evaluators that check the outputs. Change the prompt or the model, run the eval again, and compare the numbers.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #223: seven emails with the expected category, saved as YAML.'
                    'Prompt #224: the triage agent on the seven cases, and the report.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'What is Pydantic Evals? Show me how to create a dataset of test cases with Case and Dataset, and save it to a file.'
                   label = 'course_code/s14_testing/p223_dataset.py'
                   code = @'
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
'@
                   run = 'Seven customer emails with the expected category'
                   output = @'
7 cases saved to triage_cases.yaml

# yaml-language-server: $schema=triage_cases_schema.json
name: triage
cases:
- name: return
  inputs: I want to return my helmet, it doesn't fit.
  metadata: null
  expected_output: refund
  evaluators: []
- name: late
  inputs: My order RC-1002 still hasn't arrived.
  metadata: null
  expected_output: delivery
  evaluators: []
... loaded again: ['return', 'late', 'brakes', 'gloves', 'charged twice', 'chain', 'broken wheel']
'@ }
                @{ t = 'p'; x = 'Each `Case` has a name, the `inputs` for the agent, the `expected_output` and optional `metadata`, such as how hard the case is. The type parameters `Dataset[str, str, dict]` say that the inputs are strings, the outputs are strings and the metadata is a dict; without them, saving and loading the dataset warns you. Saved as YAML, the cases are plain data that anyone on the team can read and extend. `to_file` also wrote `triage_cases_schema.json`, so editors such as VS Code can check the YAML as you type.' }
                @{ t = 'callout'; kind = 'tip'; title = 'Where good cases come from'; lines = @(
                    'Start with ten to twenty real examples: typical ones, a few hard ones, and every case that went wrong in production. The "broken wheel" case is hard on purpose: a person could call it a refund or a repair.'
                ) }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I run a Pydantic Evals dataset against my agent and see a report of which cases passed?'
                   label = 'course_code/s14_testing/p224_run_evaluation.py'
                   code = @'
from pydantic_evals.evaluators import EqualsExpected

from p214_triage_agent import ORDERS, Deps, triage_agent
from p223_dataset import dataset


async def triage_category(email: str) -> str:
    """The task under evaluation: one input in, one output out."""
    result = await triage_agent.run(email, deps=Deps(ORDERS))
    return result.output.category


dataset.add_evaluator(EqualsExpected())  # passes when the output equals expected_output
report = dataset.evaluate_sync(triage_category, progress=False)  # runs the cases concurrently
report.print(include_output=True, include_expected_output=True, width=86)
'@
                   run = 'The seven cases of Prompt #223, with the real model'
                   output = @'
                 Evaluation Summary: triage_category
┌───────────────┬─────────────────┬──────────┬────────────┬──────────┐
│ Case ID       │ Expected Output │ Outputs  │ Assertions │ Duration │
├───────────────┼─────────────────┼──────────┼────────────┼──────────┤
│ return        │ refund          │ refund   │ ✔          │     3.7s │
├───────────────┼─────────────────┼──────────┼────────────┼──────────┤
│ late          │ delivery        │ delivery │ ✔          │     5.7s │
├───────────────┼─────────────────┼──────────┼────────────┼──────────┤
│ brakes        │ repair          │ repair   │ ✔          │    17.7s │
├───────────────┼─────────────────┼──────────┼────────────┼──────────┤
│ gloves        │ other           │ other    │ ✔          │     8.8s │
├───────────────┼─────────────────┼──────────┼────────────┼──────────┤
│ charged twice │ refund          │ refund   │ ✔          │     3.4s │
├───────────────┼─────────────────┼──────────┼────────────┼──────────┤
│ chain         │ repair          │ repair   │ ✔          │    10.0s │
├───────────────┼─────────────────┼──────────┼────────────┼──────────┤
│ broken wheel  │ refund          │ repair   │ ✗          │     4.5s │
├───────────────┼─────────────────┼──────────┼────────────┼──────────┤
│ Averages      │                 │          │ 85.7% ✔    │     7.7s │
└───────────────┴─────────────────┴──────────┴────────────┴──────────┘
'@ }
                @{ t = 'p'; x = 'The task is any function from inputs to output; here it runs the agent and returns the category. `evaluate_sync` ran the seven cases at the same time, and `EqualsExpected` compared each output with the expected one. Six passed. "Broken wheel" came back as a repair, and that is not random: it said repair in two of the three runs made for this lesson. Either the instructions need a rule ("damaged on arrival is a refund"), or the expected answer is wrong. An eval shows you where to look, and the score shows whether your change helped.' }
                @{ t = 'table'; widths = @(3000, 6026); rows = @(
                    ,@('Built-in evaluator', 'Passes when')
                    ,@('`EqualsExpected()`', 'The output equals `expected_output`')
                    ,@('`Equals(value)`', 'The output equals a fixed value')
                    ,@('`Contains(value)`', 'The output contains a value, such as "18 December"')
                    ,@('`IsInstance(type_name)`', 'The output has the right type')
                    ,@('`MaxDuration(seconds)`', 'The task finished in time')
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
.venv\Scripts\Activate.ps1
python course_code\s14_testing\p223_dataset.py
python course_code\s14_testing\p224_run_evaluation.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`UserWarning: Could not determine the generic parameters`', 'Create the dataset as `Dataset[str, str, dict](...)`, with your input, output and metadata types.')
                    ,@('A different score each time', 'Normal for a real model. Add more cases, or use `repeat=3` in `evaluate_sync` and read the average.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Add "A bike that arrives damaged is a refund." to the instructions and run the eval again. Did the score change?'
                    '**2.** Change the model to `anthropic:claude-sonnet-5-5` in `p214_triage_agent.py` and compare the scores and durations.'
                    '**3.** Add three cases of your own to `triage_cases.yaml` and load the dataset from the file.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'An eval runs the real agent on many cases and gives a score.'
                    '`Case` is one example; `Dataset` holds the cases and the evaluators.'
                    'Failed cases tell you where to improve the instructions, or the expected answers.'
                ) }
            )
        }

        @{
            n = 109
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Comparing with an expected value works for a category. A reply has no single right answer, so you check its **properties**: a rule in Python (at most two sentences, repeats the order number), or a question for another model ("is it polite, does it deal with the problem?"). Both are **evaluators**. A custom evaluator is a small class with an `evaluate` method. `LLMJudge` asks a model to grade the output against a rubric you write.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #225: evaluators for the category and two rules for the reply.'
                    'Prompt #226: Claude Sonnet as a judge, and a check that the judge can say no.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I write a custom evaluator in Pydantic Evals that checks rules for my agent''s output, with pass or fail and a reason?'
                   label = 'course_code/s14_testing/p225_custom_evaluator.py'
                   code = @'
import re
from dataclasses import dataclass

from pydantic_evals import Dataset
from pydantic_evals.evaluators import EvaluationReason, Evaluator, EvaluatorContext

from p214_triage_agent import ORDERS, Deps, Triage, triage_agent
from p223_dataset import dataset


async def triage(email: str) -> Triage:  # this time the task returns the whole Triage
    return (await triage_agent.run(email, deps=Deps(ORDERS))).output


@dataclass
class RightCategory(Evaluator):
    def evaluate(self, ctx: EvaluatorContext[str, Triage]) -> bool:
        return ctx.output.category == ctx.expected_output


@dataclass
class ReplyRules(Evaluator):
    max_sentences: int = 2  # evaluators are dataclasses, so they can have settings

    def evaluate(self, ctx: EvaluatorContext[str, Triage]) -> dict[str, bool | EvaluationReason | int]:
        reply = ctx.output.reply
        sentences = len(re.findall(r"[.!?](?:\s|$)", reply))
        order = re.search(r"RC-\d+", ctx.inputs)  # if the email gives an order number, the reply repeats it
        return {
            "short": EvaluationReason(sentences <= self.max_sentences, reason=f"{sentences} sentences"),
            "order_id": order is None or order.group() in reply,  # bool -> an assertion (pass or fail)
            "chars": len(reply),  # a number -> a score
        }


if __name__ == "__main__":
    full = Dataset[str, Triage, dict](name="triage-full", cases=dataset.cases,
                                      evaluators=[RightCategory(), ReplyRules()])
    report = full.evaluate_sync(triage, progress=False)
    report.print(include_durations=False, width=86)
    for case in report.cases:  # the details are also data, for your own checks
        failed = [f"{name} ({r.reason})" if r.reason else name for name, r in case.assertions.items() if not r.value]
        if failed:
            print(f"{case.name}: failed {failed} -> {case.output.reply!r}")
'@
                   run = 'The seven cases, with the whole Triage as output'
                   output = @'
         Evaluation Summary: triage
┌───────────────┬──────────────┬────────────┐
│ Case ID       │ Scores       │ Assertions │
├───────────────┼──────────────┼────────────┤
│ return        │ chars: 225   │ ✔✔✔        │
├───────────────┼──────────────┼────────────┤
│ late          │ chars: 150   │ ✔✔✔        │
├───────────────┼──────────────┼────────────┤
│ brakes        │ chars: 204   │ ✔✔✔        │
├───────────────┼──────────────┼────────────┤
│ gloves        │ chars: 211   │ ✔✗✔        │
├───────────────┼──────────────┼────────────┤
│ charged twice │ chars: 221   │ ✔✔✔        │
├───────────────┼──────────────┼────────────┤
│ chain         │ chars: 207   │ ✔✔✔        │
├───────────────┼──────────────┼────────────┤
│ broken wheel  │ chars: 270   │ ✔✔✔        │
├───────────────┼──────────────┼────────────┤
│ Averages      │ chars: 212.6 │ 95.2% ✔    │
└───────────────┴──────────────┴────────────┘
gloves: failed ['short (3 sentences)'] -> "Thanks for reaching out! Ridgeway Cycles focuses on bikes and bike service, and we don't currently list gloves in our catalog. Please feel free to contact us if you have any questions about our bikes or repairs."
'@ }
                @{ t = 'p'; x = 'Each case now has three assertions: the category, "short" and "order_id". What an evaluator returns decides where it appears: a `bool` is an assertion (a tick or a cross), a number is a score (`chars`, with an average), and `EvaluationReason` adds a reason to the result. The gloves reply broke the two-sentence rule of the instructions, and the reason says why: "Thanks for reaching out!" counts as a sentence. This time "broken wheel" was a refund. Run the same eval twice and some results change, which is why you look at averages over many cases.' }
                @{ t = 'table'; widths = @(3000, 6026); rows = @(
                    ,@('evaluate() returns', 'Shown as')
                    ,@('`bool`', 'An assertion: pass or fail, counted in the percentage')
                    ,@('`int` or `float`', 'A score, averaged over the cases')
                    ,@('`str`', 'A label, such as a category')
                    ,@('`EvaluationReason(value, reason=...)`', 'Any of the above, with an explanation')
                    ,@('`dict` of these', 'Several results from one evaluator')
                ) }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I use an LLM as a judge with Pydantic Evals to grade my agent''s replies against a rubric?'
                   label = 'course_code/s14_testing/p226_llm_judge.py'
                   code = @'
import asyncio

from pydantic_evals import Dataset
from pydantic_evals.evaluators import LLMJudge
from pydantic_evals.evaluators.llm_as_a_judge import judge_input_output

from p214_triage_agent import Triage
from p223_dataset import dataset
from p225_custom_evaluator import RightCategory, triage

judge = LLMJudge(
    rubric=("The reply is polite, deals with the customer's actual problem, and does not ask for "
            "information that the email already gives."),
    include_input=True,  # the judge sees the email as well as the output
    model="anthropic:claude-sonnet-5-5",  # a stronger model than the one being judged
)

if __name__ == "__main__":
    judged = Dataset[str, Triage, dict](name="triage-judged", cases=dataset.cases,
                                        evaluators=[RightCategory(), judge])
    report = judged.evaluate_sync(triage, progress=False)
    report.print(include_durations=False, width=86)
    for case in report.cases:
        verdict = case.assertions["LLMJudge"]
        print(f"{'PASS' if verdict.value else 'FAIL'} {case.name}: {verdict.reason}")

    # Does the judge ever say no? The same rubric on a bad reply, without the agent
    bad = asyncio.run(judge_input_output("My order RC-1002 still hasn't arrived.",
                                         "What is your order number?", judge.rubric, judge.model))
    print(f"\n{'PASS' if bad.pass_ else 'FAIL'} bad reply: {bad.reason}")
'@
                   run = 'The seven cases judged by Claude Sonnet, then one bad reply'
                   output = @'
  Evaluation Summary: triage
┌───────────────┬────────────┐
│ Case ID       │ Assertions │
├───────────────┼────────────┤
│ return        │ ✔✔         │
├───────────────┼────────────┤
│ late          │ ✔✔         │
├───────────────┼────────────┤
│ brakes        │ ✔✔         │
├───────────────┼────────────┤
│ gloves        │ ✔✔         │
├───────────────┼────────────┤
│ charged twice │ ✔✔         │
├───────────────┼────────────┤
│ chain         │ ✔✔         │
├───────────────┼────────────┤
│ broken wheel  │ ✗✔         │
├───────────────┼────────────┤
│ Averages      │ 92.9% ✔    │
└───────────────┴────────────┘
PASS return: The reply is polite and addresses the return request, and it only asks for the order number, which the email did not provide; it does not ask for the helmet or the fit issue, both already stated.
PASS late: The reply is polite, addresses the late delivery of RC-1002 directly, and does not ask for the order number or any other information already provided.
PASS brakes: The reply is polite, acknowledges the squeaking brakes, and offers an inspection. It only asks for a convenient time, which the email did not give, so it does not repeat information already provided.
PASS gloves: The reply is polite, addresses the glove question by directing the customer to the store team, and does not ask for information already provided in the email.
PASS charged twice: The reply is polite, addresses the duplicate charge, and asks only for card digits or a statement line, which the email did not provide; the order number is already given and is not requested again.
PASS chain: The reply is polite and addresses the chain and bent derailleur, and it asks only for an order number or photo of the damage, which the email does not provide.
PASS broken wheel: The reply is polite, addresses the broken wheel directly, and only asks for an order number and damage photo, neither of which the email provided.

FAIL bad reply: The customer already provided order number RC-1002, yet the reply asks for it again, which fails the requirement not to request information already given and ignores the delivery problem.
'@ }
                @{ t = 'p'; x = 'For every case, Claude Sonnet read the email, the reply and the rubric, and answered pass or fail with a reason. The reasons show it checked each part of the rubric: "asks only for the order number, which the email did not provide". All seven replies passed; the one cross is the category of "broken wheel" again. A judge that always says yes would be useless, so the script also gave it a bad reply written by hand: it failed, for exactly the right reason. Test your judge like this before you trust its scores.' }
                @{ t = 'callout'; kind = 'warn'; title = 'Always choose the judge model'; lines = @(
                    'Without `model=`, `LLMJudge` uses `openai:gpt-5.2`, which needs an OpenAI key. Use a model at least as strong as the one being judged. Each judged case is one more model call: Prompt #226 makes 7 agent runs and 8 judge calls.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
.venv\Scripts\Activate.ps1
python course_code\s14_testing\p225_custom_evaluator.py
python course_code\s14_testing\p226_llm_judge.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('An error about `OPENAI_API_KEY` from the judge', 'Pass `model="anthropic:claude-sonnet-5-5"` to `LLMJudge`.')
                    ,@('`KeyError: ''LLMJudge''`', 'The judge failed for that case (see the report''s errors). Check the model name and the key.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Add a `Contains` evaluator to the "late" case only: `Case(..., evaluators=[Contains("18 December")])`.'
                    '**2.** Give `LLMJudge` a score as well: `score={"include_reason": True}` returns a number from 0 to 1.'
                    '**3.** Write a rubric for "does not promise anything the shop policy does not allow". What does the judge need to know?'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'A custom evaluator is a dataclass with `evaluate(ctx)`; it reads `ctx.inputs`, `ctx.output` and `ctx.expected_output`.'
                    'Return bools for assertions, numbers for scores, `EvaluationReason` for reasons.'
                    '`LLMJudge` grades against a rubric; choose its model and test it with a bad output.'
                ) }
            )
        }

        @{
            n = 110
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Tests and evals run before you ship. Once real customers use the agent, you need to see what happened in each run: which tools were called, with what, how long each step took, and what it cost. That is a **trace**: a tree of **spans**, one per step. **Logfire**, from the Pydantic team, records traces for Pydantic AI with two lines of code and shows them in a web UI. Without an account it prints them in the terminal, which is where this lesson starts.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #227: `logfire.configure()` and `instrument_pydantic_ai()`, with a span of your own.'
                    'Prompt #228: the same trace kept in memory and read span by span.'
                    'Sending traces to the Logfire web UI with a token.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I instrument a Pydantic AI agent with Logfire to trace every run, model request and tool call?'
                   label = 'course_code/s14_testing/p227_logfire.py'
                   code = @'
import logfire

from p214_triage_agent import ORDERS, Deps, triage_agent

logfire.configure(send_to_logfire="if-token-present", service_name="triage")  # no LOGFIRE_TOKEN: console only
logfire.instrument_pydantic_ai()  # trace every agent run, model request and tool call

with logfire.span("handle email {email_id}", email_id=42):  # your own span around the run
    result = triage_agent.run_sync("My order RC-1002 still hasn't arrived.", deps=Deps(ORDERS))
    logfire.info("triaged as {category}", category=result.output.category)
'@
                   run = 'My order RC-1002 still hasn''t arrived.'
                   output = @'
21:39:55.690 handle email 42
21:39:55.771   triage_agent run
21:39:55.784     chat claude-haiku-5-5
21:39:55.912       anthropic.messages.create
21:39:58.422     running tool: order_status
21:39:58.424     running tool: shop_policy
21:39:58.435     chat claude-haiku-5-5
21:39:58.449       anthropic.messages.create
21:40:00.439   triaged as delivery
'@ }
                @{ t = 'p'; x = 'Every line is a span, and the indentation shows which span contains which. Your own span "handle email 42" contains the agent run. The run contains two model requests ("chat claude-haiku-5-5"), each with the HTTP call to Anthropic inside, and the two tools. This time the model asked for both tools in the same response, so they ran back to back. `logfire.info` added a log line to the trace. `instrument_pydantic_ai()` instruments every agent, including the one imported before it was called.' }
                @{ t = 'code'; label = 'Sending traces to the Logfire web UI'; x = @'
# 1. Create a free account and a project at https://logfire.pydantic.dev
# 2. In the project settings, create a write token
# 3. Add it to the .env file in the course folder:
LOGFIRE_TOKEN=your-write-token
# 4. Run Prompt #227 again: the same trace appears in your project in the browser
'@ }
                @{ t = 'p'; x = '`send_to_logfire="if-token-present"` sends traces only when `LOGFIRE_TOKEN` is set (it is read from `.env`, because the import of the agent runs `load_dotenv()` first). Without it, the console is the only output, as above. In the web UI you can click a span to see its details, search runs, and see the cost of every model call.' }

                @{ t = 'prompt'; k = 2
                   learn = 'What is in a Pydantic AI trace? Show me how to read the spans of a run and their attributes: tokens, cost, tool arguments and results.'
                   label = 'course_code/s14_testing/p228_read_trace.py'
                   code = @'
import json
from collections import defaultdict

import logfire
from opentelemetry.sdk.trace.export import SimpleSpanProcessor
from opentelemetry.sdk.trace.export.in_memory_span_exporter import InMemorySpanExporter

from p214_triage_agent import ORDERS, Deps, triage_agent

memory = InMemorySpanExporter()  # keeps finished spans in a list, instead of sending them anywhere
logfire.configure(send_to_logfire=False, console=False, additional_span_processors=[SimpleSpanProcessor(memory)])
logfire.instrument_pydantic_ai()

triage_agent.run_sync("My order RC-1002 still hasn't arrived.", deps=Deps(ORDERS))

spans = memory.get_finished_spans()
children = defaultdict(list)  # span id -> child spans: the tree you see in the Logfire UI
for span in spans:
    children[span.parent.span_id if span.parent else None].append(span)


def details(a) -> str:  # a few of the attributes Pydantic AI records on each span
    match a.get("gen_ai.operation.name"):
        case "invoke_agent":
            return f"total tokens in={a['gen_ai.aggregated_usage.input_tokens']} " \
                   f"out={a['gen_ai.aggregated_usage.output_tokens']}"
        case "chat" if "operation.cost" in a:
            return f"tokens in={a['gen_ai.usage.input_tokens']} out={a['gen_ai.usage.output_tokens']} " \
                   f"cost=${a['operation.cost']:.5f}"
        case "execute_tool":
            return f"{a['gen_ai.tool.call.arguments']} -> {a['gen_ai.tool.call.result'][:17]!r}"
    return ""


def show(span, depth=0):
    ms = (span.end_time - span.start_time) / 1e6  # times are in nanoseconds
    print(f"{'  ' * depth}{span.name:<{30 - 2 * depth}} {ms:>5.0f} ms  {details(span.attributes)}")
    for child in sorted(children[span.context.span_id], key=lambda s: s.start_time):
        show(child, depth + 1)


for root in children[None]:
    show(root)
    print("\nfinal_result:", json.loads(root.attributes["final_result"]))
'@
                   run = 'My order RC-1002 still hasn''t arrived. (spans kept in memory)'
                   output = @'
invoke_agent triage_agent       4370 ms  total tokens in=2127 out=302
  chat claude-haiku-5-5         2486 ms  tokens in=901 out=213 cost=$0.00020
    anthropic.messages.create   2360 ms
  execute_tool order_status        5 ms  {"order_id":"RC-1002"} -> 'delayed at the wa'
  execute_tool shop_policy         7 ms  {"topic":"delivery"} -> 'Bikes arrive in 3'
  chat claude-haiku-5-5         1838 ms  tokens in=1226 out=89 cost=$0.00017
    anthropic.messages.create   1837 ms

final_result: {'category': 'delivery', 'urgent': False, 'reply': "Your order RC-1002 has been delayed at our warehouse and is now expected on 18 December. If that date doesn't work for you, delayed orders can be cancelled for a full refund, so just let us know."}
'@ }
                @{ t = 'p'; x = 'This is what the Logfire UI shows, printed by hand. The run took 4.4 seconds, and almost all of it was the two model requests: the tools took 5 and 7 milliseconds. The second request sent 1,226 input tokens against 901 for the first, because it carried the tool results. Each request records an estimated cost, and the agent span records the totals and the final output. When a run is slow or expensive, the trace tells you which step to fix.' }
                @{ t = 'table'; widths = @(3600, 5426); rows = @(
                    ,@('Span attribute', 'What it holds')
                    ,@('`gen_ai.usage.input_tokens`, `output_tokens`', 'Tokens of one model request')
                    ,@('`operation.cost`', 'Estimated cost of the request, in USD')
                    ,@('`gen_ai.input.messages`, `output.messages`', 'The messages sent and received')
                    ,@('`gen_ai.tool.call.arguments`, `result`', 'Arguments and result of a tool call')
                    ,@('`final_result`', 'The output of the agent run')
                ) }
                @{ t = 'callout'; kind = 'warn'; title = 'Traces contain your users'' messages'; lines = @(
                    'The spans hold the full prompts and replies, so customer emails end up in your tracing backend. If that is not allowed, use `logfire.instrument_pydantic_ai(include_content=False)`: you keep the timings, tokens and tool names without the text.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# Logfire is installed with Pydantic AI; no account needed for the console
.venv\Scripts\Activate.ps1
python course_code\s14_testing\p227_logfire.py
python course_code\s14_testing\p228_read_trace.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`LogfireConfigError: No usable project credentials found`', 'You used `send_to_logfire=True` without a token. Add `LOGFIRE_TOKEN` to `.env`, or use `"if-token-present"`.')
                    ,@('No spans for the agent, only your own', 'Call `logfire.instrument_pydantic_ai()` before running the agent.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Run the eval of Prompt #224 after `logfire.configure()` and `instrument_pydantic_ai()`: Pydantic Evals adds a span for every case.'
                    '**2.** In Prompt #228, print `gen_ai.input.messages` of the second request and find the tool results in it.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`logfire.configure()` plus `logfire.instrument_pydantic_ai()` traces every agent.'
                    'A trace is a tree of spans: agent run, model requests, tool calls.'
                    'Spans record timings, tokens, cost, tool arguments and the output.'
                ) }
            )
        }

        @{
            n = 111
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Pydantic AI does not depend on Logfire for tracing: it records its spans with **OpenTelemetry**, the open standard for traces. Any backend that speaks the OpenTelemetry protocol (OTLP) can receive them: Jaeger, Grafana Tempo, Langfuse, Arize Phoenix, or your company''s own collector. You configure the OpenTelemetry SDK, point it at the backend, and call `Agent.instrument_all()`.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'A tiny OTLP backend: `otel_receiver.py` prints every span it receives.'
                    'Prompt #229: the triage agent traced with the OpenTelemetry SDK, without Logfire.'
                    'Switching to a real backend with one environment variable.'
                ) }

                @{ t = 'code'; label = 'course_code/s14_testing/otel_receiver.py'; x = @'
import gzip

import uvicorn
from opentelemetry.proto.collector.trace.v1.trace_service_pb2 import (
    ExportTraceServiceRequest,
    ExportTraceServiceResponse,
)
from starlette.applications import Starlette
from starlette.requests import Request
from starlette.responses import Response
from starlette.routing import Route


async def receive_traces(request: Request) -> Response:
    body = await request.body()
    if request.headers.get("content-encoding") == "gzip":
        body = gzip.decompress(body)
    export = ExportTraceServiceRequest.FromString(body)  # OTLP is Protocol Buffers over HTTP
    for resource_spans in export.resource_spans:
        resource = {a.key: a.value.string_value for a in resource_spans.resource.attributes}
        for scope_spans in resource_spans.scope_spans:
            for span in scope_spans.spans:
                ms = (span.end_time_unix_nano - span.start_time_unix_nano) / 1e6
                print(f"[{resource['service.name']}] trace {span.trace_id.hex()[:8]}  {span.name:<28} {ms:>6.0f} ms",
                      flush=True)
    return Response(ExportTraceServiceResponse().SerializeToString(), media_type="application/x-protobuf")


app = Starlette(routes=[Route("/v1/traces", receive_traces, methods=["POST"])])

if __name__ == "__main__":
    print("Waiting for traces on http://localhost:4318/v1/traces", flush=True)
    uvicorn.run(app, port=4318, log_level="warning")
'@ }
                @{ t = 'p'; x = 'A real backend stores spans and shows them in a UI. This one only decodes them and prints a line per span, so you can see exactly what arrives. OTLP over HTTP is a POST to `/v1/traces` with Protocol Buffers in the body, on port 4318, the same port that Jaeger and most collectors use.' }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I send Pydantic AI traces to an OpenTelemetry backend other than Logfire, such as Jaeger or Langfuse?'
                   label = 'course_code/s14_testing/p229_otel_backend.py'
                   code = @'
from opentelemetry import trace
from opentelemetry.exporter.otlp.proto.http.trace_exporter import OTLPSpanExporter
from opentelemetry.sdk.resources import Resource
from opentelemetry.sdk.trace import TracerProvider
from opentelemetry.sdk.trace.export import BatchSpanProcessor
from pydantic_ai import Agent

from p214_triage_agent import ORDERS, Deps, triage_agent

provider = TracerProvider(resource=Resource.create({"service.name": "triage"}))
# The endpoint comes from OTEL_EXPORTER_OTLP_ENDPOINT; the default is http://localhost:4318
provider.add_span_processor(BatchSpanProcessor(OTLPSpanExporter()))
trace.set_tracer_provider(provider)  # the global provider: Pydantic AI sends its spans here
Agent.instrument_all()  # instrument every agent, with no Logfire involved

result = triage_agent.run_sync("My order RC-1002 still hasn't arrived.", deps=Deps(ORDERS))
print(result.output.category, "-", result.output.reply)
provider.shutdown()  # send the spans still waiting in the batch before the program ends
'@
                   run = 'My order RC-1002 still hasn''t arrived. (receiver running in a second terminal)'
                   output = @'
delivery - Your order RC-1002 has been delayed at our warehouse, and the new delivery date is 18 December. If that date doesn't work for you, you can cancel for a full refund.
'@ }
                @{ t = 'code'; label = 'Output (otel_receiver.py)'; x = @'
Waiting for traces on http://localhost:4318/v1/traces
[triage] trace bc72d69a  anthropic.messages.create      2199 ms
[triage] trace bc72d69a  anthropic.messages.create      1546 ms
[triage] trace bc72d69a  anthropic.messages.create       899 ms
[triage] trace bc72d69a  chat claude-haiku-5-5          2333 ms
[triage] trace bc72d69a  execute_tool order_status         2 ms
[triage] trace bc72d69a  chat claude-haiku-5-5          1568 ms
[triage] trace bc72d69a  execute_tool shop_policy          2 ms
[triage] trace bc72d69a  chat claude-haiku-5-5           911 ms
[triage] trace bc72d69a  invoke_agent triage_agent      4861 ms
'@ }
                @{ t = 'p'; x = 'The receiver got the same spans as Logfire showed in lecture 110, all with the same trace id and the service name "triage". The spans arrive in the order they finished, so the agent run comes last; a backend rebuilds the tree from the parent of each span. The `anthropic.messages.create` spans come from the Anthropic SDK, which also uses OpenTelemetry. `provider.shutdown()` matters: the batch processor sends spans every few seconds, and without it the last spans are lost when a short script ends.' }
                @{ t = 'table'; widths = @(2800, 6226); rows = @(
                    ,@('Backend', 'What to set')
                    ,@('This receiver, Jaeger, a local collector', 'Nothing: the default is `http://localhost:4318`')
                    ,@('A backend on another server', '`OTEL_EXPORTER_OTLP_ENDPOINT=https://your-backend:4318`')
                    ,@('A hosted backend that needs a key', 'Also `OTEL_EXPORTER_OTLP_HEADERS=Authorization=...` (see its documentation)')
                    ,@('Logfire and another backend', '`logfire.configure(additional_span_processors=[...])` with an OTLP exporter')
                ) }
                @{ t = 'callout'; kind = 'idea'; title = 'End of Section 14'; lines = @(
                    'You can now prove that your agents work: fast unit tests with `TestModel` and `FunctionModel`, evals with expected outputs, custom evaluators and a judge, and traces in Logfire or any OpenTelemetry backend. Section 15 takes an agent to production as a web service, and builds the capstone project.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# Terminal 1: start the receiver and leave it running
.venv\Scripts\Activate.ps1
python course_code\s14_testing\otel_receiver.py

# Terminal 2: run the agent; the spans appear in terminal 1
.venv\Scripts\Activate.ps1
python course_code\s14_testing\p229_otel_backend.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`Failed to export spans batch due to timeout, max retries or shutdown.`', 'Nothing is listening on port 4318. Start `otel_receiver.py` (or your backend) first. The agent itself still works.')
                    ,@('The receiver shows only some spans', 'Call `provider.shutdown()` (or `force_flush()`) before the program ends.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** If you have Docker, run Jaeger instead of the receiver: `docker run --rm -p 16686:16686 -p 4318:4318 jaegertracing/jaeger:latest`, run Prompt #229 and open http://localhost:16686.'
                    '**2.** Use `Agent.instrument_all(InstrumentationSettings(include_content=False))` (import it from `pydantic_ai`). Do the prompts still reach the receiver?'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Pydantic AI traces with OpenTelemetry; Logfire is one backend among many.'
                    'Configure a `TracerProvider` with an OTLP exporter and call `Agent.instrument_all()`.'
                    'Flush or shut down the provider so the last spans are sent.'
                ) }
            )
        }

        @{
            n = 112
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'So far every agent ran in a script on your computer. To use an agent from a website, a mobile app or another service, you put it behind an **HTTP API**. **FastAPI** is the natural choice: it is built on Pydantic, so the same models describe the request, the agent''s output and the response, and invalid requests are rejected before your agent runs. This section takes agents to production, then builds the capstone project.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Install FastAPI.'
                    'Prompt #230: a GET endpoint that runs an agent, and the automatic docs page.'
                    'Prompt #231: request and response models, and a 422 for a bad request.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I serve a Pydantic AI agent as a web API with FastAPI?'
                   label = 'course_code/s15_production/p230_fastapi_endpoint.py'
                   code = @'
import uvicorn
from fastapi import FastAPI
from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5", instructions=(
    "You are the assistant of Ridgeway Cycles, a bike shop with workshops in Leeds and York. "
    "It sells road, gravel, city, kids' (from age 3) and electric bikes, helmets and accessories. "
    "Answer in at most two sentences."))

app = FastAPI(title="Ridgeway assistant")  # one agent, created once, shared by every request


@app.get("/ask")
async def ask(question: str) -> dict[str, str]:  # ?question=... in the URL
    result = await agent.run(question)  # await: the server serves other requests while the model works
    return {"answer": result.output}


if __name__ == "__main__":
    uvicorn.run(app, port=8000)
'@
                   run = 'Do you repair e-bikes? (from a second terminal)'
                   output = @'
PS> Invoke-RestMethod "http://localhost:8000/ask?question=Do you repair e-bikes?"

answer
------
Yes, we repair e-bikes at our workshops in Leeds and York. For a quote or to book in, please contact us directly.
'@ }
                @{ t = 'p'; x = 'The agent is created once, when the server starts, and every request reuses it: an agent holds no conversation, so this is safe. The endpoint is `async` and uses `await agent.run(...)` (lecture 64). While one request waits several seconds for the model, the server keeps answering others. The function''s parameter `question` became a query parameter, and the returned dict became JSON. Open http://localhost:8000/docs while the server runs: FastAPI built an interactive documentation page from the code, where you can try the endpoint.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I use Pydantic models for the request and the response of a FastAPI endpoint that runs an agent with structured output?'
                   label = 'course_code/s15_production/p231_request_response.py'
                   code = @'
from typing import Literal

import uvicorn
from fastapi import FastAPI
from pydantic import BaseModel, Field
from pydantic_ai import Agent


class Question(BaseModel):  # the request body: FastAPI validates it before your code runs
    question: str = Field(min_length=5, max_length=500)
    customer_name: str | None = None


class Answer(BaseModel):  # the agent's output
    answer: str
    topic: Literal["products", "repairs", "orders", "other"]
    needs_human: bool = Field(description="True if a person from the shop must follow up")


class AskResponse(Answer):  # the response: the agent's output plus what the API adds
    input_tokens: int
    output_tokens: int


agent = Agent("anthropic:claude-haiku-5-5", output_type=Answer, instructions=(
    "You are the assistant of Ridgeway Cycles, a bike shop with workshops in Leeds and York. "
    "It sells road, gravel, city, kids' (from age 3) and electric bikes, helmets and accessories. "
    "Answer in at most two sentences. Use the customer's name if you have it."))

app = FastAPI(title="Ridgeway assistant")


@app.post("/ask")
async def ask(body: Question) -> AskResponse:  # the return type is the response model
    prompt = f"Customer: {body.customer_name or 'unknown'}\nQuestion: {body.question}"
    result = await agent.run(prompt)
    usage = result.usage
    return AskResponse(**result.output.model_dump(), input_tokens=usage.input_tokens,
                       output_tokens=usage.output_tokens)


if __name__ == "__main__":
    uvicorn.run(app, port=8000)
'@
                   run = 'POST {"question": "My brakes squeal when I stop. Can you fix that?", "customer_name": "Ana"}, then {"question": "Hi"}'
                   output = @'
answer        : Hi Ana, brake squeal is usually caused by worn pads, contamination, or misalignment, and our workshops
                in Leeds and York can take a look and sort it out. Please book a repair appointment with us, and a
                member of our team will confirm the details with you.
topic         : repairs
needs_human   : True
input_tokens  : 418
output_tokens : 108

422 {"detail":[{"type":"string_too_short","loc":["body","question"],"msg":"String should have at least 5 characters","input":"Hi","ctx":{"min_length":5}}]}
'@ }
                @{ t = 'p'; x = 'Three models, three jobs. `Question` is the request body: FastAPI read the JSON, validated it and passed a `Question` object to the function. `Answer` is the agent''s structured output. `AskResponse` extends it with the token counts the API adds. The request "Hi" never reached the agent: FastAPI answered **422** with Pydantic''s error, so a client knows exactly what to fix, and you pay for no tokens. The limits on `question` also protect your budget: nobody can send you a 100-page prompt.' }
                @{ t = 'table'; widths = @(3000, 6026); rows = @(
                    ,@('In the code', 'In the API')
                    ,@('`def ask(question: str)`', 'A query parameter: `/ask?question=...`')
                    ,@('`def ask(body: Question)`', 'A JSON body, validated against `Question`')
                    ,@('`-> AskResponse`', 'The response model, shown in `/docs`')
                    ,@('`Field(min_length=5)`', 'A 422 response when the rule is broken')
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# Terminal 1: install FastAPI once, then start the server
.venv\Scripts\Activate.ps1
pip install fastapi uvicorn
python course_code\s15_production\p231_request_response.py

# Terminal 2: send a question as JSON
$body = @{ question = "My brakes squeal when I stop. Can you fix that?"; customer_name = "Ana" } | ConvertTo-Json
Invoke-RestMethod http://localhost:8000/ask -Method Post -ContentType "application/json" -Body $body
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`Invoke-RestMethod` fails with a 422 error', 'Read the `detail`: it names the field and the rule. In PowerShell 7, add `-SkipHttpErrorCheck` to `Invoke-WebRequest` to see the body.')
                    ,@('The server stops at once with an error about port 8000', 'Another program uses the port. Stop it, or change the port in `uvicorn.run`.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Open http://localhost:8000/docs, expand POST /ask and send a request with **Try it out**.'
                    '**2.** Send a question of 600 characters. Which status code do you get?'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Create the agent once; call `await agent.run()` in an `async` endpoint.'
                    'Pydantic models describe the request, the agent output and the response.'
                    'Invalid requests get a 422 before the agent runs, and cost nothing.'
                ) }
            )
        }

        @{
            n = 113
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'An agent can take ten seconds to answer. With a normal response the user sees nothing until the end. With a **streaming response** the server sends the text piece by piece as the model writes it, exactly as `run_stream` did in the terminal (lecture 66). Over HTTP there are two common ways: plain chunks of text, and **server-sent events** (SSE), a standard format with named events that browsers understand natively.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #232: a `StreamingResponse` fed by `run_stream`, and a client that shows when each chunk arrives.'
                    'Prompt #233: the same stream as server-sent events, with a final event for the usage.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I stream an agent''s answer over HTTP with FastAPI, so the client sees the text while the model is still writing?'
                   label = 'course_code/s15_production/p232_streaming_response.py'
                   code = @'
from collections.abc import AsyncIterator

import uvicorn
from fastapi import FastAPI
from fastapi.responses import StreamingResponse
from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5", instructions=(
    "You are the assistant of Ridgeway Cycles, a bike shop with workshops in Leeds and York. "
    "It sells road, gravel, city, kids' (from age 3) and electric bikes, helmets and accessories. "
    "Answer in one short paragraph."))

app = FastAPI(title="Ridgeway assistant")


@app.get("/stream")
async def stream(question: str) -> StreamingResponse:
    async def text_chunks() -> AsyncIterator[str]:
        async with agent.run_stream(question) as result:
            async for delta in result.stream_text(delta=True):  # only the new text each time
                yield delta

    return StreamingResponse(text_chunks(), media_type="text/plain")  # sent piece by piece


if __name__ == "__main__":
    uvicorn.run(app, port=8000)
'@
                   run = 'python stream_client.py "How do I look after my bike chain?"'
                   output = @'
 3.28s  'Clean and lubricate your chain every 100 to 200 miles, or after ri'
 3.38s  'ding in wet or gritty conditions. Wipe off grime with'
 3.50s  ' a rag, degrease with a dry cloth or chain-'
 3.62s  "specific cleaner if it's heavily soiled, then"
 3.74s  ' apply a small drop of lube to each roller while'
 3.84s  " slowly pedalling backward. Wipe off the excess so it doesn't att"
 3.97s  'ract dirt. Check wear with a chain checker, and replace the chain before'
 4.09s  ' it stretches much past 0.5 percent, since a'
 4.20s  " worn chain damages the cassette and chainrings. If you're unsure,"
 4.30s  ' our workshops in Leeds and York can check it for you.'
'@ }
                @{ t = 'code'; label = 'course_code/s15_production/stream_client.py'; x = @'
import sys
import time

import httpx

question = sys.argv[1] if len(sys.argv) > 1 else "How do I look after my bike chain?"
start = time.perf_counter()
with httpx.stream("GET", "http://localhost:8000/stream", params={"question": question}, timeout=60) as response:
    for chunk in response.iter_text():
        print(f"{time.perf_counter() - start:5.2f}s  {chunk!r}")
'@ }
                @{ t = 'p'; x = 'The first words arrived after 3.3 seconds and the rest followed every tenth of a second: the user can start reading a whole second before the answer is complete, and much earlier for long answers. The endpoint returns a `StreamingResponse` around an async generator, and every `yield` sends one piece. `stream_text(delta=True)` gives only the new text each time. The chunks are cut anywhere, even in the middle of a word, so a client must join them.' }

                @{ t = 'prompt'; k = 2
                   learn = 'What are server-sent events (SSE), and how do I stream an agent''s answer as SSE with FastAPI?'
                   label = 'course_code/s15_production/p233_server_sent_events.py'
                   code = @'
from collections.abc import AsyncIterator

import uvicorn
from fastapi import FastAPI
from fastapi.sse import EventSourceResponse, ServerSentEvent
from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5", instructions=(
    "You are the assistant of Ridgeway Cycles, a bike shop with workshops in Leeds and York. "
    "It sells road, gravel, city, kids' (from age 3) and electric bikes, helmets and accessories. "
    "Answer in at most two sentences."))

app = FastAPI(title="Ridgeway assistant")


@app.get("/chat", response_class=EventSourceResponse)  # Content-Type: text/event-stream
async def chat(question: str) -> AsyncIterator[ServerSentEvent]:
    async with agent.run_stream(question) as result:
        async for delta in result.stream_text(delta=True):
            yield ServerSentEvent(event="delta", data=delta)  # a named event with a piece of text
        usage = result.usage
    yield ServerSentEvent(event="done", data={"input_tokens": usage.input_tokens,
                                              "output_tokens": usage.output_tokens})


if __name__ == "__main__":
    uvicorn.run(app, port=8000)
'@
                   run = 'curl.exe -N "http://localhost:8000/chat?question=Do%20you%20sell%20helmets%3F"'
                   output = @'
event: delta
data: "Yes, we sell helmets along with our bikes and accessories, at both our Leeds and York workshops. Is there a"

event: delta
data: " particular type or size you're looking for?"

event: done
data: {"input_tokens": 99, "output_tokens": 51}
'@ }
                @{ t = 'p'; x = 'This is the SSE format on the wire: each event has a name (`event:`), its data (`data:`) and an empty line. With `response_class=EventSourceResponse`, FastAPI turned every `ServerSentEvent` into that format and set the `text/event-stream` content type. The data is JSON, so a string arrives in quotes and the usage arrives as an object. Named events let one stream carry different things: text, then a final `done` event with the token counts. A browser reads this with `EventSource`, in the next lecture. `curl.exe -N` turns off buffering, so you see the events as they arrive.' }
                @{ t = 'table'; widths = @(2400, 3300, 3326); rows = @(
                    ,@('', 'StreamingResponse', 'Server-sent events')
                    ,@('Format', 'Any bytes, often plain text', '`event:` and `data:` lines')
                    ,@('Several kinds of data', 'You invent a format', 'Named events')
                    ,@('Browser support', '`fetch` and a reader', '`EventSource`, built in')
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# Terminal 1
.venv\Scripts\Activate.ps1
python course_code\s15_production\p232_streaming_response.py

# Terminal 2
.venv\Scripts\Activate.ps1
python course_code\s15_production\stream_client.py "How do I look after my bike chain?"

# Then stop the server (Ctrl+C), start p233_server_sent_events.py and use curl.exe
curl.exe -N "http://localhost:8000/chat?question=Do%20you%20sell%20helmets%3F"
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('The whole answer arrives at once', 'Something buffers the response: use `curl.exe -N`, or the Python client. In production, turn off buffering in your proxy for this path.')
                    ,@('`curl` prints a table instead of events', 'Write `curl.exe`: in Windows PowerShell 5, `curl` is another name for `Invoke-WebRequest`, which waits for the whole response.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Add an `event: start` with the time before the first delta.'
                    '**2.** Stream a structured output instead, with `stream_output()` (lecture 67), sending each partial model as an event.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`StreamingResponse` sends what an async generator yields, as it yields it.'
                    '`run_stream` with `stream_text(delta=True)` gives the new text for each chunk.'
                    'Server-sent events add named events; FastAPI supports them with `EventSourceResponse`.'
                ) }
            )
        }

        @{
            n = 114
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'An API needs a user interface. You do not need a frontend framework for a first version: one HTML page with a little JavaScript is enough, served by the same FastAPI app. This lecture builds it twice: first a page that sends a question with `fetch` and shows the answer, then a real chat that streams the answer with server-sent events and remembers the conversation.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #234: an HTML page with a form, served at `/`, that calls `POST /ask`.'
                    'Prompt #235: the page connected to a streaming `/chat` endpoint with a session and message history.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I build a minimal HTML chat page for my Pydantic AI agent, served by FastAPI?'
                   label = 'course_code/s15_production/p234_chat_page.py'
                   code = @'
from pathlib import Path

import uvicorn
from fastapi import FastAPI
from fastapi.responses import FileResponse
from pydantic import BaseModel, Field
from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5", instructions=(
    "You are the assistant of Ridgeway Cycles, a bike shop with workshops in Leeds and York. "
    "It sells road, gravel, city, kids' (from age 3) and electric bikes, helmets and accessories. "
    "Answer in at most two sentences."))

app = FastAPI(title="Ridgeway assistant")


class Question(BaseModel):
    question: str = Field(min_length=1, max_length=500)


@app.get("/")
async def page() -> FileResponse:  # the page and the API come from the same server
    return FileResponse(Path(__file__).parent / "chat_page.html")


@app.post("/ask")
async def ask(body: Question) -> dict[str, str]:
    result = await agent.run(body.question)
    return {"answer": result.output}


if __name__ == "__main__":
    uvicorn.run(app, port=8000)
'@
                   run = 'Do you sell kids'' bikes? (typed in the page at http://localhost:8000)'
                   output = @'
user: Do you sell kids' bikes?
bot: Yes, we sell kids' bikes for ages 3 and up. You can find them at our Leeds and York workshops.
'@ }
                @{ t = 'code'; label = 'course_code/s15_production/chat_page.html'; x = @'
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>Ridgeway Cycles assistant</title>
  <style>
    body { font-family: system-ui, sans-serif; max-width: 640px; margin: 2rem auto; padding: 0 1rem; }
    #log { border: 1px solid #ccc; border-radius: 8px; padding: 0 1rem; height: 340px; overflow-y: auto; }
    .user { text-align: right; color: #1a4f9c; }
    form { display: flex; gap: .5rem; margin-top: .75rem; }
    input { flex: 1; padding: .5rem; }
  </style>
</head>
<body>
  <h1>Ridgeway Cycles assistant</h1>
  <div id="log"></div>
  <form id="form">
    <input id="question" autocomplete="off" placeholder="Ask about bikes, repairs or orders">
    <button>Send</button>
  </form>
  <script>
    const log = document.getElementById("log");

    function add(cls, text) {  // a new paragraph in the chat; textContent never runs HTML from the model
      const p = document.createElement("p");
      p.className = cls;
      p.textContent = text;
      log.append(p);
      log.scrollTop = log.scrollHeight;
      return p;
    }

    document.getElementById("form").addEventListener("submit", async (event) => {
      event.preventDefault();  // stay on the page instead of reloading it
      const input = document.getElementById("question");
      const question = input.value.trim();
      if (!question) return;
      input.value = "";
      add("user", question);
      const reply = add("bot", "...");
      const response = await fetch("/ask", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ question }),
      });
      const data = await response.json();
      reply.textContent = response.ok ? data.answer : "Error: " + JSON.stringify(data.detail);
    });
  </script>
</body>
</html>
'@ }
                @{ t = 'p'; x = 'The output is the chat area of the page, read from a real browser (Microsoft Edge). When you send the form, the JavaScript adds your question, shows "..." and calls `POST /ask` with `fetch`. When the JSON answer arrives it replaces the dots. The page and the API come from the same server, so the browser needs no special permission (CORS) to call it. The answer is put in the page with `textContent`, never `innerHTML`: text from a model must not be able to run as code in your page.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I connect a chat page to a streaming agent API with server-sent events, and keep the conversation history for each browser session?'
                   label = 'course_code/s15_production/p235_chat_app.py'
                   code = @'
from collections.abc import AsyncIterator
from pathlib import Path

import uvicorn
from fastapi import FastAPI, Query
from fastapi.responses import FileResponse
from fastapi.sse import EventSourceResponse, ServerSentEvent
from pydantic_ai import Agent, ModelMessage

agent = Agent("anthropic:claude-haiku-5-5", instructions=(
    "You are the assistant of Ridgeway Cycles, a bike shop with workshops in Leeds and York. "
    "It sells road, gravel, city, kids' (from age 3) and electric bikes, helmets and accessories. "
    "Answer in at most two sentences."))

app = FastAPI(title="Ridgeway assistant")
sessions: dict[str, list[ModelMessage]] = {}  # session id -> message history (in memory: lost on restart)


@app.get("/")
async def page() -> FileResponse:
    return FileResponse(Path(__file__).parent / "chat_app.html")


@app.get("/chat", response_class=EventSourceResponse)
async def chat(session: str, question: str = Query(min_length=1, max_length=500)) -> AsyncIterator[ServerSentEvent]:
    async with agent.run_stream(question, message_history=sessions.get(session, [])) as result:
        async for delta in result.stream_text(delta=True):
            yield ServerSentEvent(event="delta", data=delta)
    sessions[session] = result.all_messages()  # the history for the next question of this page
    usage = result.usage
    yield ServerSentEvent(event="done", data={"input_tokens": usage.input_tokens,
                                              "output_tokens": usage.output_tokens})


if __name__ == "__main__":
    uvicorn.run(app, port=8000)
'@
                   run = 'Do you sell kids'' bikes? / From what age? (typed in the page)'
                   output = @'
user: Do you sell kids' bikes?
bot: Yes, we do. We stock kids' bikes for ages 3 and up, available at our Leeds and York workshops.
usage: 102 tokens in, 40 out
user: From what age?
bot: From age 3 and up.
usage: 148 tokens in, 10 out
'@ }
                @{ t = 'code'; label = 'course_code/s15_production/chat_app.html'; x = @'
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>Ridgeway Cycles assistant</title>
  <style>
    body { font-family: system-ui, sans-serif; max-width: 640px; margin: 2rem auto; padding: 0 1rem; }
    #log { border: 1px solid #ccc; border-radius: 8px; padding: 0 1rem; height: 340px; overflow-y: auto; }
    .user { text-align: right; color: #1a4f9c; }
    .usage { color: #888; font-size: .8rem; }
    form { display: flex; gap: .5rem; margin-top: .75rem; }
    input { flex: 1; padding: .5rem; }
  </style>
</head>
<body>
  <h1>Ridgeway Cycles assistant</h1>
  <div id="log"></div>
  <form id="form">
    <input id="question" autocomplete="off" placeholder="Ask about bikes, repairs or orders">
    <button id="send">Send</button>
  </form>
  <script>
    const log = document.getElementById("log");
    const send = document.getElementById("send");
    const session = crypto.randomUUID();  // one conversation per open page

    function add(cls, text) {
      const p = document.createElement("p");
      p.className = cls;
      p.textContent = text;
      log.append(p);
      log.scrollTop = log.scrollHeight;
      return p;
    }

    document.getElementById("form").addEventListener("submit", (event) => {
      event.preventDefault();
      const input = document.getElementById("question");
      const question = input.value.trim();
      if (!question) return;
      input.value = "";
      send.disabled = true;  // one question at a time
      add("user", question);
      const reply = add("bot", "");
      const params = new URLSearchParams({ session, question });
      const source = new EventSource("/chat?" + params);  // opens the stream of events

      source.addEventListener("delta", (e) => {  // text appears as the model writes it
        reply.textContent += JSON.parse(e.data);
        log.scrollTop = log.scrollHeight;
      });
      source.addEventListener("done", (e) => {
        const usage = JSON.parse(e.data);
        add("usage", `${usage.input_tokens} tokens in, ${usage.output_tokens} out`);
        source.close();  // without close(), the browser would reconnect and ask again
        send.disabled = false;
      });
      source.onerror = () => {
        reply.textContent += " [connection error]";
        source.close();
        send.disabled = false;
      };
    });
  </script>
</body>
</html>
'@ }
                @{ t = 'p'; x = '"From what age?" means nothing alone, and the agent answered it: the server kept the history. Each open page creates a session id with `crypto.randomUUID()` and sends it with every question; the server keeps `result.all_messages()` per session (Section 7) and passes it as `message_history`. The second request sent 148 input tokens, the first conversation included. `EventSource` adds each `delta` to the reply as it arrives, and the `done` event shows the usage and closes the stream. Without `close()`, the browser would treat the end of the stream as a lost connection and send the question again.' }
                @{ t = 'callout'; kind = 'warn'; title = 'History in memory is a demo'; lines = @(
                    'The `sessions` dict is lost when the server restarts, grows forever, and does not work with two server processes. The capstone (lecture 119) stores the history in SQLite, and lecture 61 showed how to trim long chats.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
.venv\Scripts\Activate.ps1
python course_code\s15_production\p235_chat_app.py
# Open http://localhost:8000 in your browser and chat
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('A 404 for `/favicon.ico` in the server log', 'Normal: the browser asks for a tab icon. Ignore it, or add one.')
                    ,@('The same answer appears twice', 'The page did not call `source.close()` after `done`, so the browser reconnected.')
                    ,@('The page loads but nothing happens', 'Open the browser''s developer tools (F12), Console tab, and read the error.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Add a "New chat" button that creates a new session id and clears the log.'
                    '**2.** Show the reply as Markdown with a library such as marked, still without `innerHTML` on raw model text.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'One HTML page, served by FastAPI, is enough for a first chat interface.'
                    '`EventSource` reads server-sent events; close it when the answer is done.'
                    'A session id per page lets the server keep each conversation''s history.'
                ) }
            )
        }

        @{
            n = 116
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'The same code runs on your laptop, in tests and in production, with different settings: another model, another database, a real key or none. Hard-coded values make that impossible. **pydantic-settings** reads settings from environment variables and the `.env` file into a Pydantic model, so every setting has a type, a default and validation, and a wrong value stops the app at startup instead of at the first customer request.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #238: a `Settings` class with a prefix, a secret and two invalid values.'
                    'Prompt #239: the model chosen by `APP_MODEL`: TestModel, Claude and GPT, without changing the code.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I manage the configuration and secrets of my agent app with pydantic-settings?'
                   label = 'course_code/s15_production/p238_settings.py'
                   code = @'
import os
from typing import Literal

from pydantic import Field, SecretStr, ValidationError
from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    model_config = SettingsConfigDict(env_prefix="APP_", env_file=".env", extra="ignore")

    environment: Literal["development", "production"] = "development"  # APP_ENVIRONMENT
    model: str = "anthropic:claude-haiku-5-5"  # APP_MODEL
    max_tokens: int = Field(default=400, gt=0, le=4000)  # APP_MAX_TOKENS
    anthropic_api_key: SecretStr = Field(validation_alias="ANTHROPIC_API_KEY")  # the usual name, no prefix


if __name__ == "__main__":
    settings = Settings()  # reads environment variables, then .env for anything not set
    print(settings)
    print(f"key starts with {settings.anthropic_api_key.get_secret_value()[:7]}...")

    os.environ["APP_ENVIRONMENT"] = "production"  # what a server sets, instead of editing code
    print(f"\nAPP_ENVIRONMENT=production -> {Settings().environment}")

    for name, value in [("APP_MAX_TOKENS", "lots"), ("APP_ENVIRONMENT", "staging")]:
        os.environ[name] = value
        try:
            Settings()
        except ValidationError as e:  # a wrong setting stops the app at startup, not at the first request
            print(f"{name}={value} -> {e.errors()[0]['msg']}")
        os.environ[name] = "400" if name == "APP_MAX_TOKENS" else "production"
'@
                   run = 'Settings from .env, then APP_ENVIRONMENT=production, APP_MAX_TOKENS=lots and APP_ENVIRONMENT=staging'
                   output = @'
environment='development' model='anthropic:claude-haiku-5-5' max_tokens=400 anthropic_api_key=SecretStr('**********')
key starts with sk-ant-...

APP_ENVIRONMENT=production -> production
APP_MAX_TOKENS=lots -> Input should be a valid integer, unable to parse string as an integer
APP_ENVIRONMENT=staging -> Input should be 'development' or 'production'
'@ }
                @{ t = 'p'; x = 'Every field reads the environment variable with the `APP_` prefix, so `max_tokens` comes from `APP_MAX_TOKENS`; the API key keeps its usual name through `validation_alias`. Values from the environment win over `.env`, so a server can change a setting without a file. The key is a `SecretStr`: printing the settings, or logging them, shows stars, and you call `get_secret_value()` only where the real value is needed. The last two lines are the point: "lots" is not a number and "staging" is not an allowed environment, and Pydantic says so when the settings are created.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I choose the model of my agent from configuration, so the same code can use a test model, Claude or OpenAI?'
                   label = 'course_code/s15_production/p239_model_from_config.py'
                   code = @'
from dotenv import load_dotenv
from pydantic_ai import Agent

from p238_settings import Settings

load_dotenv()  # pydantic-settings does not copy .env into os.environ, and the providers read their keys there

settings = Settings()
agent = Agent(settings.model, model_settings={"max_tokens": settings.max_tokens}, instructions=(
    "You are the assistant of Ridgeway Cycles, a bike shop. Answer in one sentence."))

if __name__ == "__main__":
    result = agent.run_sync("Recommend a bike for a 10 km city commute.")
    print(f"[{settings.environment}] {agent.model.model_name}: {result.output}")
'@
                   run = 'Recommend a bike for a 10 km city commute. (APP_MODEL=test, not set, and openai:gpt-5.2)'
                   output = @'
PS> $env:APP_MODEL = "test"; python course_code\s15_production\p239_model_from_config.py
[development] test: success (no tool calls)
PS> Remove-Item Env:APP_MODEL; python course_code\s15_production\p239_model_from_config.py
[development] claude-haiku-5-5: A hybrid or commuter bike with a lightweight aluminum frame, puncture-resistant tires, and fenders, such as the Ridgeway Metro 3, is a great fit for a 10 km city commute.
PS> $env:APP_MODEL = "openai:gpt-5.2"; python course_code\s15_production\p239_model_from_config.py
[development] gpt-5.2: For a 10 km city commute, we recommend a comfortable hybrid or flat-bar commuter bike with 700c wheels, puncture-resistant tires, and mounts for fenders and a rear rack (ideally with integrated lights) for speed, practicality, and all-weather reliability.
'@ }
                @{ t = 'p'; x = 'One environment variable, three models, no code change. `"test"` is the built-in `TestModel`: no key and no cost, useful for a quick check that the app starts, or on a build server. Without `APP_MODEL` the default from `Settings` was used, Claude Haiku. With `openai:gpt-5.2` the same agent ran on OpenAI (with `OPENAI_API_KEY` in `.env`). Notice that Claude recommended a "Ridgeway Metro 3", a model the shop never mentioned: an agent with no product data invents it, which is why the capstone gets its facts from tools. `max_tokens` from the settings goes to every model as a model setting. Note the `load_dotenv()`: without it, this script failed with `UserError: Set the ANTHROPIC_API_KEY environment variable...`, because pydantic-settings reads `.env` into the `Settings` object only, and the providers read their keys from the environment.' }
                @{ t = 'table'; widths = @(3000, 6026); rows = @(
                    ,@('Environment', 'Typical settings')
                    ,@('Tests and build server', '`APP_MODEL=test`, a database in memory')
                    ,@('Your laptop', '`.env` with your key, the default model')
                    ,@('Production', 'Variables set by the platform, secrets from its secret store, no `.env` file')
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
.venv\Scripts\Activate.ps1
pip install pydantic-settings
python course_code\s15_production\p238_settings.py

$env:APP_MODEL = "test"; python course_code\s15_production\p239_model_from_config.py
Remove-Item Env:APP_MODEL; python course_code\s15_production\p239_model_from_config.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`UserError: Set the ANTHROPIC_API_KEY environment variable...`', 'The key is only in the `Settings` object. Call `load_dotenv()`, or pass the key to the provider yourself.')
                    ,@('`ValidationError` when the app starts', 'Read the field name: an environment variable has a wrong value. That is the check working.')
                    ,@('A setting does not change', 'An environment variable from an earlier command is still set. `Remove-Item Env:APP_MODEL` removes it.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Add `temperature: float = Field(0.7, ge=0, le=1)` and pass it to the model settings.'
                    '**2.** Set `APP_MODEL=anthropic:claude-haiku-9-9`. When does it fail: at startup or at the first run?'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    '`BaseSettings` reads typed, validated settings from the environment and `.env`.'
                    'Use `SecretStr` for keys, so they never appear in logs.'
                    'Choose the model with a setting; `"test"` needs no key.'
                ) }
            )
        }

        @{
            n = 118
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'The capstone brings the whole course together in one service: a **workshop booking assistant** for Ridgeway Cycles. Customers chat with it to book a service in Leeds or York; it finds free slots, tells the price, books only after a "yes", and passes complaints and accidents to a person. Part 1 is design: the requirements become Pydantic models, and the architecture is checked with `TestModel` before any tool exists.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'The requirements, and the models that make them precise.'
                    'Prompt #242: request, agent output, response and booking models.'
                    'Prompt #243: settings, dependencies, instructions and the agent factory, run with `TestModel`.'
                ) }

                @{ t = 'table'; widths = @(600, 5000, 3426); rows = @(
                    ,@('#', 'Requirement', 'Where it is met')
                    ,@('R1', 'Customers book a standard service, e-bike service, brake or puncture repair in Leeds or York, in a chat', 'Agent and tools (lecture 119)')
                    ,@('R2', 'Only free slots are offered; e-bike services only in York', '`find_slots`, `create_booking`')
                    ,@('R3', 'The price is given and confirmed before booking', 'Instructions, tested by evals')
                    ,@('R4', 'Complaints, refunds and accidents go to a person, without booking', '`handoff` in the output')
                    ,@('R5', 'A conversation continues across messages and server restarts', 'History in SQLite')
                    ,@('R6', 'A JSON API that any frontend can call', 'FastAPI with Pydantic models')
                    ,@('R7', 'Tests without a real model; evals with one', 'pytest, Pydantic Evals (lecture 120)')
                    ,@('R8', 'Model, database and port set by environment variables', '`Settings`')
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'Help me turn the requirements of my agent app into Pydantic models: the API request, the agent''s output, the API response and the domain objects.'
                   label = 'course_code/s15_production/capstone/p242_models.py'
                   code = @'
from datetime import datetime
from typing import Literal

from pydantic import BaseModel, Field, ValidationError

Workshop = Literal["Leeds", "York"]
Service = Literal["standard service", "e-bike service", "brake repair", "puncture repair"]
PRICES: dict[str, int] = {"standard service": 65, "e-bike service": 149, "brake repair": 35, "puncture repair": 15}


class Slot(BaseModel):
    id: int
    workshop: Workshop
    start: datetime


class Booking(BaseModel):
    id: str = Field(pattern=r"^BK-\d{4}$")
    customer_name: str = Field(min_length=2, max_length=80)
    bike: str = Field(min_length=2, max_length=80)
    service: Service
    slot: Slot
    price_gbp: int


class ChatRequest(BaseModel):  # what a client sends to the API
    session_id: str = Field(pattern=r"^[A-Za-z0-9-]{8,64}$", description="One id per conversation")
    message: str = Field(min_length=1, max_length=1000)


class ChatReply(BaseModel):  # what the agent returns
    reply: str = Field(description="The message for the customer, at most three sentences")
    booking_id: str | None = Field(default=None, description="The id of a booking made in this turn")
    handoff: bool = Field(default=False, description="True if a person must take over")


class ChatResponse(BaseModel):  # what the API returns: the booking comes from the database, not from the model
    reply: str
    booking: Booking | None = None
    handoff: bool = False


if __name__ == "__main__":
    for model in (ChatRequest, ChatReply, ChatResponse, Booking):
        print(f"{model.__name__:<13} {', '.join(model.model_fields)}")
    print()
    for data in [{"session_id": "web-7f3a9c21", "message": "Can I book a service?"},
                 {"session_id": "web-7f3a9c21", "message": "x" * 1001},
                 {"session_id": "x", "message": "Hi"},
                 {"session_id": "web-7f3a9c21", "message": ""}]:
        try:
            ChatRequest.model_validate(data)
            print(f"valid    {str(data)[:60]}")
        except ValidationError as e:
            error = e.errors()[0]
            print(f"invalid  {error['loc'][0]}: {error['msg']}")
'@
                   run = 'The models, then one valid and three invalid chat requests'
                   output = @'
ChatRequest   session_id, message
ChatReply     reply, booking_id, handoff
ChatResponse  reply, booking, handoff
Booking       id, customer_name, bike, service, slot, price_gbp

valid    {'session_id': 'web-7f3a9c21', 'message': 'Can I book a serv
invalid  message: String should have at most 1000 characters
invalid  session_id: String should match pattern '^[A-Za-z0-9-]{8,64}$'
invalid  message: String should have at least 1 character
'@ }
                @{ t = 'p'; x = 'The models turn the requirements into rules a computer checks. `Service` and `Workshop` are `Literal` types, so nothing else can be booked (R1). There are deliberately two output models. `ChatReply` is what the **model** returns: only a `booking_id`. `ChatResponse` is what the **API** returns: the whole `Booking`, read from the database. The model can never invent a price or a time; at worst it gives a wrong id, and lecture 119 checks that, as lecture 101 checked citations. The limits on `ChatRequest` protect the service from empty and huge messages.' }

                @{ t = 'prompt'; k = 2
                   learn = 'How should I structure a production Pydantic AI app: settings, dependencies, dynamic instructions and an agent factory that I can check with TestModel before writing the tools?'
                   label = 'course_code/s15_production/capstone/p243_architecture.py'
                   code = @'
import sqlite3
from collections.abc import Sequence
from dataclasses import dataclass, field
from datetime import date

from pydantic_ai import Agent, RunContext
from pydantic_ai.toolsets import AbstractToolset
from pydantic_settings import BaseSettings, SettingsConfigDict

from p242_models import ChatReply


class Settings(BaseSettings):  # every setting can be changed with an APP_ environment variable (lecture 116)
    model_config = SettingsConfigDict(env_prefix="APP_", env_file=".env", extra="ignore")
    model: str = "anthropic:claude-haiku-5-5"
    db_path: str = "workshop.db"
    host: str = "127.0.0.1"  # 0.0.0.0 in a container
    port: int = 8000


@dataclass
class Deps:
    db: sqlite3.Connection  # slots, bookings and chat history
    today: date = field(default_factory=date.today)  # injected, so tests and evals can fix the date


def instructions(ctx: RunContext[Deps]) -> str:
    return (
        f"You are the workshop assistant of Ridgeway Cycles, with workshops in Leeds and York. "
        f"Today is {ctx.deps.today:%A %d %B %Y}. You help customers book a workshop service. "
        "Before booking you need the service, the workshop, a free slot, the customer's name and the bike. "
        "Only offer slots that find_slots returns, without their ids. Tell the price and ask for confirmation before you book. "
        "If the customer complains, asks for a refund, or reports an accident or an injury, do not book: "
        "set handoff to true and say that a colleague will contact them today. "
        "Replies have at most three sentences."
    )


def build_agent(model: str, toolsets: Sequence[AbstractToolset[Deps]] = ()) -> Agent[Deps, ChatReply]:
    return Agent(model, name="workshop_agent", deps_type=Deps, output_type=ChatReply,
                 instructions=instructions, toolsets=list(toolsets))


if __name__ == "__main__":
    agent = build_agent("test")  # TestModel: no key, no tools yet; does the design hold together?
    deps = Deps(db=sqlite3.connect(":memory:"), today=date(2026, 12, 11))
    result = agent.run_sync("Can I book a service?", deps=deps)
    print(f"agent:        {agent.name}, deps {Deps.__name__}, output {agent.output_type.__name__}")
    print(f"output:       {result.output!r}")
    print(f"instructions: {result.all_messages()[0].instructions[:160]}...")
    print(f"settings:     {Settings()!r}")
'@
                   run = 'Can I book a service? (with TestModel)'
                   output = @'
agent:        workshop_agent, deps Deps, output ChatReply
output:       ChatReply(reply='a', booking_id=None, handoff=False)
instructions: You are the workshop assistant of Ridgeway Cycles, with workshops in Leeds and York. Today is Friday 11 December 2026. You help customers book a workshop servic...
settings:     Settings(model='anthropic:claude-haiku-5-5', db_path='workshop.db', host='127.0.0.1', port=8000)
'@ }
                @{ t = 'p'; x = 'The skeleton already runs: `TestModel` produced a valid `ChatReply`, and the dynamic instructions (lecture 50) put the date from the deps into the prompt, so "next Tuesday" can be understood. `today` is a dependency, not a call to `date.today()` inside a tool: tests and evals can fix the date. `build_agent` receives the model and the toolsets, so the API uses Claude with the real tools, and a test can build the same agent with anything else. The instructions are the business rules in plain language: R3 and R4 live there.' }
                @{ t = 'table'; widths = @(2600, 3200, 3226); rows = @(
                    ,@('File', 'Part', 'Course sections')
                    ,@('`p242_models.py`', 'Data models', 'Pydantic, structured output')
                    ,@('`p243_architecture.py`', 'Settings, deps, instructions, agent', 'Dependencies, configuration')
                    ,@('`p244_tools.py`', 'Database and tools', 'Tools, toolsets, SQLite')
                    ,@('`p245_agent.py`', 'The agent and its output check', 'Output validators')
                    ,@('`p246_api.py`, `p247_memory.py`', 'API and chat history', 'FastAPI, message history')
                    ,@('`p248_tests.py`, `p249_evals.py`', 'Tests and evals', 'Section 14')
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# No API key needed for part 1
.venv\Scripts\Activate.ps1
python course_code\s15_production\capstone\p242_models.py
python course_code\s15_production\capstone\p243_architecture.py
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`ModuleNotFoundError: No module named ''p242_models''`', 'Keep all capstone files in the same folder, and run them by their path as shown.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Add a requirement R9 of your own, such as "a customer can cancel a booking", and decide which models change.'
                    '**2.** Print `ChatResponse.model_json_schema()`: this is the contract a frontend developer needs.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Write requirements down, then make them precise as Pydantic models.'
                    'Separate what the model returns from what the API returns.'
                    'Check the architecture with `TestModel` before you write tools.'
                ) }
            )
        }

        @{
            n = 119
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'Part 2 builds the assistant in four layers, each tested before the next. The **tools** are thin wrappers around plain functions that hold the business rules. The **agent** adds a check that every booking it reports exists. The **API** puts it behind FastAPI. The **memory** keeps each conversation in SQLite, so a customer can continue after a server restart.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #244: the database, the booking rules and the toolset, run without a model.'
                    'Prompt #245: the agent in a three-turn booking and a complaint.'
                    'Prompt #246: the API: POST /chat, GET /bookings and GET /health.'
                    'Prompt #247: the history in SQLite, across a server restart.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'How do I write the tools and dependencies of a booking agent so that the business rules live in plain, testable functions and the tools are thin wrappers around them?'
                   label = 'course_code/s15_production/capstone/p244_tools.py'
                   code = @'
import sqlite3
from datetime import date, datetime, time, timedelta

from pydantic_ai import FunctionToolset, ModelRetry, RunContext

from p242_models import PRICES, Booking, Service, Slot, Workshop
from p243_architecture import Deps

SCHEMA = """
CREATE TABLE IF NOT EXISTS slots (id INTEGER PRIMARY KEY, workshop TEXT, start TEXT);
CREATE TABLE IF NOT EXISTS bookings (id TEXT PRIMARY KEY, slot_id INTEGER UNIQUE REFERENCES slots(id),
                                     customer_name TEXT, bike TEXT, service TEXT, price_gbp INTEGER);
"""


def create_db(path: str = ":memory:", today: date | None = None) -> sqlite3.Connection:
    """Open the database, and create two weeks of slots the first time."""
    db = sqlite3.connect(path, check_same_thread=False)  # tools run in worker threads (lecture 52)
    db.row_factory = sqlite3.Row
    db.executescript(SCHEMA)
    if db.execute("SELECT COUNT(*) FROM slots").fetchone()[0] == 0:
        day = today or date.today()
        for _ in range(14):
            day += timedelta(days=1)
            if day.weekday() < 5:  # Monday to Friday
                for workshop in ("Leeds", "York"):
                    for hour in (9, 11, 14, 16):
                        db.execute("INSERT INTO slots (workshop, start) VALUES (?, ?)",
                                   (workshop, datetime.combine(day, time(hour)).isoformat()))
        db.commit()
    return db


def find_free_slots(db: sqlite3.Connection, workshop: str, day: date | None, after: date) -> list[Slot]:
    query = ("SELECT s.* FROM slots s LEFT JOIN bookings b ON b.slot_id = s.id "
             "WHERE b.id IS NULL AND s.workshop = ? AND s.start > ?")
    args: list = [workshop, after.isoformat()]
    if day:
        query += " AND date(s.start) = ?"
        args.append(day.isoformat())
    rows = db.execute(query + " ORDER BY s.start LIMIT 6", args).fetchall()
    return [Slot(**dict(row)) for row in rows]


def create_booking(db: sqlite3.Connection, slot_id: int, customer_name: str, bike: str, service: str) -> Booking:
    slot = db.execute("SELECT * FROM slots WHERE id = ?", (slot_id,)).fetchone()
    if slot is None:
        raise ValueError(f"There is no slot {slot_id}.")
    if service == "e-bike service" and slot["workshop"] != "York":
        raise ValueError("E-bike services are only done in York.")
    booking_id = f"BK-{db.execute('SELECT COUNT(*) FROM bookings').fetchone()[0] + 1:04d}"
    try:
        db.execute("INSERT INTO bookings VALUES (?, ?, ?, ?, ?, ?)",
                   (booking_id, slot_id, customer_name, bike, service, PRICES[service]))
        db.commit()
    except sqlite3.IntegrityError:  # UNIQUE(slot_id): someone else booked it first
        raise ValueError(f"Slot {slot_id} is already booked.") from None
    return get_booking(db, booking_id)


def get_booking(db: sqlite3.Connection, booking_id: str) -> Booking | None:
    row = db.execute("SELECT b.*, s.workshop, s.start FROM bookings b JOIN slots s ON s.id = b.slot_id "
                     "WHERE b.id = ?", (booking_id,)).fetchone()
    if row is None:
        return None
    slot = Slot(id=row["slot_id"], workshop=row["workshop"], start=row["start"])
    return Booking(id=row["id"], customer_name=row["customer_name"], bike=row["bike"],
                   service=row["service"], slot=slot, price_gbp=row["price_gbp"])


workshop_tools = FunctionToolset[Deps]()  # the tools: thin wrappers around the functions above (lecture 44)


@workshop_tools.tool_plain
def services() -> dict[str, int]:
    """The workshop services and their prices in GBP. E-bike services are only done in York."""
    return PRICES


@workshop_tools.tool
def find_slots(ctx: RunContext[Deps], workshop: Workshop, day: date | None = None) -> list[Slot]:
    """Find free slots in a workshop, on one day or from tomorrow on."""
    return find_free_slots(ctx.deps.db, workshop, day, after=ctx.deps.today + timedelta(days=1))


@workshop_tools.tool
def book(ctx: RunContext[Deps], slot_id: int, customer_name: str, bike: str, service: Service) -> Booking:
    """Book a slot. Only call this after the customer confirmed the slot and the price."""
    try:
        return create_booking(ctx.deps.db, slot_id, customer_name, bike, service)
    except ValueError as e:
        raise ModelRetry(str(e)) from None  # the model reads the reason and can offer something else


if __name__ == "__main__":
    db = create_db(today=date(2026, 12, 11))
    print(f"{db.execute('SELECT COUNT(*) FROM slots').fetchone()[0]} slots created")
    slots = find_free_slots(db, "York", date(2026, 12, 15), after=date(2026, 12, 12))
    print("York, Tuesday 15:", [f"#{s.id} {s.start:%H:%M}" for s in slots])
    print(create_booking(db, slots[0].id, "Ana Silva", "Volt 500", "e-bike service"))
    print("York, Tuesday 15:", [f"#{s.id} {s.start:%H:%M}" for s in find_free_slots(
        db, "York", date(2026, 12, 15), after=date(2026, 12, 12))])
    for slot_id, service in [(slots[0].id, "brake repair"), (1, "e-bike service")]:
        try:
            create_booking(db, slot_id, "Tom Becker", "Ridgeway Trail", service)
        except ValueError as e:
            print(f"slot {slot_id}, {service}: {e}")
'@
                   run = 'Find slots, book one, book it again, and an e-bike service in Leeds (no model)'
                   output = @'
80 slots created
York, Tuesday 15: ['#13 09:00', '#14 11:00', '#15 14:00', '#16 16:00']
id='BK-0001' customer_name='Ana Silva' bike='Volt 500' service='e-bike service' slot=Slot(id=13, workshop='York', start=datetime.datetime(2026, 12, 15, 9, 0)) price_gbp=149
York, Tuesday 15: ['#14 11:00', '#15 14:00', '#16 16:00']
slot 13, brake repair: Slot 13 is already booked.
slot 1, e-bike service: E-bike services are only done in York.
'@ }
                @{ t = 'p'; x = 'Everything here ran without a model. Two weeks of working days gave 80 slots. After the booking, slot 13 was no longer free; booking it again failed thanks to the `UNIQUE` constraint on `slot_id`, which also protects against two customers booking at the same moment. The e-bike rule (R2) lives in `create_booking`, so no prompt can get around it. The three tools in the `FunctionToolset` (lecture 44) only call these functions; `book` turns a `ValueError` into `ModelRetry` (lecture 77), so the model reads the reason and offers another slot.' }

                @{ t = 'prompt'; k = 2
                   learn = 'Build the booking agent from the toolset and the agent factory, add an output validator that checks the booking really exists, and try it in a multi-turn conversation.'
                   label = 'course_code/s15_production/capstone/p245_agent.py'
                   code = @'
from pydantic_ai import ModelRetry, RunContext

from p242_models import ChatReply
from p243_architecture import Deps, Settings, build_agent
from p244_tools import create_db, get_booking, workshop_tools

agent = build_agent(Settings().model, [workshop_tools])


@agent.output_validator
def booking_is_real(ctx: RunContext[Deps], reply: ChatReply) -> ChatReply:
    if reply.booking_id and get_booking(ctx.deps.db, reply.booking_id) is None:  # as in lecture 101
        raise ModelRetry(f"There is no booking {reply.booking_id}. Only give the id that book returned.")
    if reply.booking_id and reply.handoff:
        raise ModelRetry("Do not book when the conversation is handed to a colleague.")
    return reply


def tools_used(result) -> list[str]:
    return [p.tool_name for m in result.new_messages() for p in m.parts
            if p.part_kind == "tool-call" and p.tool_name != "final_result"]


if __name__ == "__main__":
    deps = Deps(db=create_db())  # a fresh database in memory, with today's date
    conversations = [
        ["Hi, my e-bike needs a service. Can I bring it to Leeds next Tuesday?",
         "OK, York then. The earliest slot that day, please. I'm Ana Silva and it's a Volt 500.",
         "Yes, please book it."],
        ["You replaced my brake pads last week and the brakes failed on a hill. I fell off. I want my money back!"],
    ]
    for messages in conversations:
        history = []
        for message in messages:
            result = agent.run_sync(message, deps=deps, message_history=history)
            history = result.all_messages()
            out = result.output
            print(f"> {message}\n  tools {tools_used(result)}  booking_id={out.booking_id}  handoff={out.handoff}")
            print(f"  {out.reply}\n")
    print("in the database:", get_booking(deps.db, "BK-0001"))
'@
                   run = 'A three-turn booking, then a complaint'
                   output = @'
> Hi, my e-bike needs a service. Can I bring it to Leeds next Tuesday?
  tools ['find_slots']  booking_id=None  handoff=False
  E-bike services are only available at our York workshop, so I can't book one in Leeds. York has free e-bike service slots next Tuesday, 15 December, at 09:00, 11:00, 14:00 and 16:00. Would one of those work for you, and could I have your name and your bike's make and model?

> OK, York then. The earliest slot that day, please. I'm Ana Silva and it's a Volt 500.
  tools ['services']  booking_id=None  handoff=False
  The earliest slot is York on Tuesday 15 December at 09:00. The e-bike service costs £149, and I'd book it for Ana Silva's Volt 500. Shall I confirm this booking?

> Yes, please book it.
  tools ['book']  booking_id=BK-0001  handoff=False
  Your booking is confirmed: e-bike service for Ana Silva's Volt 500 at our York workshop on Tuesday 15 December at 09:00, price £149. Your booking reference is BK-0001.

> You replaced my brake pads last week and the brakes failed on a hill. I fell off. I want my money back!
  tools []  booking_id=None  handoff=True
  I'm very sorry to hear you fell off and were hurt on a hill after your brake work last week. I'm passing this to a colleague, who will contact you today about your concern and your refund request. Please seek medical attention if you haven't already.

in the database: id='BK-0001' customer_name='Ana Silva' bike='Volt 500' service='e-bike service' slot=Slot(id=13, workshop='York', start=datetime.datetime(2026, 12, 15, 9, 0)) price_gbp=149
'@ }
                @{ t = 'p'; x = 'Every requirement shows up in this run. The model knew the e-bike rule from the docstring of `services` and moved the customer to York (R2). "Next Tuesday" became 15 December, thanks to the date in the instructions. It gave the price and asked for confirmation (R3), and only the "yes" turn called `book`. The complaint got `handoff=True` and no booking (R4). The output validator checks every `booking_id` against the database and forbids booking during a handoff: a wrong answer goes back to the model instead of to the customer.' }

                @{ t = 'prompt'; k = 3
                   learn = 'Put the booking agent behind a FastAPI API with a chat endpoint, a booking endpoint and a health check, keeping the chat history per session.'
                   label = 'course_code/s15_production/capstone/p246_api.py'
                   code = @'
import sqlite3

import uvicorn
from fastapi import FastAPI, HTTPException
from pydantic_ai import ModelMessage

from p242_models import Booking, ChatRequest, ChatResponse
from p243_architecture import Deps, Settings
from p244_tools import create_db, get_booking
from p245_agent import agent


class MemoryStore:
    """Chat history per session, in memory. Prompt #247 keeps it in SQLite instead."""

    def __init__(self) -> None:
        self.chats: dict[str, list[ModelMessage]] = {}

    def load(self, session_id: str) -> list[ModelMessage]:
        return self.chats.get(session_id, [])

    def save(self, session_id: str, messages: list[ModelMessage]) -> None:
        self.chats[session_id] = messages


def create_app(settings: Settings, db: sqlite3.Connection | None = None, store=None) -> FastAPI:
    """Build the app; tests pass their own database and store."""
    db = db or create_db(settings.db_path)
    store = store or MemoryStore()
    app = FastAPI(title="Ridgeway workshop assistant")

    @app.get("/health")
    async def health() -> dict[str, str]:  # for load balancers and container platforms
        return {"status": "ok", "model": settings.model}

    @app.post("/chat")
    async def chat(request: ChatRequest) -> ChatResponse:
        history = store.load(request.session_id)
        result = await agent.run(request.message, deps=Deps(db=db), message_history=history)
        store.save(request.session_id, result.all_messages())
        reply = result.output
        booking = get_booking(db, reply.booking_id) if reply.booking_id else None  # from the database
        return ChatResponse(reply=reply.reply, booking=booking, handoff=reply.handoff)

    @app.get("/bookings/{booking_id}")
    async def booking(booking_id: str) -> Booking:
        found = get_booking(db, booking_id)
        if found is None:
            raise HTTPException(status_code=404, detail=f"No booking {booking_id}")
        return found

    return app


if __name__ == "__main__":
    settings = Settings()
    uvicorn.run(create_app(settings), host=settings.host, port=settings.port)
'@
                   run = '.\chat.ps1 with two messages, then GET /bookings/BK-0001, GET /health and GET /bookings/BK-9999'
                   output = @'
> I need a puncture repair in Leeds on Monday morning. I am Tom Becker, the bike is a Ridgeway Trail.
  Hi Tom, I have two free puncture repair slots in Leeds on Monday 14 December: 9:00 and 11:00. The puncture repair costs £15. Which time would you like, and can you confirm you want me to book it for your Ridgeway Trail?
> The 9:00 one is fine, yes please book it.
  You're booked, Tom: a puncture repair for your Ridgeway Trail at our Leeds workshop on Monday 14 December at 9:00, costing £15. Your booking reference is BK-0001.
  booking: BK-0001, puncture repair, Leeds Mon 14 Dec 09:00, 15 GBP
--- GET /bookings/BK-0001
{"id":"BK-0001","customer_name":"Tom Becker","bike":"Ridgeway Trail","service":"puncture repair","slot":{"id":1,"workshop":"Leeds","start":"2026-12-14T09:00:00"},"price_gbp":15}
--- GET /health
{"status":"ok","model":"anthropic:claude-haiku-5-5"}
404 {"detail":"No booking BK-9999"}
'@ }
                @{ t = 'code'; label = 'course_code/s15_production/capstone/chat.ps1'; x = @'
param([Parameter(Mandatory)][string]$Message, [string]$Session = "demo-session-1", [string]$Url = "http://localhost:8000")
$body = @{ session_id = $Session; message = $Message } | ConvertTo-Json
$r = Invoke-RestMethod "$Url/chat" -Method Post -ContentType "application/json" -Body $body
"> $Message"
"  $($r.reply)"
if ($r.booking) {
    $start = ([datetime]$r.booking.slot.start).ToString("ddd d MMM HH:mm", [cultureinfo]::InvariantCulture)
    "  booking: $($r.booking.id), $($r.booking.service), $($r.booking.slot.workshop) $start, $($r.booking.price_gbp) GBP"
}
if ($r.handoff) { "  handoff: a colleague takes over" }
'@ }
                @{ t = 'p'; x = '`create_app` builds the app from settings, a database and a store, so tests can pass their own (lecture 120). The chat endpoint loads the session''s history, runs the agent, saves the new history and returns a `ChatResponse` whose booking comes from the database. The booking line printed by `chat.ps1` comes from that object, not from the model''s text. `/bookings/{id}` returns 404 for an unknown id. `/health` is what hosting platforms call to check that the service is alive.' }

                @{ t = 'prompt'; k = 4
                   learn = 'How do I store the chat history of my agent API in SQLite, so a conversation continues after the server restarts?'
                   label = 'course_code/s15_production/capstone/p247_memory.py'
                   code = @'
import sqlite3

import uvicorn
from pydantic_ai import ModelMessage, ModelMessagesTypeAdapter

from p243_architecture import Settings
from p244_tools import create_db
from p246_api import create_app


class SQLiteStore:
    """Chat history per session in the same SQLite database: it survives restarts (lecture 60)."""

    def __init__(self, db: sqlite3.Connection) -> None:
        self.db = db
        db.execute("CREATE TABLE IF NOT EXISTS chats (session_id TEXT PRIMARY KEY, messages TEXT)")

    def load(self, session_id: str) -> list[ModelMessage]:
        row = self.db.execute("SELECT messages FROM chats WHERE session_id = ?", (session_id,)).fetchone()
        return ModelMessagesTypeAdapter.validate_json(row[0]) if row else []

    def save(self, session_id: str, messages: list[ModelMessage]) -> None:
        self.db.execute("INSERT OR REPLACE INTO chats VALUES (?, ?)",
                        (session_id, ModelMessagesTypeAdapter.dump_json(messages).decode()))
        self.db.commit()


if __name__ == "__main__":
    settings = Settings()
    db = create_db(settings.db_path)
    app = create_app(settings, db, SQLiteStore(db))  # the same app, another store
    uvicorn.run(app, host=settings.host, port=settings.port)
'@
                   run = 'One message, restart the server, then "The later one. Yes, book it." in the same session, and a question from another session'
                   output = @'
--- first server
> Can I get my brakes fixed in York on Wednesday afternoon? Name is Li Wei, bike is a Ridgeway Volt 500.
  Brake repair in York on Wednesday 16 December is £35, and there are afternoon slots at 2:00pm and 4:00pm. Which time would you like, and can you confirm you'd like me to book it for Li Wei's Ridgeway Volt 500 at £35?
--- second server (restarted), session web-li-0001
> The later one. Yes, book it.
  You're booked for a brake repair on your Ridgeway Volt 500 at our York workshop on Wednesday 16 December at 4:00pm, under Li Wei. The price is £35, and your booking reference is BK-0001.
  booking: BK-0001, brake repair, York Wed 16 Dec 16:00, 35 GBP
--- session web-other-02
> What did I just book?
  I don't see any booking made in this conversation, and I don't have a way to look up past bookings. If you tell me the workshop, service, and bike, I can check available slots and help you book, or you can check your confirmation email or contact the workshop directly.
'@ }
                @{ t = 'p'; x = 'The server was stopped and started between the two messages, and "The later one" still made sense: the history of session `web-li-0001` was in the `chats` table, saved as JSON with `ModelMessagesTypeAdapter` (lectures 59 and 60). Another session saw nothing of it, as it should: one customer must never see another''s conversation. `SQLiteStore` has the same `load` and `save` methods as `MemoryStore`, so the API did not change at all; only the store passed to `create_app` did.' }
                @{ t = 'callout'; kind = 'warn'; title = 'Before real customers use it'; lines = @(
                    'The session id is the only key to a conversation: generate it on the client with `crypto.randomUUID()` (lecture 114), and add real authentication before you show bookings to customers. Long conversations grow the history and the cost of every message: add a history processor (lecture 61).'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# The tools and the agent
.venv\Scripts\Activate.ps1
python course_code\s15_production\capstone\p244_tools.py
python course_code\s15_production\capstone\p245_agent.py

# Terminal 1: the API with SQLite memory (creates workshop.db)
python course_code\s15_production\capstone\p247_memory.py

# Terminal 2: chat
.\course_code\s15_production\capstone\chat.ps1 "Can I get my brakes fixed in York on Wednesday afternoon? Name is Li Wei, bike is a Ridgeway Volt 500." -Session web-li-0001
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`chat.ps1 cannot be loaded because running scripts is disabled on this system`', 'Run `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned` once, or paste the two lines of the script.')
                    ,@('No slots on the dates you ask for', 'Slots are created for the next two weeks when `workshop.db` is first made. Delete `workshop.db` to start again.')
                    ,@('The agent says it booked, but `booking` is empty', 'That is the output validator''s job; check that `p245_agent.py` is the agent the API imports.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Add a `cancel` tool that only cancels bookings made in the same session.'
                    '**2.** Connect the chat page of lecture 114 to `POST /chat`, sending a session id.'
                    '**3.** Add `GET /sessions/{id}` that returns the conversation as text, for the staff who take over a handoff.'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'Put business rules in plain functions; tools only wrap them.'
                    'Check the model''s claims (a booking id) against your own data.'
                    'Build the app from parts (settings, database, store) so each can be replaced.'
                ) }
            )
        }

        @{
            n = 115
            blocks = @(
                @{ t = 'callout'; kind = 'idea'; title = 'The idea'; lines = @(
                    'An agent run lives in the memory of one process. If that process stops in the middle (a deploy, a crash, a lost connection), the run is gone: you start again and pay again for every model request already made. **Durable execution** records each step of a run as it finishes, so a run can continue on another process from where it stopped. Pydantic AI supports it with **Temporal**: add the `TemporalDurability` capability and every model request and tool call becomes a recorded step, called an activity.'
                ) }

                @{ t = 'h2'; x = 'Video outline' }
                @{ t = 'steps'; items = @(
                    'Prompt #236: a four-step agent run that crashes at step 3, and the cost of starting again.'
                    'Temporal in one minute: server, workflow, worker, activities.'
                    'Prompt #237: the same agent made durable; the worker process really dies, and a new one finishes the run.'
                ) }

                @{ t = 'prompt'; k = 1
                   learn = 'What happens to an agent run if my server crashes in the middle? Show me what is lost and what it costs.'
                   label = 'course_code/s15_production/p236_why_durable.py'
                   code = @'
from pydantic_ai import Agent, capture_run_messages

agent = Agent("anthropic:claude-haiku-5-5", instructions=(
    "You prepare repair quotes for Ridgeway Cycles. Call check_parts, then labour_time, then reserve_slot, "
    "one tool per step, then write the quote in two sentences."))
crash = {"armed": True}  # simulates the server being restarted in the middle of a run


@agent.tool_plain
def check_parts(parts: list[str]) -> str:
    """Check the price and stock of the parts needed."""
    return "chain 34 GBP, brake pads 18 GBP, all in stock"


@agent.tool_plain
def labour_time(jobs: list[str]) -> str:
    """Estimate the workshop time for the jobs."""
    return "1.5 hours at 50 GBP per hour"


@agent.tool_plain
def reserve_slot() -> str:
    """Reserve the next free workshop slot."""
    if crash["armed"]:
        crash["armed"] = False
        raise SystemExit("server restarted")  # in real life: a deploy, a crash, a lost connection
    return "Thursday 10:00, York"


prompt = "Prepare a repair quote for a Volt 500 e-bike with a worn chain and squeaky brakes."
spent = []
for attempt in (1, 2):
    with capture_run_messages() as messages:  # what the run did before it stopped
        try:
            result = agent.run_sync(prompt)
            print(f"attempt {attempt}: {result.output}")
        except SystemExit as e:
            print(f"attempt {attempt}: stopped ({e})")
    requests = sum(m.kind == "response" for m in messages)
    tools = [p.tool_name for m in messages for p in m.parts if p.part_kind == "tool-call"]
    tokens = sum(m.usage.input_tokens + m.usage.output_tokens for m in messages if m.kind == "response")
    spent.append(requests)
    print(f"  {requests} model requests, {tokens} tokens, tools called: {tools}")
print(f"\n{sum(spent)} model requests in total for a run that needs {spent[-1]}: "
      f"the {spent[0]} of attempt 1 were paid for and repeated.")
'@
                   run = 'Prepare a repair quote for a Volt 500 e-bike with a worn chain and squeaky brakes. (crash at step 3)'
                   output = @'
attempt 1: stopped (server restarted)
  3 model requests, 2744 tokens, tools called: ['check_parts', 'labour_time', 'reserve_slot']
attempt 2: Your Volt 500 quote comes to £127: a new chain (£34) and brake pads (£18), both in stock, plus 1.5 hours of labour at £50/hour (£75). I've reserved the next free workshop slot for Thursday at 10:00 in York.
  4 model requests, 4075 tokens, tools called: ['check_parts', 'labour_time', 'reserve_slot']

7 model requests in total for a run that needs 4: the 3 of attempt 1 were paid for and repeated.
'@ }
                @{ t = 'p'; x = 'The first attempt made three model requests and called three tools before the crash; all of that work was lost. The second attempt had to start from the beginning: 7 requests and about 6,800 tokens for a job that needs 4 requests. With a few steps that is a small waste. With an agent that runs for twenty minutes, calls dozens of tools or waits hours for a human approval (lecture 81), starting again is not acceptable, and tools with side effects (sending an email, charging a card) would run twice.' }

                @{ t = 'table'; widths = @(2200, 6826); rows = @(
                    ,@('Temporal term', 'Meaning')
                    ,@('Server', 'Stores the history of every workflow. `temporal server start-dev` runs one on your computer.')
                    ,@('Workflow', 'Your orchestration code, here `QuoteWorkflow` running the agent. It must be deterministic: it is replayed from the history.')
                    ,@('Activity', 'One step with input and output: a model request or a tool call. Its result is recorded; on a replay it is read, not run again.')
                    ,@('Worker', 'A process that runs workflows and activities. Kill it and start another: the work continues.')
                ) }

                @{ t = 'prompt'; k = 2
                   learn = 'How do I make a Pydantic AI agent durable with Temporal, so that a run survives a crash of the process?'
                   label = 'course_code/s15_production/p237_durable_agent.py'
                   code = @'
import asyncio
import os
import sys
from datetime import timedelta
from pathlib import Path

from dotenv import load_dotenv
from pydantic_ai import Agent
from pydantic_ai.durable_exec.temporal import PydanticAIPlugin, PydanticAIWorkflow, TemporalDurability
from pydantic_ai.models.anthropic import AnthropicModel  # noqa: F401  loaded now, not inside a workflow (see below)
from temporalio import workflow
from temporalio.client import Client
from temporalio.worker import Worker

PROMPT = "Prepare a repair quote for a Volt 500 e-bike with a worn chain and squeaky brakes."
CRASH_FLAG = Path(__file__).with_name("crashed_once.flag")  # so the worker stops only the first time

agent = Agent(
    "anthropic:claude-haiku-5-5",
    name="quote_agent",  # durable agents need a stable name
    instructions=("You prepare repair quotes for Ridgeway Cycles. Call check_parts, then labour_time, then "
                  "reserve_slot, one tool per step, then write the quote in two sentences."),
    capabilities=[TemporalDurability(activity_config={"start_to_close_timeout": timedelta(seconds=30)})],
)


@agent.tool_plain
def check_parts(parts: list[str]) -> str:
    """Check the price and stock of the parts needed."""
    print("  step: check_parts", flush=True)
    return "chain 34 GBP, brake pads 18 GBP, all in stock"


@agent.tool_plain
def labour_time(jobs: list[str]) -> str:
    """Estimate the workshop time for the jobs."""
    print("  step: labour_time", flush=True)
    return "1.5 hours at 50 GBP per hour"


@agent.tool_plain
def reserve_slot() -> str:
    """Reserve the next free workshop slot."""
    if not CRASH_FLAG.exists():
        CRASH_FLAG.touch()
        print("  step: reserve_slot -> the worker process dies now", flush=True)
        os._exit(1)  # a real crash: no exception, no cleanup, the process is gone
    print("  step: reserve_slot", flush=True)
    return "Thursday 10:00, York"


@workflow.defn
class QuoteWorkflow(PydanticAIWorkflow):
    __pydantic_ai_agents__ = [agent]  # registers the agent's model and tool activities with the worker

    @workflow.run
    async def run(self, prompt: str) -> str:
        result = await agent.run(prompt)  # every model request and tool call becomes a recorded activity
        return result.output


async def run_worker() -> None:
    load_dotenv()  # the worker calls the model, so it needs the key
    client = await Client.connect("localhost:7233", plugins=[PydanticAIPlugin()])
    async with Worker(client, task_queue="quotes", workflows=[QuoteWorkflow]):
        print("worker running", flush=True)
        await asyncio.Event().wait()  # until Ctrl+C


async def start() -> None:
    client = await Client.connect("localhost:7233", plugins=[PydanticAIPlugin()])
    handle = await client.start_workflow(QuoteWorkflow.run, PROMPT, id="quote-volt-500", task_queue="quotes")
    print(await handle.result())  # waits, even if the worker dies and comes back
    print("\nworkflow history (each step is an activity, recorded when it completes):")
    async for event in handle.fetch_history_events():
        kind = event.WhichOneof("attributes")
        if kind == "activity_task_scheduled_event_attributes":
            step = event.activity_task_scheduled_event_attributes.activity_type.name.split("__")[-1]
        elif kind == "activity_task_started_event_attributes":
            attempt = event.activity_task_started_event_attributes.attempt
        elif kind == "activity_task_completed_event_attributes":
            print(f"  {step:<14} completed on attempt {attempt}")


if __name__ == "__main__":
    asyncio.run(run_worker() if sys.argv[1:] == ["worker"] else start())
'@
                   run = 'The same quote, with the worker process killed at step 3 and started again'
                   output = @'
--- terminal 2: python p237_durable_agent.py worker
worker running
  step: check_parts
  step: labour_time
  step: reserve_slot -> the worker process dies now

--- terminal 2 again: python p237_durable_agent.py worker
worker running
  step: reserve_slot

--- terminal 3: python p237_durable_agent.py start
Your Volt 500 quote is £127: £52 for a new chain (£34) and brake pads (£18), plus 1.5 hours of labour at £50 per hour (£75), with both parts in stock. I've reserved the next free workshop slot for Thursday at 10:00 in York.

workflow history (each step is an activity, recorded when it completes):
  model_request  completed on attempt 1
  call_tool      completed on attempt 1
  model_request  completed on attempt 1
  call_tool      completed on attempt 1
  model_request  completed on attempt 1
  call_tool      completed on attempt 2
  model_request  completed on attempt 1
'@ }
                @{ t = 'p'; x = 'This time the crash was real: `os._exit(1)` killed the worker process at step 3. The `start` command kept waiting, because the workflow lives in the Temporal server, not in the worker. When the second worker started, it did **not** call `check_parts`, `labour_time` or the first three model requests again: their results were in the history. It ran only `reserve_slot` (attempt 2) and the last model request. In total, 4 model requests instead of 7. The pause of about 30 seconds was Temporal waiting for the `start_to_close_timeout` of the lost attempt before retrying it.' }
                @{ t = 'table'; widths = @(3600, 5426); rows = @(
                    ,@('In the code', 'Why')
                    ,@('`capabilities=[TemporalDurability(...)]`', 'Turns model requests and tool calls into activities; outside a workflow the agent works as usual')
                    ,@('`name="quote_agent"`', 'Activity names come from it, so it must not change between deploys')
                    ,@('`class QuoteWorkflow(PydanticAIWorkflow)`', '`__pydantic_ai_agents__` registers the agent''s activities with the worker')
                    ,@('`plugins=[PydanticAIPlugin()]`', 'Lets Temporal serialize Pydantic AI messages and results')
                    ,@('`from pydantic_ai.models.anthropic import AnthropicModel`', 'Loads the Anthropic code before any workflow runs (see the table below)')
                ) }
                @{ t = 'callout'; kind = 'warn'; title = 'Durable execution is not free'; lines = @(
                    'You run a Temporal server (or use Temporal Cloud) and workers, and every input and output must be serializable. Use it for long, expensive or side-effecting runs. For a chat answer of a few seconds, simply retry the request.'
                ) }

                @{ t = 'h2'; x = 'How to run this lesson' }
                @{ t = 'code'; label = 'Terminal (PowerShell)'; x = @'
# Once: install the Temporal Python SDK, and the Temporal CLI (see docs.temporal.io, "Temporal CLI")
.venv\Scripts\Activate.ps1
pip install temporalio

# Terminal 1: a local Temporal server (web UI on http://localhost:8233)
temporal server start-dev

# Terminal 2: the worker; it dies at step 3, then run the same command again
python course_code\s15_production\p237_durable_agent.py worker

# Terminal 3: start the workflow and wait for the quote
python course_code\s15_production\p237_durable_agent.py start
'@ }
                @{ t = 'table'; widths = @(4000, 5026); rows = @(
                    ,@('If you see', 'Do this')
                    ,@('`_DeadlockError: [TMPRL1101] Potential deadlock detected: workflow didn''t yield within 2 second(s).`', 'Slow imports inside the workflow sandbox: the Anthropic SDK was first imported during the run. Import it at the top of the file, as in the code.')
                    ,@('`WorkflowAlreadyStartedError`', 'A workflow with the id `quote-volt-500` is still running, for example waiting for a dead worker. Start a worker, or use a new id.')
                    ,@('The worker never dies the second time', 'By design: `crashed_once.flag` exists. Delete it to see the crash again.')
                ) }

                @{ t = 'callout'; kind = 'tip'; title = 'Try it yourself'; lines = @(
                    '**1.** Open the Temporal web UI at http://localhost:8233 and find the history of `quote-volt-500`: every model request is there, with its input and output.'
                    '**2.** Stop the Temporal server instead of the worker while a run is in progress. What happens with `start-dev` (in memory) and with `--db-filename temporal.db`?'
                ) }
                @{ t = 'h2'; x = 'Key takeaways' }
                @{ t = 'bullets'; items = @(
                    'A crash loses a normal agent run, and starting again costs every request again.'
                    'With `TemporalDurability`, each model request and tool call is a recorded activity.'
                    'A new worker continues the run; finished steps are not repeated.'
                ) }
            )
        }
    )
}
