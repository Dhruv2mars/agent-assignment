import { createServer } from "node:http";
import { setTimeout as sleep } from "node:timers/promises";

const number = (name, fallback) => {
  const value = Number(process.env[name] ?? fallback);
  if (!Number.isSafeInteger(value) || value < 0) throw new Error(`${name} must be a whole number, 0 or more`);
  return value;
};
const inputTokens = number("INPUT_TOKENS", 900);
const outputTokens = number("OUTPUT_TOKENS", 100);
const delayMs = number("DELAY_MS", 1000);
const port = 4142;

let calls = 0;

const server = createServer(async (request, response) => {
  if (request.method !== "POST" || request.url !== "/v1/chat/completions") {
    response.writeHead(404).end("not found");
    return;
  }
  let text = "";
  for await (const chunk of request) text += chunk;
  const { model } = JSON.parse(text);

  calls += 1;
  const id = `fake-${calls}`;
  console.log(`${new Date().toISOString()} ${id} started`);
  response.on("close", () => {
    console.log(`${new Date().toISOString()} ${id} ${response.writableFinished ? `finished: ${inputTokens} in, ${outputTokens} out` : "disconnected"}`);
  });

  const send = (choices, extra) => response.write(`data: ${JSON.stringify({ id, object: "chat.completion.chunk", model, choices, ...extra })}\n\n`);
  const words = `This is reply ${calls} from the fake provider.`.split(/(?<= )/);

  response.writeHead(200, { "content-type": "text/event-stream" });
  for (const content of words) {
    await sleep(delayMs / words.length);
    if (response.destroyed) return;
    send([{ index: 0, delta: { role: "assistant", content }, finish_reason: null }]);
  }
  send([{ index: 0, delta: {}, finish_reason: "stop" }]);
  send([], { usage: { prompt_tokens: inputTokens, completion_tokens: outputTokens, total_tokens: inputTokens + outputTokens } });
  response.end("data: [DONE]\n\n");
});

server.listen(port, "127.0.0.1", () => {
  console.log(`Fake provider on http://127.0.0.1:${port}/v1 (${inputTokens} in, ${outputTokens} out, ${delayMs} ms per reply)`);
});
