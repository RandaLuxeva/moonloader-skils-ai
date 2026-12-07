<p align="center">
  <img src="assets/logo.svg" alt="MoonLoader & MonetLoader Dev Logo" width="110" height="110" />
</p>

<h1 align="center">MoonLoader &amp; MonetLoader AI Skill</h1>

<p align="center">
  <strong>Ensiklopedia &amp; Agent Skill A–Z untuk coding LuaJIT GTA: San Andreas dan SA-MP di PC (MoonLoader) maupun Android (MonetLoader) — rapi, akurat, dan hemat token.</strong>
</p>

<p align="center">
  <a href="https://github.com/RandaLuxeva/moonloader-skils-ai"><img src="https://img.shields.io/badge/GitHub-RandaLuxeva%2Fmoonloader--skils--ai-181717?style=for-the-badge&logo=github" alt="GitHub Repo" /></a>
  <img src="https://img.shields.io/badge/Runtime-LuaJIT%202.1%20(Lua%205.1)-000080?style=for-the-badge&logo=lua" alt="LuaJIT 2.1" />
  <img src="https://img.shields.io/badge/Platform-PC%20MoonLoader%20%7C%20Android%20MonetLoader-38BDF8?style=for-the-badge" alt="Platforms" />
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-22C55E?style=for-the-badge" alt="MIT License" /></a>
</p>

---

## Kenapa Skill Ini Dibuat?

AI coding assistant biasa sering melakukan kesalahan klasik saat menulis script **MoonLoader / MonetLoader**:
- Menggunakan syntax **Lua 5.3/5.4** (`//`, `&`, `|`, `<<`) yang langsung crash di **LuaJIT 5.1**.
- Lupa `wait(0)` di dalam loop atau memanggil `requests` secara sinkron sehingga **GTA:SA langsung freeze / ANR**.
- Salah membedakan **`mimgui`** modern dengan `imgui` lama, atau lupa konversi encoding **`CP1251` ↔ `UTF-8`**.
- Mengarang nama fungsi SA-MP / GTA:SA, salah menangani kondisi **`if`** (misal lupa bahwa angka `0` bernilai *truthy* di Lua!), atau memakai API PC (`vkeys`, `memory`, `gta_sa.exe`) di **Android MonetLoader**.

Skill ini menyelesaikan semua itu dengan **arsitektur 3 lapis yang hemat token**: AI cukup membaca 1–2 panduan ringkas yang relevan dari `guides/`, dan hanya men-*grep* kamus lengkap `lookup/` saat butuh signature atau opcode spesifik.

---

## Cakupan Lengkap (A–Z)

### 1. Panduan Terfokus (`skills/moonloader-dev/guides/` — Ringkas & Hemat Token)

| File | Isi Utama |
| :--- | :--- |
| [`01-core-lifecycle-and-threads.md`](skills/moonloader-dev/guides/01-core-lifecycle-and-threads.md) | Aturan LuaJIT 5.1, `main()`, `wait()`, `lua_thread`, `thisScript()`, `EXPORTS`/`import()`, events, JSON, `effil` HTTP |
| [`02-conditionals-and-checks.md`](skills/moonloader-dev/guides/02-conditionals-and-checks.md) | **Panduan lengkap `if`**: jebakan truthiness Lua, guard multi-return, input (`isKeyDown` vs `wasKeyPressed` vs `isWidgetPressed`), & **313 fungsi kondisional** |
| [`03-gtasa-entities-and-world.md`](skills/moonloader-dev/guides/03-gtasa-entities-and-world.md) | Ped (`char`), Vehicle (`car`), Object, Pickup, Blip, Camera, proyeksi 3D↔2D, raycasting (`processLineOfSight`), & kontrol game |
| [`04-sampfuncs-and-dialogs.md`](skills/moonloader-dev/guides/04-sampfuncs-and-dialogs.md) | SAMPFUNCS `samp*`, dialog/listbox, TextDraw, 3D Text, sync forcing, DXUT GUI, & combo hotkey `rkeys` |
| [`05-samp-lua-raklua-and-cef.md`](skills/moonloader-dev/guides/05-samp-lua-raklua-and-cef.md) | Pemetaan callback server Pawn ↔ RPC klien, semua event `samp.events`, struct sync FFI, `RakLua`, & **CEF Packet 220** |
| [`06-mimgui-render-and-audio.md`](skills/moonloader-dev/guides/06-mimgui-render-and-audio.md) | `mimgui`, DrawList (`GetBackgroundDrawList`), `MoonMonet`, `mimgui_addons`, `fAwesome`, DirectX `render*`, & `audiostream` |
| [`07-memory-ffi-pools-and-inicfg.md`](skills/moonloader-dev/guides/07-memory-ffi-pools-and-inicfg.md) | Modul `memory`, `SAMemory`, `SA-MP API` (`0.3.7-R1`/`R3`/`R4`/`0.3.DL-R1`), FFI `thiscall`, `inicfg`, & `vkeys` |
| [`08-android-monetloader.md`](skills/moonloader-dev/guides/08-android-monetloader.md) | **MonetLoader Android**: `MONET_VERSION`, `MONET_DPI_SCALE`, `widgets`, OpenGL ES `mimgui`, `monethook`, & `libGTASA.so` |
| [`09-constants-and-protocol-ids.md`](skills/moonloader-dev/guides/09-constants-and-protocol-ids.md) | Weapon ID, Bodypart ID, Bone ID, Dialog Style, Special Action, `game.keys`, & konstanta `moonloader` |

