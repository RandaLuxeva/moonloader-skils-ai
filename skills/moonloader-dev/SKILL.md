---
name: moonloader-dev
description: >-
  Write, debug, refactor, and port LuaJIT scripts for GTA San Andreas and SA-MP
  targeting PC MoonLoader and Android MonetLoader. Use when the user asks to
  create or fix MoonLoader or MonetLoader scripts, conditionals/if checks, GTA SA
  ped/vehicle/world/camera mods, mimgui UIs and DrawList overlays, SAMPFUNCS
  commands/dialogs/pools, SAMP.Lua (samp.events) hooks, RakLua BitStreams,
  CEF packet 220, Android widgets, memory/FFI patches, audio, or effil HTTP.
license: MIT
compatibility: >-
  Targets LuaJIT (Lua 5.1 semantics) for GTA San Andreas and SA-MP on Windows
  (MoonLoader) and Android (MonetLoader).
metadata:
  author: moonloader-dev
  version: "2.1.0"
---

# MoonLoader & MonetLoader Development

## Token Efficiency Rule (Read Only What You Need)

1. Determine target platform first (**PC MoonLoader**, **Android MonetLoader**, or **Cross-platform**).
2. Read **only the 1–2 matching guides** from `guides/` below.
3. **NEVER read `lookup/` files from start to end** (they hold 1,960 APIs and 2,347 opcodes). Search `lookup/` with `rg`/`grep`/`Select-String` only when checking an uncommon signature or opcode conversion.

## Platform Guard Matrix

| Feature | PC (MoonLoader) | Android (MonetLoader) | Cross-platform Guard |
| :--- | :--- | :--- | :--- |
| Detection | `MONET_VERSION == nil` | `MONET_VERSION ~= nil` | `local isAndroid = MONET_VERSION ~= nil` |
| Paths | `moonloader\` | `monetloader/`, strictly `/` | Always use `/` or `sep` helper |
| UI & 2D Draw | `mimgui` / `render*` | `mimgui` (OpenGL ES) | Use `mimgui` + `GetBackgroundDrawList()`, scale by `MONET_DPI_SCALE or 1.0` |
| Input | `vkeys`, `rkeys` | `widgets`, touch | Gate `vkeys` vs `widgets` with `MONET_VERSION`; always provide `/command` |
| Memory / FFI | `gta_sa.exe` / `samp.dll` | `ffi.load('GTASA')` (`libGTASA.so`) | Isolate inside `MONET_VERSION` branches |

## Focused Guides (`guides/` — Read Selectively)

- **Core, Lifecycle, Threads, `thisScript()`, `EXPORTS` & `effil` HTTP:** [01-core-lifecycle-and-threads.md](./guides/01-core-lifecycle-and-threads.md)
- **Conditionals (`if`) & All 313 `is*`/`has*`/`does*`/`was*`/`sampIs*` Checks:** [02-conditionals-and-checks.md](./guides/02-conditionals-and-checks.md)
- **GTA:SA Entities, Ped (`char`), Vehicle (`car`), Camera & Raycasting:** [03-gtasa-entities-and-world.md](./guides/03-gtasa-entities-and-world.md)
- **SAMPFUNCS (`samp*`), Dialogs, TextDraws, 3D Text, DXUT & `rkeys`:** [04-sampfuncs-and-dialogs.md](./guides/04-sampfuncs-and-dialogs.md)
- **SA-MP Server↔Client Protocol, `SAMP.Lua`, `RakLua` & CEF 220:** [05-samp-lua-raklua-and-cef.md](./guides/05-samp-lua-raklua-and-cef.md)
- **`mimgui`, DrawList, `MoonMonet`, `fAwesome`, `render*` & Audio:** [06-mimgui-render-and-audio.md](./guides/06-mimgui-render-and-audio.md)
- **`memory`, `SAMemory`, `SA-MP API` (R1/R3/R4/DL), `FFI`, `inicfg` & `vkeys`:** [07-memory-ffi-pools-and-inicfg.md](./guides/07-memory-ffi-pools-and-inicfg.md)
- **Android MonetLoader (`MonetLoaderOSS`, `MONET_VERSION`, `widgets`):** [08-android-monetloader.md](./guides/08-android-monetloader.md)
- **GTA:SA & SA-MP Constants, Weapon/Bone/Dialog IDs & `game.keys`:** [09-constants-and-protocol-ids.md](./guides/09-constants-and-protocol-ids.md)

## Search-Only Dictionaries (`lookup/` — Grep Only, Never Read Full)

- **1,960 Official API Signatures (`wiki.blast.hk`):** [moonloader-api-signatures.md](./lookup/moonloader-api-signatures.md)
- **2,347 Opcode -> MoonLoader Lua Conversions:** [opcodes-to-lua.md](./lookup/opcodes-to-lua.md)

## Ready Templates (`examples/`)

- [conditionals-and-checks.lua](./examples/conditionals-and-checks.lua) — Lua truthiness guards, `is*`/`does*`/`sampIs*`, multi-return checks, PC+Android input
- [crossplatform-mimgui-menu.lua](./examples/crossplatform-mimgui-menu.lua) — PC+Android `mimgui` menu + `inicfg` + `/command`
- [android-monet-widget.lua](./examples/android-monet-widget.lua) — Android `widgets` + `MONET_DPI_SCALE` menu
- [esp-drawlist-overlay.lua](./examples/esp-drawlist-overlay.lua) — `mimgui` `GetBackgroundDrawList` 3D→2D overlay + raycast visibility
- [samp-events-filter.lua](./examples/samp-events-filter.lua) — `samp.events` chat/command/dialog hook + `lua_thread`
- [raknet-bitstream-and-cef.lua](./examples/raknet-bitstream-and-cef.lua) — Sync packet logging + Packet 220 CEF sniffer
- [vehicle-world-utilities.lua](./examples/vehicle-world-utilities.lua) — Vehicle, waypoint, weather/time & dialog responder
- [async-http-effil.lua](./examples/async-http-effil.lua) — Non-blocking `effil` + `requests` HTTP

## Mandatory Pre-Output Checklist

1. Zero Lua 5.3/5.4 syntax (`//`, `&`, `|`, `~`, `<<`, `>>`, `<const>`, `<close>`).
2. Every `while true do` loop calls `wait(0)` or `wait(ms)`; idle `main()` ends with `wait(-1)`.
3. SA-MP startup uses `while not isSampAvailable() do wait(100) end`.
4. Zero `wait()` directly inside callbacks—wrap delays in `lua_thread.create(...)`.
5. Multi-return calls (`ok, handle = ...`) and entity existence (`doesCharExist`, `isCharInAnyCar`, `doesVehicleExist`) are checked before use.
6. Strings passed to `mimgui` use `u8(...)` from `encoding`.
7. PC-only and Android-only APIs are isolated behind `MONET_VERSION`.
