import { createServer } from "node:http";

export function hello(greeting: string) {
  return createServer((request, response) => {
    const body = request.url === "/" ? greeting : request.url === "/health" ? "ok" : null;
    response.writeHead(body === null ? 404 : 200, { "content-type": "text/plain; charset=utf-8" });
    response.end(body ?? "Not found");
  });
}

if (import.meta.main) {
  hello(JSON.parse(process.env.SETTINGS!).greeting).listen(8080, "0.0.0.0");
}
