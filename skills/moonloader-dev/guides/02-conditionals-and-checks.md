# 02. Conditionals (`if`) & All Predicate Functions Guide

Complete guide to writing safe `if / elseif / else` conditions in MoonLoader & MonetLoader without Lua truthiness bugs, invalid handle crashes, or missed edge cases.

---

## 1. Critical `if` Rules & Traps in LuaJIT MoonLoader

### Trap A: `0` and `""` are TRUTHY in Lua!
Unlike C++, Pawn, or CLEO where `0` is false, in Lua **only `false` and `nil` evaluate to false**:
```lua
-- WRONG: 0 is truthy in Lua!
if sampGetPlayerHealth(id) then ... end -- ALWAYS enters even when HP == 0!

-- RIGHT: compare numbers explicitly
if sampGetPlayerHealth(id) > 0 then ... end
```

### Trap B: Multi-Return Functions (`local ok, val = ...`)
Many MoonLoader/SAMPFUNCS functions return `(bool success, value)`. Always capture both values and check `ok` **before** using `val`:
```lua
local ok, ped = sampGetCharHandleBySampPlayerId(targetId)
if ok and doesCharExist(ped) and not isCharDead(ped) then
    local x, y, z = getCharCoordinates(ped)
end
```
Same pattern applies to:
- `local ok, id = sampGetPlayerIdByCharHandle(ped)`
- `local ok, car = sampGetCarHandleBySampVehicleId(vehId)`
- `local ok, vehId = sampGetVehicleIdByCarHandle(car)`
- `local ok, x, y, z = getTargetBlipCoordinates()`
- `local ok, button, list, input = sampHasDialogRespond(dialogId)`
- `local ok, targetPed = getCharPlayerIsTargeting(PLAYER_HANDLE)`
- `local hit, colPoint = processLineOfSight(...)`

### Trap C: Guard Entity Handles Before Checking State
Never call `isCarUpsidedown(car)`, `getCarSpeed(car)`, or `getCharHealth(ped)` without checking existence/vehicle membership first:
```lua
-- WRONG: crashes or reads garbage if player is on foot!
local car = storeCarCharIsInNoSave(PLAYER_PED)
if isCarUpsidedown(car) then ... end

-- RIGHT:
if isCharInAnyCar(PLAYER_PED) then
    local car = storeCarCharIsInNoSave(PLAYER_PED)
    if doesVehicleExist(car) and isCarUpsidedown(car) then
        -- safe
    end
end
```

### Trap D: Guard Hotkeys Against Chat, Dialogs & Pause Menu
```lua
local function canTriggerHotkey()
    if isPauseMenuActive() or not isGameWindowForeground() then return false end
    if sampIsChatInputActive() or sampIsDialogActive() then return false end
    if isSampfuncsConsoleActive and isSampfuncsConsoleActive() then return false end
    return true
end
```

---

## 2. Input `if` Functions Compared (Held vs Pressed vs Released vs Touch)

| Function | When `true` | Platform | Notes |
| :--- | :--- | :--- | :--- |
| `isKeyDown(vk)` | Every frame while key is held down | PC | Good for continuous actions (fly, speed boost) |
| `wasKeyPressed(vk)` | Once on press transition | PC | Standard toggle/action trigger |
| `isKeyJustPressed(vk)` | Alias of `wasKeyPressed(vk)` | PC | Identical behavior |
| `wasKeyReleased(vk)` | Once when key is released | PC | Good for hold-and-release actions |
| `testCheat("TEXT")` | Once after typing sequence `TEXT` | PC | Classic GTA cheat-code trigger (`"TEST"`) |
| `isButtonPressed(PLAYER_HANDLE, gameKey)` | While GTA control action is active | PC / Mobile | Uses `require('game.keys')` action IDs |
| `isWidgetPressed(WIDGET_ID)` | While mobile HUD button is touched | Android | Requires `MONET_VERSION ~= nil` and `require('widgets')` |

Example combining PC keybind, Android widget, and combo check:
```lua
if canTriggerHotkey() then
    if MONET_VERSION ~= nil then
        if widgets and isWidgetPressed(WIDGET_PHONE) then
            toggleMenu()
            wait(300) -- debounce touch
        end
    else
        -- Combo Ctrl + R: hold Ctrl + press R
        if isKeyDown(VK_CONTROL) and wasKeyPressed(VK_R) then
            toggleMenu()
        end
    end
end
```

---

## 3. Area vs Radius (`isCharInArea*` vs `locateChar*`)

