# Filtros e opções básicos

Execute estes exemplos na raiz do repositório.

### Consultar e montar objetos

```bash
jq '.pessoas[0].nome' '06 - Exercícios/dados.json'
jq '[.pessoas[] | {nome, cidade}]' '06 - Exercícios/dados.json'
```

`{nome, cidade}` é abreviação de `{nome: .nome, cidade: .cidade}`. Os colchetes geram uma única lista; sem eles, cada pessoa selecionada gera uma saída separada.

### Filtrar e calcular

```bash
jq '[.pessoas[] | select(.idade >= 25) | .nome]' '06 - Exercícios/dados.json'
jq '[.pessoas[].idade] | add' '06 - Exercícios/dados.json'
```

`select` conserva apenas itens que passam na condição. `add` soma uma lista de números; não use `add` em uma lista vazia sem definir qual resultado deseja.

### Controlar a saída

```bash
jq -r '.pessoas[].nome' '06 - Exercícios/dados.json'
jq -c '.pessoas[] | {nome, idade}' '06 - Exercícios/dados.json'
```

`-r` remove aspas JSON de strings; `-c` imprime cada documento JSON em uma linha. Sem opções, jq formata o JSON com recuos. Para gravar o resultado, redirecione a saída para **outro** arquivo: `jq '.' entrada.json > saida.json`.
