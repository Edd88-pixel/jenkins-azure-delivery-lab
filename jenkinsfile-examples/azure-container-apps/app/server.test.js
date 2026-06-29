const assert = require("node:assert/strict");
const { test } = require("node:test");
const { handler } = require("./server");

function responseRecorder() {
  return {
    statusCode: null,
    body: "",
    writeHead(statusCode) {
      this.statusCode = statusCode;
    },
    end(body) {
      this.body = body;
    }
  };
}

test("health endpoint returns a successful response", () => {
  const response = responseRecorder();
  handler({ url: "/health" }, response);
  assert.equal(response.statusCode, 200);
  assert.equal(JSON.parse(response.body).status, "ok");
});

test("unknown endpoint returns not found", () => {
  const response = responseRecorder();
  handler({ url: "/missing" }, response);
  assert.equal(response.statusCode, 404);
});
