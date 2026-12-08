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
            ,@('Retries: agent, tool and output', 6, @('Agent-level retries', 'output_retries'))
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
            ,@('Connecting to a local MCP server', 7, @('MCPServerStdio', 'An MCP server as a toolset'))
            ,@('Remote MCP servers over HTTP', 7, @('MCPServerStreamableHTTP', 'Tool prefixes to avoid name clashes'))
            ,@('Building your own MCP server with FastMCP', 8, @('A FastMCP server with one tool', 'A Pydantic AI agent inside an MCP tool'))
            ,@('Agent-to-Agent (A2A) protocol', 7, @('Exposing an agent with to_a2a()', 'Calling an A2A agent'))
            ,@('AG-UI: connecting agents to frontends', 7, @('Exposing an agent with to_ag_ui()', 'Sharing state with the frontend'))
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
    )
}
