# ES: Ejecuta una lección en una base vacía y dedicada; requiere el cliente del motor.
# EN: Run one lesson in a dedicated empty database; requires the engine client.
from pathlib import Path
import argparse, json, os, subprocess
ROOT = Path(__file__).resolve().parents[1]
parser = argparse.ArgumentParser()
parser.add_argument("engine", choices=["postgresql", "mysql", "sqlserver"])
parser.add_argument("lesson", type=int, choices=range(1,19))
parser.add_argument("--database", required=True, help="Dedicated practice database; lesson_ objects are reset")
parser.add_argument("--host", default="localhost")
parser.add_argument("--user", required=True)
args = parser.parse_args()
catalog = json.loads((ROOT / "lessons.json").read_text(encoding="utf-8"))
lesson = next(item for item in catalog if item["number"] == args.lesson)
sql = (ROOT / "setup/_schema.sql").read_text(encoding="utf-8")
if args.engine == "sqlserver":
    sql += "\nGO\n"
sql += "\n" + (ROOT / lesson["scripts"][args.engine]).read_text(encoding="utf-8")
if args.engine == "postgresql":
    command = ["psql", "-X", "-v", "ON_ERROR_STOP=1", "-h", args.host, "-U", args.user, "-d", args.database]
elif args.engine == "mysql":
    command = ["mysql", "--default-character-set=utf8mb4", "-h", args.host, "-u", args.user, args.database]
else:
    command = ["sqlcmd", "-S", args.host, "-U", args.user, "-d", args.database, "-b", "-f", "65001", "-C"]
# No concatenamos comandos de shell; los clientes reciben SQL por stdin.
# Do not concatenate shell commands; clients receive SQL through stdin.
subprocess.run(command, input=sql.encode("utf-8"), check=True)
