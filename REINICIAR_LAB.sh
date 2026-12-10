#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
if [ -e datos/nexodesk_xss.sqlite3 ]; then
  echo "Aviso: se borrarán los comentarios añadidos durante la práctica."
  read -r -p "¿Restaurar datos ficticios iniciales? [s/N] " respuesta
  case "$respuesta" in s|S|si|SI|Si) rm -f datos/nexodesk_xss.sqlite3 datos/nexodesk_xss.sqlite3-wal datos/nexodesk_xss.sqlite3-shm ;; *) echo "Cancelado"; exit 0;; esac
fi
python3 - <<'PY'
from aplicacion.portal import init_db, DB_DEFAULT
init_db(DB_DEFAULT)
print('Datos de entrenamiento restaurados:', DB_DEFAULT)
PY
