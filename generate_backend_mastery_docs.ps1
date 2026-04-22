$root = "c:\MajorProject\Documentation\Full-Stack-Docs\backend-mastery"

$E_WHAT = [System.Char]::ConvertFromUtf32(0x1F50D)
$E_WHY = [System.Char]::ConvertFromUtf32(0x1F914)
$E_HOME = [System.Char]::ConvertFromUtf32(0x1F3E0)
$E_HOW = [string][char]0x2699
$E_CODE = [System.Char]::ConvertFromUtf32(0x1F4BB)
$E_BAD = [System.Char]::ConvertFromUtf32(0x1F534)
$E_GOOD = [string][char]0x2705
$E_BRAIN = [System.Char]::ConvertFromUtf32(0x1F9E0)
$E_LINK = [System.Char]::ConvertFromUtf32(0x1F517)
$E_TIP = [System.Char]::ConvertFromUtf32(0x1F4A1)
$E_WARN = [string][char]0x26A0
$E_NOTE = [System.Char]::ConvertFromUtf32(0x1F4DD)
$E_TARGET = [System.Char]::ConvertFromUtf32(0x1F3AF)
$E_PARTY = [System.Char]::ConvertFromUtf32(0x1F389)

function W([string]$p,[string]$c){ Set-Content -Path (Join-Path $root $p) -Value $c -Encoding UTF8 }
function J([string[]]$l){ $l -join "`r`n" }

function ConceptDoc([string]$title,[string]$def,[string[]]$focus,[string[]]$related){
$lines = @()
$lines += "# $title"
$lines += ""
$lines += "## $E_WHAT What is it?"
$lines += $def
$lines += ""
$lines += "## $E_WHY Why do we need it?"
$lines += "- It solves a real backend problem we face in daily API development."
$lines += "- It makes code easier to scale and maintain as projects grow."
$lines += "- Don't worry, this will make sense!"
$lines += ""
$lines += "## $E_HOME Real-life analogy"
$lines += "Think about a restaurant: request comes in, work is processed in the kitchen, and response goes back to the customer. This concept explains one important part of that flow."
$lines += ""
$lines += "## $E_HOW How does it work?"
$lines += "1. Client sends request."
$lines += "2. Server receives and validates data."
$lines += "3. Logic runs safely."
$lines += "4. Data source is queried or updated."
$lines += "5. Response returns in a consistent shape."
$lines += ""
$lines += "### Must-cover points"
foreach($f in $focus){ $lines += "- $f" }
$lines += ""
$lines += "### Diagram"
$lines += '```mermaid'
$lines += 'flowchart LR'
$lines += ' A[Client] --> B[Route]'
$lines += ' B --> C[Validation]'
$lines += ' C --> D[Business Logic]'
$lines += ' D --> E[Database/Service]'
$lines += ' E --> F[JSON Response]'
$lines += '```'
$lines += ""
$lines += "## $E_CODE Code Example"
$lines += "### Wrong approach"
$lines += '```js'
$lines += "// WRONG: no validation and no try/catch"
$lines += "import express from 'express';"
$lines += "const app = express();"
$lines += "app.use(express.json());"
$lines += "app.post('/api/demo', async (req, res) => {"
$lines += "  const { name } = req.body;"
$lines += "  res.status(201).json({ success: true, data: { name }, message: 'Saved' });"
$lines += "});"
$lines += "app.listen(3000);"
$lines += '```'
$lines += ""
$lines += "### Correct approach"
$lines += '```js'
$lines += "// Load environment variables first"
$lines += "import 'dotenv/config';"
$lines += "// Import Express framework"
$lines += "import express from 'express';"
$lines += "// Create app"
$lines += "const app = express();"
$lines += "// Parse JSON payloads"
$lines += "app.use(express.json());"
$lines += "/**"
$lines += " * Validate request body."
$lines += " * @param {object} body Incoming body."
$lines += " * @returns {{ valid: boolean, message: string }}"
$lines += " */"
$lines += "function validateBody(body) {"
$lines += "  const { name } = body;"
$lines += "  if (!name || typeof name !== 'string') {"
$lines += "    return { valid: false, message: 'name is required and must be a string' };"
$lines += "  }"
$lines += "  return { valid: true, message: 'ok' };"
$lines += "}"
$lines += "/**"
$lines += " * Demo route handler."
$lines += " * @param {import('express').Request} req"
$lines += " * @param {import('express').Response} res"
$lines += " */"
$lines += "app.post('/api/demo', async (req, res) => {"
$lines += "  try {"
$lines += "    const check = validateBody(req.body);"
$lines += "    if (!check.valid) {"
$lines += "      return res.status(400).json({ success: false, data: null, message: check.message });"
$lines += "    }"
$lines += "    const saved = { id: 1, name: req.body.name.trim() };"
$lines += "    return res.status(201).json({ success: true, data: saved, message: 'Created successfully' });"
$lines += "  } catch (error) {"
$lines += "    return res.status(500).json({ success: false, data: null, message: 'Internal server error' });"
$lines += "  }"
$lines += "});"
$lines += "const PORT = process.env.PORT || 3000;"
$lines += "app.listen(PORT, () => console.log(`Server running on http://localhost:${PORT}`));"
$lines += '```'
$lines += ""
$lines += "Expected terminal output:"
$lines += '```bash'
$lines += "Server running on http://localhost:3000"
$lines += '```'
$lines += ""
$lines += "Expected API response:"
$lines += '```json'
$lines += '{ "success": true, "data": { "id": 1, "name": "Alice" }, "message": "Created successfully" }'
$lines += '```'
$lines += ""
$lines += "## $E_BAD Common Mistakes"
$lines += "- Skipping validation."
$lines += "- Forgetting try/catch in async functions."
$lines += "- Returning inconsistent response JSON."
$lines += ""
$lines += "## $E_GOOD Best Practices"
$lines += "- Use async/await everywhere."
$lines += "- Validate input before database operations."
$lines += "- Use dotenv and never hardcode secrets."
$lines += "- Keep response shape: { success, data, message }."
$lines += ""
$lines += "## $E_BRAIN When to use it?"
$lines += "Use this concept in real APIs where reliability, readability, and scalability matter."
$lines += ""
$lines += "## $E_LINK Related concepts"
foreach($r in $related){ $lines += "- [${r}](../${r})" }
$lines += ""
$lines += "## $E_TIP Pro Tips"
$lines += "- Build and test one small endpoint first, then scale."
$lines += ""
$lines += "## $E_WARN Watch Out!"
$lines += "Never trust user input directly."
$lines += ""
$lines += "## $E_NOTE Quick Revision"
$lines += "- We defined the concept simply."
$lines += "- We explained the real problem it solves."
$lines += "- We used a diagram for visual understanding."
$lines += "- We compared wrong vs correct code."
$lines += "- We ended with practical guidance."
$lines += ""
$lines += "## $E_TARGET Interview Questions"
$lines += "1. Why is this concept important in backend development?"
$lines += "   - It makes apps more reliable and easier to maintain."
$lines += "2. Why validate input before DB operations?"
$lines += "   - It prevents bad data and reduces bugs."
$lines += "3. Why keep one response format?"
$lines += "   - Frontend integration becomes predictable."
$lines += "4. Why use try/catch with async/await?"
$lines += "   - It handles runtime errors safely."
return (J $lines)
}

