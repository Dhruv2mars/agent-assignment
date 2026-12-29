import "./dev/fake-provider.mjs";

// Each demo credential identifies a device. Two belong to the same subscriber.
const accounts = new Map([
  ["Bearer laptop", "alice"],
  ["Bearer desktop", "alice"],
  ["Bearer phone", "bob"],
]);

Bun.serve({
  hostname: "127.0.0.1",
  port: 4141,
  async fetch(request) {
    if (request.method !== "POST" || new URL(request.url).pathname !== "/v1/chat/completions") {
      return new Response("Not found", { status: 404 });
    }

    const subscriber = accounts.get(request.headers.get("authorization") ?? "");
    if (!subscriber) return new Response("Unknown device", { status: 401 });

    const body = await request.json().catch(() => null);
    if (!body?.model) return new Response("Missing model", { status: 400 });

    console.log(`Request from ${subscriber}`);
    return fetch("http://127.0.0.1:4142/v1/chat/completions", {
      method: "POST",
      headers: { "content-type": "application/json" },
      body: JSON.stringify(body),
      signal: request.signal,
    });
  },
});

console.log("Gateway on http://127.0.0.1:4141/v1");
