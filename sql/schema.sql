-- Esquema relacional de IMENS: catálogos, existencias por sucursal, movimientos y alertas.
-- Las operaciones de inventario no se automatizan mediante este esquema.
CREATE DATABASE IF NOT EXISTS db_imens;
USE db_imens;
CREATE TABLE SUCURSALES (
 id_sucursal INT AUTO_INCREMENT PRIMARY KEY,
 nombre_sucursal VARCHAR(100) NOT NULL,
 ubicacion VARCHAR(150),
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE USUARIOS (
 id_usuario INT AUTO_INCREMENT PRIMARY KEY,
 id_sucursal INT NOT NULL,
 nombre VARCHAR(100) NOT NULL,
 rol_acceso VARCHAR(50) NOT NULL,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY (id_sucursal) REFERENCES SUCURSALES(id_sucursal)
);
CREATE TABLE MATERIALES (
 id_material INT AUTO_INCREMENT PRIMARY KEY,
 codigo_material VARCHAR(50) NOT NULL UNIQUE,
 nombre_material VARCHAR(100) NOT NULL,
 descripcion TEXT,
 unidad_medida VARCHAR(50) NOT NULL,
 stock_minimo INT NOT NULL,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE INVENTARIO (
 id_inventario INT AUTO_INCREMENT PRIMARY KEY,
 id_material INT NOT NULL,
 id_sucursal INT NOT NULL,
 stock_actual INT NOT NULL DEFAULT 0,
 fecha_actualizacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY (id_material) REFERENCES MATERIALES(id_material),
 FOREIGN KEY (id_sucursal) REFERENCES SUCURSALES(id_sucursal),
 UNIQUE (id_material, id_sucursal)
);
CREATE TABLE MOVIMIENTOS_INVENTARIO (
 id_movimiento INT AUTO_INCREMENT PRIMARY KEY,
 id_material INT NOT NULL,
 id_sucursal INT NOT NULL,
 id_usuario INT NOT NULL,
 tipo_movimiento ENUM('Entrada', 'Salida') NOT NULL,
 cantidad INT NOT NULL,
 fecha_hora TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 observacion TEXT,
 FOREIGN KEY (id_material) REFERENCES MATERIALES(id_material),
 FOREIGN KEY (id_sucursal) REFERENCES SUCURSALES(id_sucursal),
 FOREIGN KEY (id_usuario) REFERENCES USUARIOS(id_usuario)
);
CREATE TABLE ALERTAS_STOCK_BAJO (
 id_alerta INT AUTO_INCREMENT PRIMARY KEY,
 id_material INT NOT NULL,
 id_sucursal INT NOT NULL,
 fecha_generacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 estado ENUM('Pendiente', 'Revisada') NOT NULL DEFAULT 'Pendiente',
 mensaje TEXT,
 FOREIGN KEY (id_material) REFERENCES MATERIALES(id_material),
 FOREIGN KEY (id_sucursal) REFERENCES SUCURSALES(id_sucursal)
);
CREATE INDEX idx_movimientos_fecha ON MOVIMIENTOS_INVENTARIO(fecha_hora);
CREATE INDEX idx_movimientos_material ON MOVIMIENTOS_INVENTARIO(id_material);
CREATE INDEX idx_movimientos_sucursal ON MOVIMIENTOS_INVENTARIO(id_sucursal);
CREATE INDEX idx_alertas_estado ON ALERTAS_STOCK_BAJO(estado);
