# Agrupando dados com group_by

`group_by(expressão)` recebe uma lista e devolve uma lista de grupos. Cada grupo contém objetos com o mesmo valor na expressão. A saída é classificada pela chave de agrupamento; `group_by` não preserva a ordem original.

```bash
jq 'group_by(.cidade) | map({cidade: .[0].cidade, quantidade: length})' '06 - Exercícios/clientes.json'
jq 'group_by(.cidade) | map({cidade: .[0].cidade, total: (map(.valor) | add)})' '06 - Exercícios/clientes.json'
```

Dentro de `map`, `.` representa cada grupo. Por isso `.[0].cidade` obtém a cidade do primeiro cliente do grupo e `length` conta os clientes. `map(.valor) | add` soma os valores do grupo. Cuidado: `group_by` precisa de uma lista inteira em memória; para arquivos gigantes, prefira processamento incremental com ferramentas próprias de fluxo.

**Pratique:** agrupe os clientes por `produto` e mostre a quantidade em cada produto.
