# Funkturm unter Windows und auf dem Mac

Funkturm ist ein Linux-Programm und muss immer laufen, denn der Receiver fragt es jedes Mal, wenn du Internetradio einschaltest. Ein Raspberry Pi oder ein NAS ist dafür meist der bessere Platz. Wenn du trotzdem deinen PC oder Mac nehmen willst:

🇬🇧 [English guide](WINDOWS-MAC.md)

**Stand: Diese Schritte folgen den Anleitungen von Microsoft und Docker. Auf echten Rechnern haben wir sie noch nicht ausprobiert.** [Sag uns bitte](../../issues/new/choose), wie es gelaufen ist.

## Windows: mit WSL 2

Eine eigene Windows-Fassung gibt es nicht. Windows kann selbst ein Linux ausführen (WSL 2), und darin läuft Funkturm wie auf jedem Ubuntu.

**Du brauchst:**

| Was | Warum |
|---|---|
| Windows 11 ab Version 22H2 | Nur damit kommt das Linux direkt in dein Heimnetz („mirrored“). Windows 10 kann das nicht, nimm dann einen Raspberry Pi oder ein NAS. |
| Virtualisierung im BIOS/UEFI eingeschaltet | WSL 2 braucht sie. Zu sehen im Task-Manager → Leistung → CPU. |
| Port 80 unter Windows frei | Receiver benutzen nur Port 80. In der PowerShell prüfen: `netstat -ano \| findstr :80`. IIS und einige andere Programme belegen ihn. |
| Feste Adresse für den PC | Im Router einstellen. Der Receiver muss Funkturm dort finden. |
| Der PC läuft und schläft nicht ein | Ohne Funkturm kein Internetradio. |

**Einrichten:**

1. PowerShell als Administrator öffnen, danach Windows neu starten, falls verlangt:

```powershell
wsl --install -d Ubuntu
```

2. Im eigenen Benutzerordner die Datei `.wslconfig` anlegen (`notepad $env:USERPROFILE\.wslconfig`). Die erste Einstellung holt Linux ins Heimnetz, die anderen verhindern, dass es ohne offenes Fenster abgeschaltet wird:

```ini
[wsl2]
networkingMode=mirrored
vmIdleTimeout=-1

[general]
instanceIdleTimeout=-1
```

3. Geräte aus dem Heimnetz hereinlassen (PowerShell als Administrator), dann WSL neu starten:

```powershell
Set-NetFirewallHyperVVMSetting -Name '{40E0AC32-46A5-438A-A0B2-2B479E8F2E90}' -DefaultInboundAction Allow
wsl --shutdown
```

Das öffnet alle Ports des Linux in WSL für dein Netz, also nur zu Hause machen.

4. Ubuntu starten und das `.deb` aus den [Releases](../../releases) installieren:

```sh
sudo apt update
sudo apt install ./funkturm_1.0.49_amd64.deb
```

5. `http://<Adresse des PCs>/` auf dem Handy öffnen. Geht das, kommt auch der Receiver hin.

**Nach einem Neustart von Windows** startet Linux erst, wenn es gerufen wird. Lege dafür in der Aufgabenplanung eine Aufgabe „Bei Anmeldung“ an, mit dem Programm `wsl.exe` und den Argumenten `-d Ubuntu --exec true`.

Auch das [Docker-Abbild](DOCKER.de.md) läuft darin, das `.deb` ist aber einfacher.

## Mac

Eine eigene Mac-Fassung gibt es nicht. Zwei Wege:

### Linux in einer virtuellen Maschine (alles geht)

Du brauchst ein Programm für virtuelle Maschinen, zum Beispiel [UTM](https://mac.getutm.app) (kostenlos), etwa 1 GB Arbeitsspeicher und 10 GB Platz.

1. Debian oder Ubuntu Server installieren: ARM64 für Macs mit Apple-Chip (M1 oder neuer), AMD64 für Intel-Macs.
2. Das Netzwerk der virtuellen Maschine auf **„Bridged“** stellen. Sie bekommt dann eine eigene Adresse im Heimnetz, Port 80 ist frei, und die Gerätesuche geht.
3. Das `.deb` (`arm64` oder `amd64`) wie in der [README](README.de.md#installation) installieren.

### Docker Desktop (mit Einschränkungen)

Du brauchst Docker Desktop und einen freien Port 80. Statt 192.168.1.50 die Adresse deines Macs eintragen:

```sh
echo "FUNKTURM_HOST=192.168.1.50" > .env
curl -O https://raw.githubusercontent.com/TheBossME/funkturm/main/docker/compose.ports.yaml
docker compose -f compose.ports.yaml up -d
```

| | Virtuelle Maschine | Docker Desktop |
|---|---|---|
| Menüs und Abspielen am Receiver | ja | ja |
| Sonos und Bose | ja | ja, von Hand eintragen |
| „Geräte suchen“ | ja | nein |
| Einstellungen je Gerät (Sprache, Tonformat) | ja | nein, alle Geräte sehen gleich aus |
| Eingebauter DNS-Server | ja | nicht vorbereitet, nimm Pi-hole, AdGuard Home oder Ähnliches |

Der Mac muss wach bleiben: Systemeinstellungen → Energie (oder Batterie → Optionen) → automatischen Ruhezustand verhindern.
