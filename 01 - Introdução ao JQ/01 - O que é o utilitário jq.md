# O que é jq?

jq é um programa de linha de comando para ler e transformar **JSON**. Ele recebe documentos JSON de um arquivo ou da entrada padrão, aplica um filtro e escreve o resultado. O arquivo de entrada não é alterado.

Exemplo, a partir da raiz deste repositório:

```bash
jq '.pessoas[].nome' '06 - Exercícios/dados.json'
```

O filtro percorre a lista `pessoas` e imprime cada nome como uma saída JSON independente. Para obter texto sem aspas, use `jq -r`.

jq é útil para consultar respostas de APIs, tratar dados de configuração e produzir resumos em scripts. A forma de trabalho importa: filtros como `map` e `sort_by` carregam a lista de entrada, portanto arquivos grandes podem exigir atenção à memória. jq trabalha diretamente com JSON; para YAML é necessária conversão ou outra ferramenta.