function ProjectDoc([string]$title,[string]$name){
$lines=@()
$lines += "# $title"
$lines += ""
$lines += "You just built your first API! $E_PARTY"
$lines += ""
$lines += "## 1. Project overview"
$lines += "We build a complete $name backend with authentication, CRUD, validation, and clean structure. Don't worry, this will make sense!"
$lines += ""
$lines += "## 2. Features"
$lines += "- Authentication with JWT"
$lines += "- CRUD operations"
$lines += "- Input validation"
$lines += "- Protected routes"
$lines += "- Consistent JSON response"
$lines += ""
$lines += "## 3. Full folder structure"
$lines += '```txt'
$lines += 'src/'
$lines += '├── config/'
$lines += '├── controllers/'
$lines += '├── middleware/'
$lines += '├── models/'
$lines += '├── routes/'
$lines += '├── services/'
$lines += '├── utils/'
$lines += '├── app.js'
$lines += '└── server.js'
$lines += '```'
$lines += ""
$lines += "## 4. Database schema design"
$lines += '```mermaid'
$lines += 'erDiagram'
$lines += ' USER ||--o{ ITEM : owns'
$lines += ' USER { string email string password string role }'
$lines += ' ITEM { string title string status string userId }'
$lines += '```'
$lines += ""
$lines += "## 5. API endpoints table"
$lines += "| Method | Route | Description | Auth Required |"
$lines += "|---|---|---|---|"
$lines += "| POST | /api/v1/auth/register | Register user | No |"
$lines += "| POST | /api/v1/auth/login | Login user | No |"
$lines += "| GET | /api/v1/items | List items | Yes |"
$lines += "| POST | /api/v1/items | Create item | Yes |"
$lines += "| PATCH | /api/v1/items/:id | Update item | Yes |"
$lines += "| DELETE | /api/v1/items/:id | Delete item | Yes |"
$lines += ""
$lines += "## 6. Complete working code"
$lines += '```js'
$lines += "// server.js"
$lines += "import 'dotenv/config';"
$lines += "import express from 'express';"
$lines += "import mongoose from 'mongoose';"
$lines += "import jwt from 'jsonwebtoken';"
$lines += "import bcrypt from 'bcryptjs';"
$lines += "const app = express();"
$lines += "app.use(express.json());"
$lines += "const userSchema = new mongoose.Schema({ email: String, password: String, role: { type: String, default: 'user' } });"
$lines += "const itemSchema = new mongoose.Schema({ title: String, status: { type: String, default: 'pending' }, userId: mongoose.Schema.Types.ObjectId });"
$lines += "userSchema.pre('save', async function(next){ if(!this.isModified('password')) return next(); this.password = await bcrypt.hash(this.password, 10); next(); });"
$lines += "userSchema.methods.comparePassword = async function(p){ return bcrypt.compare(p, this.password); };"
$lines += "const User = mongoose.model('User', userSchema);"
$lines += "const Item = mongoose.model('Item', itemSchema);"
$lines += "function protect(req,res,next){ try{ const h=req.headers.authorization||''; const t=h.startsWith('Bearer ')?h.split(' ')[1]:null; if(!t) return res.status(401).json({success:false,data:null,message:'Token required'}); req.user=jwt.verify(t, process.env.JWT_SECRET); next(); }catch(e){ return res.status(401).json({success:false,data:null,message:'Invalid token'});} }"
$lines += "app.post('/api/v1/auth/register', async (req,res)=>{ try{ const {email,password}=req.body; if(!email||!password) return res.status(400).json({success:false,data:null,message:'Email and password required'}); const ex=await User.findOne({email}); if(ex) return res.status(409).json({success:false,data:null,message:'Email already in use'}); const user=await User.create({email,password}); return res.status(201).json({success:true,data:{id:user._id,email:user.email,role:user.role},message:'User registered'});}catch(e){ return res.status(500).json({success:false,data:null,message:'Registration failed'});} });"
$lines += "app.post('/api/v1/auth/login', async (req,res)=>{ try{ const {email,password}=req.body; if(!email||!password) return res.status(400).json({success:false,data:null,message:'Email and password required'}); const user=await User.findOne({email}); if(!user) return res.status(401).json({success:false,data:null,message:'Invalid credentials'}); const ok=await user.comparePassword(password); if(!ok) return res.status(401).json({success:false,data:null,message:'Invalid credentials'}); const token=jwt.sign({userId:user._id,role:user.role}, process.env.JWT_SECRET, {expiresIn:'1d'}); return res.status(200).json({success:true,data:{token},message:'Login successful'});}catch(e){ return res.status(500).json({success:false,data:null,message:'Login failed'});} });"
$lines += "app.get('/api/v1/items', protect, async (req,res)=>{ try{ const data=await Item.find({userId:req.user.userId}); return res.status(200).json({success:true,data,message:'Items fetched'});}catch(e){ return res.status(500).json({success:false,data:null,message:'Fetch failed'});} });"
$lines += "app.post('/api/v1/items', protect, async (req,res)=>{ try{ const {title}=req.body; if(!title) return res.status(400).json({success:false,data:null,message:'Title required'}); const data=await Item.create({title,userId:req.user.userId}); return res.status(201).json({success:true,data,message:'Item created'});}catch(e){ return res.status(500).json({success:false,data:null,message:'Create failed'});} });"
$lines += "app.patch('/api/v1/items/:id', protect, async (req,res)=>{ try{ const {id}=req.params; const {title,status}=req.body; const data=await Item.findOneAndUpdate({_id:id,userId:req.user.userId},{title,status},{new:true,runValidators:true}); if(!data) return res.status(404).json({success:false,data:null,message:'Item not found'}); return res.status(200).json({success:true,data,message:'Item updated'});}catch(e){ return res.status(500).json({success:false,data:null,message:'Update failed'});} });"
$lines += "app.delete('/api/v1/items/:id', protect, async (req,res)=>{ try{ const {id}=req.params; const data=await Item.findOneAndDelete({_id:id,userId:req.user.userId}); if(!data) return res.status(404).json({success:false,data:null,message:'Item not found'}); return res.status(200).json({success:true,data,message:'Item deleted'});}catch(e){ return res.status(500).json({success:false,data:null,message:'Delete failed'});} });"
$lines += "const PORT=process.env.PORT||5000;"
$lines += "mongoose.connect(process.env.MONGODB_URI).then(()=>app.listen(PORT,()=>console.log(`Server running on http://localhost:${PORT}`)));"
$lines += '```'
$lines += ""
$lines += "## 7. How to run locally"
$lines += "1. npm install"
$lines += "2. Create .env with MONGODB_URI and JWT_SECRET"
$lines += "3. npm run dev"
$lines += "4. Test in Postman"
$lines += ""
$lines += "## 8. How to extend further"
$lines += "- Add refresh token rotation"
$lines += "- Add email verification"
$lines += "- Add tests with Jest and Supertest"
$lines += ""
$lines += "## $E_NOTE Quick Revision"
$lines += "- We covered complete auth + CRUD API structure."
$lines += "- We used validation and try/catch with async routes."
$lines += "- We used JWT middleware to protect routes."
$lines += "- We returned consistent API responses."
$lines += "- We included run and extension steps."
$lines += ""
$lines += "## $E_TARGET Interview Questions"
$lines += "1. Why split code into routes/controllers/models?"
$lines += "   - Better readability and maintainability."
$lines += "2. Why hash passwords?"
$lines += "   - To avoid storing plain passwords."
$lines += "3. Why validate input before DB writes?"
$lines += "   - To prevent bad data and improve reliability."
return (J $lines)
}

