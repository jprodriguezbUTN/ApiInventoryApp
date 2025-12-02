import pool from './db.js';
import bcrypt from 'bcrypt';

export const getAll = async () => {
  const [rows] = await pool.execute('SELECT id, name, email, role FROM users ORDER BY id DESC');
  return rows;
};

export const getById = async (id) => {
  const [rows] = await pool.execute('SELECT id, name, email, role FROM users WHERE id = ?', [id]);
  return rows[0];
};

export const create = async (user) => {
  const { name, email, role, password } = user;
  if (!name || !email || !username || !password)
    throw new Error('Faltan datos del usuario');

  const hashedPassword = await bcrypt.hash(password, 10);
  const [result] = await pool.execute(
    'INSERT INTO users (name, email, username, password) VALUES (?, ?, ?, ?)',
    [name, email, role, hashedPassword]
  );
  return getById(result.insertId);
};

export const validateCredentials = async (email, password) => {
  console.log(await bcrypt.hash(password, 10));
  const [rows] = await pool.execute('SELECT * FROM users WHERE email = ?', [email]);
  if (rows.length === 0) return null;
  const user = rows[0];
  const valid = await bcrypt.compare(password, user.password);
  console.log("Pass",password, "Pass",user.password);
  if (!valid) return null;
  delete user.password;
  return user;
};

export const deleteById = async (id) => {
  const [result] = await pool.execute('DELETE FROM users WHERE id = ?', [id]);
  if (result.affectedRows === 0) throw new Error('User not found');
  return { message: 'User deleted successfully' };
};
