# 05 Backend Cheatsheet

## Diagram
```mermaid
flowchart LR
 A[Request] --> B[Validation] --> C[Controller] --> D[DB] --> E[Response]
```

## HTTP Methods
- GET read
- POST create
- PUT replace
- PATCH update
- DELETE remove

## Status Codes
- 200 201 204
- 400 401 403 404 409
- 500

## Response shape
```json
{ "success": true, "data": {}, "message": "Done" }
```

## Theory Revision
- Core idea: this topic defines the conceptual boundary between incoming requests, application logic, and outgoing responses.
- Mental model: treat each backend unit as a contract with inputs, processing rules, side effects, and deterministic outputs.
- System behavior: reliability comes from explicit validation, predictable control flow, and consistent error semantics.
- Data integrity: correctness is preserved when business rules are enforced before persistence and before response serialization.
- Performance perspective: scalable systems reduce blocking operations, isolate expensive tasks, and manage I/O efficiently.
- Security perspective: trust boundaries must be explicit, and every external input should be assumed untrusted by default.
- Design trade-off: simplicity accelerates development, while abstraction and modularity improve long-term maintainability.
- Interview framing: explain not only what the concept does, but why it exists, what problem it solves, and what fails when it is ignored.
## Interview Questions
1. Why consistent JSON responses?
   - They simplify frontend integration.
2. Why use async/await?
   - Better readability and error handling.
3. Why use env variables?
   - To protect secrets and support environments.

