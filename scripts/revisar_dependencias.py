"""Revisa los pubspec.lock: avisos de seguridad en OSV y versiones publicadas hace menos de 7 días.

Uso: python3 -I scripts/revisar_dependencias.py [week-NN ...]   (sin argumentos, todas las semanas)
Sale con 1 si encuentra algún problema.
"""

import datetime
import json
import pathlib
import re
import sys
import urllib.request
from concurrent.futures import ThreadPoolExecutor

MIN_AGE = datetime.timedelta(days=7)
ROOT = pathlib.Path(__file__).resolve().parent.parent


def packages(lock: str) -> set[tuple[str, str]]:
    """Paquetes de pub.dev (no los del SDK) con su versión exacta."""
    found = set()
    for name, body in re.findall(r"^  (\w+):\n((?:    .*\n)+)", lock, re.M):
        version = re.search(r'^    version: "([^"]+)"', body, re.M)
        if version and "source: hosted" in body:
            found.add((name, version[1]))
    return found


def fetch(url: str, payload: dict | None = None) -> dict:
    data = json.dumps(payload).encode() if payload else None
    request = urllib.request.Request(url, data, {"Content-Type": "application/json"})
    with urllib.request.urlopen(request, timeout=60) as response:
        return json.load(response)


def age(package: tuple[str, str]) -> datetime.timedelta:
    name, version = package
    versions = fetch(f"https://pub.dev/api/packages/{name}")["versions"]
    published = next(v["published"] for v in versions if v["version"] == version)
    published = published.replace("Z", "+00:00")  # Python 3.10 no entiende la Z
    return datetime.datetime.now(datetime.timezone.utc) - datetime.datetime.fromisoformat(published)


def main(weeks: list[str]) -> int:
    locks = [p for w in weeks or ["week-*"] for p in (ROOT / "bootcamp").glob(f"{w}-*/**/pubspec.lock")]
    found = sorted(set().union(*(packages(p.read_text()) for p in locks)))
    if not found:
        print("No hay pubspec.lock que revisar.")
        return 1
    queries = [{"package": {"name": n, "ecosystem": "Pub"}, "version": v} for n, v in found]
    results = fetch("https://api.osv.dev/v1/querybatch", {"queries": queries})["results"]
    with ThreadPoolExecutor(8) as pool:
        ages = list(pool.map(age, found))
    problems = 0
    for (name, version), result, how_old in zip(found, results, ages, strict=True):
        if vulns := result.get("vulns"):
            print(f"AVISO DE SEGURIDAD: {name} {version}: {', '.join(v['id'] for v in vulns)}")
            problems += 1
        if how_old < MIN_AGE:
            print(f"MENOS DE 7 DÍAS: {name} {version} ({how_old.days} días)")
            problems += 1
    print(f"{len(found)} versiones revisadas, {problems} problemas.")
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
