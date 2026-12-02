# Luxury Racing Simulator

A complete, playable 3D browser racing game built with HTML, CSS, JavaScript and Three.js.
No backend, no build step — deployable as static files on Vercel, Netlify, or GitHub Pages.

**Live demo (after Vercel deploy):** `https://<your-project>.vercel.app`
**Repo:** https://github.com/IrfanHossain582/Racing-game

---

## Quick start — play it

Open `index.html` in a modern browser, or serve it locally:

```bash
# Python
python3 -m http.server 8000
# then open http://localhost:8000

# Node (if you have npx)
npx serve .
```

> The game loads Three.js r128 from cdnjs, so you need internet on first load for that CDN script. Everything else is in `index.html`.

## Folder structure

```
Racing-game/
├── index.html                  # The whole game (HTML + CSS + JS, single file)
├── README.md                   # This file — controls, settings, deploy
├── vercel.json                 # Static deployment config for Vercel
└── .gitignore
```

The game logic inside `index.html` is organised in clearly commented sections:

- `CONFIG` — all balance in one place (see Settings below)
- Storage / `localStorage` save
- Audio — WebAudio-synthesised engine, nitro, crash, crowd, clicks
- Car factory (`createCar`) — low-poly stand-in cars
- Track, ramps, obstacles, nitro pickups, spectators
- AI opponent — waypoint following
- Race / Practice loop, HUD, countdown, penalties
- Menu screens: Car Selection, Race, Customize, Practice, Buy, Garage, Level, Profile

---

## Game flow

1. **Splash screen** — game title, tap to continue.
2. **Car Selection** — pick 1 of 5 starter cars on a rotating 3D showcase, with stat bars for speed, acceleration, handling and nitro:
   1. Formula 1 Mercedes
   2. Ford GT 2017
   3. McLaren Formula E Gen 3
   4. Koenigsegg Jesko
   5. Pagani Utopia
3. **Main Menu** — 7 buttons: Race, Customize, Practice, Buy, Garage, Level, Profile. Your coin and gem balance is shown in the header at all times.

All progress saves automatically to `localStorage`: selected car, owned cars, upgrade levels, colours, coins, gems, wins, losses, name, avatar, difficulty.

---

## Controls

### Desktop (keyboard)

| Action | Keys |
|---|---|
| Accelerate (big pedal) | `W` or `↑` |
| Brake / Reverse (small pedal) | `S` or `↓` |
| Steer left / right | `A` / `D` or `←` / `→` |
| Nitro boost | `Space` |
| Mute / unmute sounds | Mute button (top corner) |

### Mobile / touch

| Action | On-screen control |
|---|---|
| Accelerate | **Big pedal**, right side of screen — hold it down |
| Brake / Reverse | **Small pedal**, below the big pedal — hold it down |
| Steer | **Left / Right buttons**, left side of screen |
| Nitro | **NITRO button** |

Touch pedals and steering buttons appear automatically on touch devices.

### Brake-then-reverse — how it works

Pressing the small pedal while you are moving forward **brakes first**.
Keep holding it: the car comes to a complete stop, and only then does it start reversing.
This is intentional, so you don't accidentally reverse mid-race.

---

## Settings

Everything below is a setting you can change in the game UI, or by editing one number in `CONFIG` at the top of `index.html`.

### 1. Level — difficulty

Menu → **Level**. Pick one before a race. It changes the AI opponent.

| Difficulty | AI top speed | AI nitro use | AI mistake rate |
|---|---|---|---|
| Easy | Slowest | Rarely uses nitro | Often hits borders / obstacles |
| Medium | Medium | Sometimes | Sometimes |
| Hard | Fast | Often | Rarely |
| Impossible | Very fast | Aggressively | Almost never |

Impossible is very hard, but still beatable with a well-upgraded car — upgrade Speed and Engine in the Garage first.

### 2. Garage — upgrades

Menu → **Garage**. Upgrades apply to the currently selected car and change real performance (Speed / Engine) or visuals (lights).

| Part | What it does | Levels |
|---|---|---|
| Speed | Raises top speed | 1 → 28 |
| Engine | Raises acceleration | 1 → 28 |
| Headlights | Brighter headlight glow / beam | 1 → 28 |
| Tail Lights | Brighter taillight glow | 1 → 28 |

Each part shows a level bar and the cost of the next level.

**Upgrade cost formula:** `cost = baseCost * 1.25 ^ level`

Coins pay for early levels. Gems are required at higher levels (from level 15 in the default `CONFIG`). Edit `baseCost` per part in `CONFIG` to rebalance.

### 3. Customize — colours

Menu → **Customize**. Live 3D preview, saved per car:

- Body colour
- Wheels / rims style
- Wheel colour
- Window tint

Pick a colour, see it instantly on the 3D car, and it is saved for that car only.

### 4. Buy — shop

