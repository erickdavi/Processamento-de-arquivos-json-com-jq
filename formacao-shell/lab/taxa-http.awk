BEGIN { FS = "\t" }
NF != 2 || $1 == "" || $2 !~ /^[1-5][0-9][0-9]$/ {
    printf "Registro inválido em %s, linha %d\n", FILENAME, FNR > "/dev/stderr"
    invalido = 1
    exit 2
}
{
    total[$1]++
    if ($2 >= 500) erros[$1]++
}
END {
    if (invalido) exit 2
    for (servico in total)
        printf "%s\t%d\t%d\t%.1f%%\n", servico, total[servico], erros[servico], 100 * erros[servico] / total[servico]
}
