// routes/productsRoutes.js
import express from 'express';
import * as productsService from '../services/productsService.js';
import { verifyToken } from '../middlewares/authMiddleware.js';
import { allowRoles } from '../middlewares/roleMiddleware.js';
const router = express.Router();

router.post('/',verifyToken, allowRoles('admin'), async (req, res) => {
    try {
      const { name, price, stock, category } = req.body;

      if (!name || price === undefined || stock === undefined || !category) {
        return res.status(400).json({
          error: 'Faltan datos obligatorios del producto (name, price, stock, category)',
        });
      }

      const priceNumber = Number(price);
      const stockNumber = Number(stock);

      if (Number.isNaN(priceNumber) || Number.isNaN(stockNumber)) {
        return res.status(400).json({
          error: 'Los campos "price" y "stock" deben ser numéricos',
        });
      }

      const newProduct = await productsService.create({
        name,
        price: priceNumber,
        stock: stockNumber,
        category,
      });

      res.status(201).json(newProduct);
    } catch (err) {
      console.error('Error al crear producto:', err);

      if (err.message && err.message.startsWith('Faltan datos')) {
        return res.status(400).json({ error: err.message });
      }

      if (err.message && err.message.includes('numéricos')) {
        return res.status(400).json({ error: err.message });
      }

      res.status(500).json({ error: 'Error al crear producto' });
    }
  }
);


router.get('/', async (req, res) => {
  try {
    const products = await productsService.getAll();
    res.json(products);
  } catch (err) {
    console.error('Error al obtener productos:', err);
    res.status(500).json({ error: 'Error en la base de datos' });
  }
});


export default router;
