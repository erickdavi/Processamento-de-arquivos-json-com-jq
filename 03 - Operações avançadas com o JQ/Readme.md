# Operações avançadas com jq

Execute os exemplos na raiz do repositório. Leia o [manual oficial](https://jqlang.org/manual/) quando quiser consultar a sintaxe completa.

## Dois arquivos e múltiplas entradas

`-s` (slurp) reúne todos os documentos de entrada em uma lista. Nossos dois arquivos são listas; `add` concatena essas listas:

```bash
jq -s 'add | map(.nome)' '06 - Exercícios/clientes.json' '06 - Exercícios/funcionarios.json'
```

Para lidar com entradas que já são documentos separados (por exemplo, JSON Lines), `jq -n '... inputs ...'` lê cada entrada sem criar automaticamente uma lista. Em JSON Lines, cada linha precisa conter um JSON completo:

```bash
printf '%s\n' '{"valor":10}' '{"valor":20}' | jq -n 'reduce inputs as $item (0; . + $item.valor)'
```

## Variáveis e funções

`--arg` recebe texto; `--argjson` recebe um valor JSON (inclusive número). Evite montar filtros com concatenação de texto vindo de usuários.

```bash
jq --arg cidade 'São Paulo' '[.[] | select(.cidade == $cidade) | {nome, valor}]' '06 - Exercícios/clientes.json'
jq --argjson minimo 100 '[.[] | select(.valor >= $minimo) | .nome]' '06 - Exercícios/clientes.json'
jq 'def caro($limite): select(.valor >= $limite); [.[] | caro(100) | .nome]' '06 - Exercícios/clientes.json'
```

Para reusar filtros, salve `def total: map(.valor) | add;` em um arquivo `filtros.jq` e rode `jq -f filtros.jq arquivo.json` após escrever a expressão principal no mesmo arquivo.

## Expressões regulares

`test` devolve booleano. `match` devolve os trechos encontrados; `capture` devolve grupos nomeados. Para filtragem simples:

```bash
jq '[.[] | select(.nome | test("^Ma"; "i")) | .nome]' '06 - Exercícios/funcionarios.json'
```

O modificador `i` ignora maiúsculas e minúsculas. Não use regex quando uma comparação exata ou `startswith` resolver o problema.

## Saída compacta e streaming

`-c` imprime cada resultado JSON em uma linha, útil para logs e pipelines; `-r` imprime strings sem aspas JSON; `-s` reúne entradas em uma lista. Essas opções têm efeitos distintos.

```bash
jq -c '.[] | {nome, valor}' '06 - Exercícios/clientes.json'
jq -r '.[].nome' '06 - Exercícios/clientes.json'
```

Para arquivos enormes, `--stream` emite pares `[caminho, valor]` de forma incremental, mas exige filtros próprios: **não** aceita diretamente os filtros de objetos usados acima. Outra saída é gerar JSON Lines na origem e usar `inputs` ou `-c` para processar um registro por vez. Meça a memória antes de optar por `-s` ou `group_by`.
