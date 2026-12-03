# Documentación técnica — IMENS — Diseño de base de datos para inventario

## Propósito y alcance

Modelo relacional para inventario distribuido entre sucursales.

## Arquitectura y organización

SUCURSALES y MATERIALES identifican ubicaciones y productos. INVENTARIO relaciona ambos con una combinación única. USUARIOS identifica responsables; MOVIMIENTOS_INVENTARIO registra operaciones y ALERTAS_STOCK_BAJO registra avisos.

## Flujo de ejecución

Crear esquema → cargar datos ficticios → consultar existencias, movimientos y alertas.

## Conceptos aplicados

Llaves primarias y foráneas, unicidad, índices, JOIN y agregación.

## Ejemplo para revisar el comportamiento

La demostración contiene 8 unidades, mínimo 10, entrada de 20 y salida de 12. Las consultas deben mostrar una alerta pendiente.

## Límites y verificación

Revisión estática; ejecución MySQL pendiente. No incluye aplicación ni automatización de stock.

Para ejecutar el proyecto consulte el [manual](MANUAL.md) y el [README](../README.md).
