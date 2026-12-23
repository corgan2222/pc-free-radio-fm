<h1 align="center">GTA VI - Free Radio FM für den PC</h1>

<p align="center">Deine eigene Musik im Radio von GTA VI, auf dem PC.<br>
SoundCloud, Internetradio, deine MP3-Dateien und die Server in deinem Zuhause, eingerichtet im Spiel oder auf einer Webseite.</p>

<p align="center">Das ist die PC-Portierung meiner PS5-Mod <a href="https://github.com/corgan2222/PS5-Free-Radio-FM">PS5-Free-Radio-FM</a>, mit demselben Player, demselben Menü und derselben Webseite.</p>

<p align="center">
  <a href="https://github.com/corgan2222/pc-free-radio-fm/releases/latest">Download</a> ·
  <a href="https://corgan2222.github.io/pc-free-radio-fm/">Demo der Webseite</a> ·
  <a href="https://github.com/corgan2222/pc-free-radio-fm/issues">Problem melden</a> ·
  <a href="https://github.com/corgan2222/PS5-Free-Radio-FM">PS5-Version</a> ·
  <a href="README.md">English</a>
</p>

<p align="center">
  <img src="docs/img/trailer.webp" width="98%" alt="Trailer: SoundCloud, Internetradio, Jellyfin, DLNA und SMB, eingerichtet im Spiel, ohne Hochladen und ohne Textdateien">
</p>

## Was es kann

- Es bringt einen eigenen Sender ins Radio-Rad, mit Titel und Bild. Im Fahrzeug hörst du ihn über das Radio des Spiels.
- Zu Fuß läuft die Musik weiter, sobald du das Menü öffnest oder etwas startest.
- Auf dem Telefon im Spiel gibt es eine App „Free Radio FM“. Ihr Menü läuft auf dem Bildschirm dieses Telefons.
- Dasselbe Menü öffnest du auch mit einer Taste, dann als Handy am Bildrand.
- Eine Webseite zum Einrichten, am PC oder auf deinem eigenen Handy.

### Auf dem Telefon im Spiel

<p align="center">
  <img src="docs/img/phone-browse.jpg" width="49%" alt="Der Reiter Suchen auf dem Telefon im Spiel: Genres des Senderverzeichnisses">
  <img src="docs/img/phone-stations-worldwide.jpg" width="49%" alt="Sender aus dem Verzeichnis auf dem Telefon im Spiel">
</p>

### Am Bildrand

<p align="center">
  <img src="docs/img/overlay.jpg" width="62%" alt="Das Menü als Handy am rechten Bildrand">
  <img src="docs/img/menu-stations.jpg" width="17.4%" alt="Der Reiter Sender">
  <img src="docs/img/menu-music.jpg" width="17.4%" alt="Der Reiter Musik mit Titeln von einem DLNA-Server">
</p>

## Musikquellen

- SoundCloud-Profile und -Playlists
- Internetradio, mit Suche im Senderverzeichnis radio-browser.info
- Die Radiosender der älteren GTA-Spiele, gestreamt von gtaradio.net
- MP3-Dateien in deinem Windows-Ordner „Musik“ und M3U-Playlists
- Netzwerkfreigaben (SMB), Web-Ordner, Jellyfin- und DLNA-Server

Favoriten gehen über alle Quellen. Das Menü spricht 13 Sprachen, die Webseite 20.

## Was du brauchst

