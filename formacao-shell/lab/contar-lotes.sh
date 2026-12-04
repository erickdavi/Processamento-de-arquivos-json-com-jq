#!/usr/bin/env bash
set -eu
if (( $# == 0 )); then
    printf 'Uso: bash contar-lotes.sh ARQUIVO...\n' >&2
    exit 2
fi
pasta=$(mktemp -d)
pids=()
interrupcao=0
trap 'interrupcao=143' TERM
trap 'interrupcao=130' INT

limpar() {
    local pid
    for pid in "${pids[@]}"; do
        kill -TERM "$pid" 2>/dev/null || :
    done
    for pid in "${pids[@]}"; do
        wait "$pid" 2>/dev/null || :
    done
    rm -rf -- "$pasta"
}
trap limpar EXIT

conferir_sinal() {
    if (( interrupcao )); then exit "$interrupcao"; fi
}
aguardar() {
    local indice codigo
    for indice in "${!pids[@]}"; do
        conferir_sinal
        codigo=0
        wait "${pids[indice]}" || codigo=$?
        conferir_sinal
        unset 'pids[indice]'
        if (( codigo )); then
            printf 'Falha no lote (status %s)\n' "$codigo" >&2
            exit "$codigo"
        fi
    done
}

numero=0
for arquivo do
    conferir_sinal
    numero=$((numero + 1))
    jq -n 'reduce inputs as $e (0; . + 1)' < "$arquivo" > "$pasta/$numero" &
    pids+=("$!")
    conferir_sinal
    if (( ${#pids[@]} == 2 )); then aguardar; fi
done
aguardar
conferir_sinal
for ((i=1; i<=numero; i++)); do
    cat "$pasta/$i"
done
