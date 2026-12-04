# Sintaxe básica do jq

A estrutura é `jq [opções] 'filtro' arquivo.json`. Sem arquivo, jq lê da entrada padrão. Em Bash, envolva o filtro em aspas simples para que o shell não interprete os caracteres do jq.

| Filtro | O que faz |
| --- | --- |
| `.` | devolve o documento atual |
| `.pessoas` | lê o campo `pessoas` de um objeto |
| `.pessoas[]` | produz cada item da lista |
| `.pessoas[].nome` | produz o nome de cada pessoa |
| `[.pessoas[].nome]` | reúne os nomes numa lista |
| `.pessoas | length` | conta os elementos da lista |

Experimente a partir da raiz:

```bash
jq '.pessoas[].nome' '06 - Exercícios/dados.json'
jq '[.pessoas[].nome]' '06 - Exercícios/dados.json'
jq -r '.pessoas[].nome' '06 - Exercícios/dados.json'
```

Os três comandos têm saídas distintas: valores JSON separados, uma lista JSON e linhas de texto. `|` passa **cada resultado** do filtro à esquerda para o filtro da direita. Já `[ ... ]` reúne os resultados numa lista.

Em PowerShell, a regra de aspas varia conforme a versão e o terminal. Caso o filtro com aspas internas falhe, use `jq -f filtro.jq arquivo.json` e escreva a expressão no arquivo `filtro.jq`.
