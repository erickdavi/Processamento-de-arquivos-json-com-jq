# Classificando dados com sort e sort_by

Use os arquivos da pasta `06 - Exercícios` a partir da raiz do repositório. `sort` ordena valores simples; `sort_by(filtro)` ordena objetos pela expressão escolhida. Ambos esperam uma lista e devolvem uma lista; não alteram o arquivo original.

```bash
jq 'map(.nome) | sort' '06 - Exercícios/funcionarios.json'
jq 'sort_by(.salario) | map({nome, salario})' '06 - Exercícios/funcionarios.json'
jq 'sort_by(.salario) | reverse | .[:3] | map({nome, salario})' '06 - Exercícios/funcionarios.json'
```

O último comando mostra os três maiores salários. `reverse` inverte a ordem, e `.[:3]` seleciona os três primeiros itens. Para desempatar nomes, use `sort_by(.salario, .nome)`. Para ordenar sem carregar dados demais na saída, selecione somente as colunas necessárias *depois* da ordenação.

**Pratique:** liste os clientes por `valor` decrescente, mostrando apenas `nome` e `valor`. Compare com o gabarito da seção 6.
