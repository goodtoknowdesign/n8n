# Konfiguracja Notion dla Content Machine

## Krok 1: Stwórz integrację Notion

1. Wejdź na: https://www.notion.so/my-integrations
2. Kliknij **"New integration"**
3. Nazwa: `n8n Content Machine`
4. Capabilities: zaznacz wszystkie (Read, Update, Insert)
5. Skopiuj **"Internal Integration Token"** - wklej do n8n jako credentials

---

## Krok 2: Stwórz dwie bazy danych w Notion

### Baza 1: "Daily Design Digest" 📰

Stwórz nową stronę w Notion → wybierz "Database (full page)"

**Właściwości bazy:**
| Nazwa kolumny | Typ | Opis |
|---------------|-----|------|
| Title | Title | Tytuł raportu (np. "Digest 2026-05-09") |
| Date | Date | Data raportu |
| Status | Select | `New` / `Reviewed` / `Content Created` |
| Topics JSON | Text | (wewnętrzny - surowe dane od AI) |

### Strony wewnątrz każdego Digestu (tworzone przez n8n automatycznie):

```
📰 Digest 2026-05-09

🔥 TOP 5 GORĄCYCH TEMATÓW DNIA

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

#1 ⭐⭐⭐⭐⭐ | POTENCJAŁ: 5/5
[TYTUŁ TEMATU]
📊 Engagement: [liczba komentarzy/upvotów]
🔍 Źródło: [Reddit/Google News/YT]
📝 O co chodzi: [2-3 zdania]
💡 Dlaczego jest gorące: [1-2 zdania]
🎯 Kąty narracji:
  → Kąt 1: [propozycja]
  → Kąt 2: [propozycja]
  → Kąt 3: [prowokacyjny/kontrowersyjny]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

#2 ⭐⭐⭐⭐ | POTENCJAŁ: 4/5
...

[powtórzone dla #3, #4, #5]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

👉 WYBIERZ TEMAT: Napisz numer (1-5) w komentarzu do tej strony
   lub zmień Status na "Ready to Generate" i wpisz numer w polu "Selected Topic"
```

**Dodaj do bazy właściwości:**
| Nazwa kolumny | Typ |
|---------------|-----|
| Selected Topic | Number (1-5) |
| Status | Select: `Waiting` / `Topic Selected` / `Content Ready` |

---

### Baza 2: "Content Packages" 🎬

**Właściwości:**
| Nazwa kolumny | Typ | Opis |
|---------------|-----|------|
| Title | Title | Tytuł tematu |
| Date Created | Date | Kiedy wygenerowano |
| Source Digest | Relation | Powiązanie z Digest |
| Platform | Multi-select | Instagram, YouTube, TikTok, LinkedIn |
| Status | Select | `Draft` / `Editing` / `Scheduled` / `Published` |
| Content Potential | Number | Ocena AI 1-5 |
| Reel Script 1 | Text | Skrypt rolki #1 |
| Reel Script 2 | Text | Skrypt rolki #2 |
| Reel Script 3 | Text | Skrypt rolki #3 |
| YouTube Script | Text | Scenariusz długiego filmu (jeśli potential >= 4) |
| Post Instagram | Text | Post na Instagram |
| Post LinkedIn | Text | Post na LinkedIn |
| Post TikTok | Text | Opis TikTok |
| Hashtags | Text | 30 hashtagów pogrupowanych |
| Image Prompts | Text | Prompty do grafik (Canva AI / Midjourney) |
| YouTube SEO | Text | Tytuł YT + opis + tagi |
| Notes | Text | Twoje notatki |

---

## Krok 3: Połącz bazy z integracją

Dla każdej bazy:
1. Kliknij **"..."** (trzy kropki) w prawym górnym rogu
2. **Connections** → **Add connections**
3. Wybierz swoją integrację `n8n Content Machine`

---

## Krok 4: Skopiuj ID baz danych

URL bazy wygląda tak:
`https://www.notion.so/TWOJ-WORKSPACE/**32-ZNAKI-TO-DATABASE-ID**?v=...`

Zapisz oba ID - będą potrzebne do konfiguracji workflow w n8n:
- `DAILY_DIGEST_DB_ID` = ________________________________
- `CONTENT_PACKAGES_DB_ID` = ________________________________
