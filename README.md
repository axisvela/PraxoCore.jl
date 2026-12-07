# PraxoCore.jl

[![CI](https://github.com/axisvela/PraxoCore.jl/actions/workflows/ci.yml/badge.svg)](https://github.com/axisvela/PraxoCore.jl/actions/workflows/ci.yml)

PraxoCore is the Julia implementation of the PRAXO-CORE agent contract. It
provides a native agent loop, tool registration, policy hooks, human-in-the-loop
interrupts, checkpoints, memory, events, and middleware. Optional adapters cover
OpenAI-compatible, Anthropic, and Gemini endpoints, plus MCP, OpenTelemetry,
Harmovela, retriever, and delegation seams.

The package targets `SPEC_VERSION` `0.2.0` and Julia 1.13.

## Installation

General registration is pending. Until it is accepted, install from the
repository:

```julia
using Pkg
Pkg.develop(url = "https://github.com/axisvela/PraxoCore.jl")
```

Once registered, the normal install will be:

```julia
using Pkg
Pkg.add("PraxoCore")
```

## Quick start

```julia
using PraxoCore

model = StaticModel("hello")
agent = Agent(AgentOptions(model))
result = run_agent(agent, Session("demo"), "hi")

print(result.output)  # hello
```

Tools are registered on the options object:

```julia
using PraxoCore

tools = ToolRegistry()
register!(tools, FuncTool("echo", "Echo the arguments", arguments -> arguments))

options = AgentOptions(StaticModel("done"))
options.tools = tools
options.allowed_tools = ["echo"]
agent = Agent(options)
```

A tool call is authorized before it runs. Policy hooks receive the final tool
name and arguments, so middleware and human edits are checked again.

## Testing

From a checkout:

```julia
using Pkg
Pkg.activate(".")
Pkg.test()
```

The test suite covers the eleven shared vector groups, provider tool-result
buffering, and the native adapters. CI runs the same suite with coverage on every
push and pull request.
Each successful CI run retains an LCOV coverage report in its `coverage-1.13`
artifact, downloadable from the run's summary page.

## Scope and limits

- The agent loop is synchronous and caller-driven.
- Checkpoints are recovery hints, not transactions or exactly-once effects.
- Provider credentials, retries, durable storage, and authorization policy
  remain application-owned.
- The Julia package is not the reference implementation and does not claim full
  Go feature parity.
- Optional provider adapters can use `Downloads` transports; inject a transport
  for deterministic tests.

## Links

- Framework repository: <https://github.com/axisvela/praxo-core>
- Documentation: <https://axisvela.github.io/praxo-core/languages/julia/>
- Issues: <https://github.com/axisvela/PraxoCore.jl/issues>
- License: MIT
