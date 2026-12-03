# Manual de uso — IMENS (base de datos)

## 1. Preparar el entorno

Instale MySQL y disponga de una instancia de prueba vacía. Abra `sql/schema.sql` y ejecútelo. Se crea la base de datos `db_imens` con seis tablas. No vuelva a ejecutar el script sobre una instalación existente sin revisar los objetos creados.

## 2. Cargar información de ejemplo

Ejecute `sql/demo.sql` una sola vez sobre el esquema vacío. Se crea una sucursal, un usuario, un material, un registro de inventario con ocho unidades, una entrada de 20 unidades, una salida de 12 y una alerta porque el mínimo de prueba es 10.

## 3. Consultar información

Ejecute `sql/consultas.sql`. La primera consulta muestra la existencia por material y sucursal, la segunda los materiales por debajo del mínimo, la tercera el total de movimientos por fecha y tipo y la cuarta las alertas pendientes. Los resultados esperados son ocho unidades, una alerta y dos tipos de movimiento con cantidades 20 y 12.

## 4. Alcance de la demostración

Los scripts de ejemplo no constituyen una aplicación de inventario. En el esquema recuperado, registrar un movimiento no actualiza automáticamente el stock; corresponde a la aplicación o a una transacción implementada más adelante. Tampoco se crean alertas de forma automática ni se controlan los permisos de usuarios desde una interfaz. No utilice estos scripts para manejar existencias reales sin completar y probar esas funciones.

No se incluye el documento académico completo; se conserva su script SQL y se adaptó el contenido necesario para utilizarlo.

## Ejemplo de comprobación

La demostración contiene 8 unidades, mínimo 10, entrada de 20 y salida de 12. Las consultas deben mostrar una alerta pendiente.

Para requisitos y comandos de ejecución consulte el [README](../README.md). Para conocer los límites de las pruebas consulte [Pruebas](PRUEBAS.md).
