# fx

fx is a coding agent for the terminal, written in Zig 0.17.1. This is a cut-down copy: comments may mention docs, scripts, specs and tests that are not here.

## Layout

- `src/main.zig`: starts fx and holds the interactive app
- `src/core/<area>/`: most of the code, by area (agent loop, sessions, settings, CLI, commands)
- `src/gateway/`: model providers
- `src/ui/`: the terminal screen
- `src/tools/`: the agent's tools
- `src/mcp/`: MCP
- `src/acp/`, `src/protocol/`: the protocol editors use to talk to fx
- `dev/`: a fake model provider and an fx profile that uses it

## Code style

- Put decisions in pure functions: state and an event in, new state and a plan out. Keep I/O and clock reads in a thin driver.
- Define each piece of state, rule and limit once, in the module that owns it.
- Pass the allocator as an argument, and say in the doc comment who frees what a function returns.
- Return errors. Don't panic on bad input or a failed system call.
- Every thread, file, lock and process has one owner that frees it, also on error and cancel.
- Replace saved files with an atomic rename, never in place.
- Don't add third-party dependencies.

## Commands

```bash
zig build                                    # builds zig-out/bin/fx
zig fmt --check src/
zig build test-fx -Dtest-filter="<name>" --summary all
```

The full test suite can take an hour. Use a filter.
