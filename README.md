# terminal-tools

Full-screen terminal apps for Linux. Each one is a single file that needs only Python's standard library (or bash) and the command-line program it drives.

| Tool | What it does | Needs |
|---|---|---|
| [`ytdl-tui`](#ytdl-tui) | Search YouTube or paste links, pick video or audio, and download with progress bars and a queue you can pause | python3, yt-dlp, ffmpeg |
| [`timelapse-tui`](#timelapse) | Browse your videos and turn them into timelapses | python3, ffmpeg |
| [`timelapse`](#timelapse) | The same timelapses as a plain command, for scripts and batches | bash, ffmpeg |

## Install

```sh
git clone https://github.com/candycain5432/terminal-tools
cd terminal-tools
./install.sh            # symlinks into ~/.local/bin, so `git pull` updates them
```

`./install.sh --copy` copies the files instead. On Arch, install the dependencies with:

```sh
sudo pacman -S python ffmpeg yt-dlp
sudo pacman -S python-mutagen    # optional: cover art in opus/flac downloads
```

## ytdl-tui

A front end for [yt-dlp](https://github.com/yt-dlp/yt-dlp).

```sh
ytdl-tui                     # start empty
ytdl-tui <url> [<url>…]      # look these links up right away
ytdl-tui lofi hip hop        # start with a YouTube search
```

- **Search or paste.** Type words to search YouTube, or paste links from YouTube and the ~1800 other sites yt-dlp supports. Separate several links with spaces. **Ctrl-V** reads the clipboard and looks it up in one go.
- **Pick.** A single video shows the resolutions on offer and roughly what you'll get, such as `720p60 · av1 + aac · ≈ 96 MB`. **f** opens an exact-format picker. In playlists, **space** picks entries and **a** picks all.
  - A video link from inside a playlist shows just that video. **L** loads the whole playlist.
  - On a channel's playlists page, **enter** opens a playlist and **⌫** goes back.
- **Options:**
  - video or audio only
  - quality cap
  - mp4 or mkv
  - mp3, m4a, opus, flac or wav
  - subtitles
  - SponsorBlock: mark segments or cut sponsors out
  - embedded thumbnail or cover art
  - save folder
  - how many downloads run at once
  - cookies from your browser, for age-restricted or members-only videos

  Settings are kept in `~/.config/ytdl-tui/settings.json`.
- **Download.** Each download gets a progress bar with speed and time left. Playlists go into their own folder with track numbers.
  - **space** pauses or resumes. **x** cancels and deletes the partial files. **r** retries.
  - **p** plays a finished file. **o** opens its folder. **l** shows yt-dlp's log.
- **Quit any time.** Downloads still going are paused and saved. Next launch they're waiting, and **R** resumes them all.

If YouTube downloads start failing, update yt-dlp first (`sudo pacman -Syu yt-dlp`). YouTube changes often.

## timelapse

`timelapse-tui` is a file browser. Pick one or more videos, then set the speed (or a target length), resolution, frame rate, quality and motion blur. Preview the result, then press **r** to render.

```sh
timelapse                         # opens the full-screen app
timelapse ~/Videos                # ...starting in a folder
timelapse drive.mp4 50            # 50× faster, no app
timelapse drive.mp4 30s           # fit the whole video into 30 seconds
timelapse *.mov 20 -r 1080        # batch: 20×, scaled down to 1080p
timelapse sky.mp4 100 --smooth    # blend frames for a motion-blur look
```

`timelapse --help` lists every option. Output is H.264 with no audio, so it plays anywhere. Ctrl+C cancels cleanly and leaves no half-written files behind.

## License

MIT. See [LICENSE](LICENSE).
