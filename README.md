# BLOCKS CV Module SDK 1.1 (beta)

Make a CV module for BLOCKS, Lumina.Aerospace's modular synthesizer, without its source.
A module reads control voltages, thinks, and writes control voltages. It never touches
audio.

## Screenshots from BLOCKS

| | |
|---|---|
| ![Skull Rock](screenshots/skull-rock.jpg)<br>Skull Rock | ![LIGHT ARC](screenshots/light-arc.jpg)<br>LIGHT ARC |
| ![Pop City](screenshots/pop-city.jpg)<br>Pop City | ![Banana Atoll](screenshots/banana-atoll.jpg)<br>Banana Atoll |
| ![Pterodactyl Peak](screenshots/pterodactyl-peak.jpg)<br>Pterodactyl Peak | ![Doom Island](screenshots/doom-island.jpg)<br>Doom Island |
| ![Upsilon Station](screenshots/upsilon-station.jpg)<br>Upsilon Station | ![Andromeda](screenshots/andromeda.jpg)<br>Andromeda |
| ![Jade Courtyard](screenshots/jade-courtyard.jpg)<br>Jade Courtyard | ![Ghost Maze](screenshots/ghost-maze.jpg)<br>Ghost Maze |
| ![Lawn Bowls by the bay](screenshots/lawn-bowls-bay.jpg)<br>Lawn Bowls by the bay | ![The Classic studio](screenshots/studio-classic.jpg)<br>The Classic studio |
| ![Boot screen](screenshots/boot-sequence.jpg)<br>Boot screen |  |

## What you have to build with

Current as of BLOCKS 0.59.43.

| | |
|---|---|
| Kind of module | CV only: clocks, LFOs, envelopes, sequencers, logic, random, slew, shapers |
| Jacks | up to 8, `cv_in` or `cv_out` |
| Knobs | up to 16, plain or with a name per position |
| Screens | `meter`, `scope`, `dial`, `ring`, `bar`, `timeline`, `lanes` |
| Presets | up to 32 of your own |
| Shell | 4 to 84 HP; aluminium, silver, platinum, rhodium or copper |
| Maths from the app | `sin cos tan exp log pow tanh` |
| Memory | up to 1 MiB |

Not open to outside modules yet: audio (oscillators, effects, samplers), your own panel
artwork, and games.

**Knobs click into place.** A knob rests only on set positions: every `step` if it has 100
or fewer, otherwise round multiples of it. Holding Shift moves one `step` at a time.

**Testing against a sound.** Wire your outputs to a sound module (CAPSULE, the new sample
player, takes CV on pitch, start and level), then press **SOLO** on that module to hear it
alone.

## No coding

Paste the whole of [PASTE_INTO_A_CHAT.md](PASTE_INTO_A_CHAT.md) into a chat assistant, say
what you want at the bottom, and save the three files it gives you. The page walks you
through loading them.

## By hand

Copy the [template](template) folder and change it:

| File | |
|---|---|
| `manifest.json` | name, ports, knobs, colour, screen |
| `kernel.wat` | the code, in WebAssembly text |
| `lesson.md` | optional: how to use it |

The full contract (every manifest field, the kernel's exports and the house style) is in
[PASTE_INTO_A_CHAT.md](PASTE_INTO_A_CHAT.md).

## Loading it

In BLOCKS press **POWER**, then **01. Bay**. In section `02 // MOD & ROUTING` press
**LOAD MODULE FILES** and pick the three files together, or a zip of them. Your module
appears in that list: click it to add a block, then wire its jacks.

## Beta

- You need access to the BLOCKS beta.
- Modules are kept in that browser only.
- Modules are not signed. Load only files you made or trust.
- A central module library and paid modules do not exist yet.

## Coming: the Game Lounge

A Game Lounge for playing together over a local network is planned. It is not here yet,
and this SDK covers CV modules only.

## Your module's own shell (SDK 1.1)

A manifest may carry `"shell": { "hp": 8, "metal": "silver" }` (with `"sdk": "1.1"`). `hp` sets the
module's width in Eurorack HP, 4 to 84, so the BLOCKS rack row sets it beside its neighbours at
exactly that width, like a real case. `metal` is one of aluminium, silver, platinum, rhodium,
copper. SDK 1.0 modules load unchanged.

## Licence

The files in this repository are under the [MIT licence](LICENSE). It does not cover
BLOCKS itself.
