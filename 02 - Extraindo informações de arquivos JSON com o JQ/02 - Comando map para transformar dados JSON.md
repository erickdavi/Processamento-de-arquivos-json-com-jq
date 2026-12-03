# Transformando uma lista com map

`map(filtro)` aplica o filtro a cada elemento da lista e retorna uma nova lista. O arquivo de entrada continua intacto. Execute na raiz do repositório:

```bash
jq 'map(.nome)' '06 - Exercícios/clientes.json'
jq 'map({nome, cidade, valor})' '06 - Exercícios/clientes.json'
jq 'map(. + {desconto: (.valor * 0.1)})' '06 - Exercícios/clientes.json'
```

O desconto calculado representa **10% do valor**, não o preço após o desconto. Para o preço final, use `preco_final: (.valor * 0.9)`.

## Renomear campos e filtrar

```bash
jq 'map(.item = .produto | del(.produto))' '06 - Exercícios/clientes.json'
jq 'map(select(.cidade == "São Paulo"))' '06 - Exercícios/clientes.json'
```

`map(select(...))` também filtra a lista, mas `[.[] | select(...)]` deixa o percurso explícito. As duas formas retornam uma lista. A chave `Interesses` tem inicial maiúscula no JSON, então `.interesses` retorna `null` nesse arquivo.

## Média das idades

```bash
jq 'map(.idade) | add / length' '06 - Exercícios/clientes.json'
```

`add` soma os números e `length` conta os elementos da lista de idades. Este cálculo pressupõe uma lista não vazia. Para dados possivelmente vazios, defina antes qual deve ser o resultado nesse caso.

## Pratique

1. Gere somente os nomes dos clientes.
2. Adicione o desconto de 10% mantendo os campos originais.
3. Troque `produto` por `item`.
4. Mostre apenas clientes de São Paulo.
5. Calcule a média das idades.

Os cinco comandos acima são as respostas; tente recriá-los antes de consultar. A próxima aula mostra como ordenar os objetos resultantes.
