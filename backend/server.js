
const express = require('express');
const mongoose = require('mongoose');
const cors = require('cors');


const app = express(); 


const HOST = '0.0.0.0'; 
const PORT = 3000;



const MONGO_URI = 'mongodb://localhost:27017/YourDatabaseName'; 

app.use(cors());

app.use(express.json()); 


mongoose.connect(MONGO_URI)
  .then(() => console.log('✅ Connected to MongoDB successfully!'))
  .catch(err => console.error('❌ MongoDB connection error:', err));


const authRoutes = require('./routes/auth');
app.use('/api', authRoutes); 

app.listen(PORT, HOST, () => { 
  console.log(`Server running on http://${HOST}:${PORT}`);
});