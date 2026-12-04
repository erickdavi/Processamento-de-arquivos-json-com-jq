# Cada compra é um item da lista de entrada.
. as $compras
| {
    quantidade: ($compras | length),
    total: ($compras | map(.valor) | add),
    maior_compra: ($compras | max_by(.valor) | {nome, valor}),
    por_cidade: (
      $compras
      | group_by(.cidade)
      | map({
          cidade: .[0].cidade,
          quantidade: length,
          total: (map(.valor) | add)
        })
      | sort_by(.total)
      | reverse
    )
  }
