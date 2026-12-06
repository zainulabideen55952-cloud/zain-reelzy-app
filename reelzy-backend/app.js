require('dotenv').config();
const express = require('express');
const helmet = require('helmet');
const cors = require('cors');
const routes = require('./src/routes/router');
const { connectDB } = require('./src/config/database');

const app = express();

app.use(helmet());
app.use(cors()); 
app.use(express.json({ limit: '10mb' }));
app.use(express.urlencoded({ extended: true, limit: '10mb' }));

const requiredEnvVars = [  
    'AWS_ACCESS_KEY_ID',
    'AWS_SECRET_ACCESS_KEY',
    'AWS_REGION',
    'AWS_S3_BUCKET',
    'MONGODB_URI'
];

for (const envVar of requiredEnvVars) {
    if (!process.env[envVar]) {
        console.error(`Error env not set ${envVar}`);
        process.exit(1);
    }
}


connectDB();

app.get('/health', (req, res) => {
    const databaseReady = require('mongoose').connection.readyState === 1;
    res.status(databaseReady ? 200 : 503).json({
        success: databaseReady,
        service: 'VYRO API',
        database: databaseReady ? 'connected' : 'disconnected',
        timestamp: new Date().toISOString(),
    });
});

app.use('/', routes);

module.exports = app;