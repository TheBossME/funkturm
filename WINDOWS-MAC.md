# Funkturm on Windows and Mac

Funkturm is a Linux program and must run all the time, because your receiver asks it whenever you switch on internet radio. A Raspberry Pi or a NAS is usually the better place. If you want to use your PC or Mac anyway:

🇩🇪 [Deutsche Anleitung](WINDOWS-MAC.de.md)

**Status: these steps follow the manuals of Microsoft and Docker. We have not tried them on real computers yet.** Please [tell us](../../issues/new/choose) how it went.

## Windows: with WSL 2

There is no separate Windows version. Windows can run Linux itself (WSL 2), and Funkturm runs in there like on any Ubuntu.

**You need:**

| What | Why |
|---|---|
| Windows 11, version 22H2 or newer | Only there Linux can join your home network directly ("mirrored"). Windows 10 can't do this; use a Raspberry Pi or NAS instead. |
| Virtualization switched on in the BIOS/UEFI | WSL 2 needs it. Task Manager → Performance → CPU shows it. |
| Port 80 free on Windows | Receivers only use port 80. Check in PowerShell: `netstat -ano \| findstr :80`. IIS and some other programs use it. |
| A fixed address for the PC | Set it in your router. Your receiver has to find Funkturm there. |
| The PC switched on and not asleep | Without Funkturm, no internet radio. |

**Setup:**

1. Open PowerShell as administrator, then restart Windows if asked:

```powershell
wsl --install -d Ubuntu
```

2. Create the file `.wslconfig` in your user folder (`notepad $env:USERPROFILE\.wslconfig`). The first line joins the home network, the others keep Linux from being switched off when no window is open:

```ini
[wsl2]
networkingMode=mirrored
vmIdleTimeout=-1

[general]
instanceIdleTimeout=-1
```

3. Let devices from your home network in (PowerShell as administrator), then restart WSL:

```powershell
Set-NetFirewallHyperVVMSetting -Name '{40E0AC32-46A5-438A-A0B2-2B479E8F2E90}' -DefaultInboundAction Allow
wsl --shutdown
```

This opens all Linux ports in WSL to your network, so only do this at home.

4. Start Ubuntu and install the `.deb` from [Releases](../../releases):

```sh
sudo apt update
sudo apt install ./funkturm_1.0.39_amd64.deb
```

5. Open `http://<address of the PC>/` from your phone. If that works, your receiver can reach it too.

**After a restart of Windows**, Linux only starts when it is called. Create a task in the Task Scheduler, "At log on", with the program `wsl.exe` and the arguments `-d Ubuntu --exec true`.

The [Docker image](DOCKER.md) also runs in there, but the `.deb` is simpler.

## Mac

There is no separate Mac version. Two ways:

### Linux in a virtual machine (everything works)

You need a program for virtual machines, for example [UTM](https://mac.getutm.app) (free), and about 1 GB of memory and 10 GB of disk space.

1. Install Debian or Ubuntu Server: ARM64 for Macs with an Apple chip (M1 or newer), AMD64 for Intel Macs.
2. Set the network of the virtual machine to **"Bridged"**. It then gets its own address in your home network, port 80 is free, and the device search works.
3. Install the `.deb` (`arm64` or `amd64`) as in the [README](README.md#installation).

### Docker Desktop (with limits)

You need Docker Desktop and a free port 80. Enter the address of your Mac:

```sh
echo "FUNKTURM_HOST=192.168.1.50" > .env
curl -O https://raw.githubusercontent.com/TheBossME/funkturm/main/docker/compose.ports.yaml
docker compose -f compose.ports.yaml up -d
```

| | Virtual machine | Docker Desktop |
|---|---|---|
| Menus and playback on the receiver | yes | yes |
| Sonos and Bose | yes | yes, add by address |
| "Search for devices" | yes | no |
| Settings per device (language, sound format) | yes | no, all devices look the same |
| Built-in DNS server | yes | not prepared; use Pi-hole, AdGuard Home or similar |

The Mac must stay awake: System Settings → Energy (or Battery → Options) → prevent automatic sleeping.
