# Funkturm mit Docker

Für Linux-Rechner, Raspberry Pi und NAS. Das Abbild ist klein (Alpine Linux, Funkturm und ein ffmpeg, das nur Ton kann) und kann alles, was auch das `.deb` kann. Windows oder Mac? Siehe [WINDOWS-MAC.de.md](WINDOWS-MAC.de.md).

🇬🇧 [English guide](DOCKER.md)

## Schnellstart

Docker nimmt von selbst das passende Abbild für PC, NAS oder Raspberry Pi (amd64, arm64, armv7).

### Portainer

1. **Stacks → Add stack**, Name: `funkturm`.
2. **Web editor** wählen und den Inhalt von [compose.yaml](docker/compose.yaml) einfügen. Oder **Repository** wählen, mit der URL `https://github.com/TheBossME/funkturm`, der Referenz `refs/heads/main` und dem Compose-Pfad `docker/compose.yaml`.
3. **Deploy the stack.**

### Docker Compose

```sh
curl -O https://raw.githubusercontent.com/TheBossME/funkturm/main/docker/compose.yaml
docker compose up -d
```

### Ohne Compose

```sh
docker run -d --name funkturm --network host --restart unless-stopped \
  --read-only --tmpfs /tmp --cap-drop ALL --cap-add NET_BIND_SERVICE \
  --log-opt max-size=10m --log-opt max-file=3 \
  -v funkturm-data:/data ghcr.io/thebossme/funkturm:latest
```

Danach `http://<Adresse dieses Rechners>/` öffnen und den Receiver auf Funkturm umleiten, siehe „DNS“ unten.

## Warum das Host-Netz

Mit `network_mode: host` benutzt Funkturm das Netz des Rechners selbst. Das ist nötig für:

- **„Geräte suchen“** unter Einstellungen → Geräte. Die Frage geht an das ganze Heimnetz, und Dockers eigenes Netz lässt sie nicht hinaus.
- **Einstellungen je Gerät.** Funkturm erkennt einen Receiver an seiner Adresse. Hinter Dockers eigenem Netz sehen alle Geräte gleich aus.
- **Bose und Sonos.** Sie holen den Ton bei Funkturm ab und brauchen dafür eine Adresse, die sie erreichen.

Port 80 muss frei sein, weil alte Receiver nur diesen Port ansprechen.

## Port 80 ist belegt (Synology, QNAP, Pi-hole …)

Dann bekommt Funkturm mit [compose.macvlan.yaml](docker/compose.macvlan.yaml) eine eigene Adresse im Heimnetz. Es braucht vier Angaben: eine freie Adresse außerhalb des DHCP-Bereichs deines Routers, dein Netz, deinen Router und die Netzwerkkarte (zeigt `ip route | grep default`). Trag sie in Portainer unter „Environment variables“ ein oder leg sie in eine Datei `.env` neben die Compose-Datei:

```sh
FUNKTURM_IP=192.168.1.50
HOME_NET=192.168.1.0/24
ROUTER=192.168.1.1
NETWORK_CARD=eth0
```

```sh
curl -O https://raw.githubusercontent.com/TheBossME/funkturm/main/docker/compose.macvlan.yaml
docker compose -f compose.macvlan.yaml up -d
```

Auch die Gerätesuche geht so. Gut zu wissen: Der Rechner, auf dem Docker läuft, erreicht Funkturm unter dieser Adresse selbst nicht, alle anderen schon. Das ist bei macvlan so. Über WLAN geht macvlan meist nicht.

## DNS: den Receiver auf Funkturm umleiten

