# IMENS — Diseño de base de datos para inventario

> SQL · MySQL

**Propósito:** Modelo relacional para inventario distribuido entre sucursales.

## Funcionamiento general

Crear esquema → cargar datos ficticios → consultar existencias, movimientos y alertas.

## Conocimientos aplicados

Llaves primarias y foráneas, unicidad, índices, JOIN y agregación.

## Ejemplo de uso

La demostración contiene 8 unidades, mínimo 10, entrada de 20 y salida de 12. Las consultas deben mostrar una alerta pendiente.

## Descripción y alcance del proyecto

Este trabajo universitario consiste en el diseño de una base de datos para llevar el control de materiales e inventario en diferentes sucursales. La idea es que se pueda saber qué materiales hay, dónde se encuentran, cuáles fueron las entradas y salidas y qué materiales necesitan reponerse.

La base de datos cuenta con tablas para sucursales, usuarios, materiales, inventario, movimientos y alertas de stock bajo. Se utilizaron llaves primarias, llaves foráneas, restricciones de unicidad e índices para organizar la información y facilitar las consultas.

## Contenido

- `sql/schema.sql`: script recuperado del documento HU9 de diseño de base de datos (MySQL).
- `sql/demo.sql`: datos ficticios añadidos para demostrar el esquema.
- `sql/consultas.sql`: consultas de ejemplo añadidas para mostrar existencias, alertas y movimientos.
- [Manual de uso](docs/MANUAL.md).

## Cómo utilizarlo

Se ocupa MySQL o un entorno compatible. Abra una base de datos de prueba vacía y ejecute en este orden:

```bash
mysql -u root -p < sql/schema.sql
mysql -u root -p < sql/demo.sql
mysql -u root -p < sql/consultas.sql
```

También se pueden ejecutar los scripts desde MySQL Workbench. Utilice una instancia de pruebas: el script crea `db_imens` y las tablas. No ejecute en una base de datos que contenga información real.

## Estado

Lo recuperado es el diseño y el script SQL, no el código de una aplicación completa. No se incluyen frontend, backend, autenticación ni automatización de inventario y alertas. Los movimientos y alertas de demostración se insertan expresamente; no se generan automáticamente. El esquema debe probarse en MySQL antes de considerarlo listo para producción. Los ejemplos de consulta y datos se añadieron durante la preparación del portafolio y se distinguen del trabajo recuperado.

La revisión comprobó de forma estática las seis tablas y sus referencias. No había un servidor MySQL disponible en el entorno para ejecutar los scripts.

## Documentación complementaria

- [Manual de usuario](docs/MANUAL.md)
- [Documentación técnica](docs/DOCUMENTACION_TECNICA.md)
- [Pruebas y limitaciones](docs/PRUEBAS.md)

**Estado de verificación:** Revisión estática; ejecución MySQL pendiente. No incluye aplicación ni automatización de stock.
