# Funkturm

**Internet radio for AV receivers and network radios whose vTuner service has been switched off.**

Many AV receivers and network radios from roughly 2008–2018 got their internet radio station list from vTuner. Since that service stopped working for most devices, their "Internet Radio" or "NET RADIO" input stays empty. Funkturm is a small server for your home network that answers the device in place of vTuner, so the internet radio input works again.

**Not just for Yamaha:** Funkturm speaks the vTuner protocol, which devices from Denon, Marantz, Onkyo, Pioneer, Integra and other brands used as well. So far it has been tried on a Yamaha DSP-Z7; the others should work but have not been tested yet. Own one of them? [Tell us whether it works](../../issues/new/choose). Details under [Device compatibility](#device-compatibility).

🇩🇪 [Deutsche Beschreibung](README.de.md)

![Funkturm web page: your stations with logos, filtered by favourite genre, with the song that is playing](images/web-stations.png)

<p>
<img src="images/web-search.png" alt="Find stations in Radio-Browser and laut.fm, filtered by format and quality" width="68%">
<img src="images/web-phone.png" alt="The web page on an iPhone" width="28%">
</p>

<img src="images/web-genres.png" alt="Settings: choose favourite genres" width="100%">

- One file, no dependencies. Runs on a Raspberry Pi, a NAS, a small VM or LXC container, or any Linux PC. Also as a small [Docker image](DOCKER.md); for Windows and Mac see [here](WINDOWS-MAC.md).
- **My Stations:** your own station list, with your own folders. Genre and decade are recognised automatically and can be changed. For stations without a genre, Funkturm makes suggestions.
- **Favourite genres:** pick what you like to hear. From main genres like Rock to finer ones like Grunge. These genres come first on the device and filter the web page with one click.
- **Built-in DNS server:** no Pi-hole needed. Enter the Funkturm IP as DNS server on the device; vTuner names go to Funkturm, everything else to your router.
- **Radio-Browser:** about 50,000 stations from [radio-browser.info](https://www.radio-browser.info), by country, genre, language, new and popular.
- **High Quality:** a folder of its own on the device with lossless stations (FLAC) and all from 320 kbit/s, by country.
- **Multilingual:** web page and device menu in several languages; translate any other one right on the web page.
- **laut.fm:** about 17,000 more stations by genre, most listeners first.
- **Local station directory:** stores Radio-Browser stations of the countries you choose on your own computer. Search and country menus then work even when Radio-Browser can't be reached.
- **Sound of TV stations:** a tab of its own on the web page and an entry of its own on the device, always separate from radio. Off by default; you enter the address of an M3U list yourself. Funkturm does not include a TV list. Which stations you may listen to depends on your country and the provider.
- **"Now playing"** on the web page: artist and title from the stream, with record cover.
- **Complete logos:** fetches missing station logos from Radio-Browser or the station's homepage.
- **Sorting and filter on the device:** Radio-Browser lists most popular, A–Z, by bitrate or newest; laut.fm by listeners or A–Z; your own stations A–Z or in your own order (drag and drop). A spam filter hides stations whose name starts with symbols like "__" or "*" just to top A–Z lists.
- **Web page** for your station list: search, add, edit and preview stations, and pick stations from Radio-Browser. Six languages, seven colour themes.
- **Stream check:** stations that are dead or in a format your device can't play are hidden on the device.
- **Stream proxy:** older devices often can't play https streams, redirects or playlists. Funkturm passes these streams on as plain http, so the device can still play them.
- **Conversion to MP3** (with ffmpeg) for formats your device can't play, HLS included. Optionally with evened-out volume per station.
- **Series of a provider:** “My stations” shows them as subgroups you can open, and you can sort several stations into one at once.
- **Password for the web page:** under Settings → Access, off by default. The devices don't need one.
- **Favorites, "Recently played", "Most played"** as menus on the device.
- **Podcasts:** search on the web page or enter a feed address; on the device each podcast becomes a folder, each episode a station. Podcast search is off by default and can be switched on per service in the web page (keyless only).
- **Moving over:** read station lists from INI, YAML (YCast), bookmark XML; export as INI, YAML or TOML.
- **Search for devices:** finds Yamaha receivers, Sonos and Bose SoundTouch speakers in your home network and suggests them. You decide what is added.
- **Play on the receiver:** Yamaha receivers with network control and Sonos speakers can be switched to a station from the web page. On Sonos the volume goes with it, and the button shows the speaker's own picture if it offers one.

## What makes Funkturm different

Not one single feature, but all of it in one small program:

- **Everything in one place:** one web page for stations, podcasts and devices. The "Devices" tab shows Yamaha receivers and Sonos speakers with play, stop and volume.
- **Old devices live on:** the familiar menus on the receiver work again, without new firmware and without an app.
- **More than the device can do itself:** AAC, OGG and FLAC are delivered per device as MP3 or as uncompressed WAV (WAV tested on a Yamaha DSP-Z7); https and HLS stations go through the proxy.
- **Your menus:** your own OPML sources show up as folders on the receiver. TuneIn can be switched on with one checkbox if you accept its terms of use.
- **Your server, your data:** no account, no cloud, additional external services off by default. Built-in DNS server.
- **Order in long lists:** your stations by folder, music genre, decade, news & talk and country, A–Z groups on the device, multi-select in the browser.
- **Seven colour themes**, including high contrast; works on PC, tablet and phone.

<p>
<img src="images/web-devices.png" alt="Devices tab with a Yamaha receiver, Sonos and Bose SoundTouch speakers" width="100%">
</p>

<sub>Example view with sample devices. Tried on a Yamaha DSP-Z7 and Sonos; Bose SoundTouch so far only against a simulated speaker.</sub>

Funkturm is an independent project, not affiliated with vTuner, TuneIn, Yamaha, Sonos or Bose.

## Download

Download the archive for your hardware from [Releases](../../releases):

| Archive | Hardware |
|---|---|
| `funkturm-…-x86_64-unknown-linux-musl.tar.gz` | PCs, most NAS, VMs, LXC (64-bit Intel/AMD) |
| `funkturm-…-aarch64-unknown-linux-musl.tar.gz` | Raspberry Pi 3/4/5 with 64-bit OS, ARM64 NAS |
| `funkturm-…-armv7-unknown-linux-musleabihf.tar.gz` | Raspberry Pi 2/3 with 32-bit OS, older ARM boards |

The binaries are statically linked and run on any Linux distribution. Check the download with `sha256sum -c SHA256SUMS`.

## Installation

**Docker:** see [DOCKER.md](DOCKER.md). **Windows and Mac:** see [WINDOWS-MAC.md](WINDOWS-MAC.md).

**Debian, Ubuntu, Raspberry Pi OS:** download the `.deb` for your hardware and install it:

| Package | Hardware |
|---|---|
| `funkturm_…_amd64.deb` | 64-bit Intel/AMD |
| `funkturm_…_arm64.deb` | Raspberry Pi 3/4/5 with 64-bit OS |
| `funkturm_…_armhf.deb` | Raspberry Pi 2/3/4 with 32-bit OS |

```sh
sudo apt install ./funkturm_1.0.39_arm64.deb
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
intercept = ["*.vtuner.com", "*.radiosetup.com", "*.my-noxon.net", "*.radiomarantz.com"]
upstream = ["192.168.1.1"]                 # your router (answers all other names)
```

Then `sudo systemctl restart funkturm` and enter `192.168.1.50` as DNS server **only on the device** (network settings, "DNS manual"), not in the router. Check: `nslookup radioyamaha.vtuner.com 192.168.1.50` must return `192.168.1.50`. Use the server's own IP in `listen`: `0.0.0.0:53` usually fails on Ubuntu because systemd-resolved holds port 53 on 127.0.0.53. If Pi-hole runs on the same computer, use Pi-hole instead (below).

**With your own DNS server** (it answers the vTuner names, Funkturm's DNS stays off):

- **Pi-hole:** add a file `/etc/dnsmasq.d/99-funkturm.conf` with `address=/vtuner.com/192.168.1.50`, then run `pihole restartdns`.
- **AdGuard Home:** Filters → DNS rewrites → `*.vtuner.com` → `192.168.1.50`.
- **dnsmasq / OpenWrt:** `address=/vtuner.com/192.168.1.50`.

Replace `192.168.1.50` with the IP of your Funkturm server. The device must use this DNS server, either through your router's DHCP or by setting it manually in the device's network settings.

After the change, **unplug the device from power for a minute**. Many devices remember the old server until a cold start. Then select the internet radio input.

### Menu paths by device

| Device | Path |
|---|---|
| Yamaha (DSP-Z7, RX-V) | setup menu → network → "DHCP" off → "DNS Server (P)" |
| Onkyo TX-NR | SETUP → Hardware Setup → Network → DHCP "Disable" → "DNS Server" → "Save" |
| Pioneer VSX/SC | Network Setup → "IP Address, Proxy" → DHCP OFF → "Primary DNS Server" |
| Denon/Marantz | network settings → DHCP "Off" → "Primary DNS" |
| Sonos | nothing to change |
| Bose SoundTouch | see "Bose SoundTouch" |

Note IP address, subnet mask and gateway first and enter them again after switching DHCP off. DNS 1 is the IP of the Funkturm computer, leave DNS 2 empty (or 0.0.0.0). Menu names as given in the manuals, they differ by model. To go back: switch DHCP on again. Funkturm does not change these settings itself.

## Configuration

Everything is in `/etc/funkturm/funkturm.toml`. The example file explains every option. The most important ones:

| Option | Meaning |
|---|---|
| `[server] listen` | Address and port for the devices. Must be port 80. |
| `[admin] listen` | Address of the web page. Same as `server.listen` = same port. Leave it out to turn the web page off. |
| `[device] codecs`, `https` | What your device can play. The default (MP3 only, no https) suits older Yamaha receivers. Many Denon, Marantz and Onkyo devices can also play AAC, e.g. `codecs = ["MP3", "AAC"]`. |
| `[genres]` | `musicbrainz`: address asked for the genre of artists when you press “Look up artists” on the web page. Only station names that look like artists are sent. Empty switches it off. |
| `[lautfm]` | Menu entry `lautfm`: about 17,000 stations from laut.fm by genre, most listeners first. Open API without key, needs Radio-Browser for playing. To switch it off, delete the `[[menu]]` block with `kind = "lautfm"`. |
| `[podcasts]` search, `[nowplaying]` | Podcast search and cover art are off by default (no external service is asked). Keyless services can be switched on in the web page (Settings → Online sources); the choice is saved and stays after restart. Config blocks in the file take priority over the web switches. Services with a key or custom JSON services are configured only in the file; examples in `funkturm.example.toml`. "Now playing" still works without covers (station logo or no image). |
| `[[directory]]` | Custom station directories for the "Find stations" web page tab. Each block defines a JSON API with `{term}` placeholder, field paths for title, stream, logo, genre, country, codec, bitrate. Results can be previewed and added to your stations. No directories are active without configuration. |
| `[transcode]` | Converts stations your device can't play (AAC, OGG, FLAC …, also HLS stations like BBC or Radio France) to MP3. Needs ffmpeg. The `.deb` brings its own along (sound only, one file, `/usr/lib/funkturm/ffmpeg`) and leaves any other ffmpeg on the computer alone. With the `.tar.gz`, the installation asks whether to download a static ffmpeg (one file, 20–45 MB) to `/usr/local/bin`; later: `sudo funkturm-get-ffmpeg`. Your own ffmpeg: `[transcode] ffmpeg = "/path/to/ffmpeg"`. Without ffmpeg these stations stay hidden. Bitrate adjustable, default 192 kbit/s. |
| `[radiobrowser] url` | Your own Radio-Browser server (optional). Without it, the public servers are used. |
| `[favorites]` | File for the bookmarks (menu entry `favorites`). Remove them on the web page. |
| `[podcasts]` | Podcasts (menu entry `podcasts`): file with the feeds, episodes per feed, cache time. Manage feeds on the web page ("Podcasts" button). |
| `[logo]` | Station logos via Funkturm: size, `jpg` or `png`, cache folder. |
| `[[receiver]]` | Devices the web page may control ("Play on …"). Yamaha: `kind = "yamaha"` (default), name and address; Funkturm walks the menus like the remote. Sonos: `kind = "sonos"`, name and address (port 1400 unless given); Funkturm sends the stream address over UPnP, without account or cloud, and sets the volume. On the web page under Settings → Devices, "Search for devices" finds them and fills in both. If a Sonos no longer answers there, Funkturm searches the home network for Sonos devices only and takes the one with the same room name (so use the room name as `name`). |
| `[[menu]]` | The main menu on the device: entries, order and titles per language. Besides Radio-Browser lists also "Recently Played" (`recent`) and "Most Played" (`mostplayed`). |
| `[mystations] file` | Your station list. The web page saves it here; the previous version is kept as `.bak`. |

`stations.example.toml` shows the format of the station list, if you prefer to write it by hand.

Moving over: with "Settings → Add stations" on the web page Funkturm reads station lists as INI (`Name=URL|Logo`), YAML as used by YCast, bookmark XML or its own TOML file, with a preview before anything changes. Export works as INI, YAML and TOML.

**Sonos:** add a block with `kind = "sonos"` and the address of the speaker (from your router, for example; use the room name from the Sonos app as `name`; no account, no cloud). "Play on …" then sends the stream address together with the station title to the speaker over UPnP on port 1400 — for your own stations, search results and podcast episodes alike. The slider next to the button sets the volume of that speaker. Artist and title during playback come from the stream itself.

## Bose SoundTouch

Add the speaker with its IP address under "Settings → Devices" and Funkturm can play on it; nothing changes on the speaker. For the keys 1–6, open "Keys 1–6" there and press "Connect speaker": Funkturm saves the old internet radio address, enters its own and restarts the speaker once.

### What works and what doesn't

**Status: tested only against a simulated SoundTouch 10, not yet on a real speaker.** "Yes" means: built in and tested against the simulation.

| Feature | Supported | Note |
|---|---|---|
| Play and stop stations, search results and podcast episodes | yes | conversion to MP3 needs ffmpeg |
| Volume, on/off, showing the current station | yes | |
| Keys 1–6 with your favorites | yes | "Connect speaker" first; Funkturm must be running |
| Restore the old setting | yes | restores the address, not what is on the keys |
| Several speakers | yes | each on its own |
| Groups, playing on several speakers at once | no | groups stay in the Bose app |
| Stereo pair of two SoundTouch 10 | no | Bose ended it together with the cloud |
| Old TuneIn keys | no | put a favorite on the key instead |
| Spotify, Amazon Music, Deezer, Alexa | no | Spotify Connect runs without Funkturm |
| Switching to Bluetooth, AUX, AirPlay, HDMI | no | on the speaker, by remote or app as before |
| Bass and sound, Wi-Fi setup, firmware update | no | set up with the Bose app as before |
| Finding speakers in the network | yes | "Search for devices"; not yet tested on a real speaker. Entering the IP address always works |
| Station logo on the speaker's display | not promised | untested |

| Model | Status |
|---|---|
| SoundTouch 10 | built for it, test on real speakers pending |
| SoundTouch 20, 30, Portable, 300, Wave SoundTouch, SA-4, SA-5, CineMate and Lifestyle with SoundTouch | may work, untested |
| Bose Smart Speaker, Smart Soundbar, Home Speaker, SoundLink, headphones | not supported |

**Please avoid:**

- **Don't factory-reset the speaker.** This is the worst mistake: it then lacks the internet radio source, and the cloud that could set it up again no longer exists.
- **Don't connect and restore over and over.** Once is enough. Other projects know of a speaker that kept restarting after many changes in a row.
- **Don't cut the power while it restarts.** Wait one to two minutes.
- **Don't let two programs manage the keys** at the same time (for example STR or AfterTouch next to Funkturm). Restore there first, then connect here.
- **No "&" in the speaker's name.** With such names the part Funkturm plays through doesn't start.
- **Don't swap or downgrade the firmware** to get the old services back. The servers at Bose are off; it won't bring them back.
- **Don't change Funkturm's address** while a speaker is connected. If it happened: open "Keys 1–6", connect again; the keys stay as they are.
- **Don't make the speaker reachable from the internet** (no port forwarding in the router). It asks for no password.
- **Before you sell the speaker or retire Funkturm**, press "Restore the old setting".

**Requirements:** speaker in the same home network, firmware 27.0.6 (older ones untested), fixed addresses for speaker and Funkturm. **Don't factory-reset the speaker**: it then lacks the internet radio source and the keys may stay silent. Funkturm is not affiliated with Bose.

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

This table is about the vTuner protocol on the device. Sonos speakers don't need it: they are controlled over UPnP (`kind = "sonos"`, see above), independent of the vTuner part. Tried with a Sonos Roam 2.

**Please report your device**, whether it works or not: [open an issue](../../issues/new/choose). Every report helps others with the same device.

## Security

The web page has no password until you set one under **Settings → Access**. It then protects the web page; device menus, streams and logos stay open, because receivers cannot sign in. Either way: run Funkturm only in your home network and never make it reachable from the internet.

Forgot the password? Run `sudo funkturm login-reset` on the computer running Funkturm and reload the page. Your stations stay.

## Troubleshooting

- **Device shows "Unable to connect" or similar:** check the DNS rewrite with `nslookup radioyamaha.vtuner.com <dns-server-ip>`, then unplug the device from power.
- **Menus work, but a station doesn't play:** look at the station on the web page. It shows why a stream is hidden, goes through the proxy or is converted to MP3. If it says "format AAC not supported by the device", ffmpeg is missing (only possible with the `.tar.gz`): run `sudo funkturm-get-ffmpeg`, then `sudo systemctl restart funkturm`.
- **"Search for devices" finds nothing:** the device must be switched on (some switch their network off in standby) and in the same network as Funkturm, not in a guest Wi-Fi. Entering the address by hand always works. Funkturm also looks once after it starts; `find_devices = false` under `[admin]` turns that off.
- **Unknown requests:** devices of other brands may ask for pages Funkturm doesn't know yet. They show up in the log as `Unbekannte Route` together with the URL. Please add these lines to your issue.
- More details in the log: add `Environment=RUST_LOG=debug` to the systemd unit.

## License

Funkturm is freeware for private use. Copyright © 2026 TheBossMe. See [LICENSE](LICENSE). The open source libraries it contains are listed with their licenses in `THIRD-PARTY-LICENSES.txt`.

Station data comes from [radio-browser.info](https://www.radio-browser.info), a free community project. Thanks!

### Third-party services and content

Funkturm does not provide any stations, streams, podcasts or images itself. It queries third-party services on your behalf, depending on your settings for example radio-browser.info, laut.fm, podcast directories (Apple iTunes, fyyd, gpodder, Podcast Index, Listen Notes) and cover art services (Apple iTunes, Deezer). These services see your IP address and your search terms.

- Rights to streams, podcasts, logos and cover art belong to their respective owners. Funkturm is meant for private listening and does not record anything.
- Each service has its own terms of use. If you enable a service, enter your own key or add your own directory, you are responsible for using it as its provider and the applicable law allow.
- All names mentioned are trademarks of their owners. Funkturm is not affiliated with or endorsed by any of these providers.
- The software is provided without warranty; see [LICENSE](LICENSE).

"vTuner" and the device brands named here are trademarks of their owners. They are used only to describe compatibility. Funkturm is not affiliated with any of them.
