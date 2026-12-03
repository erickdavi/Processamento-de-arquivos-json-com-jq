#!/usr/bin/env python3
"""Executa os exemplos Bash do material e confere resultados centrais do gabarito.

Uso, a partir da raiz: python3 validar_material.py
Requer bash, jq e Python 3. Não executa blocos de instalação nem arquivos ilustrativos.
"""
import json
from pathlib import Path
import re
import subprocess
import sys
import urllib.parse

ROOT = Path(__file__).resolve().parent
FALHAS = []
executados = 0

for arquivo in sorted(ROOT.rglob("*.md")):
    texto = arquivo.read_text(encoding="utf-8")
    for numero, bloco in enumerate(re.findall(r"```bash\n(.*?)\n```", texto, re.S), 1):
        if "jq " not in bloco:
            continue
        if any(trecho in bloco for trecho in ("apt install", "brew install", "saida.json", "entrada.json")):
            continue
        resultado = subprocess.run(["bash", "-e", "-o", "pipefail", "-c", bloco], cwd=ROOT, text=True, capture_output=True)
        executados += 1
        if resultado.returncode:
            FALHAS.append(f"{arquivo.relative_to(ROOT)} (bloco {numero}): {resultado.stderr.strip()}")

    for destino in re.findall(r"(?<!!)\[[^]]*\]\(([^)]+)\)", texto):
        if destino.startswith(("http:", "https:", "#")):
            continue
        caminho = urllib.parse.unquote(destino.split("#", 1)[0])
        if not (arquivo.parent / caminho).exists():
            FALHAS.append(f"{arquivo.relative_to(ROOT)}: link quebrado {destino}")

def consulta(filtro, nome):
    resultado = subprocess.run(
        ["jq", filtro, str(ROOT / "06 - Exercícios" / nome)],
        cwd=ROOT, text=True, capture_output=True, check=True
    )
    return json.loads(resultado.stdout)

try:
    assert consulta("[.pessoas[].idade] | add", "dados.json") == 75
    assert consulta("length", "clientes.json") == 9
    assert abs(consulta("map(.idade) | add / length", "clientes.json") - 251 / 9) < 1e-9
    assert consulta(
        "group_by(.cidade) | map({cidade: .[0].cidade, total: (map(.valor) | add)})",
        "clientes.json",
    ) == [
        {"cidade": "Belo Horizonte", "total": 260},
        {"cidade": "Curitiba", "total": 215},
        {"cidade": "Porto Alegre", "total": 180},
        {"cidade": "Rio de Janeiro", "total": 120},
        {"cidade": "São Paulo", "total": 200},
    ]
    assert consulta(
        "{soma: (map(.salario) | add), acima_de_8000: ([.[] | select(.salario > 8000)] | length)}",
        "funcionarios.json",
    ) == {"soma": 125950, "acima_de_8000": 6}
    relatorio = subprocess.run(
        ["jq", "-f", str(ROOT / "07 - Projeto final" / "solucao" / "relatorio.jq"),
         str(ROOT / "06 - Exercícios" / "clientes.json")],
        cwd=ROOT, text=True, capture_output=True, check=True,
    )
    assert json.loads(relatorio.stdout) == {
        "quantidade": 9,
        "total": 975,
        "maior_compra": {"nome": "Rodrigo", "valor": 200},
        "por_cidade": [
            {"cidade": "Belo Horizonte", "quantidade": 2, "total": 260},
            {"cidade": "Curitiba", "quantidade": 2, "total": 215},
            {"cidade": "São Paulo", "quantidade": 2, "total": 200},
            {"cidade": "Porto Alegre", "quantidade": 2, "total": 180},
            {"cidade": "Rio de Janeiro", "quantidade": 1, "total": 120},
        ],
    }
except (AssertionError, subprocess.CalledProcessError, json.JSONDecodeError) as erro:
    FALHAS.append(f"Resultados esperados: {erro!r}")

if FALHAS:
    print("\n".join(FALHAS), file=sys.stderr)
    sys.exit(1)
print(f"OK: {executados} blocos Bash; links internos; 6 resultados esperados")
