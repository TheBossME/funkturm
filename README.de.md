# Funkturm

**Internetradio für AV-Receiver und Netzwerkradios, deren vTuner-Dienst abgeschaltet ist.**

Viele AV-Receiver und Netzwerkradios von etwa 2008 bis 2018 haben ihre Senderliste von vTuner bezogen. Seit dieser Dienst für die meisten Geräte nicht mehr funktioniert, bleibt der Eingang „Internet Radio“ oder „NET RADIO“ leer. Funkturm ist ein kleiner Server fürs Heimnetz, der dem Gerät anstelle von vTuner antwortet. So funktioniert das Internetradio wieder.

**Nicht nur für Yamaha:** Funkturm spricht das vTuner-Protokoll, und das haben auch Geräte von Denon, Marantz, Onkyo, Pioneer, Integra und anderen Marken benutzt. Ausprobiert ist bisher ein Yamaha DSP-Z7, bei den anderen sollte es gehen, ist aber noch nicht getestet. Hast du so ein Gerät? [Sag uns, ob es funktioniert](../../issues/new/choose). Die Einzelheiten stehen unter [Welche Geräte gehen?](#welche-geräte-gehen)

🇬🇧 [English description](README.md)

![Funkturm-Webseite: deine Sender mit Logos, nach Lieblingsgenre gefiltert, Wiedergabe am Receiver](images/web-stations-de.png)

<p>
<img src="images/web-search-de.png" alt="Sender suchen in Radio-Browser und laut.fm, gefiltert nach Format und Qualität" width="68%">
<img src="images/web-phone-de.png" alt="Die Webseite auf dem iPhone" width="28%">
</p>

<img src="images/web-genres-de.png" alt="Einstellungen: Lieblingsgenres auswählen" width="100%">

- Eine einzige Datei, keine Abhängigkeiten. Läuft auf Raspberry Pi, NAS, kleiner VM oder LXC und auf jedem Linux-PC. Auch als kleines [Docker-Abbild](DOCKER.de.md); für Windows und Mac siehe [hier](WINDOWS-MAC.de.md).
- **Eigene Sender:** deine eigene Senderliste, mit eigenen Ordnern. Genre und Jahrzehnt erkennt Funkturm selbst, beides lässt sich ändern. Für Sender ohne Genre macht es Vorschläge.
- **Lieblingsgenres:** auswählen, was du gern hörst. Von Hauptgenres wie Rock bis zu feineren wie Grunge. Diese Genres stehen am Gerät oben und filtern die Webseite mit einem Klick.
- **Eingebauter DNS-Server:** kein Pi-hole nötig. Am Gerät die Funkturm-IP als DNS-Server eintragen; vTuner-Namen gehen an Funkturm, alles andere an deinen Router.
- **Radio-Browser:** rund 50.000 Sender von [radio-browser.info](https://www.radio-browser.info), nach Land, Genre, Sprache, neu und beliebt.
- **High Quality:** eigener Ordner am Gerät mit verlustfreien Sendern (FLAC) und allen ab 320 kbit/s, nach Ländern.
- **Mehrsprachig:** Webseite und Menü am Gerät in mehreren Sprachen; jede weitere übersetzt du direkt auf der Webseite.
- **laut.fm:** rund 17.000 weitere Sender nach Genre, die meisten Hörer zuerst.
- **Lokales Senderverzeichnis:** speichert Radio-Browser-Sender ausgewählter Länder bei dir. Suche und Ländermenüs gehen dann auch, wenn Radio-Browser nicht erreichbar ist.
- **Ton von TV-Sendern:** eigener Reiter auf der Webseite und eigener Punkt am Gerät, immer getrennt vom Radio. Ab Werk aus; die Adresse einer M3U-Liste trägst du selbst ein. Funkturm bringt keine TV-Liste mit. Welche Sender du hören darfst, hängt von deinem Land und vom Anbieter ab.
- **„Jetzt läuft“** in der Webseite: Interpret und Titel aus dem Stream, mit Plattencover.
- **Logos ergänzen:** holt fehlende Senderlogos aus Radio-Browser oder von der Homepage des Senders.
- **Sortierung und Filter am Gerät:** Radio-Browser-Listen nach Beliebtheit, A–Z, Bitrate oder neueste; laut.fm nach Hörern oder A–Z; eigene Sender A–Z oder in eigener Reihenfolge (per Ziehen). Ein Spam-Filter blendet Sender aus, deren Name nur mit Zeichen wie „__“ oder „*“ beginnt, um in A–Z-Listen oben zu stehen.
- **Webseite** für die Senderliste: Sender suchen, anlegen, ändern, vorhören und aus Radio-Browser übernehmen. Sechs Sprachen, sieben Farbschemata.
- **Stream-Prüfung:** Tote Sender und Formate, die dein Gerät nicht abspielen kann, werden am Gerät ausgeblendet.
- **Stream-Proxy:** Ältere Geräte können oft kein https, keine Umleitungen und keine Playlists. Funkturm reicht solche Streams als einfaches http weiter, damit das Gerät sie trotzdem spielt.
- **Umwandlung nach MP3** (mit ffmpeg) für Formate, die dein Gerät nicht kann, auch HLS. Auf Wunsch je Sender mit angeglichener Lautstärke.
- **Reihen eines Anbieters:** „Meine Sender“ zeigt sie als aufklappbare Untergruppen, und mehrere Sender lassen sich auf einmal einsortieren.
- **Passwort für die Webseite:** unter Einstellungen → Zugang, ab Werk aus. Die Geräte brauchen keins.
- **Favoriten, „Zuletzt gehört“, „Meistgehört“** als Menüs am Gerät.
- **Podcasts:** in der Webseite suchen oder Feed-Adresse eintragen, am Gerät wird jeder Podcast ein Ordner, jede Folge ein Sender. Die Podcast-Suche ist ab Werk aus und lässt sich je Dienst in der Webseite einschalten (nur ohne Schlüssel).
- **Umzug:** Senderlisten aus INI, YAML (YCast), Lesezeichen-XML einlesen und als INI, YAML oder TOML ausgeben.
- **Geräte suchen:** findet Yamaha-Receiver, Sonos- und Bose-SoundTouch-Lautsprecher im Heimnetz und schlägt sie vor. Was eingetragen wird, entscheidest du.
- **Am Receiver abspielen:** Yamaha-Receiver mit Netzwerksteuerung und Sonos-Lautsprecher lassen sich aus der Webseite auf einen Sender schalten. Beim Sonos geht die Lautstärke mit, und der Knopf zeigt das Bild des Geräts, wenn es eines anbietet.

## Was Funkturm besonders macht

Nicht ein einzelnes Merkmal, sondern alles in einem kleinen Programm:

- **Alles unter einem Dach:** eine Webseite im Browser für Sender, Podcasts und Geräte. Der Reiter „Geräte“ zeigt Yamaha-Receiver und Sonos-Lautsprecher mit Start, Stopp und Lautstärke.
- **Alte Geräte leben weiter:** Die vertrauten Menüs am Receiver funktionieren wieder, ohne neue Firmware und ohne App.
- **Mehr, als das Gerät selbst kann:** AAC, OGG und FLAC werden je Gerät als MP3 oder als unkomprimiertes WAV geliefert (WAV am Yamaha DSP-Z7 geprüft); https- und HLS-Sender laufen über den Proxy.
- **Deine Menüs:** eigene OPML-Quellen erscheinen als Ordner am Receiver. TuneIn lässt sich mit einem Häkchen zuschalten, wenn du dessen Nutzungsbedingungen annimmst.
- **Dein Server, deine Daten:** kein Konto, keine Cloud, externe Zusatzdienste ab Werk aus. Eingebauter DNS-Server.
- **Ordnung in großen Listen:** eigene Sender nach Ordner, Musikgenre, Jahrzehnt, Nachrichten & Wort und Land, A–Z-Gruppen am Gerät, Mehrfach-Auswahl im Browser.
- **Sieben Farbschemata**, darunter hoher Kontrast; bedienbar auf PC, Tablet und Handy.

<p>
<img src="images/web-devices-de.png" alt="Reiter „Geräte“ mit Yamaha-Receiver, Sonos- und Bose-SoundTouch-Lautsprechern" width="100%">
</p>

<sub>Beispielansicht mit Beispielgeräten. Ausprobiert mit Yamaha DSP-Z7 und Sonos; Bose SoundTouch bisher nur mit einer nachgebauten Box.</sub>

Funkturm ist ein unabhängiges Projekt und gehört weder zu vTuner noch zu TuneIn, Yamaha, Sonos oder Bose.

## Download

Lade unter [Releases](../../releases) das Archiv für deine Hardware herunter:

| Archiv | Hardware |
|---|---|
| `funkturm-…-x86_64-unknown-linux-musl.tar.gz` | PCs, die meisten NAS, VMs, LXC (64 Bit Intel/AMD) |
| `funkturm-…-aarch64-unknown-linux-musl.tar.gz` | Raspberry Pi 3/4/5 mit 64-Bit-System, ARM64-NAS |
| `funkturm-…-armv7-unknown-linux-musleabihf.tar.gz` | Raspberry Pi 2/3 mit 32-Bit-System, ältere ARM-Boards |

Die Programme sind statisch gebaut und laufen auf jeder Linux-Distribution. Den Download prüfst du mit `sha256sum -c SHA256SUMS`.

## Installation

**Docker:** siehe [DOCKER.de.md](DOCKER.de.md). **Windows und Mac:** siehe [WINDOWS-MAC.de.md](WINDOWS-MAC.de.md).

**Debian, Ubuntu, Raspberry Pi OS:** Lade das `.deb` für deine Hardware herunter und installiere es:

| Paket | Hardware |
|---|---|
| `funkturm_…_amd64.deb` | 64 Bit Intel/AMD |
| `funkturm_…_arm64.deb` | Raspberry Pi 3/4/5 mit 64-Bit-System |
| `funkturm_…_armhf.deb` | Raspberry Pi 2/3/4 mit 32-Bit-System |

```sh
sudo apt install ./funkturm_1.0.39_arm64.deb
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
intercept = ["*.vtuner.com", "*.radiosetup.com", "*.my-noxon.net", "*.radiomarantz.com"]
upstream = ["192.168.1.1"]                 # dein Router (beantwortet alle anderen Namen)
```

Dann `sudo systemctl restart funkturm` und **nur am Gerät** (Netzwerkeinstellungen, „DNS manuell“) `192.168.1.50` als DNS-Server eintragen, nicht im Router. Prüfen: `nslookup radioyamaha.vtuner.com 192.168.1.50` muss `192.168.1.50` liefern. In `listen` die eigene IP des Servers verwenden: `0.0.0.0:53` scheitert unter Ubuntu meist, weil systemd-resolved Port 53 auf 127.0.0.53 belegt. Läuft Pi-hole auf demselben Rechner, lieber Pi-hole nehmen (unten).

**Mit eigenem DNS-Server** (er beantwortet die vTuner-Namen, Funkturms DNS bleibt aus):

- **Pi-hole:** Datei `/etc/dnsmasq.d/99-funkturm.conf` mit `address=/vtuner.com/192.168.1.50` anlegen, dann `pihole restartdns`.
- **AdGuard Home:** Filter → DNS-Umschreibungen → `*.vtuner.com` → `192.168.1.50`.
- **dnsmasq / OpenWrt:** `address=/vtuner.com/192.168.1.50`.

Statt `192.168.1.50` die IP deines Funkturm-Servers eintragen. Das Gerät muss diesen DNS-Server benutzen, entweder per DHCP vom Router oder fest eingetragen in den Netzwerkeinstellungen des Geräts.

Danach das Gerät **eine Minute vom Strom trennen**, denn viele Geräte merken sich den alten Server bis zum Kaltstart. Dann den Internetradio-Eingang wählen.

### Menüwege je Gerät

| Gerät | Weg |
|---|---|
| Yamaha (DSP-Z7, RX-V) | Setup-Menü → Netzwerk → „DHCP“ aus → „DNS Server (P)“ |
| Onkyo TX-NR | SETUP → Hardware Setup → Network → DHCP „Disable“ → „DNS Server“ → „Save“ |
| Pioneer VSX/SC | Network Setup → „IP Address, Proxy“ → DHCP OFF → „Primary DNS Server“ |
| Denon/Marantz | Netzwerk-Einstellungen → DHCP „Off“ → „Primary DNS“ |
| Sonos | nichts umstellen |
| Bose SoundTouch | siehe „Bose SoundTouch“ |

Erst IP-Adresse, Subnetzmaske und Gateway notieren und nach dem Ausschalten von DHCP wieder eintragen. DNS 1 ist die IP des Funkturm-Rechners, DNS 2 bleibt leer (oder 0.0.0.0). Menünamen laut Handbüchern, je nach Modell abweichend. Zurück: DHCP wieder einschalten. Funkturm ändert diese Einstellungen nicht selbst.

## Konfiguration

Alles steht in `/etc/funkturm/funkturm.toml`. Die Beispieldatei erklärt jede Einstellung (Kommentare auf Englisch). Die wichtigsten:

| Einstellung | Bedeutung |
|---|---|
| `[server] listen` | Adresse und Port für die Geräte. Muss Port 80 sein. |
| `[admin] listen` | Adresse der Webseite. Dieselbe wie `server.listen` heißt: gleicher Port. Weglassen schaltet die Webseite ab. |
| `[device] codecs`, `https` | Was dein Gerät abspielen kann. Die Vorgabe (nur MP3, kein https) passt für ältere Yamaha-Receiver. Viele Geräte von Denon, Marantz und Onkyo können auch AAC, dann z. B. `codecs = ["MP3", "AAC"]`. |
| `[genres]` | `musicbrainz`: Adresse, die nach dem Genre von Künstlern gefragt wird, wenn du auf der Webseite „Künstler nachschlagen“ drückst. Gesendet werden nur Sendernamen, die wie Künstler aussehen. Leer schaltet es ab. |
| `[lautfm]` | Menüpunkt `lautfm`: rund 17.000 Sender von laut.fm, nach Genre, die meisten Hörer zuerst. Offene Schnittstelle ohne Schlüssel, braucht Radio-Browser zum Abspielen. Abschalten: den `[[menu]]`-Block mit `kind = "lautfm"` löschen. |
| `[podcasts]` Suche, `[nowplaying]` | Podcast-Suche und Cover sind ab Werk aus (es wird kein externer Dienst gefragt). Schlüssel-lose Dienste lassen sich in der Webseite schalten (Einstellungen → Online-Quellen); die Einstellung bleibt über Neustarts erhalten. Blöcke in der Konfiguration haben Vorrang vor den Häkchen in der Webseite. Dienste mit Schlüssel und eigene JSON-Dienste werden nur in der Datei eingetragen; Beispiele in `funkturm.example.toml`. „Jetzt läuft“ funktioniert ohne Cover weiter (Senderlogo bzw. kein Bild). |
| `[[directory]]` | Eigene Sender-Verzeichnisse für den Reiter „Sender suchen“ in der Webseite. Jeder Block definiert eine JSON-API mit `{term}`-Platzhalter, Feldpfade für title, stream, logo, genre, country, codec, bitrate. Treffer lassen sich vorhören und in die eigene Senderliste übernehmen. Ohne Blöcke keine Verzeichnisse sichtbar. |
| `[transcode]` | Umwandlung nach MP3 für Sender, die dein Gerät nicht abspielen kann (AAC, OGG, FLAC …, auch HLS-Sender wie BBC oder Radio France). Braucht ffmpeg. Das `.deb` bringt ein eigenes mit (nur Ton, eine Datei, `/usr/lib/funkturm/ffmpeg`) und lässt ein anderes ffmpeg auf dem Rechner in Ruhe. Beim `.tar.gz` fragt die Installation, ob sie eine statische ffmpeg-Datei (20–45 MB) nach `/usr/local/bin` holen soll, später geht das mit `sudo funkturm-get-ffmpeg`. Eine eigene ffmpeg-Datei geht über `[transcode] ffmpeg = "/pfad/zu/ffmpeg"`. Ohne ffmpeg bleiben solche Sender ausgeblendet. Bitrate einstellbar, Vorgabe 192 kbit/s. |
| `[radiobrowser] url` | Eigener Radio-Browser-Server (optional). Ohne Angabe werden die öffentlichen Server genutzt. |
| `[favorites]` | Datei für die Lesezeichen (Menüpunkt `favorites`). Entfernen in der Webseite. |
| `[podcasts]` | Podcasts (Menüpunkt `podcasts`): Datei mit den Feeds, Folgen je Feed, Zwischenspeicher. Feeds pflegst du in der Webseite (Knopf „Podcasts“). |
| `[logo]` | Senderlogos über Funkturm: Größe, `jpg` oder `png`, Ordner für den Zwischenspeicher. |
| `[[receiver]]` | Geräte, die die Webseite fernsteuern darf („Auf … abspielen“). Yamaha: `kind = "yamaha"` (Vorgabe), Name und Adresse; Funkturm bedient die Menüs wie mit der Fernbedienung. Sonos: `kind = "sonos"`, Name und Adresse (Port 1400, wenn keiner angegeben ist); Funkturm schickt die Stream-Adresse über UPnP, ohne Konto und ohne Cloud, und setzt die Lautstärke. Auf der Webseite unter Einstellungen → Geräte findet „Geräte suchen“ sie und füllt beides aus. Antwortet ein Sonos dort nicht mehr, sucht Funkturm im Heimnetz nur nach Sonos-Geräten und nimmt das mit demselben Raumnamen (dafür `name` = Raumname). |
| `[[menu]]` | Das Hauptmenü am Gerät: Einträge, Reihenfolge, Titel je Sprache. Neben Radio-Browser-Listen auch „Zuletzt gehört“ (`recent`) und „Meistgehört“ (`mostplayed`). |
| `[mystations] file` | Deine Senderliste. Die Webseite speichert hierhin, die vorige Fassung bleibt als `.bak`. |

`stations.example.toml` zeigt das Format der Senderliste, falls du sie lieber von Hand schreibst.

Umzug: Über „Einstellungen → Sender hinzufügen“ in der Webseite liest Funkturm Senderlisten als INI (`Name=URL|Logo`), YAML wie bei YCast, Lesezeichen-XML oder die eigene TOML-Datei ein, mit Vorschau vor dem Übernehmen. Ausgeben geht als INI, YAML und TOML.

**Sonos:** Trage einen Block mit `kind = "sonos"` und der Adresse des Lautsprechers ein (z. B. aus dem Router; `name` wie der Raumname in der Sonos-App, kein Konto, keine Cloud). „Auf … abspielen“ schickt dann die Stream-Adresse samt Sendernamen über UPnP an Port 1400 — für eigene Sender, Suchtreffer und Podcast-Folgen gleichermaßen. Der Regler neben dem Knopf setzt die Lautstärke dieses Lautsprechers. Interpret und Titel während des Abspielens kommen aus dem Stream selbst.

## Bose SoundTouch

Unter „Einstellungen → Geräte“ die Box mit ihrer IP-Adresse eintragen, dann kann Funkturm darauf abspielen; an der Box ändert sich nichts. Für die Tasten 1–6 dort „Tasten 1–6“ öffnen und „Box verbinden“ drücken: Funkturm sichert die alte Adresse für Internetradio, trägt seine eigene ein und startet die Box einmal neu.

### Was geht und was nicht

**Stand: geprüft nur an einer nachgebauten SoundTouch 10, noch an keiner echten Box.** „Geht“ heißt hier: eingebaut und am Nachbau getestet.

| Funktion | Unterstützt | Hinweis |
|---|---|---|
| Sender, Suchtreffer und Podcast-Folgen abspielen, stoppen | ja | Umwandlung nach MP3 braucht ffmpeg |
| Lautstärke, Ein/Aus, Anzeige des laufenden Senders | ja | |
| Tasten 1–6 mit Favoriten belegen | ja | erst „Box verbinden“; Funkturm muss laufen |
| Alte Einstellung zurückholen | ja | setzt die Adresse zurück, nicht die Tastenbelegung |
| Mehrere Boxen | ja | jede für sich |
| Gruppen, gleichzeitig auf mehreren Boxen | nein | Gruppen macht weiter die Bose-App |
| Stereopaar aus zwei SoundTouch 10 | nein | hat Bose mit der Cloud eingestellt |
| Alte TuneIn-Tasten | nein | Taste neu mit einem Favoriten belegen |
| Spotify, Amazon Music, Deezer, Alexa | nein | Spotify Connect läuft ohne Funkturm |
| Bluetooth, AUX, AirPlay, HDMI umschalten | nein | an der Box, per Fernbedienung oder App wie bisher |
| Bass und Klang, WLAN einrichten, Firmware-Update | nein | Einrichten weiter mit der Bose-App |
| Boxen selbst im Netz finden | ja | „Geräte suchen“; an einer echten Box noch nicht getestet. IP-Adresse eintragen geht immer |
| Senderlogo auf dem Display der Box | nicht zugesagt | ungeprüft |

| Modell | Stand |
|---|---|
| SoundTouch 10 | dafür gebaut, Test an echten Boxen steht aus |
| SoundTouch 20, 30, Portable, 300, Wave SoundTouch, SA-4, SA-5, CineMate und Lifestyle mit SoundTouch | könnte gehen, ungeprüft |
| Bose Smart Speaker, Smart Soundbar, Home Speaker, SoundLink, Kopfhörer | nicht unterstützt |

**Das bitte vermeiden:**

- **Nicht auf Werk zurücksetzen.** Das ist der schlimmste Fehler: Danach fehlt die Quelle für Internetradio, und die Cloud, die sie wieder einrichten könnte, gibt es nicht mehr.
- **Nicht immer wieder verbinden und zurücksetzen.** Einmal reicht. Nach vielen Umstellungen hintereinander ist aus anderen Projekten eine Box bekannt, die nur noch neu gestartet ist.
- **Während des Neustarts nicht den Strom ziehen.** Ein bis zwei Minuten warten.
- **Nicht zwei Programme gleichzeitig** die Tasten verwalten lassen (zum Beispiel STR oder AfterTouch neben Funkturm). Erst dort zurückstellen, dann hier verbinden.
- **Kein „&“ im Namen der Box.** Bei solchen Namen startet der Teil nicht, über den Funkturm abspielt.
- **Keine Firmware tauschen oder zurückstufen**, um die alten Dienste zurückzubekommen. Die Server bei Bose sind aus, das bringt sie nicht wieder.
- **Die Adresse von Funkturm nicht ändern**, solange eine Box verbunden ist. Ist es doch passiert: „Tasten 1–6“ öffnen, erneut verbinden; die Tasten bleiben belegt.
- **Box nicht aus dem Internet erreichbar machen** (keine Portfreigabe im Router). Sie fragt nach keinem Passwort.
- **Vor dem Verkauf oder Abschalten von Funkturm** „Alte Einstellung zurückholen“ drücken.

**Voraussetzungen:** Box im selben Heimnetz, Firmware 27.0.6 (ältere ungeprüft), Box und Funkturm mit fester Adresse. Die Box **nicht auf Werk zurücksetzen**: danach fehlt ihr die Quelle für Internetradio, und die Tasten bleiben womöglich stumm. Funkturm ist nicht mit Bose verbunden.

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

Diese Tabelle gilt für das vTuner-Protokoll am Gerät. Sonos-Lautsprecher brauchen das nicht: sie werden über UPnP gesteuert (`kind = "sonos"`, siehe oben), unabhängig vom vTuner-Teil. Ausprobiert mit einem Sonos Roam 2.

**Bitte melde dein Gerät**, ob es funktioniert oder nicht: [Issue anlegen](../../issues/new/choose). Jede Meldung hilft anderen mit dem gleichen Gerät.

## Sicherheit

Die Webseite hat kein Passwort, bis du unter **Einstellungen → Zugang** eines setzt. Geschützt ist dann die Webseite; Gerätemenüs, Streams und Logos bleiben offen, weil Receiver sich nicht anmelden können. In jedem Fall gilt: Funkturm nur im Heimnetz betreiben und nie aus dem Internet erreichbar machen.

Passwort vergessen? Auf dem Rechner mit Funkturm `sudo funkturm login-reset` ausführen und die Seite neu laden. Deine Sender bleiben.

## Wenn es nicht geht

- **Das Gerät meldet „Verbindung nicht möglich“ o. ä.:** Prüfe die DNS-Umleitung mit `nslookup radioyamaha.vtuner.com <dns-server-ip>` und trenne das Gerät dann vom Strom.
- **„Geräte suchen“ findet nichts:** Das Gerät muss eingeschaltet sein (manche schalten im Standby das Netzwerk ab) und im selben Netz wie Funkturm hängen, nicht im Gäste-WLAN. Die Adresse von Hand eintragen geht immer. Funkturm sucht auch einmal nach dem Start; `find_devices = false` unter `[admin]` schaltet das ab.
- **Die Menüs gehen, aber ein Sender spielt nicht:** Sieh dir den Sender auf der Webseite an. Dort steht, warum ein Stream ausgeblendet ist, über den Proxy läuft oder nach MP3 umgewandelt wird. Steht dort „Format AAC wird vom Gerät nicht unterstützt“, fehlt ffmpeg (nur beim `.tar.gz` möglich): `sudo funkturm-get-ffmpeg`, dann `sudo systemctl restart funkturm`.
- **Unbekannte Anfragen:** Geräte anderer Marken fragen eventuell Seiten an, die Funkturm noch nicht kennt. Sie stehen im Log als `Unbekannte Route` mit der URL. Bitte diese Zeilen ins Issue kopieren.
- Für mehr Details im Log `Environment=RUST_LOG=debug` in der systemd-Unit eintragen.

## Lizenz

Funkturm ist Freeware für die private Nutzung. Copyright © 2026 TheBossMe. Die Bedingungen stehen in [LICENSE](LICENSE). Die enthaltenen Open-Source-Bibliotheken stehen mit ihren Lizenzen in `THIRD-PARTY-LICENSES.txt`.

Die Senderdaten kommen von [radio-browser.info](https://www.radio-browser.info), einem freien Gemeinschaftsprojekt. Danke!

### Fremde Dienste und Inhalte

Funkturm liefert selbst keine Sender, Streams, Podcasts oder Bilder. Es fragt auf deine Veranlassung Dienste Dritter ab, je nach Einstellung zum Beispiel radio-browser.info, laut.fm, Podcast-Verzeichnisse (Apple iTunes, fyyd, gpodder, Podcast Index, Listen Notes) und Cover-Dienste (Apple iTunes, Deezer). Dabei sehen diese Dienste deine IP-Adresse und deine Suchbegriffe.

- Für Streams, Podcasts, Logos und Cover liegen die Rechte bei den jeweiligen Inhabern. Funkturm ist zum privaten Hören gedacht und nimmt nichts auf.
- Für jeden Dienst gelten dessen Nutzungsbedingungen. Wer einen Dienst, einen eigenen Schlüssel oder ein eigenes Verzeichnis einträgt, ist dafür verantwortlich, ihn so zu nutzen, wie der Anbieter und das geltende Recht es erlauben.
- Die genannten Namen sind Marken ihrer Inhaber. Funkturm ist mit keinem dieser Anbieter verbunden und wird von keinem unterstützt.
- Die Software wird ohne Gewähr bereitgestellt; Einzelheiten in [LICENSE](LICENSE).

„vTuner“ und die genannten Gerätemarken sind Marken ihrer Inhaber und werden nur verwendet, um die Kompatibilität zu beschreiben. Funkturm hat mit keinem von ihnen etwas zu tun.
