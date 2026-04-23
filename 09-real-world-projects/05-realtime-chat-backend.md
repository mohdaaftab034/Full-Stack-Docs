# 05 Realtime Chat Backend

You just built your first API!

## 1. Project overview
We build a complete Realtime Chat Backend backend with authentication, CRUD, validation, and clean structure. Don't worry, this will make sense!

## 2. Features
- Authentication with JWT
- CRUD operations
- Input validation
- Protected routes
- Consistent JSON response

## 3. Full folder structure
```txt
src/
+-- config/
+-- controllers/
+-- middleware/
+-- models/
+-- routes/
+-- services/
+-- utils/
+-- app.js
+-- server.js
```

## 4. Database schema design
```mermaid
erDiagram
 USER ||--o{ ITEM : owns
 USER { string email string password string role }
 ITEM { string title string status string userId }
```

## 5. API endpoints table
| Method | Route | Description | Auth Required |
|---|---|---|---|
| POST | /api/v1/auth/register | Register user | No |
| POST | /api/v1/auth/login | Login user | No |
| GET | /api/v1/items | List items | Yes |
| POST | /api/v1/items | Create item | Yes |
| PATCH | /api/v1/items/:id | Update item | Yes |
| DELETE | /api/v1/items/:id | Delete item | Yes |

## 6. Complete working code
```js
// server.js
import 'dotenv/config';
import express from 'express';
import mongoose from 'mongoose';
import jwt from 'jsonwebtoken';
import bcrypt from 'bcryptjs';
const app = express();
app.use(express.json());
const userSchema = new mongoose.Schema({ email: String, password: String, role: { type: String, default: 'user' } });
const itemSchema = new mongoose.Schema({ title: String, status: { type: String, default: 'pending' }, userId: mongoose.Schema.Types.ObjectId });
userSchema.pre('save', async function(next){ if(!this.isModified('password')) return next(); this.password = await bcrypt.hash(this.password, 10); next(); });
userSchema.methods.comparePassword = async function(p){ return bcrypt.compare(p, this.password); };
const User = mongoose.model('User', userSchema);
const Item = mongoose.model('Item', itemSchema);
function protect(req,res,next){ try{ const h=req.headers.authorization||''; const t=h.startsWith('Bearer ')?h.split(' ')[1]:null; if(!t) return res.status(401).json({success:false,data:null,message:'Token required'}); req.user=jwt.verify(t, process.env.JWT_SECRET); next(); }catch(e){ return res.status(401).json({success:false,data:null,message:'Invalid token'});} }
app.post('/api/v1/auth/register', async (req,res)=>{ try{ const {email,password}=req.body; if(!email||!password) return res.status(400).json({success:false,data:null,message:'Email and password required'}); const ex=await User.findOne({email}); if(ex) return res.status(409).json({success:false,data:null,message:'Email already in use'}); const user=await User.create({email,password}); return res.status(201).json({success:true,data:{id:user._id,email:user.email,role:user.role},message:'User registered'});}catch(e){ return res.status(500).json({success:false,data:null,message:'Registration failed'});} });
app.post('/api/v1/auth/login', async (req,res)=>{ try{ const {email,password}=req.body; if(!email||!password) return res.status(400).json({success:false,data:null,message:'Email and password required'}); const user=await User.findOne({email}); if(!user) return res.status(401).json({success:false,data:null,message:'Invalid credentials'}); const ok=await user.comparePassword(password); if(!ok) return res.status(401).json({success:false,data:null,message:'Invalid credentials'}); const token=jwt.sign({userId:user._id,role:user.role}, process.env.JWT_SECRET, {expiresIn:'1d'}); return res.status(200).json({success:true,data:{token},message:'Login successful'});}catch(e){ return res.status(500).json({success:false,data:null,message:'Login failed'});} });
app.get('/api/v1/items', protect, async (req,res)=>{ try{ const data=await Item.find({userId:req.user.userId}); return res.status(200).json({success:true,data,message:'Items fetched'});}catch(e){ return res.status(500).json({success:false,data:null,message:'Fetch failed'});} });
app.post('/api/v1/items', protect, async (req,res)=>{ try{ const {title}=req.body; if(!title) return res.status(400).json({success:false,data:null,message:'Title required'}); const data=await Item.create({title,userId:req.user.userId}); return res.status(201).json({success:true,data,message:'Item created'});}catch(e){ return res.status(500).json({success:false,data:null,message:'Create failed'});} });
app.patch('/api/v1/items/:id', protect, async (req,res)=>{ try{ const {id}=req.params; const {title,status}=req.body; const data=await Item.findOneAndUpdate({_id:id,userId:req.user.userId},{title,status},{new:true,runValidators:true}); if(!data) return res.status(404).json({success:false,data:null,message:'Item not found'}); return res.status(200).json({success:true,data,message:'Item updated'});}catch(e){ return res.status(500).json({success:false,data:null,message:'Update failed'});} });
app.delete('/api/v1/items/:id', protect, async (req,res)=>{ try{ const {id}=req.params; const data=await Item.findOneAndDelete({_id:id,userId:req.user.userId}); if(!data) return res.status(404).json({success:false,data:null,message:'Item not found'}); return res.status(200).json({success:true,data,message:'Item deleted'});}catch(e){ return res.status(500).json({success:false,data:null,message:'Delete failed'});} });
const PORT=process.env.PORT||5000;
mongoose.connect(process.env.MONGODB_URI).then(()=>app.listen(PORT,()=>console.log(`Server running on http://localhost:${PORT}`)));
```

## 7. How to run locally
1. npm install
2. Create .env with MONGODB_URI and JWT_SECRET
3. npm run dev
4. Test in Postman

## 8. How to extend further
- Add refresh token rotation
- Add email verification
- Add tests with Jest and Supertest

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
1. Why split code into routes/controllers/models?
   - Better readability and maintainability.
2. Why hash passwords?
   - To avoid storing plain passwords.
3. Why validate input before DB writes?
   - To prevent bad data and improve reliability.