- **`isCharInArea2d(ped, x1, y1, x2, y2, sphere)`** / **`isCharInArea3d(..., z1, ..., z2, sphere)`**  
  Checks whether `ped` is inside a box defined by two opposite corners `(x1, y1[, z1])` and `(x2, y2[, z2])`.
- **`locateCharAnyMeans2d(ped, cx, cy, rx, ry, sphere)`** / **`locateCharOnFoot2d`** / **`locateCharInCar2d`**  
  Checks whether `ped` is within radii `(rx, ry)` centered around `(cx, cy)`. (`*3d` adds `cz, rz`).
- **`sphere` flag:** `false` for silent script checks; `true` draws a red GTA mission checkpoint sphere around the area/point.

---

## 4. Complete Reference of Conditional (`if`) Functions by Category

### A. Startup, Runtime, Window & Input
- `isSampLoaded()` — SA-MP client module loaded
- `isSampfuncsLoaded()` — SAMPFUNCS plugin loaded (PC)
- `isSampAvailable()` — SA-MP structures initialized (`while not isSampAvailable() do wait(100) end`)
- `isCleoLoaded()` / `isOpcodesAvailable()` / `isPcVersion()` / `isGameVersionOriginal()`
- `isPauseMenuActive()` / `isGamePaused()` / `isGameWindowForeground()` / `isCursorActive()`
- `isKeyDown(int keyId)` / `wasKeyPressed(int key)` / `isKeyJustPressed(int key)` / `wasKeyReleased(int key)`
- `isButtonPressed(Player player, int key)` / `testCheat(string text)` / `areAnyCarCheatsActivated()`
- `isPlayerControlLocked()` / `isPlayerControlOn(Player)` / `isPlayerControllable(Player)`

### B. Filesystem, Streaming & Assets
- `doesFileExist(string path)` / `doesDirectoryExist(string dir)`
- `hasModelLoaded(Model modelId)` / `isModelAvailable(Model modelId)` / `isModelInCdimage(Model modelId)`
- `hasAnimationLoaded(string animation)` / `hasSpecialCharacterLoaded(int id)` / `hasVehicleModLoaded(Model component)`
- `doesObjectExist(Object obj)` / `doesPickupExist(Pickup pickup)` / `doesBlipExist(Marker m)` / `doesCharExist(Ped ped)` / `doesVehicleExist(Vehicle car)`

### C. SA-MP & SAMPFUNCS Checks
- `sampIsLocalPlayerSpawned()` — local player has spawned in world
- `sampIsPlayerConnected(int id)` / `sampIsPlayerNpc(int id)` / `sampIsPlayerPaused(int id)`
- `sampIsChatInputActive()` / `sampIsChatVisible()` / `sampIsChatCommandDefined(zstring cmd)`
- `sampIsDialogActive()` / `sampIsDialogClientside()` / `sampHasDialogRespond(int id)` -> `bool ok, int btn, int list, zstring input`
- `sampIsCursorActive()` / `sampIsScoreboardOpen()`
- `sampIs3dTextDefined(int id)` / `sampTextdrawIsExists(int id)`
- `isSampfuncsConsoleActive()` / `isSampfuncsConsoleCommandDefined(zstring cmd)` / `isSampfuncsGlobalVarDefined(zstring var)`
- DXUT: `dxutIsDialogExists(d)`, `dxutIsDialogVisible(d)`, `dxutIsDialogMinimized(d)`, `dxutIsDialogCaptionEnabled(d)`, `dxutIsCheckboxChecked(d, id)`, `dxutControlIsVisible(d, id)`

