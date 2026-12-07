# 03. GTA San Andreas Native World, Entities, Camera & Raycasting

## 1. Player & Ped (`char`)

Globals: `PLAYER_PED` (`Ped`), `PLAYER_HANDLE` (`Player`).
- **Coordinates & Motion:** `getCharCoordinates(ped)`, `setCharCoordinates(ped, x, y, z)`, `getCharHeading(ped)`, `setCharHeading(ped, angle)`, `getCharQuaternion(ped)`, `setCharQuaternion(ped, x, y, z, w)`, `getCharVelocity(ped)`, `setCharVelocity(ped, vx, vy, vz)`, `getOffsetFromCharInWorldCoords(ped, ox, oy, oz)`, `getCharHeightAboveGround(ped)`
- **Health, Proofs & State:** `getCharHealth(ped)`, `setCharHealth(ped, hp)`, `getCharArmor(ped)`, `setCharArmor(ped, armor)`, `getCharModel(ped)`, `freezeCharPosition(ped, bool)`, `setCharCollision(ped, bool)`, `setCharVisible(ped, bool)`, `setCharProofs(ped, bullet, fire, explosion, collision, melee)`, `startCharFire(ped)`, `extinguishCharFire(ped)`
- **Pools & Pointers:** `getAllChars()` -> `table<int, Ped>`, `getCharPointer(ped)` -> `uint CPed*`
- **Weapons:** `getCurrentCharWeapon(ped)`, `hasCharGotWeapon(ped, id)`, `getAmmoInCharWeapon(ped, id)`, `giveWeaponToChar(ped, id, ammo)`, `setCurrentCharWeapon(ped, id)`, `setCharAmmo(ped, id, ammo)`, `removeWeaponFromChar(ped, id)`, `removeAllCharWeapons(ped)`
- **Tasks & Vehicle Entry:** `taskPlayAnim(ped, anim, ifp, frameDelta, loop, lockX, lockY, lockF, timeMs)`, `clearCharTasks(ped)`, `clearCharTasksImmediately(ped)`, `warpCharIntoCar(ped, car)`, `warpCharIntoCarAsPassenger(ped, car, seat)`, `warpCharFromCarToCoord(ped, x, y, z)`, `taskEnterCarAsDriver(ped, car, timeMs)`, `taskLeaveCar(ped, car)`
- **Player Control:** `setPlayerControl(PLAYER_HANDLE, bool)`, `lockPlayerControl(bool)`, `givePlayerMoney(PLAYER_HANDLE, amt)`, `getPlayerMoney(PLAYER_HANDLE)`, `alterWantedLevel(PLAYER_HANDLE, lvl)`, `clearWantedLevel(PLAYER_HANDLE)`, `setPlayerNeverGetsTired(PLAYER_HANDLE, bool)`

## 2. Vehicle (`car`)

- **Retrieval & Spawning:** `storeCarCharIsInNoSave(ped)` (guard with `isCharInAnyCar(ped)` first!), `createCar(modelId, x, y, z)` (stream model first!), `deleteCar(car)`, `markCarAsNoLongerNeeded(car)`, `getAllVehicles()`, `getCarPointer(car)` -> `uint CVehicle*`
- **Passengers:** `getDriverOfCar(car)`, `getCharInCarPassengerSeat(car, seatIndex)`, `getMaximumNumberOfPassengers(car)`, `getNumberOfPassengers(car)`, `isCarPassengerSeatFree(car, seatIndex)`
- **Transform & Speed:** `getCarCoordinates(car)`, `setCarCoordinates(car, x, y, z)`, `getCarHeading(car)`, `setCarHeading(car, angle)`, `getVehicleQuaternion(car)`, `setVehicleQuaternion(car, x, y, z, w)`, `getOffsetFromCarInWorldCoords(car, ox, oy, oz)`, `getCarSpeed(car)`, `getCarSpeedVector(car)`, `setCarForwardSpeed(car, speed)`, `applyForceToCar(car, fx, fy, fz, rx, ry, rz)`
- **Health, Doors, Engine & Appearance:** `getCarModel(car)`, `getCarHealth(car)`, `setCarHealth(car, hp)`, `fixCar(car)`, `explodeCar(car)`, `freezeCarPosition(car, bool)`, `setCarCollision(car, bool)`, `setCarProofs(car, b, f, e, c, m)`, `lockCarDoors(car, status)` (`1` unlock, `2` lock), `setCarEngineOn(car, bool)`, `switchCarSiren(car, bool)`, `getCarColours(car)`, `changeCarColour(car, c1, c2)`, `popCarBoot(car)`, `openCarDoor(car, door)`, `shutCarDoor(car, door)`

