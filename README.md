# Add usage limits to fx

[fx](https://github.com/vercel-labs/fx) is an open source coding agent by Vercel Labs. This repo is a smaller, modified copy of it for this assignment. Some features, docs and tests have been removed.

## The problem

You have probably hit the 5-hour or weekly limit in Claude Code or Codex. Build that for fx.

- fx has a **5-hour limit** and a **weekly limit**, based on tokens used.
- When either limit is used up, fx stops making model calls and says when the user can continue.
- Users can see how much of each limit is left.
- The limits are configurable, so we can set them low and watch them work.
- People run several fx sessions at once. The limits cover all of them together.
- The limits are fx's own. They apply whichever model provider is used.

We left some things open on purpose. Make a decision and tell us why.

## How to work

1. Click **Use this template** and create a **private** repo.
2. Build fx. You need macOS or Linux and [Zig 0.17.1](https://ziglang.org/download/):
   ```bash
   zig build
   ./zig-out/bin/fx --help
   ```
   The first build takes a few minutes.
3. Build the feature with any AI tools, models and setup you like. We expect you to use them. You don't need to know Zig.
4. Commit as you go, and don't squash.

Some comments in the code mention files that are not in this copy, such as `RULES.md` and `tests/tla`. You can ignore those.

Spend about 3-4 hours, and finish within 3 days. If you run out of time, stop and tell us what is missing.

## Running fx without spending tokens

`dev/fake-provider.mjs` is a small fake model server. It answers every prompt and reports token usage, so you don't need an account or an API key. It runs with Node or Bun.

```bash
# Terminal 1
node dev/fake-provider.mjs

# Terminal 2: the interactive app
FX_HOME="$PWD/dev/fx-home" ./zig-out/bin/fx

# Or one prompt at a time
FX_HOME="$PWD/dev/fx-home" ./zig-out/bin/fx ask "hello"
```

Every reply uses 1,000 tokens by default. You can change that, and how long a reply takes:

```bash
INPUT_TOKENS=5000 OUTPUT_TOKENS=500 DELAY_MS=3000 node dev/fake-provider.mjs
```

`FX_HOME` keeps this separate from your own fx settings, if you have any.

## Tests

The full test suite can take an hour, so run only the tests you need:

```bash
zig build test-fx -Dtest-filter="part of a test name" --summary all
```

## When you are done

Add a short `NOTES.md` with what you decided, how you checked that it works, and what you would fix next. Then message us. You don't need to give us access to the repo.

We will get on a call where you share your screen, demo it and walk us through your choices. Then we will build something small on top of it together, so have your setup ready.

## License

fx is licensed under Apache 2.0. See [LICENSE](LICENSE) and [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