- GTA VI, Build 1.0.2.1, auf einem Windows-PC mit einem der Runner, die VISE unterstützt.
- [VISE](https://github.com/letilav0/VISE), den Loader, der die Mod startet.

Getestet unter Windows 10 mit dem Runner [VODKA](https://vodka.build/) und VISE 0.9.8. Andere Runner können gehen, ich habe sie aber nicht ausprobiert.

## Installation

1. Installiere VISE, falls du es noch nicht hast. Im Launcher von VODKA findest du es unter **Mods → VISE**. Bei anderen Runnern hilft die [Anleitung von VISE](https://github.com/letilav0/VISE#install-30-seconds).
2. Beende das Spiel.
3. Lade `FreeRadioFM-<Version>.zip` vom [neuesten Release](https://github.com/corgan2222/pc-free-radio-fm/releases/latest) herunter.
4. Öffne den Ordner deines Runners, das ist der mit der Datei `vise_core.dll`. Bei VODKA ist es meistens `%LOCALAPPDATA%\vodka`: Füge das oben in die Adresszeile des Explorers ein.
5. Entpacke die ZIP dorthin. Die Datei muss danach unter `plugins\FreeRadioFM.asi` liegen.
6. Starte das Spiel. Mit **Pos1** öffnest du das Menü. Es zeigt dir, wie du deine erste Musik hinzufügst.

**Aktualisieren:** Beende das Spiel und entpacke die neue ZIP über die alte. Deine Musik und Einstellungen bleiben.

**Entfernen:** Lösche `plugins\FreeRadioFM.asi` und den Ordner `plugins\FreeRadioFM`. Deine Listen und Einstellungen liegen in `%APPDATA%\FreeRadioFM`. Lösche auch diesen Ordner, wenn nichts übrig bleiben soll.

## Steuerung

Das Menü öffnest du mit **Pos1** oder **LB + RB + rechts** (L1 + R1 + rechts), oder du wählst auf dem Telefon im Spiel die App „Free Radio FM“. Unten im Menü stehen immer die Tasten für die Seite, auf der du gerade bist.

| Im Menü | Tastatur | Controller |
|---|---|---|
| Auswählen | Pfeiltasten | Steuerkreuz |
| Abspielen, öffnen | Enter | A / Kreuz |
| Zurück, schließen | Esc | B / Kreis |
| Anderer Reiter | Q, E | LB, RB / L1, R1 |
| Aktion der Seite, etwa als Nächstes spielen oder Ansicht wechseln | X | X / Quadrat |
| Favorit | F | Y / Dreieck |
| Zurück- und vorspulen | , und . | LT, RT / L2, R2 |
| Leiser, lauter | - und + | Linken, rechten Stick drücken |
| Einstellungen | 9 | Menü / OPTIONS |
| Webseite öffnen | P | Beide Sticks drücken |

Die Maus funktioniert im Menü auch.

Im Radio-Rad, wenn Free Radio FM ausgewählt ist, wechselst du mit **,** und **.** den Titel, mit **9** die Quelle und änderst mit **-** und **+** die Lautstärke. Ist eine der Tasten für Menü, Titel, Quelle oder Lautstärke schon von einer anderen Mod belegt, wählst du in den Einstellungen des Menüs eine andere.

## Die Webseite

Öffne am PC <http://127.0.0.1:9180>, während das Spiel läuft, oder drücke im Menü **P**. Ausprobieren kannst du sie auch ohne Spiel: [Demo mit Beispieldaten](https://corgan2222.github.io/pc-free-radio-fm/).

<p align="center">
  <img src="docs/img/web-soundcloud.jpg" width="49%" alt="Die Webseite mit einem SoundCloud-Titel und der Titelliste">
  <img src="docs/img/web-music.jpg" width="49%" alt="Die Webseite mit Musik von einem DLNA-Server">
</p>

**Auf dem Handy:** Öffne die Seite am PC und klicke auf **Mit dem Handy bedienen**, dann auf **Handy verbinden**. Windows fragt einmal um Erlaubnis. Danach scannst du mit der Kamera des Handys einen Code. Das Handy muss im selben WLAN sein wie der PC.

Die Seite hat kein Passwort. Sobald du ein Handy verbunden hast, kann jeder in deinem Heimnetz sie öffnen. Mach das also nur in einem Netz, dem du vertraust.

## Gut zu wissen

- Deine Dateien spielt das Radio als MP3. Jellyfin wandelt andere Formate dafür um.
- SoundCloud und Internetradio brauchen Internet. Deine eigenen Dateien und die Server in deinem Zuhause nicht.
- Namen und Passwörter deiner Netzwerkfreigaben liegen im Klartext in `%APPDATA%\FreeRadioFM`. Nimm ein Konto, das nur lesen darf.
- Die Mod verändert keine Datei des Spiels. Sie ist für den Story-Modus gemacht.

## Etwas geht nicht

- **Das Menü öffnet sich nicht:** Prüfe, ob der Ordner `plugins` mit `FreeRadioFM.asi` direkt neben `vise_core.dll` liegt und ob VISE selbst läuft.
- **Kein Ton im Fahrzeug:** Wähle im Radio-Rad Free Radio FM aus.
- **Alles andere:** Öffne ein [Issue](https://github.com/corgan2222/pc-free-radio-fm/issues) und hänge das Protokoll an. Du findest es auf der Webseite unter **Protokolle**; Passwörter sind darin durch `***` ersetzt.

## Selbst bauen

Du brauchst Windows und [MSYS2](https://www.msys2.org/) mit gcc und python.

- `sh src/pc/build.sh` baut `build/pc/FreeRadioFM.asi`.
- `sh tools/pack.sh` packt daraus `dist/FreeRadioFM-<Version>.zip`.
- `make test` führt die Tests aus, unter Linux oder WSL.

In `src/pc` liegt, was nur der PC braucht. Player, Menü und Webseite stammen aus der [PS5-Version](https://github.com/corgan2222/PS5-Free-Radio-FM), deshalb findest du in den anderen Ordnern noch deren Code. GitHub baut jedes Release. Wie das geht, steht in [docs/RELEASE.md](docs/RELEASE.md) (englisch).

## Danke

- [letilav0](https://github.com/letilav0/VISE) für VISE
- [skuza](https://github.com/skuza-oss/vodka) für VODKA
- [radio-browser.info](https://www.radio-browser.info/) für das Senderverzeichnis und [gtaradio.net](https://gtaradio.net/) für die GTA-Sender
- Den Autoren der Bibliotheken, die im Lizenzordner der ZIP stehen, und allen, die die [PS5-Version](https://github.com/corgan2222/PS5-Free-Radio-FM#contributors-and-thanks) nennt

## Lizenz

GPL-3.0-or-later, siehe [LICENSE](LICENSE). Die Cover und Namen auf den Bildern gehören ihren Inhabern. Das ist ein Fanprojekt ohne Verbindung zu Rockstar Games oder Take-Two Interactive, und es enthält keine Dateien des Spiels.
