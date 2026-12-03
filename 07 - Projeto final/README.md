# Projeto final: relatório de compras

Você recebeu `06 - Exercícios/clientes.json`, uma lista de nove compras fictícias. A tarefa é gerar um relatório JSON resumido, sem editar os dados de entrada.

## Entrega

Crie um filtro jq em um arquivo `relatorio.jq` e execute:

```bash
jq -f '07 - Projeto final/solucao/relatorio.jq' '06 - Exercícios/clientes.json'
```

Use a solução do repositório apenas para comparar depois de construir a sua. Seu relatório deve ter:

- `quantidade`: número de compras;
- `total`: soma dos valores das compras;
- `maior_compra`: objeto com `nome` e `valor`;
- `por_cidade`: lista de objetos com `cidade`, `quantidade` e `total`, ordenada por total decrescente.

Um mesmo nome pode aparecer em mais de uma compra se a fonte mudar: conte **registros**, não pessoas únicas. Não use a lista `Interesses` no relatório.

## Critérios de conferência

- `quantidade` deve ser **9** e `total`, **975**.
- A maior compra deve ser de **Rodrigo**, no valor de **200**.
- São Paulo deve ter **2** compras e total **200**.
- A primeira cidade na classificação deve ser **Belo Horizonte**, com total **260**.
- A última deve ser **Rio de Janeiro**, com total **120**.
- O resultado precisa ser um **único documento JSON**. O comando `jq -e` deve conseguir validar as condições acima.

## Percurso sugerido

1. Leia o tipo da entrada com `type` e conte os itens com `length`.
2. Use `map(.valor) | add` para a soma e `max_by(.valor)` para a maior compra.
3. Agrupe por `cidade` com `group_by(.cidade)`.
4. Dentro de cada grupo, calcule `length` e `map(.valor) | add`.
5. Ordene o resultado com `sort_by(.total) | reverse`.
6. Monte o objeto final. Use uma variável `$compras` para conservar a entrada enquanto calcula cada campo.

## Conferência automática

```bash
jq -e '(.quantidade == 9) and (.total == 975) and (.maior_compra.nome == "Rodrigo") and (.por_cidade[0].cidade == "Belo Horizonte") and (.por_cidade[-1].total == 120)' <(jq -f '07 - Projeto final/solucao/relatorio.jq' '06 - Exercícios/clientes.json') > /dev/null
```

O comando usa substituição de processo do **Bash**. Sem Bash, grave o relatório em outro arquivo e passe esse arquivo ao `jq -e`.

Quando terminar, leia a [solução comentada](solucao/README.md) e compare o raciocínio, não só os números. Para verificar os demais exemplos do curso, execute `python3 validar_material.py` na raiz.