Menu → **Buy**. Buy extra luxury cars with coins and gems. Each car shows Owned / Locked and its price. Tap an owned car to switch to it.

Price range: **50,000 – 2,000,000 coins**, with some premium cars costing gems. The shop has 12 cars in the default `CONFIG`.

### 5. Profile

Menu → **Profile**:

- Change player name
- Change profile picture — preset avatars, or upload your own image
- See total wins and losses, and wins / losses per difficulty (Easy / Medium / Hard / Impossible)

### 6. Sound

Mute toggle in the header / menu. Sounds are synthesised in the browser: engine, nitro, crash, crowd cheering, and menu clicks. No audio files needed.

### 7. Race settings — rewards, rules

**Rewards — on winning only.** After a win, tap **Claim Rewards**. Coins and gems are only added when you claim them. If you lose, you get nothing.

| Difficulty | Coins | Gems |
|---|---|---|
| Easy | 4,000 | 40 |
| Medium | 6,000 | 60 |
| Hard | 40,000 | 400 |
| Impossible | 100,000 | 1,000 |

**Race rules:**

- Track: starting line, finishing line, many turns, ramps and obstacles. Borders run along both sides.
- **Nitro:** collect nitro pickups on the track, or press Nitro (`Space` / NITRO button) for a temporary speed boost with a visible flame / glow effect. The nitro meter in the HUD shows how much you have left.
- **Border collision:** hitting a border stops your car for **10 seconds** (countdown shown on screen), then you can continue.
- **Obstacles:** hitting one slows you down.
- **Ramps:** drive over a ramp and the car jumps with simple physics.
- **Win / Lose:** first car across the finish line wins. The end screen has **Race Again** and **Back to Menu**.
- **HUD during a race:** 3-2-1-GO countdown, position (1st / 2nd), speedometer, nitro meter, race timer, and a progress bar / minimap.
- **Spectators:** animated crowds beside the borders in two colour groups — one cheering for you, one for the opponent — with cheering sounds.
- **Practice:** Menu → Practice is free drive on an empty road with obstacles, no opponent, no rewards. Use the **Exit** button to return to the menu.

### 8. Rebalancing — edit CONFIG

Open `index.html`, search for `const CONFIG`. That one object holds car stats, shop prices, upgrade base costs, rewards, and difficulty values. Change a number there, save, refresh — no other file to edit.

Example — make Hard pay more:

```js
// in CONFIG.rewards
hard: { coins: 50000, gems: 500 }
```

---

## Deploy to GitHub + Vercel

### Push to GitHub (first time)

```bash
git init
git add .
git commit -m "Add Luxury Racing Simulator"
git branch -M main
git remote add origin https://github.com/IrfanHossain582/Racing-game.git
git push -u origin main
```

### Host on Vercel

1. Go to vercel.com → Add New → Project → Import `IrfanHossain582/Racing-game`.
2. Framework Preset: **Other** (plain static HTML, no build).
3. Root Directory: `./` — where `index.html` lives.
4. Build Command: leave empty. Output Directory: leave empty.
5. Deploy.

### Updating the game later

Vercel auto-deploys on every push to `main`:

```bash
# 1. Edit index.html, test locally:
python3 -m http.server 8000
#    open http://localhost:8000 and play-test

# 2. Commit and push:
git add .
git commit -m "Add new car / fix nitro balance"
git push
# 3. Vercel rebuilds automatically — check it in the Vercel dashboard.
```

For a risky feature, use a branch (`git checkout -b feature/new-track`), push it, and use Vercel's preview URL. Merge to `main` only when it plays well.

> `localStorage` saves are per-browser / per-domain, so progress on your Vercel URL is separate from progress when you open the file locally. That's expected.

---

## Swapping in real car models (glTF)

Cars are made by `createCar()` in `index.html` — clean low-poly stand-ins made from boxes / cylinders, so the game runs with no paid assets.

To swap one in:

1. Put your `.glb` / `.gltf` file in the repo, e.g. `models/ford-gt.glb` (free models from Sketchfab / Poly Pizza — check the licence).
2. Load it with Three.js `GLTFLoader` inside `createCar()`, keyed by car id.
3. Keep the same return shape: a `THREE.Group` with a hook for the body material (so Customize can still recolour it), wheel meshes (so wheel colour still works), and headlight / taillight meshes (so Garage lights still change glow).
4. Scale / rotate the model so it faces the same forward direction as the stand-in, and re-check the camera follow offset if the model is much longer / wider.

## Simplified / placeholder

- Cars are low-poly stand-ins, not licensed glTF models.
- Sounds are WebAudio-synthesised, not recorded audio.
- The modular sections (config / storage / car / track / AI / UI) are inlined into the single `index.html`, rather than separate `js/config.js` etc. files. The commented sections map 1:1 to those modules if you split them out later.
- No backend, accounts, or multiplayer — all progress is local.
