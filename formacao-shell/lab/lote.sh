#!/usr/bin/env bash
# Execute a partir da pasta formacao-shell.
if (( $# == 0 )); then
    printf 'Uso: bash lab/lote.sh ARQUIVO...\n' >&2
    exit 2
fi

contagens=()
for caminho in "$@"; do
    if quantidade=$(bash lab/solucao.sh "$caminho"); then
        contagens+=("$quantidade")
    else
        exit 1
    fi
done

total=0
for quantidade in "${contagens[@]}"; do
    total=$((total + quantidade))
done
printf '%d arquivo(s), %d erro(s) HTTP\n' "${#contagens[@]}" "$total"