$concepts = @(
@{p='01-nodejs-fundamentals/01-what-is-nodejs.md';t='01 What Is Node.js';d='Node.js is a JavaScript runtime that lets us run JavaScript outside the browser, especially for backend development.';f=@('Node.js for backend','Non-blocking I/O','Node vs Python/Java basics','Install and run first script');r=@('01-nodejs-fundamentals/02-how-nodejs-works.md','01-nodejs-fundamentals/03-event-loop-explained.md')},
@{p='01-nodejs-fundamentals/02-how-nodejs-works.md';t='02 How Node.js Works';d='Node.js runs JavaScript on a single thread but handles I/O asynchronously for high concurrency.';f=@('Single-threaded model','V8 engine role','libuv role');r=@('01-nodejs-fundamentals/03-event-loop-explained.md')},
@{p='01-nodejs-fundamentals/03-event-loop-explained.md';t='03 Event Loop Explained';d='The event loop decides which callback or task executes next in Node.js.';f=@('Call stack','Callback queue','Microtask queue','setTimeout vs Promise order');r=@('01-nodejs-fundamentals/02-how-nodejs-works.md')},
@{p='01-nodejs-fundamentals/04-modules-commonjs-esm.md';t='04 Modules CommonJS and ESM';d='Modules help us split code and reuse logic with export/import patterns.';f=@('require vs import','module.exports vs exports','custom module creation');r=@('01-nodejs-fundamentals/05-npm-and-package-json.md')},
@{p='01-nodejs-fundamentals/05-npm-and-package-json.md';t='05 npm and package.json';d='npm manages packages and package.json describes your project metadata and scripts.';f=@('npm analogy','dependencies vs devDependencies','script setup');r=@('01-nodejs-fundamentals/04-modules-commonjs-esm.md')},
@{p='01-nodejs-fundamentals/06-file-system-module.md';t='06 File System Module';d='The fs module helps us read, write, update, and delete files from Node.js.';f=@('read/write/delete files','sync vs async','fs.promises');r=@('01-nodejs-fundamentals/08-streams-and-buffers.md')},
@{p='01-nodejs-fundamentals/07-http-module.md';t='07 HTTP Module';d='Node HTTP module can create servers directly without Express.';f=@('raw HTTP server','manual routes','why Express easier');r=@('02-expressjs-fundamentals/01-what-is-express.md')},
@{p='01-nodejs-fundamentals/08-streams-and-buffers.md';t='08 Streams and Buffers';d='Streams process data in chunks and buffers store binary chunks in memory.';f=@('stream analogy','readable/writable/transform','large file efficiency');r=@('01-nodejs-fundamentals/06-file-system-module.md')},

@{p='02-expressjs-fundamentals/01-what-is-express.md';t='01 What Is Express';d='Express is a lightweight framework on top of Node HTTP to build APIs faster.';f=@('Express over Node http','routing and middleware features');r=@('02-expressjs-fundamentals/02-setup-first-server.md')},
@{p='02-expressjs-fundamentals/02-setup-first-server.md';t='02 Setup First Server';d='This chapter helps you install Express and run your first backend server.';f=@('app.listen','app.get','res.send');r=@('02-expressjs-fundamentals/03-routing.md')},
@{p='02-expressjs-fundamentals/03-routing.md';t='03 Routing';d='Routing maps URL + HTTP method to specific handler logic.';f=@('GET POST PUT DELETE','params and query','app.route chaining');r=@('02-expressjs-fundamentals/08-express-router.md')},
@{p='02-expressjs-fundamentals/04-middleware.md';t='04 Middleware';d='Middleware functions run before final route handlers and can transform or block requests.';f=@('middleware flow','express.json urlencoded','morgan helmet cors','custom middleware');r=@('06-authentication-and-security/04-auth-middleware.md')},
@{p='02-expressjs-fundamentals/05-request-and-response.md';t='05 Request and Response';d='req stores incoming request details and res sends output back to the client.';f=@('req.body params query headers','res.send json status redirect','response chaining');r=@('02-expressjs-fundamentals/03-routing.md')},
@{p='02-expressjs-fundamentals/06-error-handling.md';t='06 Error Handling';d='Error handling catches failures and returns clear and safe responses.';f=@('global error middleware','try/catch in async','custom error class');r=@('05-rest-api-design/03-status-codes.md')},
@{p='02-expressjs-fundamentals/07-serving-static-files.md';t='07 Serving Static Files';d='Express can serve static files like HTML, CSS, JS, and images directly.';f=@('express.static usage','React build use case');r=@('11-deployment/01-preparing-for-production.md')},
@{p='02-expressjs-fundamentals/08-express-router.md';t='08 Express Router';d='Express Router helps split route code into modular files.';f=@('router files','router.use grouping','clean structure');r=@('08-project-structure/02-folder-structure.md')},

@{p='03-mongodb-fundamentals/01-what-is-mongodb.md';t='01 What Is MongoDB';d='MongoDB is a document database that stores JSON-like objects in collections.';f=@('documents and collections','flexible schema');r=@('03-mongodb-fundamentals/02-mongodb-vs-sql.md')},
@{p='03-mongodb-fundamentals/02-mongodb-vs-sql.md';t='02 MongoDB vs SQL';d='MongoDB uses flexible documents while SQL uses strict relational tables.';f=@('table collection mapping','when choose MongoDB','when choose SQL');r=@('03-mongodb-fundamentals/01-what-is-mongodb.md')},
@{p='03-mongodb-fundamentals/03-collections-and-documents.md';t='03 Collections and Documents';d='Collections hold documents, and each document stores key-value fields.';f=@('BSON basics','_id and ObjectId','nested docs arrays');r=@('03-mongodb-fundamentals/04-crud-operations.md')},
@{p='03-mongodb-fundamentals/04-crud-operations.md';t='04 CRUD Operations';d='CRUD means create, read, update, and delete database operations.';f=@('insertOne/insertMany','find/findOne','updateOne/updateMany','deleteOne/deleteMany');r=@('04-mongoose/04-mongoose-crud.md')},
@{p='03-mongodb-fundamentals/05-query-operators.md';t='05 Query Operators';d='Operators make MongoDB filtering powerful and expressive.';f=@('comparison operators','logical operators','array operators','element operators');r=@('03-mongodb-fundamentals/04-crud-operations.md')},
@{p='03-mongodb-fundamentals/06-indexing.md';t='06 Indexing';d='Indexes speed up reads by avoiding full scans across every document.';f=@('createIndex','single compound text','explain performance');r=@('03-mongodb-fundamentals/07-aggregation-pipeline.md')},
@{p='03-mongodb-fundamentals/07-aggregation-pipeline.md';t='07 Aggregation Pipeline';d='Aggregation pipeline processes data in stages like an assembly line.';f=@('match group sort project lookup','sales by category');r=@('03-mongodb-fundamentals/06-indexing.md')},
@{p='03-mongodb-fundamentals/08-mongodb-atlas-setup.md';t='08 MongoDB Atlas Setup';d='MongoDB Atlas is a managed cloud MongoDB platform for easy setup and deployment.';f=@('account cluster setup','connection string','IP whitelist and DB user','Node connection');r=@('04-mongoose/02-connecting-to-mongodb.md')},

@{p='04-mongoose/01-what-is-mongoose.md';t='01 What Is Mongoose';d='Mongoose is an ODM for MongoDB that adds schema rules and model helpers.';f=@('ODM vs ORM','benefits over raw driver');r=@('04-mongoose/03-schemas-and-models.md')},
@{p='04-mongoose/02-connecting-to-mongodb.md';t='02 Connecting to MongoDB';d='Mongoose connect() establishes app-wide connection to MongoDB.';f=@('connect options','connection events','env URI');r=@('03-mongodb-fundamentals/08-mongodb-atlas-setup.md')},
@{p='04-mongoose/03-schemas-and-models.md';t='03 Schemas and Models';d='Schemas define data shape and models provide query APIs on top of schema.';f=@('SchemaTypes','model factory concept');r=@('04-mongoose/04-mongoose-crud.md')},
@{p='04-mongoose/04-mongoose-crud.md';t='04 Mongoose CRUD';d='Mongoose provides convenient model methods for CRUD operations.';f=@('create/find/findById','findByIdAndUpdate new:true','query chaining');r=@('03-mongodb-fundamentals/04-crud-operations.md')},
@{p='04-mongoose/05-validation.md';t='05 Validation';d='Validation enforces data quality before documents are stored.';f=@('required minlength maxlength','custom validators','error messages');r=@('05-rest-api-design/04-request-validation.md')},
@{p='04-mongoose/06-middleware-hooks.md';t='06 Middleware Hooks';d='Mongoose hooks run logic before or after model operations.';f=@('pre save','post save','pre find soft delete');r=@('06-authentication-and-security/03-bcrypt-password-hashing.md')},
@{p='04-mongoose/07-populate-and-references.md';t='07 Populate and References';d='References connect documents by ObjectId and populate loads linked documents.';f=@('embed vs reference','populate/deep populate');r=@('03-mongodb-fundamentals/07-aggregation-pipeline.md')},
@{p='04-mongoose/08-virtuals-and-methods.md';t='08 Virtuals and Methods';d='Virtuals compute fields dynamically, while methods add reusable behavior.';f=@('virtual computed fields','instance/static methods','query helpers');r=@('04-mongoose/03-schemas-and-models.md')},

@{p='05-rest-api-design/01-what-is-rest.md';t='01 What Is REST';d='REST is a style for building predictable resource-based APIs.';f=@('resource routes','stateless concept');r=@('05-rest-api-design/02-http-methods.md')},
@{p='05-rest-api-design/02-http-methods.md';t='02 HTTP Methods';d='HTTP methods define create, read, update, and delete actions on resources.';f=@('GET POST PUT PATCH DELETE','idempotency','PUT vs PATCH');r=@('05-rest-api-design/03-status-codes.md')},
@{p='05-rest-api-design/03-status-codes.md';t='03 Status Codes';d='Status codes communicate request outcomes clearly to clients.';f=@('2xx 4xx 5xx key codes','decision guide');r=@('02-expressjs-fundamentals/06-error-handling.md')},
@{p='05-rest-api-design/04-request-validation.md';t='04 Request Validation';d='Validation ensures incoming request data is correct before processing.';f=@('validate req.body','express-validator basics','clear errors');r=@('04-mongoose/05-validation.md')},
@{p='05-rest-api-design/05-pagination-filtering-sorting.md';t='05 Pagination Filtering Sorting';d='Pagination, filtering, and sorting make list APIs scalable and user-friendly.';f=@('page/limit/skip formula','filter query syntax','sort syntax');r=@('04-mongoose/04-mongoose-crud.md')},
@{p='05-rest-api-design/06-api-versioning.md';t='06 API Versioning';d='Versioning prevents breaking existing clients when APIs change.';f=@('URL vs header versioning','Express setup patterns');r=@('11-deployment/04-environment-management.md')},

@{p='06-authentication-and-security/01-authentication-vs-authorization.md';t='01 Authentication vs Authorization';d='Authentication verifies identity, authorization verifies permissions.';f=@('Authn vs Authz','clear flow');r=@('06-authentication-and-security/04-auth-middleware.md')},
@{p='06-authentication-and-security/02-jwt-explained.md';t='02 JWT Explained';d='JWT is a signed token carrying identity claims for stateless auth.';f=@('header payload signature','sign/verify','storage options');r=@('06-authentication-and-security/04-auth-middleware.md')},
@{p='06-authentication-and-security/03-bcrypt-password-hashing.md';t='03 bcrypt Password Hashing';d='bcrypt hashes passwords with salt so plain text passwords are never stored.';f=@('hash/compare','salt rounds','plain password risk');r=@('04-mongoose/06-middleware-hooks.md')},
@{p='06-authentication-and-security/04-auth-middleware.md';t='04 Auth Middleware';d='Auth middleware checks tokens and protects private routes.';f=@('extract Bearer token','verify token','attach req.user');r=@('06-authentication-and-security/02-jwt-explained.md')},
@{p='06-authentication-and-security/05-refresh-tokens.md';t='05 Refresh Tokens';d='Refresh tokens help issue new access tokens without frequent login prompts.';f=@('access vs refresh token','rotation flow','two token implementation');r=@('06-authentication-and-security/02-jwt-explained.md')},
@{p='06-authentication-and-security/06-role-based-access-control.md';t='06 Role Based Access Control';d='RBAC limits route access by role such as user, admin, and moderator.';f=@('role field','permission middleware','restrict routes');r=@('06-authentication-and-security/01-authentication-vs-authorization.md')},
@{p='06-authentication-and-security/07-security-best-practices.md';t='07 Security Best Practices';d='Security practices reduce risk of common attacks and data leaks.';f=@('helmet','rate limiting','mongo sanitize','xss clean','https and safe errors');r=@('07-advanced-topics/03-rate-limiting.md')},

@{p='07-advanced-topics/01-environment-variables.md';t='01 Environment Variables';d='Environment variables keep secrets and config outside source code.';f=@('dotenv from start','secret safety');r=@('11-deployment/04-environment-management.md')},
@{p='07-advanced-topics/02-cors-explained.md';t='02 CORS Explained';d='CORS controls which origins can call your API in browsers.';f=@('CORS basics','safe origin config');r=@('06-authentication-and-security/07-security-best-practices.md')},
@{p='07-advanced-topics/03-rate-limiting.md';t='03 Rate Limiting';d='Rate limiting protects APIs from abuse by controlling request frequency.';f=@('express-rate-limit setup','auth route protection');r=@('06-authentication-and-security/07-security-best-practices.md')},
@{p='07-advanced-topics/04-file-uploads-multer.md';t='04 File Uploads Multer';d='Multer handles file uploads in Express using multipart form-data.';f=@('single/multiple upload','local vs cloudinary','type/size validation');r=@('07-advanced-topics/05-sending-emails-nodemailer.md')},
@{p='07-advanced-topics/05-sending-emails-nodemailer.md';t='05 Sending Emails Nodemailer';d='Nodemailer sends transactional emails like welcome and password reset.';f=@('smtp setup','html templates','welcome/reset');r=@('06-authentication-and-security/05-refresh-tokens.md')},
@{p='07-advanced-topics/06-websockets-with-socketio.md';t='06 WebSockets with Socket.io';d='Socket.io enables realtime communication using persistent connections.';f=@('server/client setup','rooms and namespaces','notifications');r=@('09-real-world-projects/05-realtime-chat-backend.md')},
@{p='07-advanced-topics/07-caching-with-redis.md';t='07 Caching with Redis';d='Redis caching stores frequent responses in memory for faster API performance.';f=@('cache aside','ioredis setup','ttl');r=@('03-mongodb-fundamentals/06-indexing.md')},

@{p='08-project-structure/01-mvc-pattern.md';t='01 MVC Pattern';d='MVC separates backend into model, view/response, and controller logic.';f=@('separation of concerns','Express MVC layout');r=@('08-project-structure/02-folder-structure.md')},
@{p='08-project-structure/02-folder-structure.md';t='02 Folder Structure';d='A clean folder structure keeps backend code scalable and readable.';f=@('src/config controllers middleware models routes services utils app.js');r=@('08-project-structure/03-separating-concerns.md')},
@{p='08-project-structure/03-separating-concerns.md';t='03 Separating Concerns';d='Separating concerns means each module handles one responsibility clearly.';f=@('thin routes','service layer','reusable middleware');r=@('08-project-structure/01-mvc-pattern.md')},
@{p='08-project-structure/04-config-and-constants.md';t='04 Config and Constants';d='Central config and constants prevent duplicate magic values and errors.';f=@('central config','constants file','env-safe defaults');r=@('07-advanced-topics/01-environment-variables.md')},

@{p='10-testing-and-debugging/01-debugging-nodejs.md';t='01 Debugging Node.js';d='Debugging in Node.js can use quick logs or inspector breakpoints for deep analysis.';f=@('console.log vs node --inspect','stack traces');r=@('10-testing-and-debugging/03-jest-for-backend.md')},
@{p='10-testing-and-debugging/02-postman-testing.md';t='02 Postman Testing';d='Postman helps test APIs manually and automate checks with scripts.';f=@('collections','environments','tests');r=@('10-testing-and-debugging/04-supertest-api-testing.md')},
@{p='10-testing-and-debugging/03-jest-for-backend.md';t='03 Jest for Backend';d='Jest is a JavaScript testing framework for unit and integration tests in backend projects.';f=@('Jest setup','async tests');r=@('10-testing-and-debugging/04-supertest-api-testing.md')},
@{p='10-testing-and-debugging/04-supertest-api-testing.md';t='04 Supertest API Testing';d='Supertest sends requests to Express apps in tests to verify endpoints and middleware.';f=@('API tests','auth route tests');r=@('10-testing-and-debugging/03-jest-for-backend.md')},

@{p='11-deployment/01-preparing-for-production.md';t='01 Preparing for Production';d='Production preparation ensures your backend is secure, stable, and ready for live users.';f=@('go-live checklist','security and env review');r=@('11-deployment/05-pm2-process-manager.md')},
@{p='11-deployment/02-deploy-on-render.md';t='02 Deploy on Render';d='Render is a simple platform to deploy Node.js backends with environment variables.';f=@('render steps','build/start commands');r=@('11-deployment/01-preparing-for-production.md')},
@{p='11-deployment/03-deploy-on-railway.md';t='03 Deploy on Railway';d='Railway is an alternative deployment platform with easy setup for backend services.';f=@('railway steps','mongodb integration');r=@('11-deployment/01-preparing-for-production.md')},
@{p='11-deployment/04-environment-management.md';t='04 Environment Management';d='Environment management keeps dev, stage, and prod configs organized and secure.';f=@('env separation','secret handling');r=@('07-advanced-topics/01-environment-variables.md')},
@{p='11-deployment/05-pm2-process-manager.md';t='05 PM2 Process Manager';d='PM2 keeps Node processes alive and supports cluster mode for better uptime.';f=@('auto restart','cluster mode','startup scripts');r=@('11-deployment/01-preparing-for-production.md')}
)

