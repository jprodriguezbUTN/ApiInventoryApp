-- ===============================================
-- Crear la base de datos
-- ===============================================
CREATE DATABASE IF NOT EXISTS `InventoryApp`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `InventoryApp`;

-- ===============================================
-- Tabla de usuarios
-- ===============================================
CREATE TABLE IF NOT EXISTS `users` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `email` VARCHAR(150) NOT NULL,
  `password` VARCHAR(255) NOT NULL,
  `role` ENUM('admin', 'user') NOT NULL DEFAULT 'user',
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_users_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


-- ===============================================
-- Tabla de categorías
-- ===============================================
CREATE TABLE IF NOT EXISTS `categories` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` TEXT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


-- ===============================================
-- Tabla de productos
-- ===============================================
CREATE TABLE IF NOT EXISTS `products` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(150) NOT NULL,
  `description` TEXT NULL,
  `sku` VARCHAR(50) NULL,
  `price` DECIMAL(10,2) NOT NULL,
  `stock` INT NOT NULL DEFAULT 0,
  `category_id` INT UNSIGNED NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_products_category_id` (`category_id`),
  CONSTRAINT `fk_products_category`
    FOREIGN KEY (`category_id`)
    REFERENCES `categories` (`id`)
    ON UPDATE CASCADE
    ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


-- ===============================================
-- Tabla de movimientos de inventario
-- ===============================================
CREATE TABLE IF NOT EXISTS `inventory_movements` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `product_id` INT UNSIGNED NOT NULL,
  `user_id` INT UNSIGNED NULL,
  `movement_type` ENUM('IN', 'OUT', 'ADJUST') NOT NULL,
  `quantity` INT NOT NULL,
  `reason` VARCHAR(255) NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_movements_product_id` (`product_id`),
  KEY `idx_movements_user_id` (`user_id`),
  CONSTRAINT `fk_movements_product`
    FOREIGN KEY (`product_id`)
    REFERENCES `products` (`id`)
    ON UPDATE CASCADE
    ON DELETE CASCADE,
  CONSTRAINT `fk_movements_user`
    FOREIGN KEY (`user_id`)
    REFERENCES `users` (`id`)
    ON UPDATE CASCADE
    ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;



-- ===============================================
-- DATOS DE PRUEBA
-- ===============================================

-- Usuario admin (password: Admin123!)
INSERT INTO `users` (`name`, `email`, `password`, `role`)
VALUES 
('Administrador', 'admin@inventoryapp.com', '$2b$10$ONgQC.hUwAB0l3IpHgwbAuE7Q3BvewZ0z1KQB1wgq3GdLyuRPoNLW', 'admin');


-- Categorías de prueba
INSERT INTO `categories` (`name`, `description`)
VALUES
('Electrónica', 'Dispositivos electrónicos de consumo'),
('Accesorios', 'Accesorios para computadoras y móviles');


-- Productos de prueba
INSERT INTO `products` (`name`, `description`, `sku`, `price`, `stock`, `category_id`)
VALUES
('Teclado Mecánico RGB', 'Teclado para gaming con retroiluminación RGB', 'TEC-001', 25000.00, 10, 1),
('Mouse Inalámbrico', 'Mouse inalámbrico recargable', 'MOU-010', 15000.00, 20, 2),
('Audífonos Bluetooth', 'Auriculares inalámbricos con cancelación de ruido', 'AUD-050', 32000.00, 5, 1);


-- Movimientos iniciales
INSERT INTO `inventory_movements` (`product_id`, `user_id`, `movement_type`, `quantity`, `reason`)
VALUES
(1, 1, 'IN', 10, 'Carga inicial de inventario'),
(2, 1, 'IN', 20, 'Carga inicial de inventario'),
(3, 1, 'IN', 5, 'Carga inicial de inventario');
