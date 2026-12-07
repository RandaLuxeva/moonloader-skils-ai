# 07. `memory`, `SAMemory`, `SA-MP API`, `FFI`, `inicfg` & `vkeys`

Guard all PC x86 Windows memory/FFI logic with `if MONET_VERSION == nil then ... end`.

---

## 1. `memory` Module (`require 'memory'`)

Optional final boolean `unprotect` (`default=false`) calls `VirtualProtect(EXECUTE_READWRITE)` and restores protection automatically.

- **Read (`address, [unprotect]`):** `getint8`, `getuint8`, `getint16`, `getuint16`, `getint32`, `getuint32`, `getint64`, `getuint64`, `getfloat`, `read(address, size, unprotect)` (`size <= 8`)
- **Write (`address, val, [unprotect]`):** `setint8`, `setuint8`, `setint16`, `setuint16`, `setint32`, `setuint32`, `setint64`, `setuint64`, `setfloat`, `write(address, val, size, unprotect)`
- **Protection & Blocks:**
  - `oldProt = memory.unprotect(addr, size)` / `memory.protect(addr, size, prot)`
  - `memory.copy(dst, src, size, [unprotect])` — `src` may be either an integer address **or a Lua byte string** directly (`"\x90\x90"`)
  - `memory.fill(addr, byteVal, size, [unprotect])` — e.g. `memory.fill(0x00531155, 0x90, 5, true)`
  - `memory.compare(addr1, addr2, size, [unprotect])` -> `bool`
  - `memory.strptr(str)` -> `uint`, `memory.tohex(addr, size, [unprot])`, `memory.tostring(addr, [size], [unprot])`, `memory.hex2bin(hex, dst, size)`

---

## 2. GTA:SA Pools, `SAMemory` & `SA-MP API` Offsets (PC 1.0 US)

- Entity pointers: `getCharPointer(ped)` -> `CPed*`, `getCarPointer(car)` -> `CVehicle*`, `getObjectPointer(obj)` -> `CObject*`.
- **GTA SA Engine Globals (`SAMemory`):**
  - Pools: `CPedPool = 0x00B74490`, `CVehiclePool = 0x00B74494`, `CObjectPool = 0x00B7449C`, `CBuildingPool = 0x00B74498`, `CTaskPool = 0x00B744A8`
  - Player & Camera: `player_ped = 0x00B6F5F0`, `player_vehicle = 0x00BA18FC`, `camera = 0x00B6F028`, `crosshairs = 0x00C8A838`, `code_pause = 0x00B7CB48`, `user_pause = 0x00B7CB49`
  - Bone matrix helper (`CPed::GetBonePosition`): `0x5E4280` (`int (__thiscall*)(void* cped, float* outVec3, int boneId, bool update)`)
- **SA-MP `samp.dll` Base Offsets:**
  - **0.3.7-R1:** `stSAMP = 0x21A0F8` (`pPools = +0x3CD`), `stChatInfo = 0x21A0E4`, `stInputInfo = 0x21A0E8`, `stKillInfo = 0x21A0EC`, `stScoreboardInfo = 0x21A0B4`, `stDialogInfo = 0x21A0B8`, `stGameInfo = 0x21A10C`
  - **0.3.7-R3:** `stSAMP = 0x26E8DC`
  - **0.3.7-R4:** `stSAMP = 0x26EA0C` (`pPools = +0x3DE`)
  - **0.3.DL-R1:** `stSAMP = 0x2ACA24`, `stChatInfo = 0x2ACA10`, `stInputInfo = 0x2ACA14`, `stKillInfo = 0x2ACA18`, `stScoreboardInfo = 0x2AC9DC`, `stDialogInfo = 0x2AC9E0`, `stGameInfo = 0x2ACA3C`

Prefer `samp*` / `samp.events` or the `SA-MP API` / `SAMemory` libraries over raw hardcoded offsets whenever possible.

---

## 3. `inicfg` Configuration Persistence

- `inicfg.load(defaultTable, [filename])` searches `<workdir>\config\<file>.ini`, `<workdir>\config\<file>`, or `<file>` (defaults to `script.this.filename .. '.ini'`).
- `inicfg.save(table, [filename])` creates `<workdir>\config\` if missing and writes 1-level `[section]\nkey = value` blocks.
- **Cross-platform tip:** On Android MonetLoader, pass an explicit forward-slash path (`getWorkingDirectory() .. '/config/my_mod.ini'`) so Windows `\\` path assumptions never fail.

---

## 4. `vkeys` (PC Virtual Key Codes)

`require('lib.moonloader')` also auto-populates all `VK_*` constants into `_G`. Guard `vkeys` usage with `MONET_VERSION == nil`:
- Mouse: `VK_LBUTTON` (`0x01`), `VK_RBUTTON` (`0x02`), `VK_MBUTTON` (`0x04`), `VK_XBUTTON1` (`0x05`), `VK_XBUTTON2` (`0x06`)
- Navigation & Editing: `VK_BACK` (`0x08`), `VK_TAB` (`0x09`), `VK_RETURN` (`0x0D`), `VK_ESCAPE` (`0x1B`), `VK_SPACE` (`0x20`), `VK_PRIOR`/`VK_NEXT` (`0x21`/`0x22`), `VK_END`/`VK_HOME` (`0x23`/`0x24`), `VK_LEFT..VK_DOWN` (`0x25..0x28`), `VK_INSERT`/`VK_DELETE` (`0x2D`/`0x2E`)
- Digits & Letters: `VK_0..VK_9` (`0x30..0x39`), `VK_A..VK_Z` (`0x41..0x5A`)
- Numpad & Function Keys: `VK_NUMPAD0..VK_NUMPAD9` (`0x60..0x69`), `VK_F1..VK_F12` (`0x70..0x7B`)
- Modifiers: `VK_SHIFT` (`0x10`), `VK_CONTROL` (`0x11`), `VK_MENU` (`0x12`), `VK_LSHIFT`/`VK_RSHIFT` (`0xA0`/`0xA1`), `VK_LCONTROL`/`VK_RCONTROL` (`0xA2`/`0xA3`), `VK_LMENU`/`VK_RMENU` (`0xA4`/`0xA5`)
- Helpers: `vkeys.id_to_name(code)`, `vkeys.name_to_id(name, caseSensitive)`
