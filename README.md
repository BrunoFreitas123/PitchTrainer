# Perfect Pitch Trainer

An offline-capable ear training app. No build step and no dependencies: plain HTML, CSS and JavaScript with the Web Audio API.

## Features
- Six modes: **Note**, **Interval**, **Chord** (inversions, 6th and 9th chords), **Scale** (8 scales and modes), **Tuning** (flat, in tune or sharp) and **Melody** (3 to 5 notes)
- Real recorded instruments: **saxophone**, piano, acoustic guitar, flute, trumpet, violin, cello, French horn, organ and harp, plus a pure sine and a soft synth. A "random each question" option trains you to recognise pitch in any timbre
- Piano keyboard or button answers
- Note names for concert pitch, tenor sax (B flat) or baritone sax (E flat)
- Adaptive mode that asks the items you get wrong more often, plus an accuracy map per item
- 60 second challenge with a saved best round
- Daily goal, 7-day chart and day streak
- Installable and works offline (PWA). Progress is saved in the browser (localStorage)

## Put it on GitHub with Pages (automatic)
With the [GitHub CLI](https://cli.github.com/) installed and logged in (`gh auth login`):

```bash
bash setup-github.sh            # or: bash setup-github.sh my-repo-name
```
It creates the repo, pushes the code and turns on GitHub Pages. The app goes live at `https://YOUR_USER.github.io/perfect-pitch-trainer/`.

### Manual alternative
```bash
git init -b main
git add .
git commit -m "Perfect Pitch Trainer"
git remote add origin https://github.com/YOUR_USER/perfect-pitch-trainer.git
git push -u origin main
```
Then **Settings > Pages > Deploy from a branch > main / (root) > Save**.

## Run locally
Sounds and offline mode need `http://localhost` (browsers block loading files from `file://`; the app then falls back to the synth sounds):

```bash
python3 -m http.server 8000
# open http://localhost:8000
```

## Install on your phone
- **iPhone (Safari):** Share > Add to Home Screen
- **Android (Chrome):** menu > Install app

## Updating
After editing any file, change the `CACHE` name in `sw.js` (for example `pitch-trainer-v3`) so installed copies pick up the update.

## Shortcuts
Space plays or replays, R replays, Enter goes to the next question.

## Credits and license
Code: MIT (see `LICENSE`). Instrument samples: CC BY 3.0, from [tonejs-instruments](https://github.com/nbrosowsky/tonejs-instruments); see `samples/CREDITS.md`.
