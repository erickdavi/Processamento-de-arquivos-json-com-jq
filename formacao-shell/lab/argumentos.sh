#!/usr/bin/env bash
printf 'Quantidade: %d\n' "$#"
indice=1
for argumento in "$@"; do
    printf 'argv[%d] = <%s>\n' "$indice" "$argumento"
    indice=$((indice + 1))
done