### 2. Kamus Pencarian Lengkap (`skills/moonloader-dev/lookup/` — Khusus Grep/Search)
- **[`moonloader-api-signatures.md`](skills/moonloader-dev/lookup/moonloader-api-signatures.md)** — **1.960 signature resmi** API MoonLoader dari `wiki.blast.hk/moonloader/scripting-api` lengkap dengan tipe parameter & nilai balik.
- **[`opcodes-to-lua.md`](skills/moonloader-dev/lookup/opcodes-to-lua.md)** — **2.347 tabel konversi** Opcode CLEO / GTA:SA / SAMPFUNCS ke MoonLoader Lua.

### 3. Template Script Siap Pakai (`skills/moonloader-dev/examples/`)
- [`conditionals-and-checks.lua`](skills/moonloader-dev/examples/conditionals-and-checks.lua) — Validasi `if` aman, multi-return guard, deteksi PC + Android
- [`crossplatform-mimgui-menu.lua`](skills/moonloader-dev/examples/crossplatform-mimgui-menu.lua) — Menu `mimgui` PC & Android + `inicfg` + `/command`
- [`android-monet-widget.lua`](skills/moonloader-dev/examples/android-monet-widget.lua) — Menu sentuh Android `widgets` + `MONET_DPI_SCALE`
- [`esp-drawlist-overlay.lua`](skills/moonloader-dev/examples/esp-drawlist-overlay.lua) — Overlay 3D→2D via `GetBackgroundDrawList()` + raycast visibilitas
- [`samp-events-filter.lua`](skills/moonloader-dev/examples/samp-events-filter.lua) — Filter chat, command rewrite, & auto-dialog dengan `samp.events`
- [`raknet-bitstream-and-cef.lua`](skills/moonloader-dev/examples/raknet-bitstream-and-cef.lua) — Sniffer sync packet & CEF Packet `220`
- [`vehicle-world-utilities.lua`](skills/moonloader-dev/examples/vehicle-world-utilities.lua) — Utilitas kendaraan, waypoint map, cuaca/waktu, & dialog listbox
- [`async-http-effil.lua`](skills/moonloader-dev/examples/async-http-effil.lua) — HTTP GET/POST non-blocking pakai `effil` + `requests` + JSON

---

## Cara Instalasi

### 1. Universal Agent Skill (`npx skills add`)
Cocok untuk Claude Code, Cursor, Antigravity, Codex, dan AI agent lain yang mendukung standar [Agent Skills](https://agentskills.io):

```bash
npx skills add RandaLuxeva/moonloader-skils-ai
```

### 2. Sebagai Plugin Antigravity
Clone langsung ke folder plugin Antigravity:

```powershell
# Windows PowerShell
git clone https://github.com/RandaLuxeva/moonloader-skils-ai.git "$env:USERPROFILE\.gemini\config\plugins\moonloader-dev"
```

### 3. Per-Project (Manual)
Salin folder [`skills/moonloader-dev`](skills/moonloader-dev) ke dalam direktori `.agents/skills/moonloader-dev/` (atau `.claude/skills/moonloader-dev/`) di workspace project kamu.

---

## Contoh Prompt ke AI Setelah Terpasang

- *"Buatkan script mimgui helper menu yang jalan di MoonLoader PC dan MonetLoader Android lengkap dengan simpan config pakai inicfg."*
- *"Bikinkan filter chat & auto-accept dialog server pakai samp.events."*
- *"Buatkan overlay DrawList 3D ke 2D pakai isPointOnScreen dan cek line-of-sight."*
- *"Porting script PC MoonLoader ini supaya jalan mulus di SA-MP Android MonetLoader."*

---

## Struktur Repository

```text
moonloader-skils-ai/
├── plugin.json
├── README.md
├── LICENSE
├── assets/
│   └── logo.svg
├── rules/
│   └── AGENTS.md
└── skills/
    └── moonloader-dev/
        ├── SKILL.md
        ├── guides/        # 9 panduan ringan (dibaca AI sesuai kebutuhan)
        ├── lookup/        # Kamus 1.960 API & 2.347 Opcode (khusus grep)
        └── examples/      # 8 contoh script .lua siap pakai
```

---

## Lisensi

Dirilis di bawah lisensi [MIT](LICENSE).
