# 02. Conditionals (`if`) & Essential Predicate Checks

## 1. Critical `if` Traps in LuaJIT MoonLoader

- **`0` and `""` are TRUTHY in Lua:** Only `false` and `nil` are falsy. Always compare numeric returns explicitly (`if sampGetPlayerHealth(id) > 0 then`, never `if sampGetPlayerHealth(id) then`).
- **Multi-return functions:** Capture both values and check `ok` before using the handle:
  ```lua
  local ok, ped = sampGetCharHandleBySampPlayerId(targetId)
  if ok and doesCharExist(ped) and not isCharDead(ped) then
      local x, y, z = getCharCoordinates(ped)
  end
  ```
  Same rule applies to `sampGetPlayerIdByCharHandle`, `sampGetCarHandleBySampVehicleId`, `sampGetVehicleIdByCarHandle`, `sampHasDialogRespond`, `getTargetBlipCoordinates`, `getCharPlayerIsTargeting`, and `processLineOfSight`.
- **Guard handles before reading state:** Check `isCharInAnyCar(PLAYER_PED)` before calling `storeCarCharIsInNoSave(PLAYER_PED)` or `isCarUpsidedown(car)`.
- **Guard hotkeys against UI/chat:**
  ```lua
  local function canUseInput()
      if isPauseMenuActive() or not isGameWindowForeground() then return false end
      if sampIsChatInputActive() or sampIsDialogActive() then return false end
      if isSampfuncsConsoleActive and isSampfuncsConsoleActive() then return false end
      return true
  end
  ```

## 2. Input Triggers Compared

| Function | Fires When | Platform |
| :--- | :--- | :--- |
| `isKeyDown(vk)` | Every frame while held | PC |
| `wasKeyPressed(vk)` / `isKeyJustPressed(vk)` | Once on press | PC |
| `wasKeyReleased(vk)` | Once on release | PC |
| `testCheat("TEXT")` | Once after typing sequence | PC |
| `isButtonPressed(PLAYER_HANDLE, gameKey)` | While `game.keys` action is active | PC / Mobile |
| `isWidgetPressed(WIDGET_ID)` | While mobile HUD button is touched | Android (`MONET_VERSION ~= nil`) |

## 3. Area vs Radius (`isCharInArea*` vs `locateChar*`)

- `isCharInArea2d(ped, x1, y1, x2, y2, sphere)` / `isCharInArea3d(..., z1, ..., z2, sphere)`: box defined by opposite corners.
- `locateCharAnyMeans2d(ped, cx, cy, rx, ry, sphere)` / `locateCharOnFoot2d` / `locateCharInCar2d`: center `(cx, cy)` with radii `(rx, ry)` (`*3d` adds `cz, rz`). Keep `sphere = false` for silent checks.

## 4. Essential Predicate Functions (`is*` / `has*` / `does*` / `sampIs*`)

- **Startup & Runtime:** `isSampLoaded()`, `isSampfuncsLoaded()`, `isSampAvailable()`, `isPauseMenuActive()`, `isGamePaused()`, `isGameWindowForeground()`, `isCursorActive()`, `doesFileExist(path)`, `doesDirectoryExist(dir)`, `hasModelLoaded(modelId)`, `hasAnimationLoaded(anim)`
- **SA-MP:** `sampIsLocalPlayerSpawned()`, `sampIsPlayerConnected(id)`, `sampIsPlayerNpc(id)`, `sampIsPlayerPaused(id)`, `sampIsChatInputActive()`, `sampIsChatVisible()`, `sampIsDialogActive()`, `sampHasDialogRespond(id)`, `sampIsCursorActive()`, `sampIsScoreboardOpen()`, `sampTextdrawIsExists(id)`, `sampIs3dTextDefined(id)`, `isSampfuncsConsoleActive()`
- **Ped & Player:** `doesCharExist(ped)`, `isCharDead(ped)`, `isPlayerDead(PLAYER_HANDLE)`, `isCharInAnyCar(ped)`, `isCharInCar(ped, car)`, `isCharOnFoot(ped)`, `isCharStopped(ped)`, `isCharShooting(ped)`, `isCharInWater(ped)`, `isCharInAir(ped)`, `isCharOnScreen(ped)`, `isCurrentCharWeapon(ped, id)`, `hasCharGotWeapon(ped, id)`, `isCharPlayingAnim(ped, anim)`, `isPlayerTargettingAnything(PLAYER_HANDLE)`, `isPlayerTargettingChar(PLAYER_HANDLE, ped)`, `isPlayerUsingJetpack(PLAYER_HANDLE)`
- **Vehicle:** `doesVehicleExist(car)`, `isCarDead(car)`, `isCarStopped(car)`, `isCarUpsidedown(car)`, `isCarInWater(car)`, `isCarInAirProper(car)`, `isCarEngineOn(car)`, `isCarSirenOn(car)`, `isCarOnScreen(car)`, `isCarModel(car, model)`, `isCarPassengerSeatFree(car, seat)`
- **World & Visibility:** `doesObjectExist(obj)`, `doesPickupExist(p)`, `doesBlipExist(blip)`, `isPointOnScreen(x, y, z, radius)`, `isLineOfSightClear(x1, y1, z1, x2, y2, z2, buildings, vehicles, peds, objects, particles)` (returns `true` when clear)
