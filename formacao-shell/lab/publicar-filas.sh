#!/usr/bin/env bash
set -eu
if (( $# != 2 )); then
    printf 'Uso: bash publicar-filas.sh ENTRADA DIRETORIO\n' >&2
    exit 2
fi
entrada=$1
destino=$2
exec 9>>"$destino/publicacao.lock"
flock -n -E 75 9 || exit "$?"

rascunho=''
limpar() {
    if [[ -n $rascunho ]]; then rm -f -- "$rascunho"; fi
}
trap limpar EXIT
trap 'exit 143' TERM
trap 'exit 130' INT
rascunho=$(mktemp -- "$destino/.filas.XXXXXXXX")
abertas=0
fechadas=0
exec 3<"$entrada"
while IFS= read -r estado <&3 || [[ -n $estado ]]; do
    case $estado in
        aberta) abertas=$((abertas + 1)) ;;
        fechada) fechadas=$((fechadas + 1)) ;;
        *) printf 'Estado inválido: %s\n' "$estado" >&2; exit 2 ;;
    esac
done
printf 'abertas=%d\nfechadas=%d\n' "$abertas" "$fechadas" > "$rascunho"
mv -fT -- "$rascunho" "$destino/filas.txt"
rascunho=''
