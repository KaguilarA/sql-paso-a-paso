# ES: Renderiza esquema y variante para clientes externos; no se conecta a una base.
# EN: Render schema and variant for external clients; does not connect to a database.
from pathlib import Path
import argparse, json, sys
ROOT = Path(__file__).resolve().parents[1]
parser = argparse.ArgumentParser()
parser.add_argument("engine", choices=["sqlserver", "mysql", "postgresql"])
parser.add_argument("lesson", type=int, choices=range(1,19))
args = parser.parse_args()
catalog = json.loads((ROOT / "lessons.json").read_text(encoding="utf-8"))
entry = next(item for item in catalog if item["number"] == args.lesson)
sql = (ROOT / "setup/_schema.sql").read_text(encoding="utf-8")
sql += "\nGO\n" if args.engine == "sqlserver" else "\n"
sql += (ROOT / entry["scripts"][args.engine]).read_text(encoding="utf-8")
sys.stdout.buffer.write(sql.encode("utf-8"))
