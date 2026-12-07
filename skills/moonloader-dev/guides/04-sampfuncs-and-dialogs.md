# 04. SAMPFUNCS API, Dialogs, TextDraws, 3D Text, DXUT & `rkeys`

Always initialize SA-MP first: `while not isSampAvailable() do wait(100) end`.
On Android MonetLoader, standard `samp*` chat/dialog/player/command functions are emulated, while PC-only pool pointers, `dxut*`, and `sampfuncs*` console APIs may be unavailable.

---

## 1. Connection, Gamestate & Cursor

- `sampConnectToServer(ip, port)` / `sampDisconnectWithReason(timeoutBool)`
- `sampGetCurrentServerAddress()` -> `string ip, int port` / `sampGetCurrentServerName()` -> `string`
- `sampSetLocalPlayerName(name)` / `sampGetGamestate()` / `sampSetGamestate(state)`
- `sampRequestClass(classId)` / `sampSpawnPlayer()` / `sampSetSendrate(type, rateMs)`
- `sampIsCursorActive()` / `sampSetCursorMode(mode)` / `sampGetCursorMode()` / `sampToggleCursor(bool)`

## 2. Chat & Registered Commands

- `sampAddChatMessage(text, color)` — local chat line (`0xFFFFFF` or `-1`; supports `{RRGGBB}`)
- `sampSendChat(text)` — sends chat text or `/command` to server
- `sampProcessChatInput(text)` — executes command/chat through client input (triggers local registered commands too)
- `sampRegisterChatCommand(cmd, callback)` / `sampUnregisterChatCommand(cmd)` (`cmd` without `/`; wrap delays inside `lua_thread.create`)
- `sampGetChatString(id)` -> `text, prefix, color, pcolor` (`id` `0..99`) / `sampSetChatString(...)`
- `sampIsChatInputActive()`, `sampGetChatInputText()`, `sampSetChatInputText(text)`, `sampSetChatInputEnabled(bool)`, `sampIsChatVisible()`, `sampSetChatDisplayMode(mode)`

## 3. Dialogs & Listboxes

- `sampShowDialog(id, caption, text, btn1, btn2, style)` (`style`: `0` msgbox, `1` input, `2` list, `3` password, `4` tablist, `5` tablist headers)
- `local ok, button, listitem, input = sampHasDialogRespond(id)` (poll in `while true do wait(0)`)
- `sampSendDialogResponse(id, button, listitem, input)` (`button`: `1` primary/left, `0` cancel/right; `listitem`: `0`-based or `-1`)
- `sampGetCurrentDialogId()`, `sampGetCurrentDialogType()`, `sampGetDialogCaption()`, `sampGetDialogText()`
- `sampGetListboxItemsCount()`, `sampGetListboxItemText(index)` (`0`-based)
- `sampSetCurrentDialogListItem(index)`, `sampSetCurrentDialogEditboxText(text)`, `sampCloseCurrentDialogWithButton(button)`

## 4. Players, Vehicles, Objects, TextDraws & 3D Text

- **Players:** `sampGetMaxPlayerId(streamedOnly)`, `sampGetPlayerCount(streamedOnly)`, `sampIsPlayerConnected(id)`, `sampIsPlayerNpc(id)`, `sampIsPlayerPaused(id)`, `sampIsLocalPlayerSpawned()`, `sampGetPlayerIdByCharHandle(ped)` -> `ok, id`, `sampGetCharHandleBySampPlayerId(id)` -> `ok, ped`, `sampGetPlayerNickname(id)`, `sampGetPlayerHealth(id)`, `sampGetPlayerArmor(id)`, `sampGetPlayerScore(id)`, `sampGetPlayerPing(id)`, `sampGetPlayerColor(id)`, `sampSetPlayerColor(id, color)`, `sampGetPlayerAnimationId(id)`, `sampGetPlayerSpecialAction(id)`, `sampSetSpecialAction(actionId)`, `sampGetStreamedOutPlayerPos(id)` -> `ok, x, y, z`
  - Weapon check for remote/local players: resolve `ped` via `sampGetCharHandleBySampPlayerId(id)`, then call `getCurrentCharWeapon(ped)`.
- **Vehicles & Objects:** `sampGetVehicleIdByCarHandle(car)` -> `ok, id`, `sampGetCarHandleBySampVehicleId(id)` -> `ok, car`, `sampGetObjectHandleBySampId(id)`, `sampGetObjectSampIdByHandle(obj)`, `sampGetPickupHandleBySampId(id)`, `sampGetPickupSampIdByHandle(pickup)`
- **TextDraws:** `sampTextdrawIsExists(id)`, `sampTextdrawGetString(id)`, `sampTextdrawGetPos(id)`, `sampTextdrawGetLetterSizeAndColor(id)`, `sampTextdrawGetBoxEnabledColorAndSize(id)`, `sampTextdrawCreate(id, text, x, y)`, `sampTextdrawDelete(id)`, `sampTextdrawSetString(id, text)`, `sampSendClickTextdraw(id)` (`65535` cancels selection)
- **3D Text:** `sampCreate3dText(text, col, x, y, z, dist, ignoreWalls, playerId, vehicleId)` -> `id`, `sampCreate3dTextEx(...)`, `sampDestroy3dText(id)`, `sampIs3dTextDefined(id)`, `sampGet3dTextInfoById(id)`, `sampSet3dTextString(id, text)`

## 5. Sync Forcing, Outgoing Helpers, DXUT & `rkeys`

- **Sync & RPC Helpers:** `sampForceOnfootSync()`, `sampForceVehicleSync(id)`, `sampForceAimSync()`, `sampForceStatsSync()`, `sampForceWeaponsSync()`, `sampForceTrailerSync(id)`, `sampForcePassengerSyncSeatId(id, seat)`, `sampForceUnoccupiedSyncSeatId(id, seat)`, `sampSendGiveDamage(id, dmg, weapon, bodypart)`, `sampSendTakeDamage(...)`, `sampSendDeathByPlayer(killerId, reason)`, `sampSendClickPlayer(id, src)`, `sampSendPickedUpPickup(id)`, `sampSendMenuSelectRow(row)`, `sampSendMenuQuit()`, `sampSendEditObject(...)`, `sampSendEditAttachedObject(...)`, `sampSendScmEvent(...)`, `sampSendRconCommand(cmd)`
- **SAMPFUNCS Console:** `sampfuncsRegisterConsoleCommand(cmd, fn)`, `sampfuncsUnregisterConsoleCommand(cmd)`, `sampfuncsLog(msg)`, `isSampfuncsConsoleActive()`
- **DXUT Dialogs (PC SAMPFUNCS):** `dxutCreateDialog(name)`, `dxutAddButton`, `dxutAddCheckbox`, `dxutAddEditbox`, `dxutAddListbox`, `dxutAddSlider`, `dxutAddStatic`, `dxutPopEvent(dialog)`, `dxutSetDialogVisible`, `dxutDeleteDialog` (for modern UIs prefer `mimgui` instead)
- **Combo Hotkeys (`rkeys` module on PC):**
  ```lua
  local rkeys = require('rkeys')
  local hkId = rkeys.registerHotKey({VK_LMENU, VK_R}, true, function(id, keys)
      -- triggered on Alt + R
  end)
  ```
