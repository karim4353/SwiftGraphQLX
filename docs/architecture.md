# Architecture

ASCII dataflow:

Parser -> Schema Engine -> Resolver Engine -> Executor -> Transport

Components:
- Parser: turns SDL/queries into AST
- Schema Loader: builds runtime types
- Executor: orchestrates resolver execution with Swift Concurrency
- Transport: HTTP/WebSocket

