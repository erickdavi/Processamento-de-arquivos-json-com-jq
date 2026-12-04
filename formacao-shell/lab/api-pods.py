"""API de leitura para o laboratório. Inicie com python3 api-pods.py ARQUIVO_PORTA."""
import json
import sys
from http.server import BaseHTTPRequestHandler, HTTPServer
from pathlib import Path
from urllib.parse import parse_qs, urlsplit


class Paginas(BaseHTTPRequestHandler):
    def do_GET(self):
        rota = urlsplit(self.path)
        if rota.path != "/api/v1/pods":
            self.send_error(404)
            return
        cursor = parse_qs(rota.query).get("continue", [""])[0]
        paginas = {
            "": ([("api-1", "Running"), ("fila-1", "Pending")], "lote+2="),
            "lote+2=": ([("api-2", "Pending")], ""),
        }
        if cursor not in paginas:
            self.send_error(410, "Cursor desconhecido")
            return
        registros, seguinte = paginas[cursor]
        itens = [{"metadata": {"namespace": "loja", "name": nome},
                  "status": {"phase": fase}} for nome, fase in registros]
        corpo = json.dumps({"apiVersion": "v1", "kind": "PodList",
                            "metadata": {"continue": seguinte}, "items": itens}).encode()
        self.send_response(200)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(corpo)))
        self.end_headers()
        self.wfile.write(corpo)


with HTTPServer(("127.0.0.1", 0), Paginas) as servidor:
    Path(sys.argv[1]).write_text(str(servidor.server_port))
    servidor.serve_forever()
