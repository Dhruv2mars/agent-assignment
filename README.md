# Usage limits for fx

We sell a subscription to [fx](https://github.com/vercel-labs/fx), a terminal coding agent. We pay for the model calls. Today a subscriber can run as many agents as they like and spend our entire model budget.

Give each subscriber a **5-hour token allowance** and a **weekly token allowance**. Both apply across all their devices, even when several agents are working at once. When either allowance runs out, our gateway should stop sending new requests to the model. Subscribers should be able to see what’s left and when they can continue.

Choose the allowances and how the windows work. Be ready to explain your choices.

## Try it

Use this template to create a private repo. On macOS or Linux with [Bun](https://bun.sh) installed, run:

```sh
bun gateway.ts
```

In another terminal, try Bob’s phone, then Alice’s two devices at the same time:

```sh
./fx phone ask "hello"
./fx laptop ask "hello" &
./fx desktop ask "hello" &
wait
```

The launcher downloads [fx v0.0.21](https://github.com/vercel-labs/fx/tree/v0.0.21) on first use. Each device has its own settings and credential. The gateway identifies the subscriber and forwards requests to a simulated provider that reports token usage at the end of each stream. No API key needed.

## Demo

Use your own AI tools and any stack you like. Message us when you’re ready. On the call, share your screen, show how you know the limits work, and walk us through your decisions. We’ll then ask you to make a small change with your agent.
