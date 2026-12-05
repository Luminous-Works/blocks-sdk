# BLOCKS CV Module SDK 1.0 (beta)

Make a CV module for BLOCKS, Lumina.Aerospace's modular synthesizer, without its source.
A module reads control voltages, thinks, and writes control voltages. It never touches
audio.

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

## Licence

The files in this repository are under the [MIT licence](LICENSE). It does not cover
BLOCKS itself.
