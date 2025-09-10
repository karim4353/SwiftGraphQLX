# SwiftGraphQLX — Starter Repository (MVP)

**SwiftGraphQLX** is an opinionated native Swift GraphQL framework starter. This repository contains a minimal, working MVP scaffold: parser, schema loader, async executor, Vapor HTTP server, client, and a small codegen CLI.

## Quickstart (macOS / Linux with Swift 5.9+)

```bash
# build
swift build

# run tests
swift test

# run the server (default port 8080)
swift run Server --port 8080

# in another shell, run the code generator (writes to Sources/Client/Generated)
swift run Codegen --schema Examples/schema.graphql --queries Examples/queries.graphql --output Sources/Client/Generated/

# run the example client (prints decoded result)
swift run Client
```

See `docs/` for architecture and roadmap.

