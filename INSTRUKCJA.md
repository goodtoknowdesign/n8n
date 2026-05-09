# Instrukcja instalacji n8n na VPS Cyberfolks

## Co to robi?

Uruchamia n8n z:
- **Traefik** jako reverse proxy (automatyczny SSL od Let's Encrypt)
- **PostgreSQL** jako baza danych
- Automatycznym przekierowaniem HTTP → HTTPS

---

## Krok 1: Połącz się z serwerem przez SSH

```bash
ssh root@185.201.112.9
```

---

## Krok 2: Pobierz pliki konfiguracyjne

```bash
cd /opt
git clone https://github.com/goodtoknowdesign/n8n.git n8n-setup
cd n8n-setup
git checkout claude/setup-n8n-vps-VUI8l
```

---

## Krok 3: Uruchom skrypt instalacyjny

```bash
bash setup.sh
```

Skrypt zainstaluje Docker i skonfiguruje firewall.

---

## Krok 4: Skonfiguruj plik .env

```bash
cp .env.example .env
nano .env
```

Uzupełnij wszystkie wartości:

| Zmienna | Opis | Przykład |
|---------|------|---------|
| `DOMAIN` | Twoja subdomena dla n8n | `n8n.mojastrona.pl` |
| `ACME_EMAIL` | Email do SSL | `admin@mojastrona.pl` |
| `TIMEZONE` | Strefa czasowa | `Europe/Warsaw` |
| `POSTGRES_PASSWORD` | Hasło do bazy danych | (wygeneruj silne hasło) |
| `N8N_ENCRYPTION_KEY` | Klucz szyfrowania | (patrz niżej) |

### Generowanie bezpiecznego klucza szyfrowania:
```bash
openssl rand -hex 32
```

---

## Krok 5: Skieruj domenę na serwer

W panelu DNS swojej domeny dodaj rekord A:

```
Typ: A
Nazwa: n8n  (lub inna subdomena)
Wartość: 185.201.112.9
TTL: 300
```

**Poczekaj 5-15 minut** na propagację DNS przed uruchomieniem.

---

## Krok 6: Uruchom n8n

```bash
docker compose up -d
```

Pierwsze uruchomienie pobiera obrazy Docker (~500MB) - poczekaj 2-3 minuty.

---

## Krok 7: Sprawdź czy działa

```bash
# Status kontenerów
docker compose ps

# Logi n8n (Ctrl+C aby wyjść)
docker compose logs -f n8n

# Logi Traefik (SSL)
docker compose logs -f traefik
```

Otwórz przeglądarkę: `https://TWOJA-DOMENA` - pojawi się kreator pierwszego użytkownika n8n.

---

## Zarządzanie

```bash
# Zatrzymaj
docker compose down

# Restart
docker compose restart n8n

# Aktualizacja n8n do najnowszej wersji
docker compose pull n8n
docker compose up -d n8n

# Backup danych
docker run --rm -v n8n-setup_n8n_data:/data -v $(pwd):/backup alpine \
  tar czf /backup/n8n_backup_$(date +%Y%m%d).tar.gz -C /data .
```

---

## Rozwiązywanie problemów

**SSL nie działa / certyfikat nie generuje się:**
- Sprawdź czy DNS wskazuje na serwer: `nslookup n8n.twojadomena.pl`
- Sprawdź logi Traefik: `docker compose logs traefik`

**n8n nie odpowiada:**
- Sprawdź czy baza danych działa: `docker compose ps postgres`
- Sprawdź logi: `docker compose logs n8n`

**Zresetuj wszystko i zacznij od nowa:**
```bash
docker compose down -v   # UWAGA: usuwa dane!
docker compose up -d
```