Der Receiver muss für alle Namen unter `vtuner.com` die Adresse von Funkturm bekommen. Hast du Pi-hole oder AdGuard Home, richte es dort ein ([README](README.de.md#gerät-auf-funkturm-umleiten-dns)). Sonst nimm den eingebauten DNS-Server: auf der Webseite unter Einstellungen → Geräte → DNS-Server für alte Radios einschalten. Oder trag die Adressen von Funkturm und deinem Router in Portainer unter „Environment variables“ ein, oder in eine Datei `.env` neben `compose.yaml`, und starte mit `docker compose up -d` neu:

```sh
FUNKTURM_DNS_IP=192.168.1.50
FUNKTURM_DNS_UPSTREAM=192.168.1.1
```

Bei `compose.macvlan.yaml` genügt `FUNKTURM_DNS=on`.

Danach die Adresse von Funkturm als DNS-Server eintragen, und zwar nur am Receiver.

## Einstellungen

Fast alles stellst du auf der Webseite ein. Der Rest steht in `/data/funkturm.toml`. Die Datei entsteht beim ersten Start:

```sh
docker compose exec funkturm vi /data/funkturm.toml
docker compose exec funkturm funkturm check-config -c /data/funkturm.toml
docker compose restart
```

| Variable | Bedeutung |
|---|---|
| `FUNKTURM_DNS_IP`, `FUNKTURM_DNS_UPSTREAM` | Eingebauter DNS-Server, siehe oben. Gilt nur, solange die Datei keinen Abschnitt `[dns]` hat. |
| `FUNKTURM_HOST` | Adresse, unter der die Geräte Funkturm erreichen. Nur mit freigegebenen Ports nötig (`compose.ports.yaml`). |
| `FUNKTURM_PORT` | Anderer Port als 80, nur beim ersten Start. Receiver brauchen Port 80, das ist also nur etwas für Sonos und Bose. |
| `RUST_LOG` | `debug` für mehr Einzelheiten im Protokoll. |

## Sichern

Alle Daten (Sender, Favoriten, Einstellungen, Logos) liegen im Volume `funkturm-data`.

```sh
# in den aktuellen Ordner sichern
docker run --rm -u 0 -v funkturm-data:/data:ro -v "$PWD":/to --entrypoint tar ghcr.io/thebossme/funkturm:latest czf /to/funkturm-backup.tar.gz -C /data .
# zurückspielen (vorher anhalten: docker compose stop)
docker run --rm -u 0 -v funkturm-data:/data -v "$PWD":/from:ro --entrypoint tar ghcr.io/thebossme/funkturm:latest xzf /from/funkturm-backup.tar.gz -C /data
```

## Aktualisieren

```sh
docker compose pull
docker compose up -d
```

In Portainer: den Stack öffnen und mit eingeschaltetem „Re-pull image“ aktualisieren. Deine Daten bleiben. Zurück zur alten Version: in der Compose-Datei statt `latest` die Version eintragen, zum Beispiel `ghcr.io/thebossme/funkturm:1.0.82`.

**Rechner ohne Internet:** Lade das Abbild für deine Hardware unter [Releases](../../releases) herunter (`amd64`: PC und die meisten NAS, `arm64`: Raspberry Pi 3/4/5 mit 64-Bit-System, `armv7`: mit 32-Bit-System), kopiere es hinüber und lade es. Die Compose-Dateien gehen danach unverändert:

```sh
docker load -i funkturm-docker-1.0.82-amd64.tar.gz
```

**Entfernen:** `docker compose down`. Mit `docker compose down -v` werden auch alle Sender und Einstellungen gelöscht.

## Sicherheit

Funkturm läuft ohne Root-Rechte (Benutzer 10001), darf nur nach `/data` schreiben und hat ein einziges Sonderrecht: Ports unter 1024 benutzen. Die Webseite hat kein Passwort, bis du unter **Einstellungen → Zugang** eines setzt. Auch dann gilt: nur im Heimnetz betreiben.

## Wenn etwas nicht geht

- **Startet nicht:** `docker compose logs` ansehen. „Address in use“ heißt, dass ein anderes Programm Port 80 benutzt: dann den Weg mit macvlan oben nehmen.
- **Gerätesuche findet nichts:** Das Gerät muss eingeschaltet sein (Standby ohne Netzwerk reicht nicht) und im selben Netz hängen. In der Compose-Datei muss `network_mode: host` stehen oder macvlan benutzt werden. Von Hand eintragen geht immer.
- **Eigener Ordner statt Volume:** vorher dem Benutzer 10001 geben: `chown -R 10001:10001 <Ordner>`.

## Selbst bauen, Lizenzen

Das Rezept steht in [docker/Dockerfile](docker/Dockerfile), auch wie ffmpeg gebaut wird: offizieller Quelltext, unverändert, nur die Teile für Ton, unter LGPL 3, mit LAME für MP3. Alle Lizenztexte liegen im Abbild unter `/usr/share/licenses`:

```sh
docker run --rm ghcr.io/thebossme/funkturm:latest sh -c 'cat /usr/share/licenses/SOURCES.txt'
```
