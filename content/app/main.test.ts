import assert from "node:assert/strict";
import { once } from "node:events";
import test from "node:test";

import { hello } from "./main.ts";

test("the app serves the exact greeting and readiness", async (t) => {
  const greeting = "native-check grüßt";
  const server = hello(greeting).listen(0, "127.0.0.1");
  t.after(() => server.close());
  await once(server, "listening");
  const address = server.address();
  assert(address && typeof address !== "string");
  const origin = "http://127.0.0.1:" + address.port;
  for (const [path, body] of [["/", greeting], ["/health", "ok"]]) {
    const answer = await fetch(origin + path);
    assert.equal(answer.status, 200);
    assert.deepEqual(Buffer.from(await answer.arrayBuffer()), Buffer.from(body));
  }
});
