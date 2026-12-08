#!/usr/bin/env bash

set -eo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO"

echo "========== VALIDACAO LIROS =========="

python3 - <<'PY'
from pathlib import Path
from urllib.parse import unquote
import subprocess
import ast
import re
import xml.etree.ElementTree as ET

errors = []

required = [
    "README.md",
    "docs/relatorio-final.pdf",
    "docs/CREDITOS.md",
    "docs/ARQUITETURA.md",
    "docs/CONTINUIDADE.md",
    "docs/TROUBLESHOOTING.md",
    "tutorials/README.md",
    "dependencies/repos.lock",
    "config/mapper_params_online_async.yaml",
    "src/mogbe-main/package.xml",
    "src/mogbe-main/CMakeLists.txt",
    "firmware/ROSArduinoBridge/ROSArduinoBridge.ino"
]

for name in required:
    if Path(name).is_file():
        print("OK:", name)
    else:
        errors.append("Arquivo ausente: " + name)

for p in Path("scripts").glob("*.sh"):
    result = subprocess.run(["bash", "-n", str(p)])
    if result.returncode:
        errors.append("Erro Bash: " + str(p))
    else:
        print("BASH OK:", p)

for p in Path("src/mogbe-main").rglob("*.py"):
    try:
        ast.parse(p.read_text(encoding="utf-8"))
        print("PYTHON OK:", p)
    except Exception as e:
        errors.append(f"{p}: {e}")

xml_files = [Path("src/mogbe-main/package.xml")]
xml_files += list(Path("src/mogbe-main/description").glob("*.xacro"))

for p in xml_files:
    try:
        ET.parse(p)
        print("XML OK:", p)
    except Exception as e:
        errors.append(f"{p}: {e}")

md_files = [Path("README.md")]

for folder in ["docs", "tutorials", "scripts", "dependencies"]:
    md_files += list(Path(folder).glob("*.md"))

for p in md_files:
    for link in re.findall(r"\]\(([^)]+)\)", p.read_text()):
        if link.startswith(("http://", "https://", "#", "mailto:")):
            continue

        target = unquote(link.split("#")[0])

        if target and not (p.parent / target).exists():
            errors.append(f"Link ausente: {p} -> {target}")

print("\n========== RESULTADO ==========")

for error in errors:
    print("ERRO:", error)

print("Total de problemas:", len(errors))

if errors:
    raise SystemExit(1)

print("VALIDACAO ESTRUTURAL CONCLUIDA")
PY
