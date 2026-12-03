# Exercícios da introdução

Use `06 - Exercícios/dados.json` e rode os comandos na raiz do repositório. Tente escrever os filtros antes de olhar as respostas.

1. Mostre todas as pessoas que moram em São Paulo.
2. Mostre nome e email de quem tem mais de 25 anos.
3. Mostre a lista de interesses de cada pessoa.
4. Calcule a soma das idades.
5. Monte uma lista única com nome, cidade e estado de cada pessoa.

<details>
<summary>Respostas comentadas</summary>

```bash
jq '.pessoas[] | select(.cidade == "São Paulo")' '06 - Exercícios/dados.json'
jq '.pessoas[] | select(.idade > 25) | {nome, email}' '06 - Exercícios/dados.json'
jq '.pessoas[].interesses' '06 - Exercícios/dados.json'
jq '[.pessoas[].idade] | add' '06 - Exercícios/dados.json'
jq '[.pessoas[] | {nome, cidade, estado}]' '06 - Exercícios/dados.json'
```

A soma é **75**. No segundo exercício, apenas Maria tem idade maior que 25. O quinto filtro usa colchetes para produzir uma única lista; sem colchetes seriam três documentos JSON separados.

</details>

Continue com os [exercícios progressivos](../06%20-%20Exerc%C3%ADcios/README.md).
