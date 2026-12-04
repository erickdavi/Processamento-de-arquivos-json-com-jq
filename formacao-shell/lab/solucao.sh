#!/usr/bin/env bash
if (( $# != 1 )); then
    printf 'Uso: bash solucao.sh ARQUIVO\n' >&2
    exit 2
fi

# grep -c diferencia três situações: encontrou, não encontrou e falhou.
if total=$(grep -Ec '^5[0-9]{2} ' -- "$1"); then
    printf '%s\n' "$total"
else
    status=$?
    if (( status == 1 )); then
        printf '0\n'
    else
        exit 1
    fi
fi
