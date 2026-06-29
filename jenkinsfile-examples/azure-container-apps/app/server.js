const http = require("node:http");

function handler(request, response) {
  const healthy = request.url === "/" || request.url === "/health";
  response.writeHead(healthy ? 200 : 404, { "content-type": "application/json" });
  response.end(JSON.stringify({
    status: healthy ? "ok" : "not_found",
    service: "azure-container-apps-delivery-lab"
  }));
}

if (require.main === module) {
  const port = Number(process.env.PORT || 8080);
  http.createServer(handler).listen(port, "0.0.0.0");
}

module.exports = { handler };
