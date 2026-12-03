-- Ejemplo añadido para el portafolio. Ejecutar una sola vez en una BD vacía de prueba.
USE db_imens;
START TRANSACTION;
INSERT INTO SUCURSALES (id_sucursal, nombre_sucursal, ubicacion) VALUES (1, 'Bodega Demo', 'Ubicación ficticia');
INSERT INTO USUARIOS (id_usuario, id_sucursal, nombre, rol_acceso) VALUES (1, 1, 'Usuario Demo', 'Operador');
INSERT INTO MATERIALES (id_material, codigo_material, nombre_material, unidad_medida, stock_minimo) VALUES (1, 'MAT-DEMO-01', 'Material de ejemplo', 'unidad', 10);
INSERT INTO INVENTARIO (id_material, id_sucursal, stock_actual) VALUES (1, 1, 8);
INSERT INTO MOVIMIENTOS_INVENTARIO (id_material, id_sucursal, id_usuario, tipo_movimiento, cantidad, observacion) VALUES (1, 1, 1, 'Entrada', 20, 'Entrada ficticia'), (1, 1, 1, 'Salida', 12, 'Salida ficticia');
INSERT INTO ALERTAS_STOCK_BAJO (id_material, id_sucursal, mensaje) VALUES (1, 1, 'Existencias de ejemplo por debajo del mínimo');
COMMIT;
