import 'dotenv/config';
import express from 'express';
import cors from 'cors';

import pool from './services/db.js';
import usersRoutes from './routes/usersRoutes.js';
import productsRoutes from './routes/tasksRoutes.js';
import authRoutes from './routes/authRoutes.js';
import { verifyToken } from './middlewares/authMiddleware.js';
import { allowRoles } from './middlewares/roleMiddleware.js';

const app = express();
const PORT = 4000;

app.use(cors({ origin: process.env.CORS_ORIGIN }));
app.use(express.json());

// Rutas públicas
app.use('/api/auth', authRoutes);

// Rutas protegidas
app.use('/api/users',verifyToken,allowRoles('admin'), usersRoutes);
app.use('/api/tasks', verifyToken, tasksRoutes);

app.listen(PORT, () => {
  console.log(`Servidor backend corriendo en http://localhost:${PORT}`);
});