## 3. Objects, Pickups, Blips & Model Streaming

- **Objects:** `createObject(model, x, y, z)`, `deleteObject(obj)`, `getObjectCoordinates(obj)`, `setObjectCoordinates(obj, x, y, z)`, `getObjectQuaternion(obj)`, `setObjectQuaternion(obj, x, y, z, w)`, `getObjectModel(obj)`, `getObjectPointer(obj)`, `getAllObjects()`, `attachObjectToChar(obj, ped, ox, oy, oz, rx, ry, rz)`
- **Pickups & Blips:** `getAllPickups()`, `getPickupCoordinates(p)`, `getPickupModel(p)`, `getPickupType(p)`, `getTargetBlipCoordinates()` -> `bool ok, float x, y, z` (map waypoint), `addBlipForCoord(x, y, z)`, `addBlipForChar(ped)`, `addBlipForCar(car)`, `removeBlip(blip)`, `changeBlipColour(blip, col)`
- **Streaming:** Always load models/IFPs before creating entities or playing animations:
  ```lua
  requestModel(modelId)
  loadAllModelsNow()
  local car = createCar(modelId, x, y, z)
  markModelAsNoLongerNeeded(modelId)
  ```

## 4. Camera, Projection, Raycasting & Game Controls

- **Camera:** `getActiveCameraCoordinates()`, `getActiveCameraPointAt()`, `setCameraPosition(x, y, z)`, `setCameraPointAt(x, y, z, type)`, `pointCameraAtChar(ped, mode, style)`, `pointCameraAtCar(car, mode, style)`, `restoreCamera()`, `restoreCameraJumpcut()`, `shakeCam(intensity)`, `getCameraFov()`
- **3D ↔ 2D Projection:**
  - `getScreenResolution()` -> `int w, int h`
  - `isPointOnScreen(x, y, z, radius)` -> check before drawing!
  - `convert3DCoordsToScreen(x, y, z)` -> `float sx, float sy`
  - `convert3DCoordsToScreenEx(x, y, z, checkMin, checkMax)` -> `bool ok, float sx, sy, dz, w, h`
  - `convertScreenCoordsToWorld3D(sx, sy, depth)` -> `float wx, wy, wz`
  - `convertGameScreenCoordsToWindowScreenCoords(gx, gy)` / `convertWindowScreenCoordsToGameScreenCoords(wx, wy)`
- **Raycasting:**
  - Quick boolean check: `isLineOfSightClear(x1, y1, z1, x2, y2, z2, buildings, vehicles, peds, objects, particles)` -> `true` if clear.
  - Full collision info: `local hit, colPoint = processLineOfSight(x1, y1, z1, x2, y2, z2, solid, car, ped, obj, particle, seeThrough, ignoreSome, shootThrough)` -> `true` if obstructed (`colPoint.pos`, `colPoint.normal`, `colPoint.entity`, `colPoint.entityType`).
- **World & Math:** `getTimeOfDay()`, `setTimeOfDay(h, m)`, `forceWeatherNow(id)`, `releaseWeather()`, `setGravity(0.008)`, `getGroundZFor3dCoord(x, y, z)`, `getWaterHeightAtCoords(x, y, ignoreWaves)`, `getDistanceBetweenCoords2d/3d(...)`, `getHeadingFromVector2d(dx, dy)`.
- **Controls:** `setGameKeyState(gameKeyId, state)` (`-32768..32767` with `require('game.keys')`), `getGameKeyState(keyId)`, `setVirtualKeyDown(vkey, bool)`.
