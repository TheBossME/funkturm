# Funkturm

**Internet radio for AV receivers and network radios whose vTuner service has been switched off.**

Many AV receivers and network radios from roughly 2008–2018 got their internet radio station list from vTuner. Since that service stopped working for most devices, their "Internet Radio" or "NET RADIO" input stays empty. Funkturm is a small server for your home network that answers the device in place of vTuner, so the internet radio input works again.

**Not just for Yamaha:** Funkturm speaks the vTuner protocol, which devices from Denon, Marantz, Onkyo, Pioneer, Integra and other brands used as well. So far it is confirmed on a Yamaha DSP-Z7, a Denon AVR-X2300W and a Muvid IR 615/715-2/825; the others should work but have not been tested yet. Own one of them? [Tell us whether it works](../../issues/new/choose). Details under [Device compatibility](#device-compatibility).

🇩🇪 [Deutsche Beschreibung](README.de.md)

![Funkturm web page: your stations with logos, filtered by favourite genre, with the song that is playing](images/web-stations.png)

<p>
<img src="images/web-search.png" alt="Find stations in Radio-Browser and laut.fm, filtered by format and quality" width="68%">
<img src="images/web-phone.png" alt="The web page on an iPhone" width="28%">
</p>

<img src="images/web-globe.png" alt="The globe: country and station names, tap a name to play" width="100%">

<img src="images/web-genres.png" alt="Settings: choose favourite genres" width="100%">

<p>
<img src="images/web-fullscreen.png" alt="Full screen “Now playing” on an iPad" width="62%">
<img src="images/web-ipad-globe.png" alt="The globe on an iPad, with the stations of a place" width="34%">
</p>

<img src="images/web-devices.png" alt="Devices: receivers, Sonos and Bose at a glance" width="100%">

- One file, no dependencies. Runs on a Raspberry Pi, a NAS, a small VM or LXC container, or any Linux PC. Also as a small [Docker image](DOCKER.md); for Windows and Mac see [here](WINDOWS-MAC.md).
- **My Stations:** your own station list, with your own folders. Genre and decade are recognised automatically and can be changed. For stations without a genre, Funkturm makes suggestions.
- **Favourite genres:** pick what you like to hear. From main genres like Rock to finer ones like Grunge. These genres come first on the device and filter the web page with one click.
- **Built-in DNS server:** no Pi-hole needed. Enter the Funkturm IP as DNS server on the device; vTuner names go to Funkturm, everything else to your router.
- **Radio-Browser:** almost 100,000 stations from [radio-browser.info](https://www.radio-browser.info), by country, genre, language, new and popular.
- **High Quality:** a folder of its own on the device (under "Radio Stations") with lossless stations (FLAC) and all from 320 kbit/s, by country.
- **Media library and audiobooks:** music from media servers in your home network (DLNA/UPnP) and audiobooks from Audiobookshelf with continue listening, in the browser, on the receiver and on every device.
- **Multilingual:** web page and device menu in several languages; translate any other one right on the web page.
- **More sources for the station search:** RadioDNS (station lists straight from broadcasters, for example BR, MDR, SWR, Deutschlandradio and many British and Swiss stations), Icecast, IPRD, WebradioDB, Recommended Radio Streams, SomaFM and lists of your own. Off by default.
- **Maintain Radio-Browser:** shows which of your stations are missing or incomplete in the free directory. You report new stations one at a time; changes are sent as a request through your own GitLab account. Nothing is sent unless you confirm it.
- **laut.fm:** about 17,000 more stations by genre, most listeners first, also in the search on the device.
- **Local station directory:** stores Radio-Browser stations of the countries you choose on your own computer. Search and country menus then work even when Radio-Browser can't be reached.
- **Sound of TV stations:** a tab of its own on the web page and an entry of its own on the device, always separate from radio. Off by default; you enter the address of an M3U list yourself. Funkturm does not include a TV list. Which stations you may listen to depends on your country and the provider.
- **"Now playing"** on the web page: artist and title from the stream, with record cover, album and year. Plus the songs the station played recently, "Who else plays this?" and a full-screen view.
- **Favourite songs:** a tap on the heart remembers the song that is playing; the list can be searched and saved as a table (CSV).
- **Sleep timer:** 15 to 120 minutes, in the browser and for the devices.
- **Night mode and loudness** when listening in the browser (not on Apple devices).
- **Simple mode:** big tiles, choose the output, stop, nothing else.
- **Globe:** your stations and those of all sources on a globe you spin and zoom down to city level. Drawn by Funkturm itself, no map service.
- **Your radio year:** what you listened to, when and how long, your top stations, countries, genres and artists. Stays on your server.
- **Failover:** when a stream does not answer, Funkturm switches to another address of the same station and says so.
- **Complete logos:** finds missing logos and replaces weak ones (too small, from a third-party collection, favicon.ico, not loading). Sources: RadioDNS, the stream itself, Radio-Browser (same address, same station under another address or bitrate) and the station's website (app icon, preview image, web manifest, favicon). Every image is loaded and rated by size and shape; good logos stay. Runs once a day by itself.
- **Sorting and filter on the device:** Radio-Browser lists most popular, A–Z, by bitrate or newest; laut.fm by listeners or A–Z; your own stations A–Z or in your own order (drag and drop). A spam filter hides stations whose name starts with symbols like "__" or "*" just to top A–Z lists.
- **Web page** for your station list: search, add, edit and preview stations, and pick stations from Radio-Browser. Seven languages, ten color themes.
- **Stream check:** stations that are dead or in a format your device can't play are hidden on the device.
- **Stream proxy:** older devices often can't play https streams, redirects or playlists. If the same stream is also available without encryption, the device gets that address and fetches it itself. Funkturm passes all others on as plain http, so the device can still play them. If you like, it passes on **every** station: then the device needs no internet connection of its own to play them.
- **Running streams:** the web page shows what is going through Funkturm right now: station, device, format, duration and amount of data.
  <img src="images/web-streams.png" alt="Running streams: station, device, original and delivered format, duration and amount of data" width="100%">
- **Conversion to MP3** (with ffmpeg) for formats your device can't play, HLS included. Optionally with evened-out volume per station.
- **Series of a provider:** “My stations” shows them as subgroups you can open, and you can sort several stations into one at once.
- **Password for the web page:** under Settings → Access, off by default. The devices don't need one.
- **Favorites, "Recently played", "Most played"** as menus on the device.
- **Alarm clock:** at the chosen time on chosen weekdays or once: switch the device on, set the volume, start the station, and off again after some minutes if you like. Runs on the server, the web page may be closed.
- **Song alert:** enter an artist or song; every 3 minutes Funkturm asks your favourites for the current title and tells you about a match, and can switch a device to the station right away.
- **Podcasts:** search on the web page or enter a feed address; on the device each podcast becomes a folder, each episode a station. On the web page you pick the playback device once for all episodes; tap an episode to unfold its description. You can search your podcasts, group them by genre or language and remove several at once. Podcast search is off by default and can be switched on per service in the web page (keyless only).
- **Icons and volume per device:** every playback device has an icon. Under Settings → Devices you pick another one or load your own picture; it is scaled down to 128 × 128 pixels and saved as PNG. The volume slider is extra fine in the quiet range, and you can set a maximum volume per device that Funkturm never exceeds, not even for the alarm clock.
- **Moving over:** read station lists from INI, YAML (YCast), bookmark XML; export as INI, YAML or TOML.
- **DLNA:** Funkturm shows up as a music server on the "PC" or "Home network" input of receivers and TVs, with the same menus as on the internet radio, and plays on DLNA devices such as TVs or Kodi (see "DLNA").
- **Google Cast:** plays on Chromecast, speakers, TVs and soundbars with built-in Google Cast (see "Google Cast").
- **Search for devices:** finds Yamaha receivers, Sonos and Bose SoundTouch speakers in your home network and suggests them. You decide what is added.
- **Play on the receiver:** Yamaha receivers with network control and Sonos speakers can be switched to a station from the web page. On Sonos the volume goes with it, and the button shows the speaker's own picture if it offers one.

## What makes Funkturm different

Not one single feature, but all of it in one small program:

- **Everything in one place:** one web page for stations, podcasts and devices. A slim bar at the top of every page shows what is playing where; tap it (or the Funkturm icon) to open the station and pick the device. Devices and the network check live under "Settings → Devices".
- **Old devices live on:** the familiar menus on the receiver work again, without new firmware and without an app.
- **More than the device can do itself:** AAC, OGG and FLAC, and from your media server also DSF (DSD), DTS, AIFF and more, are delivered per device as MP3 or as uncompressed WAV (WAV tested on a Yamaha DSP-Z7); https and HLS stations go through the proxy. Formats and MP3 quality (up to 320 kbit/s) can be set separately for each device.
- **Your menus:** your own OPML sources show up as folders on the receiver. TuneIn can be switched on with one checkbox if you accept its terms of use.
- **Your server, your data:** no account, no cloud, additional external services off by default. Built-in DNS server.
- **Order in long lists:** your stations by folder, music genre, decade, news & talk and country, A–Z groups on the device, multi-select in the browser.
- **Ten color themes** (two of them plain and fast) with a glass look, including high contrast; works on PC, tablet and phone.

<p>
<img src="images/web-devices.png" alt="Playing on a Yamaha receiver, Sonos and Bose SoundTouch speakers" width="100%">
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
sudo apt install ./funkturm_1.0.82_arm64.deb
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

Funkturm needs **port 80**, because the devices only talk to port 80. The systemd unit allows this without root rights. If another program already uses port 80, Funkturm won't start. The installation (.deb and `install.sh`) then names the program on port 80, 53 or 443, for example YCast, YTuner or Pi-hole, and says what to do; it never stops or changes other programs. YCast and YTuner do the same job as Funkturm, so only one of them can run. Port 53 is only needed for Funkturm's own DNS server, port 443 not at all. Common case: **Pi-hole on the same computer**. Either move Pi-hole's web interface to another port:

```sh
sudo pihole-FTL --config webserver.port '8080o,[::]:8080o'
sudo systemctl restart funkturm
```

Pi-hole's web interface is then at `http://<server-ip>:8080/admin`. Or give the computer a second IP address and set `listen` in `[server]` and `[admin]` to that address with port 80.

## Point your device to Funkturm (DNS)

The device asks for a host name under `vtuner.com`, e.g. `radioyamaha.vtuner.com`. A DNS server must answer **all names under `vtuner.com`** with the IP of the Funkturm server. Most home routers can't do that. Two ways:

**Without your own DNS server: Funkturm's built-in DNS.** On the web page, open **Settings → Devices → DNS server for old radios** and switch it on. Funkturm shows the address to enter as DNS server **only on the device** (network settings, "DNS manual"), not in the router. The list "Who has asked?" shows whether your device reaches Funkturm. New host names come with updates.

If you prefer the file, remove the `#` in front of the `[dns]` lines in `/etc/funkturm/funkturm.toml` and enter your addresses. The file applies until you change something on the web page:

```toml
[dns]
listen = "192.168.1.50:53"                 # IP of the Funkturm server, port 53
intercept = ["*.vtuner.com", "*.radiosetup.com", "*.my-noxon.net", "*.noxonserver.eu", "*.radiomarantz.com", "*.radiodenon.com", "*.wifiradiofrontier.com"]
upstream = ["192.168.1.1"]                 # your router (answers all other names)
```

Then `sudo systemctl restart funkturm` and enter `192.168.1.50` as DNS server **only on the device** (network settings, "DNS manual"), not in the router. Check: `nslookup radioyamaha.vtuner.com 192.168.1.50` must return `192.168.1.50`. Use the server's own IP in `listen`: `0.0.0.0:53` usually fails on Ubuntu because systemd-resolved holds port 53 on 127.0.0.53. If Pi-hole runs on the same computer, use Pi-hole instead (below).

**With your own DNS server** (it answers the vTuner names, Funkturm's DNS stays off):

- **Pi-hole:** add a file `/etc/dnsmasq.d/99-funkturm.conf` with `address=/vtuner.com/192.168.1.50`, then run `pihole restartdns`.
- **AdGuard Home:** Filters → DNS rewrites → `*.vtuner.com` → `192.168.1.50`.
- **dnsmasq / OpenWrt:** `address=/vtuner.com/192.168.1.50`.

Replace `192.168.1.50` with the IP of your Funkturm server. The device must use this DNS server, either through your router's DHCP or by setting it manually in the device's network settings.

**On the router instead of the device:** Many radios only accept their own DNS server together with a static IP address. If your router can set DHCP values per device, give only the radios Funkturm as their DNS server (DHCP option 6). The radio stays on automatic, and computers and phones are not affected. One user runs it this way with a MikroTik router and three Muvid radios. With dnsmasq (also Pi-hole and OpenWrt), if it hands out the addresses:

```
dhcp-host=aa:bb:cc:dd:ee:ff,set:radio
dhcp-option=tag:radio,option:dns-server,192.168.1.50
```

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
| `[device] codecs`, `https` | What your device can play. The default (MP3 only, no https) suits older Yamaha receivers. Many Denon, Marantz and Onkyo devices can also play AAC, e.g. `codecs = ["MP3", "AAC"]`. Per device on the web page: Settings → Devices → Advanced. |
| `[device] redirects` | `true`: your device follows redirects from http to http, so it fetches even more stations itself (default `false`, tested on a Yamaha DSP-Z7). |
| `[device] relay` | `true`: every station goes through Funkturm, so the device only talks to Funkturm (default `false`). Also per device on the web page. At most `[proxy] max_streams` stations at the same time (default 8). |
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

### Finding devices, also in another network (VLAN)

"Search for devices" under Settings → Devices asks in four ways:

1. **UPnP broadcast** in your own network: Yamaha, Sonos, Bose SoundTouch.
2. **mDNS** in your own network: Bose SoundTouch and Sonos that announce themselves there.
3. **Through a known Sonos:** every Sonos knows all speakers of the household. Once one is added or found, all others follow, also from another network.
4. **Through a known Bose:** a Bose names the boxes of its multi-room group. Add boxes without a group in another network one by one by hand.

Broadcast and mDNS don't cross a router. If a device is in another VLAN, add one speaker by hand with its address, then press "Search for devices". The firewall between the networks has to let through:

| Direction | Ports |
|---|---|
| Funkturm → Sonos | 1400 |
| Funkturm → Bose SoundTouch | 8090, 8091, 17000 |
| Device → Funkturm | the port of the web page (usually 80), where the device fetches the stream |

A Yamaha receiver in another network also needs the DNS entry described under "Point your device to Funkturm (DNS)".

## DLNA

Funkturm speaks DLNA in both directions. Both are off until you switch them on or add a device.

**Funkturm as a music server:** many receivers, TVs and network players have a "PC", "Server", "Home network" or "DLNA" input that looks for music in the home network by itself. Switch on "DLNA server" under Settings → Devices. Funkturm then shows up there as a server with the same menus as on the internet radio input: bookmarks, your own stations, recently and most played, podcasts, radio stations from all sources, High Quality. Known stations play through Funkturm as MP3, even if the station itself sends https or AAC. The menu language follows the device; if it reports none, set it for the device under Settings → Devices. There is no search, because DLNA devices can't enter text. Tried with a Yamaha DSP-Z7 (input "PC/MCX").

**Play on DLNA devices:** TVs, Kodi and other devices that accept music from the network ("renderers") are found by "Search for devices" and added as `kind = "dlna"`. "Play on …" then sends the station over UPnP, with volume if the device offers it.

Both only work in the same network, because DLNA devices find each other through broadcasts (UDP 1900).

## Google Cast

Funkturm plays on devices with built-in Google Cast: Chromecast, speakers, TVs and soundbars. "Search for devices" finds them with name and model and adds them as `kind = "cast"`; the IP address alone is enough too. "Play on …" starts the device's built-in receiver and hands it the station. The device then keeps playing on its own. Volume, stop, alarm clock and sleep timer work too; a Cast device can't be switched on or off.

The station plays through Funkturm in your home network. The device plays MP3, AAC, FLAC and Ogg unchanged. Funkturm needs no Google account and no Google software for this. The device itself must have been set up once with the Google Home app, though; otherwise it starts no receiver, and Funkturm tells you so. You can remove the app from your phone afterwards. Tried with a Samsung HW-Q995F soundbar, a Samsung S95F TV and a Google Nest Mini (also in another network). The device shows station name and logo, not the title and cover of the current song; those are on the Funkturm page.

## Media library and audiobooks

<img src="images/web-media.png" alt="Media library: tracks of an album from a media server, playable in the browser and on your devices" width="49%"> <img src="images/web-books.png" alt="Audiobooks from Audiobookshelf: continue listening, start over or pick a chapter" width="49%">

In the **Media library** tab Funkturm plays your own music and your audiobooks from your home network, in the browser and on every device you've added (Google Cast, DLNA, Sonos, Bose). On the receiver's internet radio input there is a "Media library" menu entry for this. Funkturm only reads there and changes nothing. Formats a device can't play are converted to MP3.

**Media servers (DLNA/UPnP):** "Find media servers" finds servers in your home network, for example Synology Media Server, QNAP, Jellyfin, Plex, Kodi or Windows. You add a server in another network by its IP address. The folders are on the left, the tracks of the open folder on the right.

**On the receiver:** Like an iPod, Funkturm shows playlists, artists, albums, genres and folders, as the server offers them. Under "On the device" you can choose **Custom** instead and pin only the folders you want to see on the receiver (📌, order with ↑). Long lists are split into A–Z, 0–9 and #; a leading "The" doesn't count ("The Beatles" is under B). The main menu doesn't ask the server, so the disks of a NAS can stay asleep.

**Audiobooks from Audiobookshelf:** In the Media library tab, enter the address of your Audiobookshelf server (such as `http://192.168.1.20:13378`) and an API key. You create the key in Audiobookshelf under Settings → API Keys. The key stays on Funkturm (readable only by Funkturm) and is never sent to a device. The audiobooks then appear in the media library under "Audiobooks". Larger libraries start with In progress, New, Series and Authors, then A–Z (only letters that have books); a series such as numbered episodes or a book on several CDs is one entry, sorted by number. In the browser you can search by title, author, narrator or series. Each book has **Continue** (where you last stopped), **From the start** and the chapters. While you listen, Funkturm reports your position to Audiobookshelf every minute and when you stop. So the Audiobookshelf app and every other device continue at the same place. If no media server is added, the receiver's menu entry is called "Audiobooks" right away.

Played tracks and chapters show up in "Recently Played" and can be kept as bookmarks, also across a restart of Funkturm.

## Devices in another network (VLAN)

"Search for devices" finds devices through broadcasts (UPnP and mDNS). Routers don't pass these on to other networks or VLANs. This is how it still works:

1. **Add the network:** under Settings → Devices → "More networks (VLAN)", for example `192.168.30.0/24` (private networks, at most 1024 addresses per entry). "Search for devices" then asks every address there directly (UPnP, Google Cast, Bose, Yamaha). Next to it, the **Funkturm address** for this network: the name or IP the devices there use to reach Funkturm, such as a DNS name the VLAN resolves itself. Left empty, Funkturm uses its own IP. Funkturm only passes names from the browser (like `funkturm.fritz.box`) to devices in its own network, because another network usually doesn't know them.
2. **Or add the device by hand:** under Settings → Devices with its IP address. This works for every kind of device (Yamaha, Sonos, Bose, DLNA, Google Cast) and is almost always enough.
3. **Firewall between the networks:** Funkturm must reach the device (Yamaha TCP 80, Sonos TCP 1400, Bose TCP 8090 and 8091, Google Cast TCP 8009, DLNA the port from the device description), and the device must reach Funkturm (TCP 80 or the port you set), because it fetches stream, logo and menus from Funkturm.
4. **If you want automatic finding without an entry:** pass mDNS between the networks (e.g. "mDNS" on UniFi, "mDNS Repeater" on OPNsense/pfSense, Avahi with `enable-reflector=yes`) and, for DLNA/UPnP, an SSDP relay (UDP 1900).
5. **Internet radio input (vTuner):** the device must use the DNS server that points the vTuner names to Funkturm (see "Point your device to Funkturm (DNS)").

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
| Denon AVR-X2300W | ✅ confirmed by a user (Funkturm 1.0.64): main menu, own stations, countries/genres/languages, playback, saving favourites on the device |
| Other Denon and Marantz (before HEOS) | 🟡 very likely, same protocol |
| Onkyo, Pioneer, Integra | 🟡 should work, not yet tested |
| Older Yamaha (RX-V2700, RX-V3800, RX-N600) | 🟡 Funkturm recognises them and sends a simpler menu format; built from user reports, not tested yet |
| Grundig Sonoclock, NOXON | 🟡 own menu format (Grundig) and preset buttons (NOXON) built in, not tested yet |
| Other radios with vTuner (some Sangean, Medion, Hama, …) | ❔ unknown |
| Muvid IR 615/715-2/825 | ✅ confirmed by a user (Funkturm 1.0.76), also with internet access blocked for the radios: main menu, own stations, countries/genres/languages, long lists, playback, saving favourites on the device |
| Other older radios with a Frontier Silicon chip (Muvid, Hama, Medion, TechniSat, Teufel, …) | 🟡 not tested yet. First try the free registration at airable.fm, the official successor. If that fails, set the DNS server on the radio to Funkturm (switch it on under Settings → Devices) |
| Newer radios with the "UNDOK" app, MusicCast, HEOS, TuneIn devices | ❌ don't use vTuner, so Funkturm can't help |

This table is about the vTuner protocol on the device. Devices with a DLNA input work without vTuner too (see "DLNA"). Sonos speakers don't need it: they are controlled over UPnP (`kind = "sonos"`, see above), independent of the vTuner part. Tried with a Sonos Roam 2.

If your device shows "Connect error" or empty station lists, try another **menu format** for it under Settings → Devices → Advanced. On a NOXON, holding a preset button stores the station that is playing; buttons without a station play your first bookmarks.

**Please report your device**, whether it works or not: [open an issue](../../issues/new/choose). Every report helps others with the same device.

## Security

The web page has no password until you set one under **Settings → Access**. It then protects the web page; device menus, streams and logos stay open, because receivers cannot sign in. Either way: run Funkturm only in your home network and never make it reachable from the internet.

**Several users:** with the login on, add more users under **Settings → Access → Users**. Everyone signs in with name and password. **Administrators** may do everything. **Users** see and control only their devices and change nothing else: all devices, certain networks (e.g. `192.168.178.0/24`) or single devices. At least one administrator always remains.

**Station lists per device:** at the top of the station list, choose "Create own list for …" (or for all devices at once). The device gets a copy of the base list, edited separately from then on: device menus, DLNA, alarms and playback use its list. Devices are matched by MAC address (same network), otherwise by the added device and its address. "Remove own list" switches back to the base list; the list is kept, not deleted. Users edit the lists of their devices; only administrators edit the base list.

**Alarms and song alerts** belong to the user who creates them and run only on their devices. Administrators see all.

**Forgot the password?** With mail sending set up (Settings → Access → Mail account, or in the configuration, see below), the sign-in page offers "Reset password by e-mail": Funkturm sends a link to the address stored for the user, valid for 30 minutes and only once. Otherwise: run `sudo funkturm login-reset` on the computer running Funkturm and reload the page (turns the login off for everyone). Your stations stay.

Mail sending in the configuration:

```toml
[mail]
host = "smtp.example.org"      # your provider's mail server
# port = 587                   # default 587 (STARTTLS), 465 with tls = "tls"
# tls = "starttls"             # "starttls", "tls" or "none" (only for a server in your own network)
user = "funkturm@example.org"
password_file = "/etc/funkturm/mail-password"   # or password = "…"
from = "funkturm@example.org"
link = "http://funkturm.fritz.box"   # how users reach Funkturm in the browser
```

## Troubleshooting

- **Device shows "Unable to connect" or similar, or Funkturm sees no requests from it:** open **Settings → Devices → 🩺 Network check** on the web page and press **Check**. Funkturm tells you whether the device can be reached, whether it is in the same network, whether it has fetched menus, which network settings it reports (Yamaha) and whether its DNS server sends `radioyamaha.vtuner.com` to Funkturm, with advice what to change. For Onkyo, Marantz, Denon and others, enter the IP and the device's DNS server. By hand: `nslookup radioyamaha.vtuner.com <dns-server-ip>` must return the IP of Funkturm; then unplug the device from power.

  <img src="images/web-netcheck.png" alt="Network check: a Yamaha receiver is reachable, reports its network settings, and its DNS server sends the vTuner name to Funkturm" width="100%">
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
