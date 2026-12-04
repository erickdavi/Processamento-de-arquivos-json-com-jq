# Processamento de arquivos JSON com jq

Treinamento prático de jq, da leitura de campos até transformação, agregação e uso em scripts. Os exemplos utilizam dados fictícios em `06 - Exercícios`. Execute os comandos a partir da raiz do repositório; caminhos com espaços aparecem entre aspas.

**Comece aqui:** instale jq seguindo [a primeira seção](01%20-%20Introdu%C3%A7%C3%A3o%20ao%20JQ/Readme.md), confirme com `jq --version` e teste:

```bash
jq '.pessoas[] | .nome' '06 - Exercícios/dados.json'
```

## Roteiro

1. [Introdução ao jq](01%20-%20Introdu%C3%A7%C3%A3o%20ao%20JQ/Readme.md): instalação, filtros e primeiras consultas.
2. [Extração e transformação](02%20-%20Extraindo%20informa%C3%A7%C3%B5es%20de%20arquivos%20JSON%20com%20o%20JQ/Readme.md): `select`, `map`, `sort_by`, `group_by` e `reduce`.
3. [Operações avançadas](03%20-%20Opera%C3%A7%C3%B5es%20avan%C3%A7adas%20com%20o%20JQ/Readme.md): múltiplas entradas, parâmetros, funções, regex e fluxo.
4. [Integração em fluxos de trabalho](04%20-%20Integrando%20o%20JQ%20em%20fluxos%20de%20trabalho/Readme.md): Bash, Python, CI e formatos de saída.
5. [Dicas e diagnóstico](05%20-%20Dicas%20e%20truques%20do%20JQ/Readme.md): erros comuns, desempenho, YAML e recursos.
6. [Exercícios e gabarito](06%20-%20Exerc%C3%ADcios/README.md): prática progressiva com os arquivos JSON.
7. [Projeto final](07%20-%20Projeto%20final/README.md): construa e confira um relatório de compras por cidade.

jq lê JSON e aplica um **filtro**; `.` é a entrada atual, `.[]` percorre uma lista, `|` encadeia filtros. Use [o manual oficial](https://jqlang.org/manual/) para consultar operadores e opções. Para validar os exemplos e os resultados do gabarito, execute `python3 validar_material.py` na raiz (requer Python 3, Bash e jq). O projeto final fecha a trilha com uma tarefa que combina leitura, agregação, ordenação e validação.

## Formação em Shell Script

O e-book tem 18 capítulos e cobre 16 módulos. Para praticar, siga os laboratórios em ordem. O capítulo 18 reúne o projeto de diagnóstico e a avaliação com gabarito.

[Introdução e capítulo 1 — O relatório da madrugada veio zerado](formacao-shell/01-relatorio-da-madrugada.me) · [Arquivos do laboratório](formacao-shell/lab)

[Capítulo 2 — Qual arquivo o script recebeu?](formacao-shell/02-argumentos-e-aspas.me)

[Capítulo 3 — Um relatório para vários arquivos](formacao-shell/03-listas-de-arquivos.me) · [Progresso dos 16 módulos](formacao-shell/PROGRESSO.md)

[Capítulo 4 — O comando funciona no terminal e falha no plantão](formacao-shell/04-comando-no-plantao.me)

[Capítulo 5 — Um relatório para o operador e para o agendador](formacao-shell/05-cli-do-relatorio.me)

[Capítulo 6 — Inventário de logs com find, sort e uniq](formacao-shell/06-inventario-de-logs.me)

[Capítulo 7 — Edição de configuração com sed](formacao-shell/07-edicao-com-sed.me)

[Capítulo 8 — Taxa de erros HTTP com awk](formacao-shell/08-taxa-http-com-awk.me)

[Capítulo 9 — Cruzamento de inventário e tráfego com awk](formacao-shell/09-inventario-com-awk.me)

[Capítulo 10 — Conferindo um relatório de compras com jq](formacao-shell/10-relatorio-de-compras.me)

[Capítulo 11 — Eventos JSON Lines em escala](formacao-shell/11-eventos-jsonl.me)

[Capítulo 12 — Inventário paginado de pods](formacao-shell/12-paginacao-de-pods.me)

[Capítulo 13 — Duas coletas ao mesmo tempo](formacao-shell/13-coletas-em-paralelo.me)

[Capítulo 14 — Publicação com lock](formacao-shell/14-publicacao-com-lock.me)

[Capítulo 15 — Agendamento e ambiente](formacao-shell/15-agendamento-e-ambiente.me)

[Capítulo 16 — Depuração, ShellCheck, Bats e CI](formacao-shell/16-depuracao-e-testes.me)

[Capítulo 17 — Portabilidade e desempenho](formacao-shell/17-portabilidade-e-desempenho.me)

[Capítulo 18 — Projeto final e avaliação prática](formacao-shell/18-diagnostico-de-incidente.me)
