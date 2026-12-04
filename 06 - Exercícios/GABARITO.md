# Gabarito comentado

Execute na raiz do repositório. Para cada exercício, confira primeiro o formato de saída e só depois os valores.

## 1 a 3: leitura

```bash
jq -r '.pessoas[].nome' '06 - Exercícios/dados.json'
jq '[.pessoas[] | select(.idade >= 25) | {nome, estado}]' '06 - Exercícios/dados.json'
jq 'length' '06 - Exercícios/clientes.json'
```

A primeira saída tem três nomes; a segunda contém João e Maria; há **9** clientes.

## 4 a 6: transformação

```bash
jq '[.[] | select(.cidade == "São Paulo") | {nome, valor}]' '06 - Exercícios/clientes.json'
jq 'sort_by(.valor) | reverse | map({nome, valor})' '06 - Exercícios/clientes.json'
jq '[.[].Interesses[]] | unique' '06 - Exercícios/clientes.json'
```

São Paulo tem Lucas (50) e Fernando (150). A ordenação começa com Rodrigo (200) e Fernando (150). Em empates, a ordem dos objetos pode variar após `reverse`.

## 7 e 8: agrupamento

```bash
jq 'group_by(.cidade) | map({cidade: .[0].cidade, quantidade: length})' '06 - Exercícios/clientes.json'
jq 'group_by(.cidade) | map({cidade: .[0].cidade, total: (map(.valor) | add)})' '06 - Exercícios/clientes.json'
```

Há 2 clientes em cada uma das cidades Curitiba, São Paulo, Belo Horizonte e Porto Alegre; Rio de Janeiro tem 1. Os totais são 215, 200, 260, 180 e 120, respectivamente.

## 9 e 10: agregação

```bash
jq '{soma: (map(.salario) | add), acima_de_8000: ([.[] | select(.salario > 8000)] | length)}' '06 - Exercícios/funcionarios.json'
jq 'reduce .[] as $cliente ({}; .[$cliente.cidade] = ((.[$cliente.cidade] // 0) + 1))' '06 - Exercícios/clientes.json'
```

O último salário do arquivo de funcionários é **950**. Ele foi mantido como está no conjunto de dados; não o interprete como 9.500.

## 11 a 13: linha de comando

```bash
cidade='Curitiba'
jq --arg cidade "$cidade" '[.[] | select(.cidade == $cidade)]' '06 - Exercícios/clientes.json'
jq -c '.[] | {nome, valor}' '06 - Exercícios/clientes.json' > /tmp/clientes.jsonl
jq -c . /tmp/clientes.jsonl > /dev/null
jq empty '06 - Exercícios/dados.json'
```

`--arg` passa a cidade como string com segurança; `-c` produz um objeto por linha; `jq empty` valida sem imprimir saída.
