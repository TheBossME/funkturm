# Funkturm with Docker

For Linux computers, Raspberry Pi and NAS. The image is small (Alpine Linux, Funkturm and an ffmpeg that only knows sound) and does everything the `.deb` does. Windows or Mac? See [WINDOWS-MAC.md](WINDOWS-MAC.md).

🇩🇪 [Deutsche Anleitung](DOCKER.de.md)

## Quick start

Docker picks the right image for PC, NAS or Raspberry Pi by itself (amd64, arm64, armv7).

### Portainer

1. **Stacks → Add stack**, name: `funkturm`.
2. Choose **Web editor** and paste the content of [compose.yaml](docker/compose.yaml). Or choose **Repository** with the URL `https://github.com/TheBossME/funkturm`, reference `refs/heads/main` and compose path `docker/compose.yaml`.
3. **Deploy the stack.**

### Docker Compose

```sh
curl -O https://raw.githubusercontent.com/TheBossME/funkturm/main/docker/compose.yaml
docker compose up -d
```

### Without Compose

```sh
docker run -d --name funkturm --network host --restart unless-stopped \
  --read-only --tmpfs /tmp --cap-drop ALL --cap-add NET_BIND_SERVICE \
  --log-opt max-size=10m --log-opt max-file=3 \
  -v funkturm-data:/data ghcr.io/thebossme/funkturm:latest
```

Then open `http://<address of this computer>/` and point your receiver to Funkturm, see "DNS" below.

## Why the host network

`network_mode: host` gives Funkturm the network of the computer itself. This is needed for:

- **"Search for devices"** under Settings → Devices. The question goes to the whole home network; Docker's own network doesn't let it out.
- **Settings per device.** Funkturm recognizes a receiver by its address. Behind Docker's own network every device looks the same.
- **Bose and Sonos.** They fetch the sound from Funkturm and need an address they can reach.

Port 80 must be free, because old receivers only talk to port 80.

## Port 80 is taken (Synology, QNAP, Pi-hole …)

Give Funkturm its own address in your home network with [compose.macvlan.yaml](docker/compose.macvlan.yaml). It needs four values: a free address outside the DHCP range of your router, your network, your router and the network card (`ip route | grep default` shows it). Enter them in Portainer under "Environment variables", or put them in a file `.env` next to the compose file:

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

The device search works this way too. Good to know: the computer running Docker can't reach Funkturm at this address itself, all others can. That is how macvlan works. It usually doesn't work over Wi-Fi.

## DNS: point the receiver to Funkturm

The receiver must get the address of Funkturm for all names under `vtuner.com`. If you have Pi-hole or AdGuard Home, set it up there ([README](README.md#point-your-device-to-funkturm-dns)). Otherwise use the built-in DNS server: switch it on on the web page under Settings → Devices → DNS server for old radios. Or enter the address of Funkturm and of your router in Portainer under "Environment variables", or in a file `.env` next to `compose.yaml`, and start again with `docker compose up -d`:

```sh
FUNKTURM_DNS_IP=192.168.1.50
FUNKTURM_DNS_UPSTREAM=192.168.1.1
```

With `compose.macvlan.yaml`, `FUNKTURM_DNS=on` is enough.

Then enter the address of Funkturm as DNS server, only on the receiver.

## Settings

Almost everything is set on the web page. The rest is in `/data/funkturm.toml`, which is created at the first start:

```sh
docker compose exec funkturm vi /data/funkturm.toml
docker compose exec funkturm funkturm check-config -c /data/funkturm.toml
docker compose restart
```

| Variable | Meaning |
|---|---|
| `FUNKTURM_DNS_IP`, `FUNKTURM_DNS_UPSTREAM` | Built-in DNS server, see above. Only used while the file has no `[dns]` section. |
| `FUNKTURM_HOST` | Address at which devices reach Funkturm. Only needed with published ports (`compose.ports.yaml`). |
| `FUNKTURM_PORT` | Another port than 80, only at the first start. Receivers need port 80; this is for Sonos and Bose only. |
| `RUST_LOG` | `debug` for more details in the log. |

## Backup

All data (stations, favorites, settings, logos) is in the volume `funkturm-data`.

```sh
# save to the current folder
docker run --rm -u 0 -v funkturm-data:/data:ro -v "$PWD":/to --entrypoint tar ghcr.io/thebossme/funkturm:latest czf /to/funkturm-backup.tar.gz -C /data .
# restore (stop Funkturm first: docker compose stop)
docker run --rm -u 0 -v funkturm-data:/data -v "$PWD":/from:ro --entrypoint tar ghcr.io/thebossme/funkturm:latest xzf /from/funkturm-backup.tar.gz -C /data
```

## Update

```sh
docker compose pull
docker compose up -d
```

In Portainer: open the stack and update it with "Re-pull image" switched on. Your data stays. Back to the old version: enter it in the compose file instead of `latest`, for example `ghcr.io/thebossme/funkturm:1.0.82`.

**Computer without internet:** download the image for your hardware from [Releases](../../releases) (`amd64`: PC and most NAS, `arm64`: Raspberry Pi 3/4/5 with 64-bit OS, `armv7`: with 32-bit OS), copy it over and load it. The compose files then work as they are:

```sh
docker load -i funkturm-docker-1.0.82-amd64.tar.gz
```

**Remove:** `docker compose down`. With `docker compose down -v`, all stations and settings are deleted too.

## Security

Funkturm runs without root rights (user 10001), can write only to `/data`, and has one single special right: using ports below 1024. The web page has no password until you set one under **Settings → Access**. Even then: only use it in your home network.

## If something doesn't work

- **Does not start:** `docker compose logs`. "Address in use" means another program holds port 80: use the macvlan way above.
- **Device search finds nothing:** the device must be switched on (standby with network off is not enough) and in the same network. Check that the compose file says `network_mode: host` or uses macvlan. You can always add a device by its address.
- **Own folder instead of a volume:** give it to user 10001 first: `chown -R 10001:10001 <folder>`.

## Build it yourself, licenses

The recipe is in [docker/Dockerfile](docker/Dockerfile), including how ffmpeg is built: official source code, unchanged, only the parts for sound, under LGPL 3, with LAME for MP3. All license texts are in the image under `/usr/share/licenses`:

```sh
docker run --rm ghcr.io/thebossme/funkturm:latest sh -c 'cat /usr/share/licenses/SOURCES.txt'
```
