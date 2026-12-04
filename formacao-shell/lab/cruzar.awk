BEGIN { FS = OFS = "\t" }
function rejeitar(motivo) {
    printf "%s:%d: %s\n", FILENAME, FNR, motivo > "/dev/stderr"
    falhou = 1
    exit 2
}
FILENAME == ARGV[1] {
    if (NF != 2 || $1 == "" || $2 == "") rejeitar("cadastro inválido")
    if ($1 in equipe) rejeitar("serviço duplicado")
    equipe[$1] = $2
    next
}
{
    if (NF != 4 || $1 == "" || $2 !~ /^[1-9][0-9]*$/) rejeitar("resumo inválido")
    if ($1 in volume) rejeitar("resumo duplicado")
    volume[$1] = $2
}
END {
    if (falhou) exit 2
    for (s in equipe)
        print s, equipe[s], volume[s]+0, (volume[s] ? "observado" : "sem_trafego_observado")
    for (s in volume)
        if (!(s in equipe)) print s, "-", volume[s], "sem_cadastro"
}
