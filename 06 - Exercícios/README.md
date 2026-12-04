# Exercícios de jq

Execute os comandos na **raiz** do repositório. Os três arquivos desta pasta são dados fictícios. Tente resolver antes de consultar o [gabarito](GABARITO.md).

| Arquivo | Estrutura | Onde usar |
| --- | --- | --- |
| `dados.json` | objeto com lista `pessoas` | navegação e filtros |
| `clientes.json` | lista de compras | transformação, agrupamento, totalização |
| `funcionarios.json` | lista de funcionários | ordenação, salários |

## Nível 1: leitura

1. Mostre os nomes de todas as pessoas em `dados.json`, um por linha.
2. Mostre nome e estado das pessoas com idade maior ou igual a 25.
3. Conte quantos clientes há em `clientes.json`.

## Nível 2: transformação

4. Mostre os clientes de São Paulo apenas com nome e valor.
5. Ordene clientes por valor decrescente, retornando nome e valor.
6. Liste os interesses distintos dos clientes. Atenção à grafia da chave `Interesses`.

## Nível 3: agregação

7. Conte os clientes por cidade.
8. Calcule o total de `valor` por cidade.
9. Some todos os salários e conte os funcionários que ganham mais de 8000.
10. Com `reduce`, conte o número de clientes por cidade.

## Nível 4: linha de comando

11. Receba a cidade em uma variável de shell e filtre sem interpolar o valor no filtro jq.
12. Gere um arquivo JSON Lines com os nomes e valores dos clientes; valide cada linha com jq.
13. Valide a sintaxe de `dados.json` sem imprimir o documento.

Se alterar os dados, revise os resultados esperados do gabarito.
