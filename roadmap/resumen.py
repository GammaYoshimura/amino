#!/usr/bin/env python3
"""Validate and summarize the official roadmap progress CSV."""

import csv
import sys
from collections import Counter
from pathlib import Path


path = Path(__file__).with_name("seguimiento.csv")
with path.open(encoding="utf-8-sig", newline="") as file:
    reader = csv.DictReader(file, delimiter=";")
    required = {"ID", "Estado", "SHA GitHub", "Evidencia"}
    if not required.issubset(reader.fieldnames or []):
        sys.exit(f"Cabeceras incompletas en {path}")
    rows = list(reader)

ids = [row["ID"].strip() for row in rows]
duplicates = sorted(item for item, count in Counter(ids).items() if count > 1)
invalid = [row["ID"] for row in rows if row["Estado"] not in {"Hecho", "Pendiente"}]
malformed = [row.get("ID", "?") for row in rows if None in row]
incomplete = [
    row["ID"]
    for row in rows
    if row["Estado"] == "Hecho"
    and not (
        len(row["SHA GitHub"].strip()) == 40
        and all(char in "0123456789abcdef" for char in row["SHA GitHub"].strip())
        and row["Evidencia"].strip()
    )
]

if duplicates or invalid or malformed or incomplete:
    if duplicates:
        print("IDs duplicados:", ", ".join(duplicates))
    if invalid:
        print("Estados no válidos:", ", ".join(invalid))
    if malformed:
        print("Filas con columnas sobrantes:", ", ".join(malformed))
    if incomplete:
        print("Hechos sin SHA/evidencia:", ", ".join(incomplete))
    sys.exit(1)

counts = Counter(row["Estado"] for row in rows)
print(f"Micromilestones: {counts['Hecho']} Hecho / {len(rows)} total / {counts['Pendiente']} Pendiente")
