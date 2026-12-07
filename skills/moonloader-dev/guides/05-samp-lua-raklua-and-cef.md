# 05. SA-MP Client ↔ Server Protocol, `SAMP.Lua`, `RakLua` & CEF Packet 220

## 1. Server Pawn Callbacks ↔ Client RPCs & Packets

| Server Pawn Callback | Network Mechanism | `samp.events` Hook |
| :--- | :--- | :--- |
| `OnPlayerCommandText` | Outgoing RPC `50` | `onSendCommand(command)` |
| `OnPlayerText` | Outgoing RPC `101` | `onSendChat(message)` |
| `OnDialogResponse` | Outgoing RPC `62` | `onSendDialogResponse(dialogId, button, listboxId, input)` |
| `OnPlayerGiveDamage` / `TakeDamage` | Outgoing RPC `115` | `onSendGiveDamage(...)` / `onSendTakeDamage(...)` |
| `OnPlayerDeath` | Outgoing RPC `53` | `onSendDeathNotification(reason, killerId)` |
| `OnPlayerUpdate` | Sync Packets (`207`, `200`, ...) | `onSendPlayerSync`, `onSendVehicleSync`, `onSendAimSync` |
| `OnPlayerWeaponShot` | Outgoing Packet `206` | `onSendBulletSync(data)` |
| `OnPlayerClickTextDraw` | Outgoing RPC `83` | `onSendClickTextDraw(textdrawId)` |
| `OnPlayerEnter/ExitVehicle` | Outgoing RPC `26` / `154` | `onSendEnterVehicle(vid, pass)` / `onSendExitVehicle(vid)` |
| `OnPlayerPickUpPickup` | Outgoing RPC `131` | `onSendPickedUpPickup(pickupId)` |
| `ShowPlayerDialog` | Incoming RPC `61` | `onShowDialog(dialogId, style, title, button1, button2, text)` |
| `SendClientMessage` | Incoming RPC `93` | `onServerMessage(color, text)` |

---

## 2. `SAMP.Lua` (`require 'samp.events'`) Complete Event Set

Return `false` to block/cancel an event, or `{ arg1, arg2, ... }` to modify values in exact parameter order. Never call `wait()` directly inside a handler; spawn `lua_thread.create`.

