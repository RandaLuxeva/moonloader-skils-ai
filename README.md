<p align="center">
  <img src="assets/logo.svg" alt="MoonLoader AI Skill" width="96" height="96" />
</p>

<h1 align="center">MoonLoader &amp; MonetLoader AI Skill</h1>

<p align="center">
  Agent Skill dan referensi lengkap LuaJIT untuk GTA: San Andreas dan SA-MP di PC (MoonLoader) serta Android (MonetLoader). Kompatibel untuk semua AI coding agent.
</p>

<p align="center">
  <a href="https://github.com/RandaLuxeva/moonloader-skils-ai"><img src="https://img.shields.io/badge/GitHub-RandaLuxeva%2Fmoonloader--skils--ai-181717?style=flat-square&logo=github" alt="GitHub" /></a>
  <img src="https://img.shields.io/badge/LuaJIT-2.1%20(Lua%205.1)-000080?style=flat-square&logo=lua" alt="LuaJIT 2.1" />
  <img src="https://img.shields.io/badge/Platform-PC%20%26%20Android-38BDF8?style=flat-square" alt="PC and Android" />
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-22C55E?style=flat-square" alt="MIT License" /></a>
</p>

---

## Kompatibilitas AI

Mengikuti spesifikasi terbuka [Agent Skills](https://agentskills.io) (`SKILL.md`), sehingga bisa langsung dipakai di berbagai AI coding agent:

- **Claude Code**
- **Cursor**
- **OpenAI Codex**
- **GitHub Copilot**
- **Gemini CLI**
- **Antigravity**
- **Windsurf** & agent lain yang mendukung format `SKILL.md` / `AGENTS.md`

---

## Cara Pasang

### 1. Instalasi Otomatis (`npx skills`)

```bash
npx skills add RandaLuxeva/moonloader-skils-ai
```

### 2. Instalasi Manual per AI / Project

Salin folder [`skills/moonloader-dev`](skills/moonloader-dev) ke direktori skill sesuai AI yang dipakai:

| AI Agent | Folder Tujuan (Project) | Folder Tujuan (Global) |
| :--- | :--- | :--- |
| Universal / Codex / Gemini CLI / Antigravity | `.agents/skills/moonloader-dev/` | `~/.agents/skills/moonloader-dev/` |
| Claude Code | `.claude/skills/moonloader-dev/` | `~/.claude/skills/moonloader-dev/` |
| Cursor | `.cursor/skills/moonloader-dev/` | `~/.cursor/skills/moonloader-dev/` |
| GitHub Copilot | `.github/skills/moonloader-dev/` | `~/.copilot/skills/moonloader-dev/` |

### 3. Clone Langsung (Plugin / Full Repo)

```bash
git clone https://github.com/RandaLuxeva/moonloader-skils-ai.git
```

Untuk Antigravity Plugin, clone ke:

```powershell
git clone https://github.com/RandaLuxeva/moonloader-skils-ai.git "$env:USERPROFILE\.gemini\config\plugins\moonloader-dev"
```

---

## Isi Repository

### Panduan (`skills/moonloader-dev/guides/`)

| File | Cakupan |
| :--- | :--- |
| [`01-core-lifecycle-and-threads.md`](skills/moonloader-dev/guides/01-core-lifecycle-and-threads.md) | LuaJIT 5.1, `main()`, `wait()`, `lua_thread`, `thisScript()`, `EXPORTS`/`import()`, event, JSON, `effil` HTTP |
| [`02-conditionals-and-checks.md`](skills/moonloader-dev/guides/02-conditionals-and-checks.md) | Cara kerja `if`, multi-return guard, input (`isKeyDown`, `wasKeyPressed`, `isWidgetPressed`), dan 313 fungsi `is*`/`has*`/`does*`/`sampIs*` |
| [`03-gtasa-entities-and-world.md`](skills/moonloader-dev/guides/03-gtasa-entities-and-world.md) | Ped (`char`), Vehicle (`car`), Object, Pickup, Blip, Camera, proyeksi 3D ke 2D, `processLineOfSight`, dan `setGameKeyState` |
| [`04-sampfuncs-and-dialogs.md`](skills/moonloader-dev/guides/04-sampfuncs-and-dialogs.md) | API SAMPFUNCS (`samp*`), dialog, TextDraw, 3D Text, sync forcing, DXUT, dan `rkeys` |
| [`05-samp-lua-raklua-and-cef.md`](skills/moonloader-dev/guides/05-samp-lua-raklua-and-cef.md) | Callback server Pawn ke RPC, semua event `samp.events`, struct sync FFI, `RakLua`, dan Packet `220` CEF |
| [`06-mimgui-render-and-audio.md`](skills/moonloader-dev/guides/06-mimgui-render-and-audio.md) | `mimgui`, DrawList, `MoonMonet`, `mimgui_addons`, `fAwesome`, DirectX `render*`, dan `audiostream` |
| [`07-memory-ffi-pools-and-inicfg.md`](skills/moonloader-dev/guides/07-memory-ffi-pools-and-inicfg.md) | `memory`, `SAMemory`, `SA-MP API` (`0.3.7-R1`/`R3`/`R4`/`0.3.DL-R1`), FFI, `inicfg`, dan `vkeys` |
| [`08-android-monetloader.md`](skills/moonloader-dev/guides/08-android-monetloader.md) | MonetLoader Android (`MONET_VERSION`, `MONET_DPI_SCALE`, `widgets`, OpenGL ES `mimgui`, `monethook`, `libGTASA.so`) |
| [`09-constants-and-protocol-ids.md`](skills/moonloader-dev/guides/09-constants-and-protocol-ids.md) | Weapon ID, Bodypart ID, Bone ID, Dialog Style, Special Action, `game.keys`, dan konstanta `moonloader` |

### Referensi Pencarian (`skills/moonloader-dev/lookup/`)

- [`moonloader-api-signatures.md`](skills/moonloader-dev/lookup/moonloader-api-signatures.md): 1.960 signature API MoonLoader dari `wiki.blast.hk/moonloader/scripting-api`
- [`opcodes-to-lua.md`](skills/moonloader-dev/lookup/opcodes-to-lua.md): 2.347 pemetaan Opcode CLEO / GTA:SA / SAMPFUNCS ke Lua

### Contoh Script (`skills/moonloader-dev/examples/`)

- [`conditionals-and-checks.lua`](skills/moonloader-dev/examples/conditionals-and-checks.lua)
- [`crossplatform-mimgui-menu.lua`](skills/moonloader-dev/examples/crossplatform-mimgui-menu.lua)
- [`android-monet-widget.lua`](skills/moonloader-dev/examples/android-monet-widget.lua)
- [`esp-drawlist-overlay.lua`](skills/moonloader-dev/examples/esp-drawlist-overlay.lua)
- [`samp-events-filter.lua`](skills/moonloader-dev/examples/samp-events-filter.lua)
- [`raknet-bitstream-and-cef.lua`](skills/moonloader-dev/examples/raknet-bitstream-and-cef.lua)
- [`vehicle-world-utilities.lua`](skills/moonloader-dev/examples/vehicle-world-utilities.lua)
- [`async-http-effil.lua`](skills/moonloader-dev/examples/async-http-effil.lua)

---

## Struktur Folder

```text
moonloader-skils-ai/
├── plugin.json
├── README.md
├── LICENSE
├── assets/logo.svg
├── rules/AGENTS.md
└── skills/moonloader-dev/
    ├── SKILL.md
    ├── guides/
    ├── lookup/
    └── examples/
```

## Lisensi

[MIT](LICENSE)
