# 01 What Is Node.js

## What is it?
Node.js is a JavaScript runtime that lets us run JavaScript outside the browser, especially for backend development.

## Why do we need it?
- It solves a real backend problem we face in daily API development.
- It makes code easier to scale and maintain as projects grow.
- Don't worry, this will make sense!

## Real-life analogy
Think about a restaurant: request comes in, work is processed in the kitchen, and response goes back to the customer. This concept explains one important part of that flow.

## How does it work?
1. Client sends request.
2. Server receives and validates data.
3. Logic runs safely.
4. Data source is queried or updated.
5. Response returns in a consistent shape.

### Must-cover points
- Node.js for backend
- Non-blocking I/O
- Node vs Python/Java basics
- Install and run first script

### Diagram
```mermaid
flowchart LR
 A[Client] --> B[Route]
 B --> C[Validation]
 C --> D[Business Logic]
 D --> E[Database/Service]
 E --> F[JSON Response]
```

## Code Example
### Wrong approach
```js
// WRONG: no validation and no try/catch
import express from 'express';
const app = express();
app.use(express.json());
app.post('/api/demo', async (req, res) => {
  const { name } = req.body;
  res.status(201).json({ success: true, data: { name }, message: 'Saved' });
});
app.listen(3000);
```

### Correct approach
```js
// Load environment variables first
import 'dotenv/config';
// Import Express framework
import express from 'express';
// Create app
const app = express();
// Parse JSON payloads
app.use(express.json());
/**
 * Validate request body.
 * @param {object} body Incoming body.
 * @returns {{ valid: boolean, message: string }}
 */
function validateBody(body) {
  const { name } = body;
  if (!name || typeof name !== 'string') {
    return { valid: false, message: 'name is required and must be a string' };
  }
  return { valid: true, message: 'ok' };
}
/**
 * Demo route handler.
 * @param {import('express').Request} req
 * @param {import('express').Response} res
 */
app.post('/api/demo', async (req, res) => {
  try {
    const check = validateBody(req.body);
    if (!check.valid) {
      return res.status(400).json({ success: false, data: null, message: check.message });
    }
    const saved = { id: 1, name: req.body.name.trim() };
    return res.status(201).json({ success: true, data: saved, message: 'Created successfully' });
  } catch (error) {
    return res.status(500).json({ success: false, data: null, message: 'Internal server error' });
  }
});
const PORT = process.env.PORT || 3000;
app.listen(PORT, () => console.log(`Server running on http://localhost:${PORT}`));
```

Expected terminal output:
```bash
Server running on http://localhost:3000
```

Expected API response:
```json
{ "success": true, "data": { "id": 1, "name": "Alice" }, "message": "Created successfully" }
```

## Common Mistakes
- Skipping validation.
- Forgetting try/catch in async functions.
- Returning inconsistent response JSON.

## Best Practices
- Use async/await everywhere.
- Validate input before database operations.
- Use dotenv and never hardcode secrets.
- Keep response shape: { success, data, message }.

## When to use it?
Use this concept in real APIs where reliability, readability, and scalability matter.

## Related concepts
- [01-nodejs-fundamentals/02-how-nodejs-works.md](../01-nodejs-fundamentals/02-how-nodejs-works.md)
- [01-nodejs-fundamentals/03-event-loop-explained.md](../01-nodejs-fundamentals/03-event-loop-explained.md)

## Pro Tips
- Build and test one small endpoint first, then scale.

## Watch Out
Never trust user input directly.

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
1. Why is this concept important in backend development?
   - It makes apps more reliable and easier to maintain.
2. Why validate input before DB operations?
   - It prevents bad data and reduces bugs.
3. Why keep one response format?
   - Frontend integration becomes predictable.
4. Why use try/catch with async/await?
   - It handles runtime errors safely.

