# Memoria, garbage collector y limpieza

[Español](MEMORIA.md) · [English](MEMORY.en.md)

## Qué queremos enseñar

Distinguir tres cosas: dejar de usar un valor, recuperar su memoria y cerrar sus recursos externos. Un archivo abierto, una conexión o una suscripción no se resuelven necesariamente al recoger el objeto que los representa.

## Quién administra la memoria

SQL no define un GC universal para las consultas. Cada motor administra buffers, páginas, cachés, planes y memoria de ejecución. SQLite vive dentro del proceso anfitrión; SQL Server, MySQL y PostgreSQL suelen administrar memoria en procesos de servidor. La memoria del cliente y la del servidor son responsabilidades distintas.

## Cómo limpiar correctamente

Consume o cierra result sets/cursors, libera conexiones al pool o ciérralas según el driver, y termina transacciones con commit o rollback. Un pool puede conservar conexiones para reutilizarlas. No confundas esa reserva con una fuga sin medir.

```python
import sqlite3
from contextlib import closing
# with connection gestiona la transacción, no cierra por sí solo la conexión.
# with connection manages a transaction, not connection closure by itself.
with closing(sqlite3.connect(":memory:")) as connection:
    with connection:
        connection.execute("CREATE TABLE notes (id INTEGER PRIMARY KEY)")
```

El fragmento ilustra la idea; si muestra una función o un método, debe colocarse en el contexto y con los imports del lenguaje. Consulta las lecciones de recursos para ejemplos completos.

## Qué puede salir mal

DELETE elimina filas, no equivale a free y no garantiza reducir inmediatamente el archivo ni la RAM. Planes con ordenaciones o joins pueden necesitar memoria adicional o disco temporal. Transacciones largas pueden retener versiones y locks según el motor. Las tareas de mantenimiento y compactación no son intercambiables entre motores.

## Ejercicio para enseñar

Dibuja quién conserva cada referencia y quién posee cada recurso. Agrega un alias, una salida temprana o una excepción y explica qué se libera, cuándo y qué puede seguir vivo. Distingue los bytes lógicos, la capacidad reservada y la memoria que muestra el sistema operativo: no siempre bajan al mismo tiempo. No uses sleeps ni una llamada forzada al GC para demostrar una garantía inexistente.

## Referencias

[Cerrar SQLite](https://www.sqlite.org/c3ref/close.html) · [sqlite3 en Python](https://docs.python.org/3/library/sqlite3.html#how-to-use-the-connection-context-manager)

[README](README.md)
