const app = require('./app');
const mongoose = require('mongoose');
const { initSocket } = require('./src/socket/socket');

const dotenv = require('dotenv');
dotenv.config();
const { Server } = require('socket.io');

const http = require('http');

const server = http.createServer(app);


const io = new Server(server, {
    cors: {
        origin: '*',
        methods: ['GET', 'POST'],
    }
});


initSocket(io);

const PORT = process.env.PORT || 3000;



let isShuttingDown = false;

const gracefulShutdown = (signal) => {
    if (isShuttingDown) return;
    isShuttingDown = true;
    console.log(`Received ${signal}; shutting down gracefully`);

    server.close(async (serverError) => {
        if (serverError) {
            console.error('HTTP server shutdown error:', serverError);
            process.exitCode = 1;
        }

        try {
            await mongoose.connection.close(false);
            console.log('MongoDB connection closed');
        } catch (databaseError) {
            console.error('MongoDB shutdown error:', databaseError);
            process.exitCode = 1;
        }

        process.exit(process.exitCode || 0);
    });
};

process.on('SIGTERM', () => gracefulShutdown('SIGTERM'));
process.on('SIGINT', () => gracefulShutdown('SIGINT'));


async function startServer() {
    try {
         server.listen(PORT, () => {
            console.log(`
 Server running on http://localhost:${PORT}

  `);
        });
        
        global.server = server;
        
    } catch (error) {
        console.error('Failed to start server:', error);
        process.exit(1);
    }
}

startServer();