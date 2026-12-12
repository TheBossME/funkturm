# Funkturm

**Internet radio for AV receivers and network radios whose vTuner service has been switched off.**

Many AV receivers and network radios from roughly 2008–2018 got their internet radio station list from vTuner. Since that service stopped working for most devices, their "Internet Radio" or "NET RADIO" input stays empty. Funkturm is a small server for your home network that answers the device in place of vTuner, so the internet radio input works again.

🇩🇪 [Deutsche Beschreibung](README.de.md)

![Funkturm web page: your stations with logos, "Now playing" with record cover](images/web-stations.png)

<p>
<img src="images/web-search.png" alt="Find stations in Radio-Browser and laut.fm, filtered by format and quality" width="68%">
<img src="images/web-phone.png" alt="The web page on an iPhone" width="28%">
</p>

- One file, no dependencies. Runs on a Raspberry Pi, a NAS, a small VM or LXC container, or any Linux PC.
- **My Stations:** your own station list, grouped into folders by tag.
- **Built-in DNS server:** no Pi-hole needed. Enter the Funkturm IP as DNS server on the device; vTuner names go to Funkturm, everything else to your router.
- **Radio-Browser:** about 50,000 stations from [radio-browser.info](https://www.radio-browser.info), by country, genre, language, new and popular.
- **laut.fm:** about 17,000 more stations by genre, most listeners first.
- **"Now playing"** on the web page: artist and title from the stream, with record cover.
- **Complete logos:** fetches missing station logos from Radio-Browser or the station's homepage.
- **Sorting and filter on the device:** Radio-Browser lists most popular, A–Z, by bitrate or newest; laut.fm by listeners or A–Z; your own stations A–Z or in your own order (drag and drop). A spam filter hides stations whose name starts with symbols like "__" or "*" just to top A–Z lists.
- **Web page** for your station list: search, add, edit and preview stations, and pick stations from Radio-Browser. English and German, light and dark mode.
- **Stream check:** stations that are dead or in a format your device can't play are hidden on the device.
- **Stream proxy:** older devices often can't play https streams, redirects or playlists. Funkturm passes these streams on as plain http, so the device can still play them.
- **Conversion to MP3** (with ffmpeg) for formats your device can't play, HLS included. Optionally with evened-out volume per station.
- **Favorites, "Recently played", "Most played"** as menus on the device.
- **Podcasts:** search on the web page (Apple, fyyd, gpodder and more) or enter a feed address; on the device each podcast becomes a folder, each episode a station.
- **Moving over:** read station lists from INI, YAML (YCast), bookmark XML; export as INI, YAML or TOML.
- **Play on the receiver:** Yamaha receivers with network control can be switched to a station from the web page.

## Download

Download the archive for your hardware from [Releases](../../releases):

| Archive | Hardware |
|---|---|
| `funkturm-…-x86_64-unknown-linux-musl.tar.gz` | PCs, most NAS, VMs, LXC (64-bit Intel/AMD) |
| `funkturm-…-aarch64-unknown-linux-musl.tar.gz` | Raspberry Pi 3/4/5 with 64-bit OS, ARM64 NAS |
| `funkturm-…-armv7-unknown-linux-musleabihf.tar.gz` | Raspberry Pi 2/3 with 32-bit OS, older ARM boards |

The binaries are statically linked and run on any Linux distribution. Check the download with `sha256sum -c SHA256SUMS`.

## Installation

**Debian, Ubuntu, Raspberry Pi OS:** download the `.deb` for your hardware and install it:

| Package | Hardware |
|---|---|
| `funkturm_…_amd64.deb` | 64-bit Intel/AMD |
| `funkturm_…_arm64.deb` | Raspberry Pi 3/4/5 with 64-bit OS |
| `funkturm_…_armhf.deb` | Raspberry Pi 2/3/4 with 32-bit OS |

```sh
sudo apt install ./funkturm_1.0.11_arm64.deb
```

Not sure which one? `dpkg --print-architecture` tells you. Update: install the newer `.deb` the same way. Remove: `sudo apt remove funkturm`, or `sudo apt purge funkturm` to delete configuration and station list too.

**Any other Linux:** unpack the archive and run the installer:

```sh
tar xzf funkturm-*-aarch64-unknown-linux-musl.tar.gz
cd funkturm-*/
sudo ./install.sh
```

Update: run `sudo ./install.sh` from the newer archive. Remove: `sudo ./install.sh --uninstall` (keeps configuration and stations) or `--purge`.

Both ways install Funkturm as a systemd service, create `/etc/funkturm/funkturm.toml` with a random token, and start it. Your configuration and station list are never touched by an update. Then open `http://<server-ip>/` in a browser. That's the web page for your station list.

Check the configuration with `funkturm check-config -c /etc/funkturm/funkturm.toml`. After changing it: `sudo systemctl restart funkturm`. Logs: `journalctl -u funkturm -f`.

Funkturm runs as its own system user `funkturm` (no login). Files: program `/usr/bin/funkturm` (archive: `/usr/local/bin/funkturm`), configuration `/etc/funkturm/funkturm.toml` (readable only by root and `funkturm`, it holds the admin token), stations and state `/var/lib/funkturm`, station logos `/var/cache/funkturm`. Check: `id funkturm`, `systemctl status funkturm`.

The Raspberry Pi Zero and Pi 1 (armv6) are not supported.

### Port 80

Funkturm needs **port 80**, because the devices only talk to port 80. The systemd unit allows this without root rights. If another program already uses port 80, Funkturm won't start (`journalctl -u funkturm` says so). Common case: **Pi-hole on the same computer**. Either move Pi-hole's web interface to another port:

```sh
sudo pihole-FTL --config webserver.port '8080o,[::]:8080o'
sudo systemctl restart funkturm
```

Pi-hole's web interface is then at `http://<server-ip>:8080/admin`. Or give the computer a second IP address and set `listen` in `[server]` and `[admin]` to that address with port 80.

## Point your device to Funkturm (DNS)

The device asks for a host name under `vtuner.com`, e.g. `radioyamaha.vtuner.com`. A DNS server must answer **all names under `vtuner.com`** with the IP of the Funkturm server. Most home routers can't do that. Two ways:

**Without your own DNS server: Funkturm's built-in DNS.** In `/etc/funkturm/funkturm.toml`, remove the `#` in front of the `[dns]` lines and enter your addresses:

```toml
[dns]
listen = "192.168.1.50:53"                 # IP of the Funkturm server, port 53
intercept = ["*.vtuner.com", "*.radiosetup.com", "*.my-noxon.net"]
upstream = ["192.168.1.1"]                 # your router (answers all other names)
```

Then `sudo systemctl restart funkturm` and enter `192.168.1.50` as DNS server **only on the device** (network settings, "DNS manual"), not in the router. Check: `nslookup radioyamaha.vtuner.com 192.168.1.50` must return `192.168.1.50`. Use the server's own IP in `listen`: `0.0.0.0:53` usually fails on Ubuntu because systemd-resolved holds port 53 on 127.0.0.53. If Pi-hole runs on the same computer, use Pi-hole instead (below).

**With your own DNS server** (it answers the vTuner names, Funkturm's DNS stays off):

- **Pi-hole:** add a file `/etc/dnsmasq.d/99-funkturm.conf` with `address=/vtuner.com/192.168.1.50`, then run `pihole restartdns`.
- **AdGuard Home:** Filters → DNS rewrites → `*.vtuner.com` → `192.168.1.50`.
- **dnsmasq / OpenWrt:** `address=/vtuner.com/192.168.1.50`.

Replace `192.168.1.50` with the IP of your Funkturm server. The device must use this DNS server, either through your router's DHCP or by setting it manually in the device's network settings.

After the change, **unplug the device from power for a minute**. Many devices remember the old server until a cold start. Then select the internet radio input.

## Configuration

Everything is in `/etc/funkturm/funkturm.toml`. The example file explains every option. The most important ones:

| Option | Meaning |
|---|---|
| `[server] listen` | Address and port for the devices. Must be port 80. |
| `[admin] listen` | Address of the web page. Same as `server.listen` = same port. Leave it out to turn the web page off. |
| `[device] codecs`, `https` | What your device can play. The default (MP3 only, no https) suits older Yamaha receivers. Many Denon, Marantz and Onkyo devices can also play AAC, e.g. `codecs = ["MP3", "AAC"]`. |
| `[lautfm]` | Menu entry `lautfm`: about 17,000 stations from laut.fm by genre, most listeners first. Open API without key, needs Radio-Browser for playing. To switch it off, delete the `[[menu]]` block with `kind = "lautfm"`. |
| `[podcasts]` search, `[nowplaying]` | Podcast search on the web page (default: Apple iTunes, fyyd, gpodder) and "Now playing" with record cover (default: iTunes, then Deezer). Add more services yourself, also your own with JSON answer and API key; examples in `funkturm.example.toml`. |
| `[transcode]` | Converts stations your device can't play (AAC, OGG, FLAC …, also HLS stations like BBC or Radio France) to MP3. Needs ffmpeg. The `.deb` deliberately doesn't install it: Debian's ffmpeg pulls in about 280 libraries (graphics, sound, fonts). If ffmpeg is missing, the installation asks whether to download a static ffmpeg without graphics libraries (one file, 20–45 MB) to `/usr/local/bin`. Later: `sudo funkturm-get-ffmpeg`. Your own ffmpeg: `[transcode] ffmpeg = "/path/to/ffmpeg"`. Without ffmpeg these stations stay hidden. Bitrate adjustable, default 192 kbit/s. |
| `[radiobrowser] url` | Your own Radio-Browser server (optional). Without it, the public servers are used. |
| `[favorites]` | File for the bookmarks (menu entry `favorites`). Remove them on the web page. |
| `[podcasts]` | Podcasts (menu entry `podcasts`): file with the feeds, episodes per feed, cache time. Manage feeds on the web page ("Podcasts" button). |
| `[logo]` | Station logos via Funkturm: size, `jpg` or `png`, cache folder. |
| `[[receiver]]` | Yamaha receivers the web page may control ("Play on …"): name and address. |
| `[[menu]]` | The main menu on the device: entries, order and titles per language. Besides Radio-Browser lists also "Recently Played" (`recent`) and "Most Played" (`mostplayed`). |
| `[mystations] file` | Your station list. The web page saves it here; the previous version is kept as `.bak`. |

`stations.example.toml` shows the format of the station list, if you prefer to write it by hand.

Moving over: with "Import/Export" on the web page Funkturm reads station lists as INI (`Name=URL|Logo`), YAML as used by YCast, bookmark XML or its own TOML file, with a preview before anything changes. Export works as INI, YAML and TOML.

## Device compatibility

Funkturm speaks the vTuner protocol that receivers and radios used up to the end of vTuner.

| Device | Status |
|---|---|
| Yamaha DSP-Z7 | ✅ tested: menus, paging, all station sources, playback |
| Other Yamaha receivers and network players with "NET RADIO" (about 2008–2016) | 🟡 very likely, same protocol |
| Denon, Marantz (before HEOS) | 🟡 should work, not yet tested |
| Onkyo, Pioneer, Integra | 🟡 should work, not yet tested |
| Other radios with vTuner (some Sangean, Grundig, Medion, Hama, …) | ❔ unknown |
| Radios with the Frontier Silicon "UNDOK" platform, MusicCast, HEOS, TuneIn devices | ❌ don't use vTuner, so Funkturm can't help |

**Please report your device**, whether it works or not: [open an issue](../../issues/new/choose). Every report helps others with the same device.

## Security

The web page has **no login** yet. Run Funkturm only in your home network and never make it reachable from the internet.

## Troubleshooting

- **Device shows "Unable to connect" or similar:** check the DNS rewrite with `nslookup radioyamaha.vtuner.com <dns-server-ip>`, then unplug the device from power.
- **Menus work, but a station doesn't play:** look at the station on the web page. It shows why a stream is hidden, goes through the proxy or is converted to MP3. If it says "format AAC not supported by the device", ffmpeg is missing: install it and run `sudo systemctl restart funkturm`.
- **Unknown requests:** devices of other brands may ask for pages Funkturm doesn't know yet. They show up in the log as `Unbekannte Route` together with the URL. Please add these lines to your issue.
- More details in the log: add `Environment=RUST_LOG=debug` to the systemd unit.

## License

Funkturm is freeware for private use. Copyright © 2026 TheBossMe. See [LICENSE](LICENSE). The open source libraries it contains are listed with their licenses in `THIRD-PARTY-LICENSES.txt`.

Station data comes from [radio-browser.info](https://www.radio-browser.info), a free community project. Thanks!

"vTuner" and the device brands named here are trademarks of their owners. They are used only to describe compatibility. Funkturm is not affiliated with any of them.
