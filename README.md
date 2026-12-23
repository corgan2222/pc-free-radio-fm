<h1 align="center">GTA VI - Free Radio FM for PC</h1>

<p align="center">Your own music on the radio of GTA VI, on the PC.<br>
SoundCloud, internet radio, your MP3 files and the servers in your home, set up in the game or on a web page.</p>

<p align="center">This is the PC port of my PS5 mod <a href="https://github.com/corgan2222/PS5-Free-Radio-FM">PS5-Free-Radio-FM</a>, with the same player, the same menu and the same web page.</p>

<p align="center">
  <a href="https://github.com/corgan2222/pc-free-radio-fm/releases/latest">Download</a> ·
  <a href="https://corgan2222.github.io/pc-free-radio-fm/">Web page demo</a> ·
  <a href="https://github.com/corgan2222/pc-free-radio-fm/issues">Report a problem</a> ·
  <a href="https://github.com/corgan2222/PS5-Free-Radio-FM">PS5 version</a> ·
  <a href="README_DE.md">Deutsch</a>
</p>

<p align="center">
  <img src="docs/img/trailer.webp" width="98%" alt="Trailer: no manual uploads, no text files. SoundCloud, internet radio, Jellyfin, DLNA and SMB, set up in the game">
</p>

## What it does

- Adds a station of its own to the radio wheel, with the track and its picture. In a vehicle you hear it through the game's radio.
- Keeps playing on foot, once you open the menu or start something.
- Puts a Free Radio FM app on the phone in the game. Its menu runs on that phone's screen.
- Opens the same menu with one key, as a phone at the edge of the picture.
- Has a web page to set everything up, on the PC or on your own phone.

### On the phone in the game

<p align="center">
  <img src="docs/img/phone-browse.jpg" width="49%" alt="The Browse tab on the phone in the game: genres of the station directory">
  <img src="docs/img/phone-stations-worldwide.jpg" width="49%" alt="Stations from the directory on the phone in the game">
</p>

### At the edge of the picture

<p align="center">
  <img src="docs/img/overlay.jpg" width="62%" alt="The menu as a phone at the right edge of the game's picture">
  <img src="docs/img/menu-stations.jpg" width="17.4%" alt="The Stations tab">
  <img src="docs/img/menu-music.jpg" width="17.4%" alt="The Music tab with titles from a DLNA server">
</p>

## Music sources

- SoundCloud profiles and playlists
- Internet radio, with a search in the station directory radio-browser.info
- The radio stations of the older GTA games, streamed by gtaradio.net
- MP3 files in your Windows Music folder, and M3U playlists
- Network shares (SMB), web folders, Jellyfin and DLNA servers

Favorites work across all sources. The menu speaks 13 languages, the web page 20.

## What you need

