# Needledrop

Record your vinyl records on Windows, and get them split into named tracks without doing it by hand.

Made for the Sony PS-HX500. **Other USB turntables, and a turntable on the line or microphone input, are experimental.**

## Download

Get it from [the latest release](https://github.com/vinnypowell/needledrop/releases/latest):

- **Needledrop-Setup-x.y.z.exe**: the installer.
- **Needledrop-x.y.z-portable.zip**: unzip anywhere and run `Needledrop.exe`.

The download is large because everything is inside: the surround models, the voices and FFmpeg. It is not signed, so Windows
SmartScreen may ask: **More info**, then **Run anyway**.

## New in 1.3.0

- **Choose your sides:** untick a side before recording it, or a track before saving it.
- **Stop side** ends one side and waits for the next; **Finish recording** ends the session.
- **French, German, Dutch and Spanish**, with spoken prompts in natural offline voices.
- Spoken prompts say "Number" for "No." before a number.

## New in 1.2.0

- **No more stopping early:** a long fade and a quiet opening are no longer taken for the run-out while the track listing says there is more on the side.
- The first track's name is spoken, not only the later ones.
- The tab for the whole record says LP, 12", 10" or 7".

## New in 1.1.0

- **Better track splits:** a brief dip in a fade-out no longer hides the real gap between two tracks.
- **Turning the record over** no longer starts the next side before the needle is down.
- Splits shown while a side records are marked as provisional; sides are listed as Side A, B, C, with what is still to record.
- **Zoom** into the waveform (buttons or mouse wheel) to place a split exactly.
- **Save Tracks (MD)** sends an album to MiniDisc Manager without keeping a copy in your music folder.

## What it does

- The needle drop starts the recording and the run-out groove stops it.
- Finds the album by name or by a photo of its barcode, with the track names and sleeve.
- Splits the tracks, and lets you adjust the splits on the waveform. If no track times are found you can type them in first.
- Saves FLAC, WAV or MP3 (DSF for DSD recordings), with optional 5.1 / 7.1 surround copies made from the stereo sound.
- A record crate to flick through your saved albums, and playback on this PC, Sonos or a Google TV.
- Keeps the raw recordings so an album can be saved again; the **Recordings** button moves those you no longer need to the Recycle Bin.

## You need

- Windows 10 or 11, 64-bit.
- For the Sony PS-HX500: Sony's **Turntable Driver** (from Sony's support pages).
- A turntable or input that Windows can record from, for the experimental route.

## Discogs (optional)

MusicBrainz look-up works straight away. Discogs often lists more pressings with their A and B sides, and needs your own free
access token: open **Settings**, press **Get a token**, then **Generate new token** on the Discogs page, paste it into the box and
press **Save**. If you use MiniDisc Manager and have entered the token there, it is found already.

## MiniDisc

[MiniDisc Manager](https://github.com/vinnypowell/Minidisc-Manager) includes Needledrop as **Rip LP**, and can write the album to a MiniDisc.

## If something goes wrong

Please open an issue with the make and model of your turntable and attach `%LOCALAPPDATA%\Needledrop\app.log`.

## Building

Python 3.12, then `pip install -r requirements.txt` and run `build.bat`. It also needs, from outside this repository:

- `ffmpeg.exe` and `LICENSE-ffmpeg.txt` in `%MDM%\runtime` (an LGPL build from https://github.com/BtbN/FFmpeg-Builds);
- the surround models in `%LOCALAPPDATA%\MiniDiscManager\smart\spleeter`;
- Piper and the three voices in `%LOCALAPPDATA%\MiniDiscManager\tts-bundle`.

The installed program contains all of these. `installer\Needledrop.iss` makes the installer (Inno Setup 6).

MIT licence for the code here; see `THIRD-PARTY-NOTICES.txt` for what the download also contains.
