# Integrando jq em fluxos de trabalho

Todos os exemplos partem da raiz do repositório. Em pipelines, deixe cada etapa receber o formato que ela espera: JSON, texto simples ou JSON Lines.

## Shell e arquivos

```bash
jq -r '.[] | select(.valor >= 100) | .nome' '06 - Exercícios/clientes.json' | sort
jq -c '.[] | {nome, valor}' '06 - Exercícios/clientes.json' > /tmp/clientes.jsonl
jq -e 'type == "array" and length > 0' '06 - Exercícios/clientes.json' > /dev/null
```

`-e` sinaliza falha para `false`, `null` ou ausência de resultado (além de erro de execução). Isso permite validar uma condição em CI. `-r` é adequado para texto, `-c` para JSON Lines; não passe uma saída textual a um comando que espera JSON.

## Parâmetros e saída segura

```bash
cidade='São Paulo'
jq --arg cidade "$cidade" '[.[] | select(.cidade == $cidade)]' '06 - Exercícios/clientes.json'
jq -r '.[] | [.nome, .cidade, (.valor | tostring)] | @tsv' '06 - Exercícios/clientes.json'
```

`@tsv` escapa tabulações e quebras de linha nas células; se precisar de CSV, use `@csv`. Nunca monte o filtro inserindo diretamente valores recebidos por shell.

## Consumo por outra linguagem

Python pode chamar `jq` como processo e tratar o resultado como JSON. Confira o retorno antes de ler a saída:

```python
import json
import subprocess

result = subprocess.run(
    ["jq", "[.[] | select(.valor >= 100) | {nome, valor}]",
     "06 - Exercícios/clientes.json"],
    check=True, capture_output=True, text=True,
)
clientes = json.loads(result.stdout)
print(clientes)
```

Para dados já carregados em Python, prefira recursos nativos da linguagem. Chamar um processo adicional faz sentido quando o filtro jq já existe e é mantido em um só lugar.

## Exemplo de pipeline de CI

Valide JSON antes de gerar um resumo e mantenha as falhas visíveis:

```bash
set -euo pipefail
jq empty '06 - Exercícios/clientes.json'
jq '{quantidade: length, total: (map(.valor) | add)}' '06 - Exercícios/clientes.json'
```

`jq empty` valida a sintaxe sem imprimir dados. Este exemplo usa Bash; outros shells podem não suportar `pipefail`.
