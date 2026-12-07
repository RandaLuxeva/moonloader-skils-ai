# MoonLoader & MonetLoader Rules

When writing, debugging, or porting GTA San Andreas / SA-MP Lua scripts:

- **LuaJIT (Lua 5.1) only:** Never emit `//`, `&`, `|`, `~`, `<<`, `>>`, `<const>`, or `<close>`. Use `math.floor(a / b)` and `bit.*`.
- **Never freeze the game loop:** Every `while true do` loop must call `wait(0)` or `wait(ms)`. Never block the main thread with synchronous HTTP (`requests`); use `effil`.
- **Wait for SA-MP cleanly:** Loop `while not isSampAvailable() do wait(100) end` before calling `samp*` APIs.
- **Guard platform specifics:** Gate Android (`widgets`, `monethook`, `ffi.load('GTASA')`) with `MONET_VERSION ~= nil` and PC-only (`vkeys`, `memory`, `render*`, `samp.dll` offsets) with `MONET_VERSION == nil`.
- **Save tokens:** Read only the relevant file in `skills/moonloader-dev/guides/`. NEVER read `lookup/` files in full—search them with grep/ripgrep for the exact symbol or opcode needed.
