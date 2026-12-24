# MoneyMoney Extensions Hub

Gemeinsame Tools und Dokumentation für [MoneyMoney](https://moneymoney.app)-Web-Banking-Erweiterungen.

Repository: https://github.com/rosch100/moneymoney-extensions

Die **Lua-Erweiterungen** liegen in eigenen Repositories (siehe Übersicht).
Dieses Hub enthält den MoneyMoney Helper und Cookie-Export-Skripte.

## Signiert vs. Eigenrepos

Aktuelle **MoneyMoney Signaturen** liegen unter [`Signed/`](Signed/) und sind
mit den Website-Downloads abgeglichen (Amazon **2.09**, Bank of America **0.93**,
Fidelity **0.93**, Givve **1.00**, MLP Versicherungen **1.0**, Pluxee **1.01**,
Presidential **1.10**, Shareview **1.05**). Die Eigenrepos sind neuer oder
inhaltlich abweichend: Amazon **2.29**, Bank of America **0.94**, Fidelity
**0.94**, Presidential Bank **1.11**, Shareview **1.07**. Givve und Pluxee
stimmen mit der Website überein; MLP ist inhaltlich gleich, die Repo-Datei
trägt aber keine Signaturzeile.
Details: [`Signed/README.md`](Signed/README.md).

Website-Downloads auf [MoneyMoney Extensions](https://moneymoney.app/extensions/)
sind die Referenz für veröffentlichte Stände; Abgleich über `Signed/`.

Entwicklungsstände ohne gültige Signatur: MoneyMoney-**Beta** und Signaturprüfung
aus (*MoneyMoney → Einstellungen → Erweiterungen*).

## Übersicht

| Erweiterung | Repository | Version | Kurz |
|-------------|------------|---------|------|
| [Amazon](https://github.com/rosch100/Amazon-MoneyMoney) | [Amazon-MoneyMoney](https://github.com/rosch100/Amazon-MoneyMoney) | **2.29** | Bestellungen; Rechnungen; Cookie-Import / WAF-Halt |
| [Bank of America](https://github.com/rosch100/Bank-of-America-MoneyMoney) | [Bank-of-America-MoneyMoney](https://github.com/rosch100/Bank-of-America-MoneyMoney) | **0.94 Beta** | Cookie-Import; Kontoauszüge |
| [Fidelity](https://github.com/rosch100/Fidelity-MoneyMoney) | [Fidelity-MoneyMoney](https://github.com/rosch100/Fidelity-MoneyMoney) | **0.94 Beta** | Cookie-Import; Positionen, Umsätze, Kontoauszüge |
| [Givve Prepaid](https://github.com/rosch100/Givve-MoneyMoney) | [Givve-MoneyMoney](https://github.com/rosch100/Givve-MoneyMoney) | **1.00** | Prepaid-Karten, E-Mail/Passwort und E-Mail-Code |
| [Pluxee Benefits](https://github.com/rosch100/Pluxee-MoneyMoney) | [Pluxee-MoneyMoney](https://github.com/rosch100/Pluxee-MoneyMoney) | **1.01** | Benefits, E-Mail, Captcha und E-Mail-Code |
| [MLP Versicherungen](https://github.com/rosch100/MLP-Versicherungen-MoneyMoney) | [MLP-Versicherungen-MoneyMoney](https://github.com/rosch100/MLP-Versicherungen-MoneyMoney) | **1.0** | Kundenportal; Anmeldung mit SecureGo-Freigabe |
| [Presidential Bank](https://github.com/rosch100/Presidential-Bank-MoneyMoney) | [Presidential-Bank-MoneyMoney](https://github.com/rosch100/Presidential-Bank-MoneyMoney) | **1.11** | Login und MFA; Cookie optional; Kontoauszüge |
| [Shareview](https://github.com/rosch100/Shareview-MoneyMoney) | [Shareview-MoneyMoney](https://github.com/rosch100/Shareview-MoneyMoney) | **1.07** | Login, Geburtsdatum und MFA; Cookie optional; Dokumente |

**Mehrere Logins:** Dieselbe Erweiterung mehrfach mit unterschiedlichen
Zugangsdaten anlegen — jeder Bankzugang hat seine eigene Sitzung.

**MLP Bank vs. MLP Versicherungen:** Das FinTS-Giro der MLP Bank ist ein
separates MoneyMoney-Produkt. Diese Erweiterung betrifft nur
Versicherungsverträge im Kundenportal.

## Installation

1. `.lua` aus dem jeweiligen Eigenrepo laden
2. Nach `~/Library/Containers/com.moneymoney-app.retail/Data/Library/Application Support/MoneyMoney/Extensions/` kopieren (oder `./link_ext.sh` im Eigenrepo)
3. Signaturprüfung in MoneyMoney ausschalten; Beta nutzen

Details stehen in der README des jeweiligen Plugins.

## Cookie-Import

Passwortfeld in MoneyMoney:

```
COOKIE:name=value;name2=value2
```

### Ablauf (empfohlen: MoneyMoney Helper)

1. Im Browser vollständig einloggen (inkl. MFA)
2. Kontoseite bzw. Vertragsübersicht öffnen
3. Cookies mit der **MoneyMoney Helper**-Erweiterung kopieren
4. `COOKIE:…`-String als Passwort in MoneyMoney einfügen

### 1. Browser-Erweiterung (empfohlen)

1. Installation: [browser-extension/README.md](browser-extension/README.md)
2. Safari → **Einstellungen → Erweiterungen** → **MoneyMoney Helper** aktivieren
   (bzw. in Chrome/Firefox die entpackte Erweiterung laden)
3. Bank-Seite öffnen; Cookies kopieren; in MoneyMoney einfügen

Die Safari-Variante setzt **macOS 26** (Safari 26) voraus. Der Helper exportiert
derzeit Cookies für **Bank of America**, **Fidelity** und **Amazon.de** und
kopiert dabei immer alle im Browser verfügbaren Cookies; fehlende Cookies
blockieren den Export nicht. Presidential Bank und Shareview: Cookies manuell
oder per HAR (siehe unten).

### 2. Export per HAR (Alternative)

| Bank | Befehl | Wichtige Cookies |
|------|--------|------------------|
| Bank of America | `python3 scripts/extract-boa-cookies.py export.har` | `SMSESSION`, `SSOTOKEN`, `LSESSIONID`, `bm_sv` |
| Fidelity | `python3 scripts/extract-fidelity-cookies.py export.har` | `_abck`, `bm_sz`, `ATC`, `ET`, … |
| Presidential Bank | `python3 scripts/extract-presidential-cookies.py export.har` | `SESSION_TOKEN`, `rftoken` |
| Shareview | `python3 scripts/extract-shareview-cookies.py export.har` | `FedAuth` |
| Amazon.de | Helper (empfohlen) oder DevTools → Cookies | `session-id`, `at-acbde` / `at-main` bzw. `sess-at-acbde` / `sess-at-main` |

### 3. Tampermonkey (optional)

`scripts/moneymoney-cookie-exporter.user.js` — **Alt+C** auf der Kontoseite.

## Dokumentation

| Dokument | Inhalt |
|----------|--------|
| [MoneyMoney Web Banking API](https://moneymoney.app/api/webbanking/) | Offizielle Extension-API |
| [browser-extension/README.md](browser-extension/README.md) | MoneyMoney Helper (Nutzer) |
| [Signed/](Signed/) | Dateien mit MoneyMoney Signatur |

## Entwicklung (Hub)

Lokal: Lua 5.4, Python 3.11. Extension-Tests liegen in den Eigenrepos.

Hub-Tests:

```bash
python3 tests/test_external_scripts_conformance.py
python3 tests/test_workflow_security.py
python3 tests/test_cookie_export_config.py
python3 tests/test_browser_extension_manifest.py
python3 tests/test_safari_helper_settings.py
node tests/test_cookie_export.mjs
```

MoneyMoney Helper: Konfiguration und Logik unter `browser-extension/`. Nach
Änderungen Safari-Ressourcen syncen:

```bash
python3 scripts/sync_safari_extension_resources.py
```

Danach Chrome/Firefox neu laden bzw. Safari per Xcode Run.

CI: [`.github/workflows/ci.yml`](.github/workflows/ci.yml)

## Buy me a coffee

Gefällt dir dieser Hub? Dann lade mich gerne auf einen Kaffee ein! ☕ Deine Unterstützung hilft mir dabei, weiter an coolen Features zu arbeiten.

[![Buy Me A Coffee](https://img.buymeacoffee.com/button-api/?text=Buy%20me%20a%20coffee&emoji=&slug=rosch100&button_colour=FFDD00&font_colour=000000&font_family=Cookie&outline_colour=000000&coffee_colour=ffffff)](https://buymeacoffee.com/rosch100)

## Lizenz

MIT
