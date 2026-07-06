# Setup Instructions

## Prerequisites
- Node.js installed
- MongoDB installed and running

## Steps to Run the Application

### 1. Start MongoDB
Make sure MongoDB is running on your system:
```bash
mongod
```

### 2. Start the Backend Server
Open a terminal in the project root and run:
```bash
cd server
npm install
npm start
```

The server should start on http://localhost:5000

### 3. Start the Frontend Client
Open another terminal in the project root and run:
```bash
cd client
npm install
npm run dev
```

The client should start on http://localhost:5173

### 4. Access the Application
Open your browser and go to: http://localhost:5173

## Troubleshooting

### "Failed to fetch" Error
This means the backend server is not running. Make sure:
1. MongoDB is running
2. Backend server is running on port 5000
3. Check the terminal for any error messages

### MongoDB Connection Error
If you see MongoDB connection errors:
1. Ensure MongoDB is installed and running
2. Check if MongoDB is running on the default port 27017
3. You can create a `.env` file in the server folder with:
   ```
   MONGO_URI=mongodb://localhost:27017/online-exam-portal
   JWT_SECRET=your_secret_key_here
   ```

### Port Already in Use
If port 5000 or 5173 is already in use:
- For backend: Change PORT in server/.env
- For frontend: Vite will automatically suggest another port