### D. Player & Ped (`char`) State
- `isCharDead(Ped)` / `isPlayerDead(Player)` / `isPlayerPlaying(Player)` / `hasDeatharrestBeenExecuted()`
- `isCharInAnyCar(Ped)` / `isCharInCar(Ped, Vehicle)` / `isCharInModel(Ped, Model)` / `isCharOnFoot(Ped)`
- `isCharSittingInAnyCar(Ped)` / `isCharSittingInCar(Ped, Vehicle)` / `isCharGettingInToACar(Ped)` / `isCharAttachedToAnyCar(Ped)` / `isCharStuckUnderCar(Ped)`
- `isCharInAnyBoat(Ped)` / `isCharInAnyHeli(Ped)` / `isCharInAnyPlane(Ped)` / `isCharInAnyTrain(Ped)` / `isCharInAnyPoliceVehicle(Ped)` / `isCharInFlyingVehicle(Ped)` / `isCharOnAnyBike(Ped)` / `isCharInTaxi(Ped)`
- `isCharStopped(Ped)` / `isCharInAir(Ped)` / `isCharInWater(Ped)` / `isCharSwimming(Ped)` / `isCharDucking(Ped)` / `isCharMale(Ped)` / `isCharTalking(Ped)`
- `isCharShooting(Ped)` / `isCharShootingInArea(Ped, x1, y1, x2, y2, weapon)`
- `isCurrentCharWeapon(Ped, int weapon)` / `hasCharGotWeapon(Ped, int weapon)`
- `isCharPlayingAnim(Ped, string anim)` / `isCharOnScreen(Ped)` / `isCharHeadMissing(Ped)`
- `isCharTouchingChar(Ped, Ped2)` / `isCharTouchingVehicle(Ped, Vehicle)` / `isCharTouchingObject(Ped, Object)` / `isCharTouchingObjectOnFoot(Ped, Object)`
- `hasCharBeenDamagedByChar(Ped, Ped2)` / `hasCharBeenDamagedByCar(Ped, Vehicle)` / `hasCharBeenDamagedByWeapon(Ped, int weapon)`
- `hasCharSpottedChar(Ped, Ped2)` / `hasCharSpottedCharInFront(Ped, Ped2)` / `canCharSeeDeadChar(Ped, int pedtype)`
- `isPlayerTargettingAnything(Player)` / `isPlayerTargettingChar(Player, Ped)` / `isPlayerTargettingObject(Player, Object)`
- `isPlayerUsingJetpack(Player)` / `isPlayerClimbing(Player)` / `isPlayerPressingHorn(Player)` / `isWantedLevelGreater(Player, int level)`

### E. Vehicle (`car`) State
- `isCarDead(Vehicle)` / `isCarStopped(Vehicle)` / `isCarInWater(Vehicle)` / `isCarInAirProper(Vehicle)`
- `isCarUpsidedown(Vehicle)` / `isCarUpright(Vehicle)` / `isCarStuckOnRoof(Vehicle)` / `isCarStuck(Vehicle)` / `isVehicleOnAllWheels(Vehicle)`
- `isCarEngineOn(Vehicle)` / `isCarSirenOn(Vehicle)` / `isCarOnFire(Vehicle)` / `isCarOnScreen(Vehicle)` / `isCarVisiblyDamaged(Vehicle)`
- `isCarModel(Vehicle, Model)` / `isBigVehicle(Vehicle)` / `isCarLowRider(Vehicle)` / `isCarStreetRacer(Vehicle)` / `isEmergencyServicesVehicle(Vehicle)`
- `isThisModelACar(Model)` / `isThisModelABoat(Model)` / `isThisModelAHeli(Model)` / `isThisModelAPlane(Model)`
- `isCarDoorDamaged(Vehicle, int door)` / `isCarDoorFullyOpen(Vehicle, int door)` / `isCarTireBurst(Vehicle, int tire)` / `isCarPassengerSeatFree(Vehicle, int seat)`
- `hasCarBeenDamagedByCar(Vehicle, Vehicle2)` / `hasCarBeenDamagedByChar(Vehicle, Ped)` / `hasCarBeenDamagedByWeapon(Vehicle, int weapon)`
- `isCarTouchingCar(Vehicle, Vehicle2)` / `isVehicleTouchingObject(Vehicle, Object)` / `isTrailerAttachedToCab(Vehicle trailer, Vehicle car)` / `isVehicleAttached(Vehicle)` / `doesCarHaveHydraulics(Vehicle)`

### F. World, Screen Projection, Raycast & Objects
- `isPointOnScreen(float x, float y, float z, float radius)` — check before calling `convert3DCoordsToScreen`!
- `isLineOfSightClear(x1, y1, z1, x2, y2, z2, buildings, vehicles, peds, objects, particles)` — quick boolean line-of-sight check (returns `true` if **clear**, unlike `processLineOfSight` which returns `true` when **hit/obstructed**!)
- `isObjectOnScreen(Object)` / `isObjectInWater(Object)` / `isObjectStatic(Object)` / `isObjectAttached(Object)` / `hasObjectBeenDamaged(Object)` / `hasObjectBeenUprooted(Object)` / `hasPickupBeenCollected(Pickup)`
- `isCharInZone(Ped, GxtString zone)` / `isPlayerInInfoZone(Player, GxtString zone)` / `areAnyCharsNearChar(Ped, float range)` / `isAreaOccupied(...)` / `isExplosionInArea(...)` / `isGarageOpen(GxtString)` / `isGarageClosed(GxtString)`