- GTA VI, build 1.0.2.1, running on a Windows PC with one of the runners that VISE supports.
- [VISE](https://github.com/letilav0/VISE), the loader that starts the mod.

Tested on Windows 10 with the runner [VODKA](https://vodka.build/) and VISE 0.9.8. Other runners may work, but I have not tried them.

## Installation

1. Install VISE, if you do not have it yet. In VODKA's launcher it is under **Mods → VISE**. For other runners, follow [VISE's instructions](https://github.com/letilav0/VISE#install-30-seconds).
2. Close the game.
3. Download `FreeRadioFM-<version>.zip` from the [latest release](https://github.com/corgan2222/pc-free-radio-fm/releases/latest).
4. Open the folder of your runner, the one that contains `vise_core.dll`. For VODKA it usually is `%LOCALAPPDATA%\vodka`: paste that into the address bar of the Explorer.
5. Extract the ZIP there. The file must end up as `plugins\FreeRadioFM.asi`.
6. Start the game. Press **Home** to open the menu. It tells you how to add your first music.

**Update:** close the game and extract the new ZIP over the old one. Your music and settings stay.

**Remove:** delete `plugins\FreeRadioFM.asi` and the folder `plugins\FreeRadioFM`. Your lists and settings are in `%APPDATA%\FreeRadioFM`; delete that folder too if you want nothing left.

## Controls

Open the menu with **Home** or **LB + RB + right** (L1 + R1 + right), or choose the Free Radio FM app on the phone in the game. The bottom of the menu always shows the keys for the page you are on.

| In the menu | Keyboard | Controller |
|---|---|---|
| Select | Arrow keys | D-pad |
| Play, open | Enter | A / Cross |
| Back, close | Esc | B / Circle |
| Other tab | Q, E | LB, RB / L1, R1 |
| Action of the page, such as play next or change the view | X | X / Square |
| Favorite | F | Y / Triangle |
| Seek back, forward | , and . | LT, RT / L2, R2 |
| Quieter, louder | - and + | Press the left, right stick |
| Settings | 9 | Menu / OPTIONS |
| Open the web page | P | Press both sticks |

The mouse works in the menu as well.

In the radio wheel, with Free Radio FM selected, **,** and **.** change the track, **9** changes the source, **-** and **+** the volume. If one of the keys for menu, track, source or volume is already taken by another mod, choose another one in the menu's settings.

## The web page

Open <http://127.0.0.1:9180> on the PC while the game runs, or press **P** in the menu. You can try it without the game: [demo with sample data](https://corgan2222.github.io/pc-free-radio-fm/).

<p align="center">
  <img src="docs/img/web-soundcloud.jpg" width="49%" alt="The web page with a SoundCloud track and the track list">
  <img src="docs/img/web-music.jpg" width="49%" alt="The web page with music from a DLNA server">
</p>

**On your phone:** open the page on the PC and click **Use your phone**, then **Connect the phone**. Windows asks once for permission. After that you scan a code with the phone's camera. The phone must be in the same Wi-Fi as the PC.

The page has no password. Anyone in your home network can open it once you have connected a phone, so do that only in a network you trust.

## Good to know

- Your files play as MP3. Jellyfin converts other formats for the radio.
- SoundCloud and internet radio need the internet. Your own files and the servers in your home do not.
- The names and passwords of your network shares are stored in plain text in `%APPDATA%\FreeRadioFM`. Use an account that can only read.
- The mod changes no file of the game. It is made for story mode.

## Something does not work

- **The menu does not open:** check that the folder `plugins` with `FreeRadioFM.asi` is next to `vise_core.dll`, and that VISE itself runs.
- **No sound in the vehicle:** choose Free Radio FM in the radio wheel.
- **Anything else:** open an [issue](https://github.com/corgan2222/pc-free-radio-fm/issues) and attach the log. The web page shows it under **Logs**; passwords are replaced with `***`.

## Building

You need Windows and [MSYS2](https://www.msys2.org/) with gcc and python.

- `sh src/pc/build.sh` builds `build/pc/FreeRadioFM.asi`.
- `sh tools/pack.sh` packs it as `dist/FreeRadioFM-<version>.zip`.
- `make test` runs the tests, on Linux or WSL.

`src/pc` holds what is only for the PC. The player, the menu and the web page come from the [PS5 version](https://github.com/corgan2222/PS5-Free-Radio-FM), so you still find its code in the other folders. GitHub builds every release; [docs/RELEASE.md](docs/RELEASE.md) describes how.

## Thanks

- [letilav0](https://github.com/letilav0/VISE) for VISE
- [skuza](https://github.com/skuza-oss/vodka) for VODKA
- [radio-browser.info](https://www.radio-browser.info/) for the station directory and [gtaradio.net](https://gtaradio.net/) for the GTA stations
- The authors of the libraries named in the ZIP's license folder, and everyone named in the [PS5 version](https://github.com/corgan2222/PS5-Free-Radio-FM#contributors-and-thanks)

## License

GPL-3.0-or-later, see [LICENSE](LICENSE). The covers and names in the pictures belong to their owners. This is a fan project without any connection to Rockstar Games or Take-Two Interactive, and it contains no files of the game.
