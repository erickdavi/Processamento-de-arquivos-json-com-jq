#!/usr/bin/env bash
uso() {
    printf '%s\n' 'Uso: bash lab/monitor.sh [-q] [--] ARQUIVO...' \
        'Execute em formacao-shell/. -q omite o relatório; --help exibe a ajuda.' \
        'Status: 0 leitura concluída, 1 falha operacional, 2 uso inválido.'
}

principal() {
    local silencioso=0
    while (( $# )); do
        case $1 in
            --help|-h) uso; return 0 ;;
            -q) silencioso=1; shift ;;
            --) shift; break ;;
            -*) printf 'Opção desconhecida: %s\n' "$1" >&2; uso >&2; return 2 ;;
            *) break ;;
        esac
    done
    if (( $# == 0 )); then
        uso >&2
        return 2
    fi
    if (( silencioso )); then
        bash lab/lote.sh "$@" > /dev/null
    else
        bash lab/lote.sh "$@"
    fi
}

principal "$@"
