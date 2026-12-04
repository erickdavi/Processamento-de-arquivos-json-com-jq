# Dicas, erros e casos de uso

## Erros frequentes

- `Cannot index array with string`: a entrada é uma lista; use `.[] | .nome` ou `map(.nome)`.
- `Cannot iterate over null`: o campo não existe ou é nulo; use `(.campo // [])[]` quando uma lista vazia fizer sentido.
- Campo ausente: `.campo` produz `null`; `.campo?` evita alguns erros de tipo, mas não substitui validação de esquema.
- `jq -r` remove aspas só de strings; para continuar gerando JSON, use a saída padrão ou `-c`.
- Se o shell interpretar caracteres do filtro, delimite o filtro com aspas simples e passe valores por `--arg` e `--argjson`.

```bash
jq -e 'type == "array" and all(.[]; has("nome") and has("valor"))' '06 - Exercícios/clientes.json' > /dev/null
jq -r '.[] | [.nome, .cidade, (.valor | tostring)] | @csv' '06 - Exercícios/clientes.json'
```

## Desempenho

`-s` reúne documentos na memória; `sort_by`, `group_by` e `map` operam sobre listas carregadas. Para grandes volumes, procure produzir registros JSON independentes e processar com `inputs`; use `--stream` apenas se precisar processar uma única estrutura enorme de modo incremental. Teste com dados de tamanho real.

## Dicas rápidas

```bash
jq 'keys' '06 - Exercícios/dados.json'
jq '[.[] | .cidade] | unique' '06 - Exercícios/clientes.json'
jq '[.[] | select(.valor > 100) | {nome, valor}]' '06 - Exercícios/clientes.json'
jq '[.[] | .Interesses[]] | unique' '06 - Exercícios/clientes.json'
```

JSON diferencia maiúsculas de minúsculas: o arquivo de clientes usa `Interesses`, enquanto `dados.json` usa `interesses`.

## YAML e outras ferramentas

O jq processa JSON; YAML exige conversão. Quando houver `yq` compatível instalado, converta YAML para JSON antes de aplicar jq, verificando a sintaxe da versão de `yq` utilizada. Não trate YAML como se fosse JSON. Para explorar chamadas de API, `curl` e jq funcionam bem juntos, mas valide erros HTTP (por exemplo, `curl -f`) antes de filtrar a resposta.

Consulte o [manual oficial do jq](https://jqlang.org/manual/) e a [seção de exercícios](../06%20-%20Exerc%C3%ADcios/README.md) para praticar.
