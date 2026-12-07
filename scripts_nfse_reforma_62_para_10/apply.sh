#!/usr/bin/env bash
# Aplica os scripts NFSe/Reforma (LBR 6.2 -> LBR 10) na ordem de apply_order.txt.
# Uso: ./apply.sh <host> <porta> <usuario> <database>
# A senha pode vir da variável PGPASSWORD.
set -u
if [ $# -lt 4 ]; then
  echo "Uso: $0 <host> <porta> <usuario> <database>"
  exit 1
fi
HOST=$1; PORT=$2; USER=$3; DB=$4
DIR="$(cd "$(dirname "$0")" && pwd)"
LOG="$DIR/apply_$(date +%Y%m%d_%H%M%S).log"
echo "Aplicando em $USER@$HOST:$PORT/$DB — log: $LOG"
: > "$LOG"
while read -r f; do
  [ -z "$f" ] && continue
  echo "=== $f ===" | tee -a "$LOG"
  psql -h "$HOST" -p "$PORT" -U "$USER" -d "$DB" -1 -v ON_ERROR_STOP=1 -q -f "$DIR/$f" >> "$LOG" 2>&1
  st=$?
  echo "    -> exit=$st" | tee -a "$LOG"
  if [ "$st" != "0" ]; then
    echo "PAROU em $f (veja o log: $LOG)"
    exit 1
  fi
done < "$DIR/apply_order.txt"
echo "Concluído com sucesso. Log: $LOG"
