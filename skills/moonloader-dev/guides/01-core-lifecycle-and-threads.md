# 01. Core Runtime, Lifecycle, Threads, Exports & Async HTTP

## 1. LuaJIT 2.1 Runtime Rules (Lua 5.1)

Both **PC MoonLoader** and **Android MonetLoader** execute **LuaJIT 2.1** (Lua 5.1 semantics + FFI + `bit`).

- **Unsupported Lua 5.3/5.4 syntax (syntax error at load):**
  - Floor division `//` -> use `math.floor(a / b)`
  - Bitwise operators `&`, `|`, `~`, `<<`, `>>` -> use `bit.band`, `bit.bor`, `bit.bxor`, `bit.bnot`, `bit.lshift`, `bit.rshift` (plus `bitex.bextract`, `bitex.breplace` from `require('bitex')`)
  - `<const>` / `<close>` attributes -> unsupported

## 2. Directives & Standard Libraries

Optional metadata calls placed at top-level global scope:

```lua
script_name('My Script')
script_author('Author')
script_authors('Author1', 'Author2')
script_version('1.0.0')
script_version_number(1)
script_description('Short description')
script_url('https://example.com')
script_dependencies('SAMPFUNCS', 'SA:MP')
script_moonloader(026) -- enforces minimum MoonLoader version
script_properties('work-in-pause', 'forced-reloading-only')

local ml = require('lib.moonloader') -- also populates global VK_* keys and returns TAG/download_status/font_flag/audiostream_state
```

Built-in `libstd/` modules bundled with MoonLoader:
- `moonloader`, `sampfuncs`, `bitex`, `vkeys`, `vector3d`, `matrix3x3`, `inicfg`, `memory`, `encoding`, `lfs`, `socket`, `ssl`, `md5`, `gzip`, `zlib`, `game.models`, `game.globals`, `game.keys`, `game.weapons`, `windows.message`.

## 3. `main()`, `wait()`, and `lua_thread`

MoonLoader executes `main()` as a coroutine thread. When `main()` returns, the script stops.

- `wait(0)` — yields 1 frame (**mandatory inside every `while true do` loop**).
- `wait(ms)` — pauses current thread for `ms` milliseconds.
- `wait(-1)` — suspends `main()` indefinitely while registered commands, `samp.events`, `mimgui`, and `addEventHandler` keep ticking.

**Never call `wait()` inside callbacks** (`sampRegisterChatCommand`, `samp.events`, `imgui.OnFrame`, `onD3DPresent`, `onWindowMessage`). Spawn a coroutine thread instead:

```lua
local t = lua_thread.create(function(id, delayMs)
    wait(delayMs)
    sampSendChat('/pm ' .. id .. ' Done')
end, 42, 500)
```

`LuaThread` methods & properties (`lua_thread.create` / `lua_thread.create_suspended`):
- `thread:run(...)` — starts/restarts suspended or finished thread with arguments
- `thread:terminate()` — kills thread immediately
- `thread:status()` -> `'dead' | 'suspended' | 'running' | 'yielded' | 'error'`
- `thread.dead` (`bool`, read-only), `thread.work_in_pause` (`bool`, read/write)

## 4. `thisScript()`, `script.*`, `EXPORTS` & `import()`

`LuaScript` object (`thisScript()`, `script.list()`, `script.find(name)`, `script.get(id)`, `script.load(path)`):
- Properties: `.name`, `.description`, `.version`, `.version_num`, `.authors`, `.dependencies`, `.path`, `.filename`, `.directory`, `.frozen`, `.dead`, `.exports`, `.id`, `.url`, `.properties`
- Methods: `scr:pause()`, `scr:resume()`, `scr:unload()`, `scr:reload()`

Inter-script API sharing:
- Exporting script defines `EXPORTS = { version = 1.0 }` and `function EXPORTS.getValue() return val end` (functions execute inside the exporting script's context; expose mutable values via getters/setters).
- Importing script calls `local api = import('other_script.lua')` at global scope or inside `main()`.

## 5. MoonLoader Global Events

Declare as global functions or attach multiple handlers via `addEventHandler(eventName, fn)`:
- `main()`, `onSystemInitialized()`, `onQuitGame()`, `onExitScript(quitGame)`
- `onScriptLoad(s)`, `onScriptTerminate(s, quitGame)` (fires even on script errors)
- `onScriptMessage(msg, s)`, `onSystemMessage(msg, type, s)`
- `onWindowMessage(msg, wparam, lparam)` — call `consumeWindowMessage(game, scripts)` to block input
- `onD3DPresent()`, `onD3DDeviceLost()`, `onD3DDeviceReset()` (PC DirectX9)
- `onReceivePacket(id, bs)`, `onReceiveRpc(id, bs)`, `onSendPacket(id, bs, prio, rel, ch)`, `onSendRpc(id, bs, prio, rel, ch, shiftTs)` — return `false` to block
- `onStartNewGame(mpack)`, `onLoadGame(saveData)`, `onSaveGame(saveData)`

## 6. Files, JSON, `encoding` & Async HTTP (`effil`)

- Paths: `getWorkingDirectory()` (`moonloader` or `monetloader`), `getGameDirectory()`, `doesFileExist(p)`, `doesDirectoryExist(p)`, `createDirectory(p)`. Prefer `/` separators for PC+Android compatibility.
- JSON: `encodeJson(tbl)`, `pcall(decodeJson, str)`.
- `downloadUrlToFile(url, path, cb)` — non-blocking file download using `moonloader.download_status.STATUS_ENDDOWNLOADDATA` (`6`).
- `encoding`:
  ```lua
  local encoding = require('encoding')
  encoding.default = 'CP1251'
  local u8 = encoding.UTF8
  ```
- Non-blocking HTTP (`effil` + `requests` — never call `requests` synchronously on main thread):
  ```lua
  local effil = require('effil')
  local function asyncHttpRequest(method, url, args, resolve, reject)
      local runner = effil.thread(function(m, u, a)
          local ok, resp = pcall(require('requests').request, m, u, a)
          if ok then resp.json, resp.xml = nil, nil; return true, resp end
          return false, resp
      end)(method, url, args)
      lua_thread.create(function()
          while true do
              local status, err = runner:status()
              if err then return reject and reject(err)
              elseif status == 'completed' then
                  local ok, res = runner:get()
                  if ok then return resolve and resolve(res) else return reject and reject(res) end
              elseif status == 'canceled' then return reject and reject('Canceled') end
              wait(0)
          end
      end)
  end
  ```
