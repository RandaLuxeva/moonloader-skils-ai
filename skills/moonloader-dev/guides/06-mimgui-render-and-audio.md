# 06. `mimgui`, DrawList, `MoonMonet`, `fAwesome`, `render*` & Audio

## 1. `mimgui` Core (`require 'mimgui'`)

Always use `mimgui` (`OnInitialize` + `OnFrame` + `imgui.new`) instead of legacy `imgui.Process`.

```lua
local imgui = require('mimgui')
local ffi = require('ffi')
local encoding = require('encoding')

encoding.default = 'CP1251'
local u8 = encoding.UTF8
local new = imgui.new

local ui = {
    open = new.bool(false),
    enabled = new.bool(true),
    speed = new.float(1.5),
    count = new.int(10),
    comboIdx = new.int(0),
    color = new.float[4](0.22, 0.74, 0.97, 1.0),
    textBuf = new.char[256](u8('Initial')),
}
```

### `imgui.OnInitialize` (Fonts, Icons & Textures)
- `mimgui` defaults `IniFilename` to `getWorkingDirectory() .. '\\config\\mimgui\\' .. script.this.filename .. '.ini'`. Set `imgui.GetIO().IniFilename = nil` if you handle config with `inicfg` instead.
- Scale sizes with `local dpi = MONET_DPI_SCALE or 1.0` -> `imgui.GetStyle():ScaleAllSizes(dpi)`.
- Load textures once here: `local tex = imgui.CreateTextureFromFile(path)`.
- Merge FontAwesome icons (`fAwesome5` or `fAwesome6`):
  ```lua
  local cfg = imgui.ImFontConfig()
  cfg.MergeMode = true
  cfg.PixelSnapH = true
  local ranges = imgui.new.ImWchar[3](faicons.min_range, faicons.max_range, 0)
  imgui.GetIO().Fonts:AddFontFromMemoryCompressedBase85TTF(
      faicons.get_font_data_base85('solid'), 14.0 * dpi, cfg, ranges
  )
  ```

### `imgui.OnFrame(conditionFn, drawFn)`
- `drawFn(player)` supports `player.HideCursor = true` (draw HUD/ESP without showing mouse cursor) and `player.LockPlayer = false`.
- **Widgets:** `Begin`/`End`, `BeginChild`, `BeginTabBar`/`BeginTabItem`, `CollapsingHeader`, `OpenPopup`/`BeginPopupModal`, `Text`, `TextColored`, `Button`, `SmallButton`, `Checkbox`, `SliderInt`/`SliderFloat`, `InputText(label, buf, ffi.sizeof(buf))`, `InputTextMultiline`, `Combo`, `ColorEdit4`, `Selectable`, `Image(tex, ImVec2(w, h))`.
- **DrawList Overlays (`GetBackgroundDrawList()` / `GetForegroundDrawList()` / `GetWindowDrawList()`):**
  - Color order in ImGui DrawList is `0xAABBGGRR` (`imgui.ColorConvertFloat4ToU32(ImVec4(r, g, b, a))`).
  - Primitives: `AddLine(p1, p2, col, thickness)`, `AddRect(pMin, pMax, col, rounding, flags, thickness)`, `AddRectFilled(pMin, pMax, col, rounding, flags)`, `AddCircle`, `AddCircleFilled`, `AddTriangle`, `AddTriangleFilled`, `AddText(pos, col, text)`, `AddImage(tex, pMin, pMax)`.

## 2. Optional Community UI Libraries (PC)
- **`MoonMonet`** (`require('MoonMonet')`): Material You palette generator (`MoonMonet.buildColors(argbColor, chromaMultiplier, accurateShades)` -> `.accent1..3`, `.neutral1..2` with `color_0..color_1000`).
- **`mimgui_addons`** (`require('mimgui_addons')`): Extra custom widgets such as `Spinner(label, radius, thickness, color)` and `DropDownList(...)`.
- **`mimgui_piemenu`**: Radial pie menu widgets for `mimgui`.

## 3. Native DirectX 2D `render*` Library (PC Only)

Draw inside `onD3DPresent()` or `while true do wait(0)`:
- Fonts (`moonloader.font_flag`: `NONE=0`, `BOLD=1`, `ITALICS=2`, `BORDER=4`, `SHADOW=8`, `UNDERLINE=16`, `STRIKEOUT=32`):
  `renderCreateFont(name, height, flags, [charset])`, `renderFontDrawText(font, text, x, y, color, [ignoreColorTags])`, `renderGetFontDrawTextLength`, `renderGetFontDrawHeight`, `renderGetFontCharWidth`, `renderReleaseFont(font)`
- Shapes (`0xAARRGGBB`): `renderDrawBox(x, y, w, h, col)`, `renderDrawBoxWithBorder(x, y, w, h, col, bsize, bcol)`, `renderDrawLine(x1, y1, x2, y2, w, col)`, `renderDrawPolygon(x, y, sx, sy, corners, rot, col)`
- Textures: `renderLoadTextureFromFile(path)`, `renderLoadTextureFromFileInMemory(ptr, size)`, `renderDrawTexture(tex, x, y, w, h, rot, col)`, `renderGetTextureSize(tex)`, `renderReleaseTexture(tex)`
- Custom geometry: `renderBegin(d3d_prim_type)`, `renderColor`, `renderBindTexture`, `renderSetTexCoord`, `renderVertex`, `renderEnd()`

## 4. Audio Streams (`audiostream`)

- `loadAudioStream(pathOrUrl)` / `load3dAudioStream(pathOrUrl)` / `loadAudioStreamFromMemory(addr, size)`
- `setAudioStreamState(handle, state)` (`moonloader.audiostream_state`: `STOP=0`, `PLAY=1`, `PAUSE=2`, `RESUME=3`)
- `getAudioStreamState(handle)` (`moonloader.audiostream_status`: `STOPPED=-1`, `PLAYING=1`, `PAUSED=2`), `getAudioStreamLength`, `getAudioStreamVolume`, `setAudioStreamVolume(h, 0..1)`, `setAudioStreamLooped(h, bool)`
- 3D positioning: `setPlay3dAudioStreamAtCoordinates(h, x, y, z)`, `setPlay3dAudioStreamAtChar`, `setPlay3dAudioStreamAtCar`, `setPlay3dAudioStreamAtObject`
- Cleanup: `releaseAudioStream(handle)` in `onScriptTerminate`.
