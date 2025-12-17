const express = require('express');
const app = express();

app.use(express.json());

// Health check endpoint
app.get('/health', (req, res) => {
    res.json({ 
        status: 'ok',
        timestamp: new Date().toISOString(),
        uptime: process.uptime()
    });
});

// Mock data endpoint
app.get('/api/v1/users', (req, res) => {
    res.json([
        { id: 1, name: 'Alice', role: 'DevOps Engineer' },
        { id: 2, name: 'Bob', role: 'Developer' },
        { id: 3, name: 'Charlie', role: 'Manager' }
    ]);
});

module.exports = app;
