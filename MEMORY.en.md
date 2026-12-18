# Memory, garbage collection, and cleanup

[Español](MEMORIA.md) · [English](MEMORY.en.md)

## What we want to teach

Distinguish three things: stopping use of a value, reclaiming its memory, and closing external resources. Collecting an object does not necessarily resolve an open file, connection, or subscription it represents.

## Who manages memory

SQL defines no universal query GC. Each engine manages buffers, pages, caches, plans, and execution memory. SQLite runs inside its host process; SQL Server, MySQL, and PostgreSQL typically manage memory in server processes. Client memory and server memory are separate responsibilities.

## How to clean up correctly

Consume or close result sets/cursors, return connections to a pool or close them according to the driver, and finish transactions using commit or rollback. A pool may retain connections for reuse. Do not call that reservation a leak without measuring.

```python
import sqlite3
from contextlib import closing
# with connection gestiona la transacción, no cierra por sí solo la conexión.
# with connection manages a transaction, not connection closure by itself.
with closing(sqlite3.connect(":memory:")) as connection:
    with connection:
        connection.execute("CREATE TABLE notes (id INTEGER PRIMARY KEY)")
```

This fragment illustrates the idea; a function or method needs its language context and imports. See the resource lessons for complete examples.

## What can go wrong

DELETE removes rows rather than acting as free, and does not guarantee immediate file or RAM reduction. Sorting or joins may need additional memory or temporary disk. Long transactions may retain versions and locks depending on the engine. Maintenance and compaction are not interchangeable across engines.

## Teaching exercise

Draw who retains each reference and who owns each resource. Add an alias, early return, or exception and explain what is released, when, and what may remain alive. Distinguish logical bytes, reserved capacity, and OS-reported memory: they do not always decrease together. Do not use sleeps or forced GC to demonstrate a nonexistent guarantee.

## References

[Cerrar SQLite](https://www.sqlite.org/c3ref/close.html) · [sqlite3 en Python](https://docs.python.org/3/library/sqlite3.html#how-to-use-the-connection-context-manager)

[README](README.en.md)
