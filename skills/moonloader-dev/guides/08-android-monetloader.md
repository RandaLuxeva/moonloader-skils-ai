# 08. Android MonetLoader (`MonetLoaderOSS`) Guide

**MonetLoader** runs MoonLoader-compatible LuaJIT scripts on Android ARM/ARM64 GTA:SA / SA-MP Mobile over OpenGL ES.

## 1. Platform Detection & Paths

- `MONET_VERSION` is defined globally on Android (`nil` on PC MoonLoader).
- `MONET_DPI_SCALE` provides the display DPI multiplier on mobile.

```lua
local isAndroid = MONET_VERSION ~= nil
local dpi = MONET_DPI_SCALE or 1.0
local sep = isAndroid and '/' or '\\'
local cfgPath = getWorkingDirectory() .. sep .. 'config' .. sep .. 'my_script.ini'
```

- Android script folder: `/Android/media/<launcher_package>/monetloader/` (`getWorkingDirectory()`).
- Always use `/` separators on Android; never leave hardcoded `moonloader\\` paths unadapted.

## 2. Startup, Threading & Touch Controls (`widgets`)

- Mobile SA-MP launchers initialize `libsamp.so` asynchronously: always loop `while not isSampAvailable() do wait(100) end` rather than returning early.
- Keep `while true do wait(0) end` light; blocking work triggers Android ANR freezes.
- Use `widgets` (`require('widgets')`, guarded by `MONET_VERSION ~= nil`) for mobile HUD buttons:
  - `isWidgetPressed(WIDGET_ID)` -> `bool`
  - `isWidgetPressedEx(WIDGET_ID, index)` -> status + analog stick coordinates
  - Constants: `WIDGET_ATTACK`, `WIDGET_ACCELERATE`, `WIDGET_BRAKE`, `WIDGET_PHONE`, `WIDGET_CAM_TOGGLE`, `WIDGET_VEHICLE_STEER_ANALOG`, `WIDGET_ZOOM_IN`, `WIDGET_ZOOM_OUT`
- Always offer a `/command` (`sampRegisterChatCommand`) or `mimgui` button fallback alongside hotkey/widget triggers.

## 3. `mimgui` on OpenGL ES (Touch UX & DPI Scaling)

- Multiply window/widget dimensions and font sizes by `MONET_DPI_SCALE or 1.0`.
- Make touch buttons tall (`38 * dpi`+) and avoid hover-only tooltips (`IsItemHovered`).
- Use `imgui.GetBackgroundDrawList()` for 2D overlays (works on both PC DirectX and Android OpenGL ES; PC-only `render*` functions should be avoided in cross-platform overlays).
- Set `imgui.GetIO().IniFilename = nil` in `OnInitialize`.

## 4. Native Android FFI (`libGTASA.so`), `monethook` & Mobile Anti-Cheat

- **Never use PC Windows x86 memory addresses (`gta_sa.exe` / `samp.dll`) on Android**—they crash the app immediately.
- **No Windows SAMPFUNCS / Mobile CLEO conflicts:** MonetLoader emulates core `samp*` APIs natively, but low-level SAMPFUNCS console/pool pointers and `dxut*` may be unavailable, and MonetLoader cannot run alongside mobile CLEO.
- **Android FFI:** Load `ffi.load('GTASA')` with ARM/ARM64 C++ mangled symbol names inside `pcall` and `if MONET_VERSION ~= nil then`:
  ```lua
  if MONET_VERSION ~= nil then
      local ffi = require('ffi')
      pcall(function()
          local gta = ffi.load('GTASA')
          ffi.cdef[[ void _Z12AND_OpenLinkPKc(const char* link); ]]
      end)
  end
  ```
- **Hooks & CEF:** Low-level hooks use `monethook`. Mobile launchers (e.g. Arizona Mobile) protect engine/RakNet internals; prefer `samp.events` or `Packet 220` inspection (guarding `raknetBitStreamDecodeString` fallback to `raknetBitStreamReadString`).