### Incoming RPCs (Server -> Client)
- **Chat & UI:** `onServerMessage(color, text)`, `onChatMessage(playerId, text)`, `onPlayerChatBubble(playerId, color, distance, duration, message)`, `onShowDialog(dialogId, style, title, button1, button2, text)`, `onShowTextDraw(textdrawId, data)`, `onTextDrawHide(textDrawId)`, `onTextDrawSetString(id, text)`, `onToggleSelectTextDraw(state, hovercolor)`, `onCreate3DText(id, color, position, distance, testLOS, attachedPlayerId, attachedVehicleId, text)`, `onRemove3DTextLabel(textLabelId)`, `onDisplayGameText(style, time, text)`, `onInitMenu(...)`, `onShowMenu(menuId)`, `onHideMenu(menuId)`
- **Player & Connection:** `onInitGame(...)`, `onConnectionRejected(reason)`, `onPlayerJoin(playerId, color, isNpc, nickname)`, `onPlayerQuit(playerId, reason)`, `onPlayerStreamIn(playerId, team, model, position, rotation, color, fightingStyle)`, `onPlayerStreamOut(playerId)`, `onPlayerDeath(playerId)`, `onPlayerDeathNotification(killerId, killedId, reason)`, `onSetSpawnInfo(...)`, `onRequestClassResponse(...)`, `onRequestSpawnResponse(response)`, `onSetPlayerPos(position)`, `onSetPlayerPosFindZ(position)`, `onSetPlayerFacingAngle(angle)`, `onSetPlayerHealth(health)`, `onSetPlayerArmour(armour)`, `onGivePlayerMoney(money)`, `onResetPlayerMoney()`, `onGivePlayerWeapon(weaponId, ammo)`, `onSetWeaponAmmo(weaponId, ammo)`, `onResetPlayerWeapons()`, `onSetArmedWeapon(weaponId)`, `onSetPlayerSkin(playerId, skinId)`, `onSetPlayerColor(playerId, color)`, `onSetPlayerName(playerId, name, success)`, `onSetPlayerWantedLevel(wantedLevel)`, `onSetPlayerDrunk(drunkLevel)`, `onSetPlayerFightingStyle(playerId, styleId)`, `onSetPlayerSpecialAction(actionId)`, `onSetPlayerAttachedObject(playerId, index, create, object)`, `onTogglePlayerControllable(controllable)`, `onTogglePlayerSpectating(state)`, `onSpectatePlayer(playerId, camType)`, `onSpectateVehicle(vehicleId, camType)`, `onApplyPlayerAnimation(...)`, `onClearPlayerAnimation(playerId)`, `onForceClassSelection()`
- **Vehicles:** `onVehicleStreamIn(vehicleId, data)`, `onVehicleStreamOut(vehicleId)`, `onPlayerEnterVehicle(playerId, vehicleId, passenger)`, `onPutPlayerInVehicle(vehicleId, seatId)`, `onRemovePlayerFromVehicle()`, `onSetVehicleParams(vehicleId, objective, doorsLocked)`, `onSetVehicleParamsEx(vehicleId, params, doors, windows)`, `onSetVehiclePosition(vehicleId, position)`, `onSetVehicleAngle(vehicleId, angle)`, `onSetVehicleHealth(vehicleId, health)`, `onSetVehicleVelocity(turn, velocity)`, `onSetVehicleNumberPlate(vehicleId, text)`, `onAttachTrailerToVehicle(trailerId, vehicleId)`, `onDetachTrailerFromVehicle(vehicleId)`
- **World, Objects, Pickups, Checkpoints, Zones & Audio:** `onCreateObject(objectId, data)`, `onSetObjectPosition`, `onSetObjectRotation`, `onMoveObject`, `onStopObject`, `onDestroyObject(objectId)`, `onSetObjectMaterial`, `onSetObjectMaterialText`, `onAttachObjectToPlayer`, `onCancelEdit()`, `onCreatePickup(id, model, pickupType, position)`, `onDestroyPickup(id)`, `onCreateActor(actorId, skinId, position, rotation, health)`, `onSetCheckpoint(position, radius)`, `onDisableCheckpoint()`, `onSetRaceCheckpoint(type, position, nextPosition, size)`, `onDisableRaceCheckpoint()`, `onCreateGangZone(zoneId, squareStart, squareEnd, color)`, `onGangZoneDestroy(zoneId)`, `onGangZoneFlash(zoneId, color)`, `onGangZoneStopFlash(zoneId)`, `onSetMapIcon`, `onRemoveMapIcon`, `onSetWeather(weatherId)`, `onSetWorldTime(hour)`, `onSetPlayerTime(hour, minute)`, `onSetGravity(gravity)`, `onSetInterior(interior)`, `onSetCameraPosition`, `onSetCameraLookAt`, `onSetCameraBehind()`, `onInterpolateCamera`, `onPlaySound`, `onPlayAudioStream`, `onStopAudioStream()`

### Outgoing RPCs (Client -> Server)
`onSendCommand(command)`, `onSendChat(message)`, `onSendDialogResponse(dialogId, button, listboxId, input)`, `onSendClickTextDraw(textdrawId)`, `onSendClickPlayer(playerId, source)`, `onSendGiveDamage(playerId, damage, weapon, bodypart)`, `onSendTakeDamage(playerId, damage, weapon, bodypart)`, `onSendDeathNotification(reason, killerId)`, `onSendSpawn()`, `onSendRequestSpawn()`, `onSendRequestClass(classId)`, `onSendEnterVehicle(vehicleId, passenger)`, `onSendExitVehicle(vehicleId)`, `onSendVehicleDestroyed(vehicleId)`, `onSendVehicleDamaged(...)`, `onSendVehicleTuningNotification(...)`, `onSendPickedUpPickup(pickupId)`, `onSendInteriorChangeNotification(interior)`, `onSendMapMarker(position)`, `onSendEnterEditObject(...)`, `onSendEditObject(...)`, `onSendEditAttachedObject(...)`, `onSendMenuSelect(row)`, `onSendQuitMenu()`, `onSendClientJoin(...)`

