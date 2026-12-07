<p align="center">
  <img src="assets/logo.svg" alt="MoonLoader & MonetLoader Dev Logo" width="96" height="96" />
</p>

# MoonLoader & MonetLoader Dev (AI Agent Skill & Plugin)

A token-efficient, A-to-Z **Agent Skill** and **Plugin** for writing, debugging, and porting **GTA: San Andreas / SA-MP** LuaJIT scripts across **PC MoonLoader** and **Android MonetLoader** (`MonetLoaderOSS`).

Designed with a strict **3-tier architecture** so AI coding agents get complete coverage without burning context tokens:
1. **`guides/` (9 focused domain guides, ~4–10 KB each):** Practical explanations, traps, and copyable patterns—agents load only the 1–2 guides relevant to the prompt.
2. **`lookup/` (search-only dictionaries):** Complete 1,960-entry `wiki.blast.hk` API index and 2,347-entry Opcode→Lua table—agents grep these instead of reading hundreds of kilobytes into context.
3. **`examples/` (8 clean templates):** Ready-to-run Lua scripts across `mimgui`, conditionals (`if`), DrawList overlays, `samp.events`, RakNet/CEF Packet 220, Android `widgets`, vehicles/dialogs, and `effil` async HTTP.

---

## Repository Structure

```text
.
├── plugin.json
├── README.md
├── LICENSE
├── assets/
│   └── logo.svg
├── rules/
│   └── AGENTS.md
└── skills/
    └── moonloader-dev/
        ├── SKILL.md                                  # Crisp router + token rules
        ├── guides/                                   # Focused, high-signal guides
        │   ├── 01-core-lifecycle-and-threads.md
        │   ├── 02-conditionals-and-checks.md         # Full Lua `if` guide + 313 predicate APIs
        │   ├── 03-gtasa-entities-and-world.md
        │   ├── 04-sampfuncs-and-dialogs.md
        │   ├── 05-samp-lua-raklua-and-cef.md
        │   ├── 06-mimgui-render-and-audio.md
        │   ├── 07-memory-ffi-pools-and-inicfg.md
        │   ├── 08-android-monetloader.md
        │   └── 09-constants-and-protocol-ids.md
        ├── lookup/                                   # Grep-only complete references
        │   ├── moonloader-api-signatures.md          # 1,960 official wiki.blast.hk signatures
        │   └── opcodes-to-lua.md                     # 2,347 CLEO/GTA/SAMPFUNCS opcodes
        └── examples/
            ├── android-monet-widget.lua
            ├── async-http-effil.lua
            ├── conditionals-and-checks.lua
            ├── crossplatform-mimgui-menu.lua
            ├── esp-drawlist-overlay.lua
            ├── raknet-bitstream-and-cef.lua
            ├── samp-events-filter.lua
            └── vehicle-world-utilities.lua
```

---

## Installation

### 1. As a Universal Agent Skill (`npx skills add`)
After pushing this repository to GitHub:

```bash
npx skills add <your-github-username>/<your-repo-name>
```

### 2. As an Antigravity Plugin (Local / Manual)
Copy or clone this repository into your Antigravity plugins folder:

```powershell
# Windows PowerShell
Copy-Item -Recurse -Force . "$env:USERPROFILE\.gemini\config\plugins\moonloader-dev"
```

### 3. Project-Level Installation (Any Agent)
Copy `skills/moonloader-dev/` into your project's `.agents/skills/moonloader-dev/` (or `.claude/skills/moonloader-dev/`) directory.
