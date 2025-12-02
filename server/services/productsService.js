import pool from './db.js';

export const getAll = async () => {
  const [rows] = await pool.execute(
    'SELECT id, name,description, sku, price, stock, category_id FROM products ORDER BY id DESC'
  );
  return rows;
};

export const create = async (product) => {
  const { name, price, stock, category } = product;

  if (!name || price === undefined || stock === undefined || !category) {
    throw new Error('Faltan datos obligatorios del producto');
  }

  const priceNumber = Number(price);
  const stockNumber = Number(stock);

  if (Number.isNaN(priceNumber) || Number.isNaN(stockNumber)) {
    throw new Error('Precio y stock deben ser numéricos');
  }

  const [result] = await pool.execute(
    'INSERT INTO products (name, price, stock, category_id) VALUES (?, ?, ?, ?)',
    [name, priceNumber, stockNumber, category]
  );

  const [rows] = await pool.execute(
    'SELECT id, name, price, stock, category FROM products WHERE id = ?',
    [result.insertId]
  );

  return rows[0];
};