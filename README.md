# Usage limits for a coding agent

We’re launching a subscription for a terminal coding agent. A developer might run one session on a laptop or dozens of agents in parallel across several machines. They all draw from the same subscription.

Build a **5-hour limit** and a **weekly limit** for each subscriber, with **99.95% usage accounting accuracy**. Let subscribers see what they have left and when they can continue. Enforcement must keep working during service disruptions.

You decide how to measure usage, define accuracy and handle failures. Show us how you know your implementation meets your definition.

Build a working version locally. On the call, walk us through how you’d support **100 million users**, distribute usage tracking across servers and prevent abuse.

## Run the starter

Create a private repo with **Use this template**. Run the starter on macOS, Linux or **Windows with WSL 2**.

<details>
<summary>Windows setup</summary>

If you don’t have [WSL 2](https://learn.microsoft.com/en-us/windows/wsl/install), open PowerShell as administrator and run:

```powershell
wsl --install -d Ubuntu
```

Restart if prompted, then open Ubuntu and finish creating your Linux user. You can check the version in PowerShell with `wsl -l -v`. Use a distribution showing version `2`.

Inside Ubuntu, clone your private repo under your Linux home directory (for example, `~/projects`). Install the **Linux** versions of Zig and Bun there. Run both terminals in WSL, in the same repo directory. The client doesn’t build in native PowerShell.

</details>

Install [Zig 0.17.1](https://ziglang.org/download/) and [Bun](https://bun.sh). From the repo root, run:

```sh
zig build
bun dev/fake-provider.mjs
```

In a second terminal at the repo root, try two independent sessions.

```sh
./agent laptop ask "hello" &
./agent desktop ask "hello" &
wait
```

The client in `src/` talks directly to a simulated model. It streams replies and reports token counts at the end. No API key needed. The device names select separate local profiles. You decide how subscriptions work and can add any services you need.

Use your own AI tools. When you’re ready, message us to arrange a screen share. You’ll demo your work and make a small change with your agent.
