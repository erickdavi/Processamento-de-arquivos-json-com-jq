# Acumulando resultados com reduce

A forma geral é `reduce fonte as $item (valor_inicial; atualização)`. Para cada item da fonte, a atualização recebe o acumulador atual em `.` e devolve o próximo acumulador. `add` resolve somas simples; `reduce` serve quando precisamos combinar cálculos ou montar um objeto.

```bash
jq 'reduce .[] as $cliente (0; . + $cliente.valor)' '06 - Exercícios/clientes.json'
jq 'reduce .[] as $cliente ({quantidade: 0, total: 0}; .quantidade += 1 | .total += $cliente.valor)' '06 - Exercícios/clientes.json'
jq 'reduce .[] as $cliente ({}; .[$cliente.cidade] = ((.[$cliente.cidade] // 0) + 1))' '06 - Exercícios/clientes.json'
```

O último exemplo cria um objeto com a contagem por cidade. `// 0` fornece zero quando ainda não existe a chave. `reduce .[]` percorre a lista carregada na memória; em entradas JSON independentes por linha, consulte `jq -n 'reduce inputs as $x (...)'` na seção 3.

**Pratique:** calcule a soma dos salários em `funcionarios.json` e depois conte quantos salários são maiores que 8000.
