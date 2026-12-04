#!/usr/bin/env bash
set -eu
base=${1:?informe a URL da coleção}
pasta=$(mktemp -d)
trap 'rm -rf -- "$pasta"' EXIT
cursor=''
declare -A visitado=()
while :; do
    curl --silent --show-error --fail --max-time 5 --get \
        --data-urlencode 'limit=2' --data-urlencode "continue=$cursor" \
        "$base" -o "$pasta/pagina"
    jq -e '.kind == "PodList" and (.items | type == "array")
           and ((.metadata.continue // "") | type == "string")' "$pasta/pagina" >/dev/null
    jq -c '.items[]' "$pasta/pagina" >> "$pasta/itens"
    cursor=$(jq -r '.metadata.continue // ""' "$pasta/pagina")
    [[ -n $cursor ]] || break
    if [[ -n ${visitado[$cursor]+x} ]]; then
        printf 'Cursor repetido\n' >&2
        exit 1
    fi
    visitado[$cursor]=1
done
cat "$pasta/itens"
