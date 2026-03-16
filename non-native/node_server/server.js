const express = require('express');
const http = require('http');
const { Server } = require('socket.io');

const cocktailRoutes = require('./routes/cocktailRoutes');
const ingredientRoutes = require('./routes/ingredientRoutes');

require('dotenv').config();

const app = express();
const server = http.createServer(app);
const io = new Server(server, {
  cors: {
    origin: '*',
    methods: ["GET", "POST"],
  },
});

const PORT = process.env.PORT || 3000;

app.use(express.json());

app.use('/cocktails', cocktailRoutes(io));
app.use('/ingredients', ingredientRoutes(io));

app.use('/test', ((req, res) => { res.send('test') }));

io.on('connection', (socket) => {
  console.log('Client connected:', socket.id);
  socket.on('disconnect', () => {
    console.log('Client disconnected:', socket.id);
  });
});

server.listen(PORT, () => {
  console.log(`Server is running on http://localhost:${PORT}`);
})