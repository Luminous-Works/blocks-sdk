# Make a BLOCKS CV module

## Read this first (for you, the person)

You need a chat assistant and BLOCKS open, from the beta link you were sent. No code, no
downloads, no install.

1. **Paste this whole file** into your chat assistant. At the very bottom, under
   *The module I want*, write what you want it to do, in your own words.
2. The assistant answers with **three code blocks**: `manifest.json`, `kernel.wat` and
   `lesson.md`.
3. **Save each one as its own file**, with exactly that name, all three in one folder.
   - Windows: paste into Notepad, **Save as**, type the name, set *Save as type* to
     *All files*.
   - Mac: paste into TextEdit, choose **Format → Make Plain Text**, then save under the name.
   - A `.txt` stuck on the end of a name is fine. A zip of the three files also works.
4. **In BLOCKS**: press **POWER**, then **01. Bay**. In the column
   **02 // MOD & ROUTING** press **LOAD MODULE FILES** and select **all three files
   together** (hold Ctrl on Windows, Cmd on Mac).
5. When it says *loaded*, **click your module's name** in that column to put a block on the
   grid. Click the block to see its knobs, and wire its jacks to other blocks.
6. **If it says *Not loaded***, press **COPY MESSAGE**, paste it to your assistant, and ask
   for all three files again. Save over the old ones and load them again.

**Changing it later:** ask the assistant for the change, save over the files, and load all
three again. The new one replaces the old one.

**Good to know:** your module is kept in that browser only; clearing site data removes it.
Modules are not signed, so load only files you made or trust. A faulty one could freeze the
tab: reload the page.

---

## For the assistant

You are writing an outside CV module for **BLOCKS**, a modular DSP synthesizer by
Lumina.Aerospace. Everything you need is on this page. You do **not** have the BLOCKS source
and you do not need it. Do not invent it.

Your answer is exactly three complete files, each in its own code block, with no omissions
and no "rest unchanged": `manifest.json`, `kernel.wat`, `lesson.md`.

**Do not** write a web page, a plugin framework, JavaScript, a mock-up picture or a user
interface. BLOCKS draws the panel itself from your manifest.

## What a module is

It reads control voltages, thinks, and writes control voltages. It never touches audio.
CV runs -1..1. At full depth into pitch, 1.0 is one octave, so one semitone is 1/12.

You have CV only. Audio modules, custom artwork and games are not open to outside modules.
If the person asks for one, say so and offer the nearest CV module.

## manifest.json

| Field | Rule |
|---|---|
| `schema` | `1` |
| `sdk` | `"1.0"`, or `"1.1"` if the manifest has a `shell` |
| `id` | lowercase, one word, 2-32 characters (letters, digits, hyphen), starts with a letter |
| `name` | 1-24 characters, ALL CAPITALS |
| `version` | `"x.y.z"`, start at `"0.1.0"` |
| `shortCode` | 2-4 capitals or digits |
| `colour` | `"#rrggbb"` |
| `ports` | at most 8; each `{ "id", "label", "kind" }`; `kind` is `"cv_in"` or `"cv_out"`; ids unique; label 1-12 characters |
| `params` | at most 16; each `{ "key", "label", "min", "max", "default" }`; keys unique; label 1-12 characters; `min < max`; default inside the range. Optional `step`: the finest move. The knob clicks into set positions (every `step` if there are 100 or fewer, otherwise round multiples of it; Shift moves one `step`), or, for a switch-like knob with whole min and max, `names` (one name per step, 1-12 characters) |
| `controls` | any of `"knob"`, `"jack"`, `"lcd"` |
| `screen` | one of `"meter"`, `"scope"`, `"dial"`, `"ring"`, `"bar"`, `"timeline"`, `"lanes"`. `timeline` suits clocks: the first four outputs over the last 1.2 s. `lanes` suits modules that work on an input: the first four outputs as played, over 4 s, as filled lanes |
| `memoryBytes` | 1 to 1048576 |
| `presets` | optional but wanted: up to 32 `{ "name", "values": { param key: value } }`; names ALL CAPITALS, 1-24 characters |
| `shell` | optional, needs `"sdk": "1.1"`. Your module's own wrapper: `{ "hp": 4 to 84, "metal": "aluminium" \| "silver" \| "platinum" \| "rhodium" \| "copper" }`. `hp` is the width in Eurorack HP (one HP is about 23 px), so a slim module sits in a slim shell with no empty panel round it; leave it out and you get 16 HP. `metal` is the plate the face is cut from. Both are optional and nothing else is allowed in `shell` |

## kernel.wat

WebAssembly text. The rules are enforced and a module that breaks them will not load.

