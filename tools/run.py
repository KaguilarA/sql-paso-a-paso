# ES: SQLite en memoria no necesita un servidor ni crea archivos de datos.
# EN: In-memory SQLite needs no server and creates no data files.
from pathlib import Path
import argparse, json, sqlite3
ROOT = Path(__file__).resolve().parents[1]
CATALOG = json.loads((ROOT / "lessons.json").read_text(encoding="utf-8"))

def execute_lesson(number):
    lesson = next(item for item in CATALOG if item["number"] == number)
    connection = sqlite3.connect(":memory:", isolation_level=None)
    try:
        connection.execute("PRAGMA foreign_keys = ON")
        connection.create_function("lesson_discount", 1, lambda amount: amount * 0.9)
        connection.executescript((ROOT / "setup/_schema.sql").read_text(encoding="utf-8"))
        source = (ROOT / lesson["scripts"]["sqlite"]).read_text(encoding="utf-8")
        # complete_statement respeta cuerpos de trigger con varios puntos y coma.
        # complete_statement respects trigger bodies containing multiple semicolons.
        pending, results = "", []
        for line in source.splitlines(keepends=True):
            pending += line
            if sqlite3.complete_statement(pending):
                params = (2,) if lesson["slug"] == "stored_procedures" and "?" in pending else ()
                cursor = connection.execute(pending, params)
                if cursor.description:
                    results.append(cursor.fetchall())
                pending = ""
        if pending.strip():
            # Un comentario final no es una sentencia incompleta.
            # A final comment is not an incomplete statement.
            connection.execute(pending)
        return results[-1] if results else []
    finally:
        connection.close()

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Run a lesson on isolated in-memory SQLite")
    parser.add_argument("lesson", type=int, choices=range(1, len(CATALOG)+1))
    args = parser.parse_args()
    for row in execute_lesson(args.lesson):
        print(row)
