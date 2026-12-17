#!/usr/bin/env bash
set -u

if [ "$#" -ne 1 ]; then
  echo "Usage: $0 <domain.com>"
  echo "Example: $0 example.com"
  exit 1
fi

DOMAIN="$1"

if ! echo "$DOMAIN" | grep -Eq '^[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$'; then
  echo "[!] Invalid domain format. Pass a domain name only (e.g., example.com)."
  exit 1
fi

TIMESTAMP="$(date +%Y%m%d_%H%M%S)"
OUTDIR="output"
OUTFILE="${OUTDIR}/${DOMAIN}_${TIMESTAMP}.txt"
mkdir -p "$OUTDIR"

{
  echo "=========================================="
  echo " Passive Recon Report: ${DOMAIN}"
  echo " Generated (UTC): $(date -u '+%Y-%m-%d %H:%M:%S')"
  echo " Note: Authorized / educational use only"
  echo "=========================================="
  echo

  echo "[1] WHOIS Summary"
  echo "------------------------------------------"
  if command -v whois >/dev/null 2>&1; then
    WHOIS_OUT="$(whois "$DOMAIN" 2>/dev/null || true)"
    MATCHED="$(printf '%s\n' "$WHOIS_OUT" | grep -iE 'Domain Name:|Registrar:|Creation Date:|Registry Expiry Date:|Updated Date:|Name Server:' || true)"
    if [ -n "$MATCHED" ]; then
      printf '%s\n' "$MATCHED"
    else
      echo "(No matching WHOIS fields returned)"
    fi
  else
    echo "(whois not installed - run: sudo apt install whois)"
  fi
  echo

  echo "[2] DNS Records"
  echo "------------------------------------------"
  if command -v dig >/dev/null 2>&1; then
    for TYPE in A AAAA MX NS TXT; do
      echo "--- ${TYPE} ---"
      DNS_OUT="$(dig +short "$DOMAIN" "$TYPE" 2>/dev/null | sed '/^$/d' || true)"
      if [ -n "$DNS_OUT" ]; then
        printf '%s\n' "$DNS_OUT"
      else
        echo "(No record returned)"
      fi
    done
  else
    echo "(dig not installed - run: sudo apt install dnsutils)"
  fi
  echo

  echo "[3] HTTP Headers & Security Header Check"
  echo "------------------------------------------"
  if command -v curl >/dev/null 2>&1; then
    HEADERS="$(curl -sS -I -L --max-time 10 "https://${DOMAIN}" 2>&1 || true)"
    if [ -n "$HEADERS" ]; then
      printf '%s\n' "$HEADERS"
    else
      echo "(No response headers returned)"
    fi
    echo
    echo "--- Notable Security Headers Present ---"
    SEC_HEADERS="$(printf '%s\n' "$HEADERS" | grep -iE '^(strict-transport-security|content-security-policy|x-frame-options|x-content-type-options|referrer-policy|permissions-policy):' || true)"
    if [ -n "$SEC_HEADERS" ]; then
      printf '%s\n' "$SEC_HEADERS"
    else
      echo "(None detected in response headers)"
    fi
  else
    echo "(curl not installed)"
  fi
  echo

  echo "[4] Public Metadata Files"
  echo "------------------------------------------"
  if command -v curl >/dev/null 2>&1; then
    echo "--- robots.txt ---"
    ROBOTS="$(curl -sSfL --max-time 10 "https://${DOMAIN}/robots.txt" 2>/dev/null || true)"
    if [ -n "$ROBOTS" ]; then
      printf '%s\n' "$ROBOTS" | head -n 40
    else
      echo "(Not found or inaccessible)"
    fi
    echo
    echo "--- .well-known/security.txt ---"
    SECTXT="$(curl -sSfL --max-time 10 "https://${DOMAIN}/.well-known/security.txt" 2>/dev/null || true)"
    if [ -n "$SECTXT" ]; then
      printf '%s\n' "$SECTXT" | head -n 40
    else
      echo "(Not found or inaccessible)"
    fi
  else
    echo "(curl not installed)"
  fi
  echo
} | tee "$OUTFILE"

echo "[+] Report saved to: ${OUTFILE}"
