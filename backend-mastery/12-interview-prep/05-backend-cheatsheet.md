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

## 📝 Quick Revision
- Use standard methods and status codes.
- Validate input before DB writes.
- Keep response consistent.
- Handle errors globally.
- Use secure middleware.

## 🎯 Interview Questions
1. Why consistent JSON responses?
   - They simplify frontend integration.
2. Why use async/await?
   - Better readability and error handling.
3. Why use env variables?
   - To protect secrets and support environments.

