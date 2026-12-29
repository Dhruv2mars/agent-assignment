# Usage limits for a coding agent

We’re launching a subscription for a terminal coding agent. A developer might run one session on a laptop or dozens of agents in parallel across several machines. They all draw from the same subscription.

Build a **5-hour limit** and a **weekly limit** for each subscriber, with **99.95% usage accounting accuracy**. Let subscribers see what they have left and when they can continue. Enforcement must keep working during service disruptions.

You decide how to measure usage, define accuracy and handle failures. Show us how you know your implementation meets your definition.

Build a working version locally. On the call, walk us through how you’d support **100 million users**, distribute usage tracking across servers and prevent abuse.

## Run the starter

Create a private copy with **Use this template**. You’ll need macOS or Linux, [Zig 0.17.1](https://ziglang.org/download/) and [Bun](https://bun.sh).

```sh
zig build
bun dev/fake-provider.mjs
```

In another terminal, try two independent sessions.

```sh
./agent laptop ask "hello" &
./agent desktop ask "hello" &
wait
```

The client in `src/` talks directly to a simulated model. It streams replies and reports token counts at the end. No API key needed. The device names select separate local profiles. You decide how subscriptions work and can add any services you need.

Use your own AI tools. When you’re ready, message us to arrange a screen share. You’ll demo your work and make a small change with your agent.
