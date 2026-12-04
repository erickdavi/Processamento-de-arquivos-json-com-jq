setup() {
    publicador="$BATS_TEST_DIRNAME/publicar-filas.sh"
    turno="$BATS_TEST_TMPDIR/turno da manhã"
}

@test "lê a última linha mesmo sem a quebra final" {
    printf 'aberta\nfechada' > "$turno"
    run bash "$publicador" "$turno" "$BATS_TEST_TMPDIR"
    [ "$status" -eq 0 ]
    printf 'abertas=1\nfechadas=1\n' > "$BATS_TEST_TMPDIR/esperado"
    cmp "$BATS_TEST_TMPDIR/esperado" "$BATS_TEST_TMPDIR/filas.txt"
}

@test "entrada inválida preserva a publicação anterior" {
    printf 'publicação anterior\n' > "$BATS_TEST_TMPDIR/filas.txt"
    cp "$BATS_TEST_TMPDIR/filas.txt" "$BATS_TEST_TMPDIR/esperado"
    printf 'aberta\nexpirada\n' > "$turno"
    run bash "$publicador" "$turno" "$BATS_TEST_TMPDIR"
    [ "$status" -eq 2 ]
    [[ "$output" == *'Estado inválido: expirada'* ]]
    cmp "$BATS_TEST_TMPDIR/esperado" "$BATS_TEST_TMPDIR/filas.txt"
}
