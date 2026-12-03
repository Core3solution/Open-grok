#!/usr/bin/env bash
# Atalho do Finder: inicia o CORE 3 Agents Local e abre o navegador.
cd "$(dirname "$0")" || exit 1
echo "Iniciando o CORE 3 Agents Local..."
if ./scripts/iniciar.sh; then
  echo "Pronto. Para encerrar, rode scripts/parar.sh."
else
  echo "Não foi possível iniciar. Veja var/logs/ no projeto."
  read -r -p "Pressione Enter para fechar."
  exit 1
fi
