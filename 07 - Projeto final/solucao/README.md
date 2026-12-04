# Solução comentada

O filtro completo está em [relatorio.jq](relatorio.jq). Rode a partir da raiz do repositório:

```bash
jq -f '07 - Projeto final/solucao/relatorio.jq' '06 - Exercícios/clientes.json'
```

O resultado esperado com o conjunto de dados atual é:

```json
{
  "quantidade": 9,
  "total": 975,
  "maior_compra": {
    "nome": "Rodrigo",
    "valor": 200
  },
  "por_cidade": [
    {"cidade": "Belo Horizonte", "quantidade": 2, "total": 260},
    {"cidade": "Curitiba", "quantidade": 2, "total": 215},
    {"cidade": "São Paulo", "quantidade": 2, "total": 200},
    {"cidade": "Porto Alegre", "quantidade": 2, "total": 180},
    {"cidade": "Rio de Janeiro", "quantidade": 1, "total": 120}
  ]
}
```

A expressão `. as $compras` guarda a lista original. Isso permite calcular os campos do objeto final de forma independente. `max_by(.valor)` escolhe a compra de maior valor. `group_by(.cidade)` produz uma lista para cada cidade; `map` transforma cada grupo em uma linha do resumo. Ao final, `sort_by(.total) | reverse` põe os maiores totais primeiro.

Este filtro pressupõe uma lista **não vazia**. Numa aplicação que possa receber uma lista vazia, defina a regra para `maior_compra` e para o total antes de adaptar a solução. Como os dados são fictícios, os valores impressos servem para treino, não para análise financeira real.

## Extensão opcional

Aceite um valor mínimo de compra usando `--argjson minimo 100` e filtre os registros **antes** de calcular o relatório. Com o limite 100, o conjunto atual tem **5** compras e total **690**. Atualize o filtro para tratar o caso em que nenhuma compra ultrapasse o limite.
