# ES: Compara resultados reales, sin depender de que SQL simplemente se ejecute.
# EN: Compare actual results rather than merely checking that SQL executes.
from pathlib import Path
import json, re, sqlite3
from run import execute_lesson, ROOT, CATALOG
for lesson in CATALOG:
    actual = [list(row) for row in execute_lesson(lesson["number"])]
    if actual != lesson["expected"]:
        raise SystemExit(f"{lesson['folder']}: {actual!r} != {lesson['expected']!r}")
    print(lesson["folder"] + ": OK")
# ES: Las restricciones también deben rechazar datos inválidos, no solo aceptar ejemplos.
# EN: Constraints must also reject invalid data rather than only accepting examples.
connection = sqlite3.connect(":memory:", isolation_level=None)
try:
    connection.execute("PRAGMA foreign_keys = ON")
    connection.executescript((ROOT / "setup/_schema.sql").read_text(encoding="utf-8"))
    for statement in [
        "INSERT INTO lesson_customers VALUES (1, 'duplicate', 'CR')",
        "INSERT INTO lesson_customers VALUES (4, NULL, 'CR')",
        "INSERT INTO lesson_orders VALUES (4, 999, 10, 'paid')",
        "INSERT INTO lesson_orders VALUES (4, 1, -1, 'paid')",
    ]:
        try:
            connection.execute(statement)
        except sqlite3.IntegrityError:
            pass
        else:
            raise SystemExit("Constraint failed to reject invalid input: " + statement)
    malicious = "Ana' OR 1=1 --"
    assert connection.execute("SELECT id FROM lesson_customers WHERE name = ?", (malicious,)).fetchall() == []
finally:
    connection.close()

for doc in ROOT.rglob("*.md"):
    if ".git" in doc.parts:
        continue
    # Evita interpretar sintaxis SQL dentro de bloques como enlaces Markdown.
    # Avoid treating SQL syntax inside fenced blocks as Markdown links.
    text = re.sub(r"```.*?```", "", doc.read_text(encoding="utf-8"), flags=re.S)
    for target in re.findall(r"\]\(([^)]+)\)", text):
        if "://" not in target and not target.startswith("#") and not (doc.parent / target.split("#")[0]).exists():
            raise SystemExit(f"Broken link: {doc}: {target}")
print("SQLite " + sqlite3.sqlite_version + ": all expected rows and local links verified.")