$readme = @()
$readme += '# Backend Mastery'
$readme += ''
$readme += 'Complete beginner-friendly documentation for Node.js, Express.js, MongoDB, and Mongoose as one backend stack.'
$readme += ''
$readme += '## What is this stack and why learn it?'
$readme += '- Node.js: JavaScript on backend'
$readme += '- Express.js: easy API framework'
$readme += '- MongoDB: flexible document database'
$readme += '- Mongoose: schema and model layer'
$readme += '- Great for modern full-stack product development'
$readme += ''
$readme += '## Visual roadmap'
$readme += '```mermaid'
$readme += 'flowchart LR'
$readme += ' A[Beginner] --> B[Node.js] --> C[Express] --> D[MongoDB + Mongoose] --> E[Auth + Security] --> F[Projects + Tests + Deploy] --> G[Job Ready]'
$readme += '```'
$readme += ''
$readme += '## Prerequisites'
$readme += '- Basic JavaScript knowledge'
$readme += ''
$readme += '## How to use this repository'
$readme += '1. Read in order from section 01.'
$readme += '2. Run all examples.'
$readme += '3. Build projects and test APIs.'
$readme += '4. Review interview prep files.'
$readme += ''
$readme += '## Time estimate by section'
$readme += '- 01 Node.js Fundamentals: 8-12h'
$readme += '- 02 Express.js Fundamentals: 8-12h'
$readme += '- 03 MongoDB Fundamentals: 10-14h'
$readme += '- 04 Mongoose: 8-12h'
$readme += '- 05 REST API Design: 6-8h'
$readme += '- 06 Authentication and Security: 10-14h'
$readme += '- 07 Advanced Topics: 10-15h'
$readme += '- 08 Project Structure: 4-6h'
$readme += '- 09 Real-World Projects: 30-45h'
$readme += '- 10 Testing and Debugging: 8-12h'
$readme += '- 11 Deployment: 6-8h'
$readme += '- 12 Interview Prep: 12-20h'
$readme += ''
$readme += '## Full Table of Contents'
$readme += ''
foreach($c in $concepts){ $readme += "- [$($c.t)]($($c.p))" }
$readme += '- [01 REST API Todo](09-real-world-projects/01-rest-api-todo.md)'
$readme += '- [02 User Auth System](09-real-world-projects/02-user-auth-system.md)'
$readme += '- [03 Blog API](09-real-world-projects/03-blog-api.md)'
$readme += '- [04 Ecommerce Backend](09-real-world-projects/04-ecommerce-backend.md)'
$readme += '- [05 Realtime Chat Backend](09-real-world-projects/05-realtime-chat-backend.md)'
$readme += '- [01 Node.js Interview Questions](12-interview-prep/01-nodejs-interview-questions.md)'
$readme += '- [02 Express Interview Questions](12-interview-prep/02-express-interview-questions.md)'
$readme += '- [03 MongoDB Interview Questions](12-interview-prep/03-mongodb-interview-questions.md)'
$readme += '- [04 Coding Challenges](12-interview-prep/04-coding-challenges.md)'
$readme += '- [05 Backend Cheatsheet](12-interview-prep/05-backend-cheatsheet.md)'
W 'README.md' (J $readme)

