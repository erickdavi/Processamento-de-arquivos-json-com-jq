# Filtrando registros com select

`select(condição)` deixa passar a entrada atual quando a condição é verdadeira. Para filtrar uma **lista**, percorra seus elementos com `.[]`. Rode os exemplos na raiz do repositório.

```bash
jq '.[] | select(.idade == 30)' '06 - Exercícios/funcionarios.json'
jq '[.[] | select(.idade > 30) | {nome, idade}]' '06 - Exercícios/funcionarios.json'
```

O primeiro comando produz um documento por funcionário selecionado. O segundo devolve uma **lista** de objetos. `.` é cada funcionário após `.[]`.

## Comparações e condições combinadas

```bash
jq '[.[] | select(.idade >= 30 and .idade <= 40) | {nome, idade}]' '06 - Exercícios/funcionarios.json'
jq '[.[] | select(."profissão" == "Analista de Sistemas") | .nome]' '06 - Exercícios/funcionarios.json'
jq '[.[] | select(.salario > 8000 or .cidade == "São Paulo") | .nome]' '06 - Exercícios/funcionarios.json'
```

O JSON usa a chave `profissão`, e não `cargo`. O arquivo não contém `Analista de Dados`; um filtro por esse cargo retornaria uma lista vazia. Em JSON, números não são strings: use `.idade == 30`, não `.idade == "30"`.

## Pratique

1. Mostre os funcionários com idade igual a 30 anos.
2. Encontre quem tem a profissão de Analista de Sistemas.
3. Liste os nomes dos funcionários entre 30 e 40 anos, inclusive, com salário superior a 8000.

<details>
<summary>Respostas</summary>

```bash
jq '[.[] | select(.idade == 30)]' '06 - Exercícios/funcionarios.json'
jq '[.[] | select(."profissão" == "Analista de Sistemas") | .nome]' '06 - Exercícios/funcionarios.json'
jq '[.[] | select(.idade >= 30 and .idade <= 40 and .salario > 8000) | .nome]' '06 - Exercícios/funcionarios.json'
```

A primeira consulta retorna Ana; a segunda retorna João.

</details>
