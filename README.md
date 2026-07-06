# Online Exam Portal - Fixed Version

## All Errors Fixed ✅

### Fixed Issues:
1. ✅ Login/Register "Failed to fetch" error - Added proper CORS and error handling
2. ✅ Result.jsx React Hook warnings - Added useCallback and proper dependencies
3. ✅ Exam.jsx React Hook warnings - Added useCallback and proper dependencies
4. ✅ Missing error messages - Added user-friendly error displays
5. ✅ Server configuration - Added .env file and improved CORS
6. ✅ Missing start scripts - Added to server package.json

## Quick Start (Easiest Method)

### Option 1: Use the Batch Script (Windows)
1. Make sure MongoDB is installed and running
2. Double-click `start.bat` in the project root
3. Wait for both servers to start
4. Open browser to http://localhost:5173

### Option 2: Manual Start

#### Step 1: Install Dependencies
```bash
# In project root
cd server
npm install
cd ../client
npm install
```

#### Step 2: Start MongoDB
Make sure MongoDB is running:
```bash
mongod
```

#### Step 3: Start Backend (Terminal 1)
```bash
cd server
npm start
```
You should see: "Server started on port 5000" and "MongoDB Connected"

#### Step 4: Start Frontend (Terminal 2)
```bash
cd client
npm run dev
```
You should see: "Local: http://localhost:5173"

#### Step 5: Open Application
Open your browser and go to: http://localhost:5173

## Testing the Application

### Register a New User
1. Click "Register" on the login page
2. Enter name, email, password
3. Select role (Student or Admin)
4. Click Register

### Login
1. Enter your email and password
2. Click Login

### Admin Features
- Add exam questions
- View all questions

### Student Features
- Take exams
- View results

## Troubleshooting

### "Failed to fetch" Error
**Cause**: Backend server is not running
**Solution**: 
1. Open a terminal in the `server` folder
2. Run `npm start`
3. Make sure you see "Server started on port 5000"

### "Cannot connect to server" Error
**Cause**: Backend is not accessible
**Solution**:
1. Check if backend is running on port 5000
2. Check if MongoDB is running
3. Check the terminal for error messages

### MongoDB Connection Error
**Cause**: MongoDB is not running
**Solution**:
1. Start MongoDB: `mongod`
2. Or install MongoDB if not installed
3. Check if MongoDB is running on port 27017

### Port Already in Use
**Backend (5000)**:
- Change PORT in `server/.env`

**Frontend (5173)**:
- Vite will automatically suggest another port

## Project Structure
```
online xam/
├── client/              # React frontend
│   ├── src/
│   │   ├── components/  # Navbar component
│   │   ├── pages/       # Auth, Home, Exam, Result pages
│   │   ├── App.jsx      # Main app component
│   │   └── main.jsx     # Entry point
│   └── package.json
├── server/              # Express backend
│   ├── middleware/      # Auth middleware
│   ├── models/          # MongoDB models
│   ├── routes/          # API routes
│   ├── index.js         # Server entry point
│   ├── .env             # Environment variables
│   └── package.json
├── start.bat            # Windows startup script
└── package.json         # Root package.json

```

## Environment Variables

The `.env` file in the server folder contains:
```
MONGO_URI=mongodb://localhost:27017/online-exam-portal
JWT_SECRET=your_jwt_secret_key_here_change_in_production
PORT=5000
```

## API Endpoints

### Authentication
- POST `/api/auth/register` - Register new user
- POST `/api/auth/login` - Login user

### Exam
- GET `/api/exam/questions` - Get all questions
- POST `/api/exam/questions` - Add question (Admin only)
- POST `/api/exam/submit` - Submit exam answers
- GET `/api/exam/results` - Get user results

## Technologies Used

### Frontend
- React 18
- React Router DOM
- Vite

### Backend
- Node.js
- Express
- MongoDB
- Mongoose
- JWT for authentication
- bcryptjs for password hashing

## Support

If you encounter any issues:
1. Check that MongoDB is running
2. Check that both servers are running
3. Check the terminal for error messages
4. Clear browser cache and localStorage
5. Restart both servers
