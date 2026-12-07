---
name: moonloader-dev
description: >-
  Write, debug, refactor, and port LuaJIT scripts for GTA San Andreas and SA-MP
  targeting PC MoonLoader and Android MonetLoader. Use when creating or fixing
  MoonLoader/MonetLoader scripts, conditionals/if checks, ped/vehicle/world mods,
  mimgui UIs and DrawList overlays, SAMPFUNCS, SAMP.Lua (samp.events), RakLua,
  CEF packet 220, Android widgets, memory/FFI, audio, or effil HTTP.
license: MIT
compatibility: >-
  LuaJIT (Lua 5.1 semantics) for GTA San Andreas / SA-MP on Windows (MoonLoader)
  and Android (MonetLoader).
metadata:
  author: moonloader-dev
  version: "2.1.0"
---

# MoonLoader & MonetLoader Development

## Workflow

1. Identify target: **PC MoonLoader**, **Android MonetLoader**, or **Cross-platform**.
2. Read **only the 1–2 matching guides** in `guides/`:
   - Core, `main()`, `wait()`, `lua_thread`, `thisScript()`, `EXPORTS`/`import()`, events, `effil` HTTP: [01-core-lifecycle-and-threads.md](./guides/01-core-lifecycle-and-threads.md)
   - Conditionals (`if`), truthiness traps, `is*`/`has*`/`does*`/`sampIs*`: [02-conditionals-and-checks.md](./guides/02-conditionals-and-checks.md)
   - GTA:SA entities (`char`, `car`, `object`, `pickup`, `blip`, camera, raycast, controls): [03-gtasa-entities-and-world.md](./guides/03-gtasa-entities-and-world.md)
   - SAMPFUNCS (`samp*`), dialogs, TextDraws, 3D Text, `rkeys`: [04-sampfuncs-and-dialogs.md](./guides/04-sampfuncs-and-dialogs.md)
   - Server↔Client RPCs, `SAMP.Lua`, sync structs, `RakLua`, CEF Packet 220: [05-samp-lua-raklua-and-cef.md](./guides/05-samp-lua-raklua-and-cef.md)
   - `mimgui`, DrawList, `MoonMonet`, `fAwesome`, `render*`, `audiostream`: [06-mimgui-render-and-audio.md](./guides/06-mimgui-render-and-audio.md)
   - `memory`, `SAMemory`, `SA-MP API` offsets, FFI, `inicfg`, `vkeys`: [07-memory-ffi-pools-and-inicfg.md](./guides/07-memory-ffi-pools-and-inicfg.md)
   - Android MonetLoader (`MONET_VERSION`, `MONET_DPI_SCALE`, `widgets`, `libGTASA.so`): [08-android-monetloader.md](./guides/08-android-monetloader.md)
   - Weapon/bodypart/bone/dialog/special-action IDs & `game.keys`: [09-constants-and-protocol-ids.md](./guides/09-constants-and-protocol-ids.md)
3. **Never read `lookup/` files whole**—grep [moonloader-api-signatures.md](./lookup/moonloader-api-signatures.md) or [opcodes-to-lua.md](./lookup/opcodes-to-lua.md) only for exact signatures or opcode conversions.
4. Reference [examples/](./examples/crossplatform-mimgui-menu.lua) when helpful:
   - [crossplatform-mimgui-menu.lua](./examples/crossplatform-mimgui-menu.lua) (PC + Android `mimgui`, `widgets`, `vkeys`, `inicfg`)
   - [conditionals-and-checks.lua](./examples/conditionals-and-checks.lua)
   - [esp-drawlist-overlay.lua](./examples/esp-drawlist-overlay.lua)
   - [samp-events-filter.lua](./examples/samp-events-filter.lua)
   - [raknet-bitstream-and-cef.lua](./examples/raknet-bitstream-and-cef.lua)
   - [async-http-effil.lua](./examples/async-http-effil.lua)

## Mandatory Rules

1. LuaJIT 5.1 syntax only (no `//`, `&`, `|`, `~`, `<<`, `>>`, `<const>`, `<close>`).
2. Every `while true do` loop calls `wait(0)` or `wait(ms)`; idle `main()` ends with `wait(-1)`.
3. Wait for `while not isSampAvailable() do wait(100) end` before `samp*` calls.
4. Never call `wait()` directly inside callbacks—use `lua_thread.create(...)`.
5. Validate multi-return handles (`ok, ped = ...`) and entity existence (`doesCharExist`, `isCharInAnyCar`, `doesVehicleExist`).
6. Wrap `mimgui` strings with `u8(...)` from `encoding`.
7. Gate PC-only (`vkeys`, `memory`, `render*`, x86 offsets) and Android-only (`widgets`, `monethook`, `ffi.load('GTASA')`) code with `MONET_VERSION`.