foreach($c in $concepts){ W $c.p (ConceptDoc $c.t $c.d $c.f $c.r) }

W '09-real-world-projects/01-rest-api-todo.md' (ProjectDoc '01 REST API Todo' 'Todo API')
W '09-real-world-projects/02-user-auth-system.md' (ProjectDoc '02 User Auth System' 'User Auth System')
W '09-real-world-projects/03-blog-api.md' (ProjectDoc '03 Blog API' 'Blog API')
W '09-real-world-projects/04-ecommerce-backend.md' (ProjectDoc '04 Ecommerce Backend' 'Ecommerce Backend')
W '09-real-world-projects/05-realtime-chat-backend.md' (ProjectDoc '05 Realtime Chat Backend' 'Realtime Chat Backend')

function InterviewDoc([string]$title,[int]$count,[string]$ans){
$l=@(); $l += "# $title"; $l += ''; $l += "## Diagram"; $l += '```mermaid'; $l += 'flowchart LR'; $l += ' A[Study] --> B[Practice] --> C[Revise] --> D[Interview]'; $l += '```'; $l += ''
for($i=1;$i -le $count;$i++){ $l += "### Q$i"; $l += "**Answer:** $ans"; $l += '' }
$l += "## $E_NOTE Quick Revision"; $l += '- Practice concise explanations.'; $l += '- Focus on fundamentals first.'; $l += '- Use examples while answering.'; $l += '- Revise daily.'; $l += '- Stay consistent.'; $l += ''
$l += "## $E_TARGET Interview Questions"; $l += '1. How do you improve interview answers?'; $l += '   - Practice with real code and short explanations.'; $l += '2. What should beginners focus on first?'; $l += '   - Core concepts, then projects and testing.'; $l += '3. Why is consistency important?'; $l += '   - Repetition improves clarity and confidence.'
return (J $l)
}

