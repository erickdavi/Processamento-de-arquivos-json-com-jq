# Usar com jq -Rn: cada entrada de inputs é uma linha de texto.
reduce inputs as $linha (
  {eventos: 0, erros: 0};
  (.eventos + 1) as $numero
  | (try ($linha | fromjson) catch error("JSON inválido na linha \($numero)")) as $evento
  | if ($evento | type) != "object" then error("objeto esperado na linha \($numero)")
    elif ($evento.status | type) != "number" then error("status inválido na linha \($numero)")
    elif ($evento.status < 100 or $evento.status > 599 or ($evento.status | floor) != $evento.status)
    then error("status inválido na linha \($numero)")
    else .eventos += 1 | .erros += (if $evento.status >= 500 then 1 else 0 end)
    end
)
