#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Uso: $0 -t <ip-alvo> -d <url-dvwa>"
}

TARGET=""
DVWA=""

while getopts ":t:d:" opt; do
  case "$opt" in
    t) TARGET="$OPTARG" ;;
    d) DVWA="$OPTARG" ;;
    *) usage; exit 1 ;;
  esac
done

if [[ -z "$TARGET" || -z "$DVWA" ]]; then
  usage
  exit 1
fi

mkdir -p docs images/{ambiente,ftp,dvwa,smb}

command -v nmap >/dev/null || { echo "Nmap não encontrado."; exit 127; }
nmap -sV -sC "$TARGET" -oN docs/nmap.txt

bash scripts/teste-ftp.sh -h "$TARGET" -o docs/resultados-ftp.txt
bash scripts/teste-smb.sh -h "$TARGET" -p "$(head -n 1 wordlists/smb-spray.txt)" -o docs/resultados-smb.txt
python3 scripts/teste_dvwa.py --url "$DVWA" | tee docs/resultados-dvwa.txt