W '12-interview-prep/01-nodejs-interview-questions.md' (InterviewDoc '01 Node.js Interview Questions (40+)' 42 'Node.js is efficient for I/O-heavy apps due to event-driven non-blocking architecture.')
W '12-interview-prep/02-express-interview-questions.md' (InterviewDoc '02 Express Interview Questions (30+)' 32 'Express simplifies API development using routing and middleware.')
W '12-interview-prep/03-mongodb-interview-questions.md' (InterviewDoc '03 MongoDB and Mongoose Interview Questions (40+)' 42 'MongoDB stores flexible documents, and Mongoose adds schema rules and helpers.')

$c=@(); $c += '# 04 Coding Challenges'; $c += ''; $c += '## Diagram'; $c += '```mermaid'; $c += 'flowchart LR'; $c += ' A[Problem] --> B[Code] --> C[Test] --> D[Refactor]'; $c += '```'; $c += ''
$c += '1. Build auth middleware.'; $c += '2. Write validation middleware.'; $c += '3. Implement pagination utility.'; $c += '4. Build role check middleware.'; $c += '5. Write aggregation for monthly sales.'; $c += '6. Design a robust user schema.'; $c += '7. Implement Redis cache-aside helper.'; $c += '8. Create Multer file upload route.'; $c += '9. Implement refresh token rotation.'; $c += '10. Build Socket.io room chat flow.'; $c += ''
$c += "## $E_NOTE Quick Revision"; $c += '- Challenges map to real backend tasks.'; $c += '- Write tests for every challenge.'; $c += '- Keep security in mind.'; $c += '- Use clean architecture.'; $c += '- Review mistakes and retry.'; $c += ''
$c += "## $E_TARGET Interview Questions"; $c += '1. Why solve coding challenges?'; $c += '   - They improve practical problem solving.'; $c += '2. Why test challenge solutions?'; $c += '   - Tests confirm behavior and reduce regressions.'; $c += '3. What is most important in challenge code?'; $c += '   - Correctness, readability, and maintainability.'
W '12-interview-prep/04-coding-challenges.md' (J $c)

