# Produção do e-book

## Capítulos disponíveis

1. [01-relatorio-da-madrugada.me](01-relatorio-da-madrugada.me)
2. [02-argumentos-e-aspas.me](02-argumentos-e-aspas.me)
3. [03-listas-de-arquivos.me](03-listas-de-arquivos.me)

4. [04-comando-no-plantao.me](04-comando-no-plantao.me)
5. [05-cli-do-relatorio.me](05-cli-do-relatorio.me)
6. [06-inventario-de-logs.me](06-inventario-de-logs.me)
7. [07-edicao-com-sed.me](07-edicao-com-sed.me)
8. [08-taxa-http-com-awk.me](08-taxa-http-com-awk.me)
9. [09-inventario-com-awk.me](09-inventario-com-awk.me)
10. [10-relatorio-de-compras.me](10-relatorio-de-compras.me)
11. [11-eventos-jsonl.me](11-eventos-jsonl.me)
12. [12-paginacao-de-pods.me](12-paginacao-de-pods.me)
13. [13-coletas-em-paralelo.me](13-coletas-em-paralelo.me)
14. [14-publicacao-com-lock.me](14-publicacao-com-lock.me)
15. [15-agendamento-e-ambiente.me](15-agendamento-e-ambiente.me)
16. [16-depuracao-e-testes.me](16-depuracao-e-testes.me)
17. [17-portabilidade-e-desempenho.me](17-portabilidade-e-desempenho.me)
18. [18-diagnostico-de-incidente.me](18-diagnostico-de-incidente.me)

## Cobertura curricular

Marcar uma competência depois de revisar a explicação, o laboratório e o resultado verificável. A publicação de um capítulo pode cobrir apenas parte de um módulo.

- [x] 1. Terminal, caminhos, permissões e PATH. Capítulos 1, 2 e 4. Verificados execução direta, leitura pelo interpretador e busca por nome.
- [x] 2. Processos, canais, pipes e status. Capítulos 1 e 4. Verificados comunicação por status, wait e isolamento da variável do pai.
- [x] 3. Expansões, argumentos e arrays. Capítulos 2, 3 e prova prática do capítulo 5.
- [x] 4. Funções, decisões, laços e CLI. Capítulo 5 com ajuda, opções, operandos, diagnóstico e retorno verificados.
- [x] 5. Busca e composição. Capítulo 6 com find, sort, uniq, localidade e registros NUL. Diretório vazio e busca incompleta comparados.
- [x] 6. sed avançado. Capítulo 7 com intervalos, capturas, hold space, auditoria multilinha, diff e idempotência.
- [x] 7. awk básico. Capítulo 8 com campos, regras, contadores e taxa por serviço. Validados entrada vazia e erro de formato.
- [x] 8. awk avançado. Capítulo 9 com dois arquivos, funções, arrays associativos, custo em memória, cadastro vazio e chave duplicada.
- [x] 9. jq e relatório de compras. Capítulo 10 integra as aulas existentes e valida dois lotes e um recorte por valor mínimo.
- [x] 10. jq em escala e JSON Lines. Capítulo 11 compara lista, inputs e --stream, mede RSS e verifica entradas vazia e danificada.
- [x] 11. APIs, paginação e kubectl offline. Capítulo 12 executado com kubectl v1.31.9 e API em loopback. Respostas de kubectl e curl idênticas, duas páginas, HTTP 410 e análise da captura após desligar a API.
- [x] 12. Concorrência e cancelamento. Capítulo 13. Três entradas produziram 2, 0 e 1 na ordem original. JSON truncado retornou 5. TERM durante a leitura de FIFO retornou 143, sem leitor remanescente. Ambas as falhas produziram zero bytes em stdout.
- [x] 13. Sinais, locks e recuperação. Capítulo 14. Repetição comparada byte a byte, disputa por lock (75), TERM (143), limpeza e recuperação após entrada inválida (2).
- [x] 14. Agendamento e ambiente. Capítulo 15. Chamada executada em / com env -i, log e preservação do resultado conferidos. Duas ocorrências UTC calculadas por systemd-analyze. Entrada de crontab apresentada como exemplo, sem disparo por daemon.
- [x] 15. Depuração, ShellCheck, Bats e CI. Capítulo 16 publicado. Bash -x, ShellCheck 0.11.0 e Bats 1.11.1 executados. Dois testes passaram, a mutação quebrou apenas o primeiro e restaurar o script recuperou ambos. [Execução do publicador aprovada no GitHub Actions](https://github.com/erickdavi/Processamento-de-arquivos-json-com-jq/actions/runs/47358547277).
- [x] 16. Portabilidade e desempenho. Capítulo 17. Bash, dash e awk produziram 2000 em 20000 entradas, retorno 2 sem saída parcial e zero para entrada vazia. Três rodadas cronometradas por implementação.

## Fechamento

- [x] Projeto de diagnóstico de incidente e avaliação prática. Capítulo 18, rubrica de 10 pontos. Reproduzidos 2/7 erros, API 2/4, equipe pagamentos, ausência de tráfego da fila e de cadastro da web. Registro inválido na linha 8 retornou 2 e preservou o resumo.
- [x] Revisão editorial, navegação e execução completa dos laboratórios.

## Conferência final

Em 4 de dezembro de 2026, a revisão partiu do commit `99c4a05`. Os 66 blocos Bash dos 18 capítulos foram executados em Linux, mantendo uma sessão por capítulo. Foram conferidos os resultados dos exercícios e as falhas intencionais, incluindo o cancelamento com status 143, a disputa por lock com status 75 e a regressão detectada pelo Bats. O cliente kubectl consultou a API local do laboratório. A entrada de crontab é ilustrativa. O ensaio executou o comando em ambiente mínimo e calculou os horários do timer.

Na trilha de jq, `python3 validar_material.py` executou 35 blocos Bash, verificou os links internos e conferiu seis resultados esperados. No projeto de fechamento, o resumo apresentou duas falhas em sete requisições e se manteve idêntico após a rejeição da oitava linha. A abertura do livro e a navegação foram atualizadas para a edição completa.

Os 107 links relativos dos capítulos, do índice e deste checklist apontavam para destinos presentes na árvore revisada.