---

## 3. Exact Sync Packet Structures (`samp.synchronization`)

Hooks:
- Incoming: `onPlayerSync(playerId, data)`, `onVehicleSync(playerId, data)`, `onPassengerSync(playerId, data)`, `onAimSync(playerId, data)`, `onBulletSync(playerId, data)`, `onUnoccupiedSync(playerId, data)`, `onTrailerSync(playerId, data)`, `onMarkersSync(...)`
- Outgoing: `onSendPlayerSync(data)`, `onSendVehicleSync(data)`, `onSendPassengerSync(data)`, `onSendAimSync(data)`, `onSendBulletSync(data)`, `onSendUnoccupiedSync(data)`, `onSendTrailerSync(data)`, `onSendSpectatorSync(data)`

Exact C struct fields:
- **`SampKeys`** (`uint16`): `primaryFire`, `horn_crouch`, `secondaryFire_shoot`, `accel_zoomOut`, `enterExitCar`, `decel_jump`, `circleRight`, `aim`, `circleLeft`, `landingGear_lookback`, `unknown_walkSlow`, `specialCtrlUp`, `specialCtrlDown`, `specialCtrlLeft`, `specialCtrlRight`
- **`PlayerSyncData`** (`68B`): `leftRightKeys`, `upDownKeys`, `keysData`/`keys`, `position` (`{x,y,z}`), `quaternion[4]`, `health`, `armor`, `weapon`, `specialAction`, `moveSpeed`, `surfingOffsets`, `surfingVehicleId`, `animationId`, `animationFlags`
- **`VehicleSyncData`** (`63B`): `vehicleId`, `leftRightKeys`, `upDownKeys`, `keysData`/`keys`, `quaternion[4]`, `position`, `moveSpeed`, `vehicleHealth`, `playerHealth`, `armor`, `currentWeapon`, `siren`, `landingGearState`, `trailerId`, union(`trainSpeed`, `hydraThrustAngle[2]`)
- **`BulletSyncData`** (`40B`): `targetType` (`uint8`), `targetId` (`uint16`), `origin`, `target`, `center`, `weaponId`
- **`AimSyncData`** (`31B`): `camMode`, `camFront`, `camPos`, `aimZ`, `camExtZoom`, `weaponState`, `unknown`

---

## 4. `RakLua` & Custom Launcher CEF Packet `220`

### `RakLua` (Standalone PC alternative to SAMPFUNCS RakNet)
```lua
local RakLua = require('RakLua')
-- RakLua.defineSampLuaCompatibility() -- optional SAMP.Lua bridge
RakLua.registerHandler(RakLuaEvents.INCOMING_RPC, function(id, bs) ... end)
local bs = RakLuaBitStream.new()
bs:writeInt32(42)
bs:sendRPC(101) -- or bs:sendPacket(), bs:emulIncomingRPC(id), bs:emulIncomingPacket(id)
```

### CEF Packet `220` (Arizona RP & Mobile Launchers)
- Subtype `17` (incoming Server -> Client text/JSON): ignore 8 bits (packet ID) -> read `int8` subType -> ignore 32 bits -> read `int16 len` -> read `int8 encoded` -> read string (`raknetBitStreamDecodeString` if `encoded ~= 0` and available, else `raknetBitStreamReadString`). Always restore read offset (`raknetBitStreamSetReadOffset`).
- Subtype `18` (outgoing Client -> Server CEF action): write `int8(220)`, `int8(18)`, `int16(#str)`, `string(str)`, `int32(0)`, then `raknetSendBitStream(bs)`.