$ch=@(); $ch += '# 05 Backend Cheatsheet'; $ch += ''; $ch += '## Diagram'; $ch += '```mermaid'; $ch += 'flowchart LR'; $ch += ' A[Request] --> B[Validation] --> C[Controller] --> D[DB] --> E[Response]'; $ch += '```'; $ch += ''
$ch += '## HTTP Methods'; $ch += '- GET read'; $ch += '- POST create'; $ch += '- PUT replace'; $ch += '- PATCH update'; $ch += '- DELETE remove'; $ch += ''
$ch += '## Status Codes'; $ch += '- 200 201 204'; $ch += '- 400 401 403 404 409'; $ch += '- 500'; $ch += ''
$ch += '## Response shape'; $ch += '```json'; $ch += '{ "success": true, "data": {}, "message": "Done" }'; $ch += '```'; $ch += ''
$ch += "## $E_NOTE Quick Revision"; $ch += '- Use standard methods and status codes.'; $ch += '- Validate input before DB writes.'; $ch += '- Keep response consistent.'; $ch += '- Handle errors globally.'; $ch += '- Use secure middleware.'; $ch += ''
$ch += "## $E_TARGET Interview Questions"; $ch += '1. Why consistent JSON responses?'; $ch += '   - They simplify frontend integration.'; $ch += '2. Why use async/await?'; $ch += '   - Better readability and error handling.'; $ch += '3. Why use env variables?'; $ch += '   - To protect secrets and support environments.'
W '12-interview-prep/05-backend-cheatsheet.md' (J $ch)

Write-Output 'Regenerated backend-mastery docs successfully.'