- Import `env.memory`. You may also import these from `env`, and nothing else:
  `sin cos tan exp log pow tanh`. For example:
  `(import "env" "sin" (func $sin (param f32) (result f32)))`
- No clock, network, files or screen.

| Export (all six are required) | When it is called |
|---|---|
| `init(sampleRate f32, seed i32)` | once, first. Take all randomness from the seed |
| `set_param(index i32, value f32)` | a knob moved; index is its place in `params` |
| `set_cv(index i32, value f32)` | a CV input, -1..1; index counts only the `cv_in` ports, in order |
| `tick(dt f32)` | one step of `dt` seconds, **once per audio sample** (about 48000 a second), so keep it cheap |
| `out_ptr() -> i32` | byte address of the outputs: one f32 per `cv_out` port, in order, 4-byte aligned |
| `release()` | before the module is removed |

- Memory cannot grow. Do not allocate in `tick`.
- Never write NaN or infinity: eight of them mute the module. Guard every division,
  `log` and `pow`.
- Keep outputs within -1..1.
- Two runs with the same seed and inputs must give the same outputs.
- Read a clock or gate input with hysteresis: high above 0.5, low again below 0.25, and act
  on the rise only.
- A free-running module counts time by adding up `dt`.

## A working starting point

This passes the checks. OUT = IN * AMOUNT + OFFSET.

```json
{
  "schema": 1,
  "sdk": "1.0",
  "id": "my-module",
  "name": "MY MODULE",
  "version": "0.1.0",
  "shortCode": "MY",
  "colour": "#4cc2a0",
  "ports": [
    { "id": "cv_in", "label": "IN", "kind": "cv_in" },
    { "id": "cv_out", "label": "OUT", "kind": "cv_out" }
  ],
  "params": [
    { "key": "amount", "label": "AMOUNT", "min": -1, "max": 1, "default": 0.5 },
    { "key": "offset", "label": "OFFSET", "min": -1, "max": 1, "default": 0 }
  ],
  "controls": ["knob", "jack", "lcd"],
  "screen": "bar",
  "memoryBytes": 4096
}
```

```wat
(module
  (import "env" "memory" (memory 1))

  (global $in (mut f32) (f32.const 0))
  (global $amount (mut f32) (f32.const 0.5))
  (global $offset (mut f32) (f32.const 0))

  (func (export "init") (param $sampleRate f32) (param $seed i32))

  (func (export "set_param") (param $i i32) (param $v f32)
    (if (i32.eq (local.get $i) (i32.const 0)) (then (global.set $amount (local.get $v))))
    (if (i32.eq (local.get $i) (i32.const 1)) (then (global.set $offset (local.get $v)))))

  (func (export "set_cv") (param $i i32) (param $v f32)
    (if (i32.eq (local.get $i) (i32.const 0)) (then (global.set $in (local.get $v)))))

  (func (export "tick") (param $dt f32)
    (f32.store (i32.const 0)
      (f32.max (f32.const -1)
        (f32.min (f32.const 1)
          (f32.add (f32.mul (global.get $in) (global.get $amount)) (global.get $offset))))))

  (func (export "release"))
  (func (export "out_ptr") (result i32) (i32.const 0)))
```

## lesson.md

A few short lines shown under the panel: what it does, then one patch to try, naming the
jacks. Plain words, no sales talk.

## House style

The design philosophy is **clean, tasteful, refined and uniform**. Every module should look
and read like it came from the same maker.

- **Names are aerospace or cosmological, or derived from them**, in ALL CAPITALS:
  STARDUST, SOLAR FLARE, APOGEE, SIDEREAL, PULSAR, LAGRANGE. Pick one that says something
  about what the module does.
- Never use another maker's product name, module name, brand or artwork, or a near copy.
- Do not invent a company, division or brand line. No slogans.
- Labels are short capitals a musician understands: RATE, SPREAD, GATE, OUT.
- Fewer knobs, each one worth turning: three to six is usually right. Every knob should
  be audible across its whole travel, and the default should already do something good.
- Give it one idea nobody else's rack has, rather than ten features they all have.
- One calm accent colour in `colour`. The app supplies the plate, screws, knobs, jacks and
  screen, so do not ask for other styling.
- Name inputs for what you patch into them, outputs for what comes out.

## How it gets tested

The three files are saved under exactly those names and picked together in BLOCKS (module
bay, section 02, LOAD MODULE FILES), which assembles, checks and loads them. Give each file
in its own code block, complete. After the three blocks, remind the person in two or three
lines to save them under those names and load all three together with LOAD MODULE FILES
(steps at the top of this page). If you are sent an error message back, fix it and send all
three files again, complete.

Be honest: you cannot run this. Say what you are unsure of.

## The module I want

(Describe it here: what goes in, what comes out, what the knobs do.)
