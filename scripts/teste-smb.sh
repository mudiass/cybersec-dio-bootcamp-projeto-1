#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Uso: $0 -h <ip-alvo> [-u <arquivo-usuarios>] [-p <senha-comum>] [-o <arquivo-saida>] [-t <threads>]"
}

TARGET=""
USERS="wordlists/users.txt"
PASSWORD=""
OUTPUT="docs/resultados-smb.txt"
THREADS="2"

while getopts ":h:u:p:o:t:" opt; do
  case "$opt" in
    h) TARGET="$OPTARG" ;;
    u) USERS="$OPTARG" ;;
    p) PASSWORD="$OPTARG" ;;
    o) OUTPUT="$OPTARG" ;;
    t) THREADS="$OPTARG" ;;
    *) usage; exit 1 ;;
  esac
done

if [[ -z "$TARGET" || -z "$PASSWORD" ]]; then
  usage
  exit 1
fi

command -v medusa >/dev/null || { echo "Medusa não encontrado."; exit 127; }
mkdir -p "$(dirname "$OUTPUT")"

medusa -h "$TARGET" -U "$USERS" -p "$PASSWORD" -M smbnt -t "$THREADS" -T 2 -O "$OUTPUT"
