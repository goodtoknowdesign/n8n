#!/bin/bash
# Skrypt instalacyjny n8n na VPS (Ubuntu/Debian)
# Uruchom jako root lub z sudo: bash setup.sh

set -e

echo "========================================"
echo "  Instalacja n8n na VPS - Cyberfolks"
echo "========================================"

# Sprawdz czy jestesmy rootem
if [ "$EUID" -ne 0 ]; then
  echo "BLAD: Uruchom skrypt jako root (sudo bash setup.sh)"
  exit 1
fi

# 1. Aktualizacja systemu
echo ""
echo "[1/6] Aktualizacja systemu..."
apt-get update -qq && apt-get upgrade -y -qq

# 2. Instalacja zaleznosci
echo ""
echo "[2/6] Instalacja zaleznosci (curl, git, ufw)..."
apt-get install -y -qq curl git ufw

# 3. Instalacja Docker
echo ""
echo "[3/6] Instalacja Docker..."
if ! command -v docker &> /dev/null; then
  curl -fsSL https://get.docker.com | sh
  systemctl enable docker
  systemctl start docker
  echo "Docker zainstalowany pomyslnie."
else
  echo "Docker juz zainstalowany: $(docker --version)"
fi

# 4. Instalacja Docker Compose
echo ""
echo "[4/6] Instalacja Docker Compose..."
if ! command -v docker compose &> /dev/null; then
  apt-get install -y -qq docker-compose-plugin
  echo "Docker Compose zainstalowany."
else
  echo "Docker Compose juz zainstalowany."
fi

# 5. Konfiguracja firewalla
echo ""
echo "[5/6] Konfiguracja firewalla (ufw)..."
ufw --force reset
ufw default deny incoming
ufw default allow outgoing
ufw allow ssh
ufw allow 80/tcp
ufw allow 443/tcp
ufw --force enable
echo "Firewall skonfigurowany."

# 6. Sprawdzenie pliku .env
echo ""
echo "[6/6] Sprawdzanie konfiguracji..."
if [ ! -f ".env" ]; then
  echo ""
  echo "UWAGA: Brak pliku .env!"
  echo "Wykonaj nastepujace kroki:"
  echo ""
  echo "  cp .env.example .env"
  echo "  nano .env"
  echo ""
  echo "Uzupelnij wszystkie wartosci w pliku .env, a nastepnie uruchom:"
  echo "  docker compose up -d"
  exit 1
fi

echo ""
echo "========================================"
echo "  Konfiguracja gotowa!"
echo "========================================"
echo ""
echo "Uruchom n8n komenda:"
echo "  docker compose up -d"
echo ""
echo "Sprawdz logi:"
echo "  docker compose logs -f n8n"
echo ""
