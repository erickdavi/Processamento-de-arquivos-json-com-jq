# Instalando jq

Escolha **um** método de instalação para o seu sistema. Os comandos abaixo usam gerenciadores de pacotes já instalados e disponíveis no terminal.

### Ubuntu e Debian

```bash
sudo apt update
sudo apt install jq
```

### macOS com Homebrew

```bash
brew install jq
```

### Windows

No PowerShell, com Windows Package Manager (`winget`):

```powershell
winget install jqlang.jq
```

Também há binários e outras opções na [página oficial de downloads](https://jqlang.org/download/). Se preferir instalar manualmente, baixe a versão correspondente ao seu sistema e arquitetura e configure o `PATH`.

### Conferindo a instalação

Abra um **novo** terminal após instalar e execute:

```bash
jq --version
jq -n '{mensagem: "jq funciona"}'
```

O primeiro comando mostra a versão; o segundo gera um JSON simples sem arquivo de entrada. Se o comando não for encontrado, confirme a instalação e o `PATH` antes de seguir.
