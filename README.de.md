# Funkturm

**Internetradio für AV-Receiver und Netzwerkradios, deren vTuner-Dienst abgeschaltet ist.**

Viele AV-Receiver und Netzwerkradios von etwa 2008 bis 2018 haben ihre Senderliste von vTuner bezogen. Seit dieser Dienst für die meisten Geräte nicht mehr funktioniert, bleibt der Eingang „Internet Radio“ oder „NET RADIO“ leer. Funkturm ist ein kleiner Server fürs Heimnetz, der dem Gerät anstelle von vTuner antwortet. So funktioniert das Internetradio wieder.

🇬🇧 [English description](README.md)

![Funkturm-Webseite: eigene Sender mit Logos, „Jetzt läuft“ mit Plattencover](images/web-stations.png)

<p>
<img src="images/web-search.png" alt="Sender suchen in Radio-Browser und laut.fm, gefiltert nach Format und Qualität" width="68%">
<img src="images/web-phone.png" alt="Die Webseite auf dem iPhone" width="28%">
</p>

- Eine einzige Datei, keine Abhängigkeiten. Läuft auf Raspberry Pi, NAS, kleiner VM oder LXC und auf jedem Linux-PC.
- **Eigene Sender:** deine eigene Senderliste, nach Tags in Ordner sortiert.
- **Eingebauter DNS-Server:** kein Pi-hole nötig. Am Gerät die Funkturm-IP als DNS-Server eintragen; vTuner-Namen gehen an Funkturm, alles andere an deinen Router.
- **Radio-Browser:** rund 50.000 Sender von [radio-browser.info](https://www.radio-browser.info), nach Land, Genre, Sprache, neu und beliebt.
- **laut.fm:** rund 17.000 weitere Sender nach Genre, die meisten Hörer zuerst.
- **„Jetzt läuft“** in der Webseite: Interpret und Titel aus dem Stream, mit Plattencover.
- **Logos ergänzen:** holt fehlende Senderlogos aus Radio-Browser oder von der Homepage des Senders.
- **Sortierung und Filter am Gerät:** Radio-Browser-Listen nach Beliebtheit, A–Z, Bitrate oder neueste; laut.fm nach Hörern oder A–Z; eigene Sender A–Z oder in eigener Reihenfolge (per Ziehen). Ein Spam-Filter blendet Sender aus, deren Name nur mit Zeichen wie „__“ oder „*“ beginnt, um in A–Z-Listen oben zu stehen.
- **Webseite** für die Senderliste: Sender suchen, anlegen, ändern, vorhören und aus Radio-Browser übernehmen. Deutsch und Englisch, hell und dunkel.
- **Stream-Prüfung:** Tote Sender und Formate, die dein Gerät nicht abspielen kann, werden am Gerät ausgeblendet.
- **Stream-Proxy:** Ältere Geräte können oft kein https, keine Umleitungen und keine Playlists. Funkturm reicht solche Streams als einfaches http weiter, damit das Gerät sie trotzdem spielt.
- **Umwandlung nach MP3** (mit ffmpeg) für Formate, die dein Gerät nicht kann, auch HLS. Auf Wunsch je Sender mit angeglichener Lautstärke.
- **Favoriten, „Zuletzt gehört“, „Meistgehört“** als Menüs am Gerät.
- **Podcasts:** in der Webseite suchen (Apple, fyyd, gpodder und weitere) oder Feed-Adresse eintragen, am Gerät wird jeder Podcast ein Ordner, jede Folge ein Sender.
- **Umzug:** Senderlisten aus INI, YAML (YCast), Lesezeichen-XML einlesen und als INI, YAML oder TOML ausgeben.
- **Am Receiver abspielen:** Yamaha-Receiver mit Netzwerksteuerung lassen sich aus der Webseite auf einen Sender schalten.

## Download

Lade unter [Releases](../../releases) das Archiv für deine Hardware herunter:

| Archiv | Hardware |
|---|---|
| `funkturm-…-x86_64-unknown-linux-musl.tar.gz` | PCs, die meisten NAS, VMs, LXC (64 Bit Intel/AMD) |
| `funkturm-…-aarch64-unknown-linux-musl.tar.gz` | Raspberry Pi 3/4/5 mit 64-Bit-System, ARM64-NAS |
| `funkturm-…-armv7-unknown-linux-musleabihf.tar.gz` | Raspberry Pi 2/3 mit 32-Bit-System, ältere ARM-Boards |

Die Programme sind statisch gebaut und laufen auf jeder Linux-Distribution. Den Download prüfst du mit `sha256sum -c SHA256SUMS`.

## Installation

**Debian, Ubuntu, Raspberry Pi OS:** Lade das `.deb` für deine Hardware herunter und installiere es:

| Paket | Hardware |
|---|---|
| `funkturm_…_amd64.deb` | 64 Bit Intel/AMD |
| `funkturm_…_arm64.deb` | Raspberry Pi 3/4/5 mit 64-Bit-System |
| `funkturm_…_armhf.deb` | Raspberry Pi 2/3/4 mit 32-Bit-System |

```sh
sudo apt install ./funkturm_1.0.11_arm64.deb
```

Welches passt, verrät `dpkg --print-architecture`. Ein Update installierst du genauso mit dem neueren `.deb`. Entfernen geht mit `sudo apt remove funkturm`, mit `sudo apt purge funkturm` werden auch Konfiguration und Senderliste gelöscht.

**Jedes andere Linux:** Archiv auspacken und das Installationsskript starten:

```sh
tar xzf funkturm-*-aarch64-unknown-linux-musl.tar.gz
cd funkturm-*/
sudo ./install.sh
```

Für ein Update startest du `sudo ./install.sh` aus dem neueren Archiv. Entfernen geht mit `sudo ./install.sh --uninstall` (Konfiguration und Sender bleiben) oder mit `--purge`.

Beide Wege richten Funkturm als systemd-Dienst ein, legen `/etc/funkturm/funkturm.toml` mit einem zufälligen Token an und starten den Dienst. Konfiguration und Senderliste fasst ein Update nie an. Danach `http://<server-ip>/` im Browser öffnen. Das ist die Webseite für deine Senderliste.

Die Konfiguration prüfst du mit `funkturm check-config -c /etc/funkturm/funkturm.toml`, nach einer Änderung folgt `sudo systemctl restart funkturm`. Die Logs siehst du mit `journalctl -u funkturm -f`.

Funkturm läuft als eigener Systembenutzer `funkturm` (ohne Anmeldung). Dateien: Programm `/usr/bin/funkturm` (Archiv: `/usr/local/bin/funkturm`), Konfiguration `/etc/funkturm/funkturm.toml` (nur für root und `funkturm` lesbar, sie enthält das Admin-Token), Sender und Zustand `/var/lib/funkturm`, Senderlogos `/var/cache/funkturm`. Prüfen: `id funkturm`, `systemctl status funkturm`.

Raspberry Pi Zero und Pi 1 (armv6) werden nicht unterstützt.

### Port 80

Funkturm braucht **Port 80**, weil die Geräte nur diesen Port ansprechen. Die systemd-Unit erlaubt das ohne Root-Rechte. Belegt schon ein anderes Programm Port 80, startet Funkturm nicht (`journalctl -u funkturm` sagt das). Der häufigste Fall ist **Pi-hole auf demselben Rechner**. Dann entweder die Pi-hole-Weboberfläche auf einen anderen Port legen:

```sh
sudo pihole-FTL --config webserver.port '8080o,[::]:8080o'
sudo systemctl restart funkturm
```

Die Pi-hole-Oberfläche ist danach unter `http://<server-ip>:8080/admin` erreichbar. Oder du gibst dem Rechner eine zweite IP-Adresse und trägst sie mit Port 80 bei `listen` in `[server]` und `[admin]` ein.

## Gerät auf Funkturm umleiten (DNS)

Das Gerät fragt einen Namen unter `vtuner.com` an, z. B. `radioyamaha.vtuner.com`. Ein DNS-Server muss **alle Namen unter `vtuner.com`** mit der IP des Funkturm-Servers beantworten. Das können die meisten Router (auch die Fritzbox) nicht. Zwei Wege:

**Ohne eigenen DNS-Server: Funkturms eingebauter DNS.** In `/etc/funkturm/funkturm.toml` vor den `[dns]`-Zeilen das `#` entfernen und deine Adressen eintragen:

```toml
[dns]
listen = "192.168.1.50:53"                 # IP des Funkturm-Servers, Port 53
intercept = ["*.vtuner.com", "*.radiosetup.com", "*.my-noxon.net"]
upstream = ["192.168.1.1"]                 # dein Router (beantwortet alle anderen Namen)
```

Dann `sudo systemctl restart funkturm` und **nur am Gerät** (Netzwerkeinstellungen, „DNS manuell“) `192.168.1.50` als DNS-Server eintragen, nicht im Router. Prüfen: `nslookup radioyamaha.vtuner.com 192.168.1.50` muss `192.168.1.50` liefern. In `listen` die eigene IP des Servers verwenden: `0.0.0.0:53` scheitert unter Ubuntu meist, weil systemd-resolved Port 53 auf 127.0.0.53 belegt. Läuft Pi-hole auf demselben Rechner, lieber Pi-hole nehmen (unten).

**Mit eigenem DNS-Server** (er beantwortet die vTuner-Namen, Funkturms DNS bleibt aus):

- **Pi-hole:** Datei `/etc/dnsmasq.d/99-funkturm.conf` mit `address=/vtuner.com/192.168.1.50` anlegen, dann `pihole restartdns`.
- **AdGuard Home:** Filter → DNS-Umschreibungen → `*.vtuner.com` → `192.168.1.50`.
- **dnsmasq / OpenWrt:** `address=/vtuner.com/192.168.1.50`.

Statt `192.168.1.50` die IP deines Funkturm-Servers eintragen. Das Gerät muss diesen DNS-Server benutzen, entweder per DHCP vom Router oder fest eingetragen in den Netzwerkeinstellungen des Geräts.

Danach das Gerät **eine Minute vom Strom trennen**, denn viele Geräte merken sich den alten Server bis zum Kaltstart. Dann den Internetradio-Eingang wählen.

## Konfiguration

Alles steht in `/etc/funkturm/funkturm.toml`. Die Beispieldatei erklärt jede Einstellung (Kommentare auf Englisch). Die wichtigsten:

| Einstellung | Bedeutung |
|---|---|
| `[server] listen` | Adresse und Port für die Geräte. Muss Port 80 sein. |
| `[admin] listen` | Adresse der Webseite. Dieselbe wie `server.listen` heißt: gleicher Port. Weglassen schaltet die Webseite ab. |
| `[device] codecs`, `https` | Was dein Gerät abspielen kann. Die Vorgabe (nur MP3, kein https) passt für ältere Yamaha-Receiver. Viele Geräte von Denon, Marantz und Onkyo können auch AAC, dann z. B. `codecs = ["MP3", "AAC"]`. |
| `[lautfm]` | Menüpunkt `lautfm`: rund 17.000 Sender von laut.fm, nach Genre, die meisten Hörer zuerst. Offene Schnittstelle ohne Schlüssel, braucht Radio-Browser zum Abspielen. Abschalten: den `[[menu]]`-Block mit `kind = "lautfm"` löschen. |
| `[podcasts]` Suche, `[nowplaying]` | Podcast-Suche in der Webseite (Vorgabe: Apple iTunes, fyyd, gpodder) und „Jetzt läuft“ mit Plattencover (Vorgabe: iTunes, dann Deezer). Weitere Dienste trägst du selbst ein, auch eigene mit JSON-Antwort und API-Schlüssel; Beispiele in `funkturm.example.toml`. |
| `[transcode]` | Umwandlung nach MP3 für Sender, die dein Gerät nicht abspielen kann (AAC, OGG, FLAC …, auch HLS-Sender wie BBC oder Radio France). Braucht ffmpeg. Das `.deb` installiert es bewusst nicht mit: Debians ffmpeg zieht rund 280 Bibliotheken nach (Grafik, Ton, Schriften). Fehlt ffmpeg, fragt die Installation, ob sie eine statische ffmpeg-Datei ohne Grafik-Bibliotheken (eine Datei, 20–45 MB) nach `/usr/local/bin` holen soll. Später geht das mit `sudo funkturm-get-ffmpeg`. Eine eigene ffmpeg-Datei geht über `[transcode] ffmpeg = "/pfad/zu/ffmpeg"`. Ohne ffmpeg bleiben solche Sender ausgeblendet. Bitrate einstellbar, Vorgabe 192 kbit/s. |
| `[radiobrowser] url` | Eigener Radio-Browser-Server (optional). Ohne Angabe werden die öffentlichen Server genutzt. |
| `[favorites]` | Datei für die Lesezeichen (Menüpunkt `favorites`). Entfernen in der Webseite. |
| `[podcasts]` | Podcasts (Menüpunkt `podcasts`): Datei mit den Feeds, Folgen je Feed, Zwischenspeicher. Feeds pflegst du in der Webseite (Knopf „Podcasts“). |
| `[logo]` | Senderlogos über Funkturm: Größe, `jpg` oder `png`, Ordner für den Zwischenspeicher. |
| `[[receiver]]` | Yamaha-Receiver, die die Webseite fernsteuern darf („Auf … abspielen“): Name und Adresse. |
| `[[menu]]` | Das Hauptmenü am Gerät: Einträge, Reihenfolge, Titel je Sprache. Neben Radio-Browser-Listen auch „Zuletzt gehört“ (`recent`) und „Meistgehört“ (`mostplayed`). |
| `[mystations] file` | Deine Senderliste. Die Webseite speichert hierhin, die vorige Fassung bleibt als `.bak`. |

`stations.example.toml` zeigt das Format der Senderliste, falls du sie lieber von Hand schreibst.

Umzug: Über „Import/Export“ in der Webseite liest Funkturm Senderlisten als INI (`Name=URL|Logo`), YAML wie bei YCast, Lesezeichen-XML oder die eigene TOML-Datei ein, mit Vorschau vor dem Übernehmen. Ausgeben geht als INI, YAML und TOML.

## Welche Geräte gehen?

Funkturm spricht das vTuner-Protokoll, das Receiver und Radios bis zum Ende von vTuner benutzt haben.

| Gerät | Stand |
|---|---|
| Yamaha DSP-Z7 | ✅ getestet: Menüs, Blättern, alle Senderquellen, Abspielen |
| Andere Yamaha-Receiver und Netzwerkplayer mit „NET RADIO“ (etwa 2008–2016) | 🟡 sehr wahrscheinlich, gleiches Protokoll |
| Denon, Marantz (vor HEOS) | 🟡 sollte gehen, noch nicht getestet |
| Onkyo, Pioneer, Integra | 🟡 sollte gehen, noch nicht getestet |
| Andere Radios mit vTuner (manche Sangean, Grundig, Medion, Hama …) | ❔ unbekannt |
| Radios mit Frontier-Silicon-Plattform „UNDOK“, MusicCast, HEOS, TuneIn-Geräte | ❌ nutzen kein vTuner, da hilft Funkturm nicht |

**Bitte melde dein Gerät**, ob es funktioniert oder nicht: [Issue anlegen](../../issues/new/choose). Jede Meldung hilft anderen mit dem gleichen Gerät.

## Sicherheit

Die Webseite hat noch **keine Anmeldung**. Funkturm nur im Heimnetz betreiben und nie aus dem Internet erreichbar machen.

## Wenn es nicht geht

- **Das Gerät meldet „Verbindung nicht möglich“ o. ä.:** Prüfe die DNS-Umleitung mit `nslookup radioyamaha.vtuner.com <dns-server-ip>` und trenne das Gerät dann vom Strom.
- **Die Menüs gehen, aber ein Sender spielt nicht:** Sieh dir den Sender auf der Webseite an. Dort steht, warum ein Stream ausgeblendet ist, über den Proxy läuft oder nach MP3 umgewandelt wird. Steht dort „Format AAC wird vom Gerät nicht unterstützt“, fehlt ffmpeg: installieren und `sudo systemctl restart funkturm`.
- **Unbekannte Anfragen:** Geräte anderer Marken fragen eventuell Seiten an, die Funkturm noch nicht kennt. Sie stehen im Log als `Unbekannte Route` mit der URL. Bitte diese Zeilen ins Issue kopieren.
- Für mehr Details im Log `Environment=RUST_LOG=debug` in der systemd-Unit eintragen.

## Lizenz

Funkturm ist Freeware für die private Nutzung. Copyright © 2026 TheBossMe. Die Bedingungen stehen in [LICENSE](LICENSE). Die enthaltenen Open-Source-Bibliotheken stehen mit ihren Lizenzen in `THIRD-PARTY-LICENSES.txt`.

Die Senderdaten kommen von [radio-browser.info](https://www.radio-browser.info), einem freien Gemeinschaftsprojekt. Danke!

„vTuner“ und die genannten Gerätemarken sind Marken ihrer Inhaber und werden nur verwendet, um die Kompatibilität zu beschreiben. Funkturm hat mit keinem von ihnen etwas zu tun.
