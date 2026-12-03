USE db_imens;
-- Existencias por sucursal.
SELECT s.nombre_sucursal, m.codigo_material, m.nombre_material, i.stock_actual, m.stock_minimo
FROM INVENTARIO i JOIN SUCURSALES s ON s.id_sucursal = i.id_sucursal
JOIN MATERIALES m ON m.id_material = i.id_material;
-- Materiales por debajo del mínimo.
SELECT m.nombre_material, s.nombre_sucursal, i.stock_actual, m.stock_minimo
FROM INVENTARIO i JOIN MATERIALES m ON m.id_material = i.id_material
JOIN SUCURSALES s ON s.id_sucursal = i.id_sucursal WHERE i.stock_actual < m.stock_minimo;
-- Resumen de movimientos por fecha y tipo.
SELECT DATE(fecha_hora) AS fecha, tipo_movimiento, SUM(cantidad) AS total
FROM MOVIMIENTOS_INVENTARIO GROUP BY DATE(fecha_hora), tipo_movimiento ORDER BY fecha;
-- Alertas pendientes.
SELECT a.id_alerta, m.nombre_material, a.mensaje FROM ALERTAS_STOCK_BAJO a
JOIN MATERIALES m ON m.id_material = a.id_material WHERE a.estado = 'Pendiente';
