# 09. GTA:SA & SA-MP Constants, IDs & Protocol Tables

## 1. Weapon IDs (`require('game.weapons')`)

| ID | Weapon | ID | Weapon | ID | Weapon |
| :-: | :--- | :-: | :--- | :-: | :--- |
| `0` | Fist | `17` | Tear Gas | `31` | M4 |
| `1` | Brass Knuckles | `18` | Molotov | `32` | Tec-9 |
| `2` | Golf Club | `22` | Colt 45 (9mm) | `33` | Country Rifle |
| `3` | Nightstick | `23` | Silenced 9mm | `34` | Sniper Rifle |
| `4` | Knife | `24` | Desert Eagle | `35` | RPG |
| `5` | Baseball Bat | `25` | Shotgun | `36` | Heatseeker RPG |
| `6` | Shovel | `26` | Sawed-off Shotgun | `37` | Flamethrower |
| `7` | Pool Cue | `27` | Combat Shotgun | `38` | Minigun |
| `8` | Katana | `28` | Micro Uzi | `39` | Satchel Charge |
| `9` | Chainsaw | `29` | MP5 | `40` | Detonator |
| `10–15` | Dildos/Vibrators/Flowers/Cane | `30` | AK-47 | `41–46` | Spray/Extinguisher/Camera/Goggles/Parachute |
| `16` | Grenade | | | `49/51/53/54` | Vehicle / Explosion / Drown / Collision |

## 2. SA-MP Bodypart IDs & Attached Object Bones

- **Damage Bodyparts (`sampSendGiveDamage` / `onSendGiveDamage`):** `3` Torso, `4` Groin, `5` Left Arm, `6` Right Arm, `7` Left Leg, `8` Right Leg, `9` Head.
- **SA-MP `SetPlayerAttachedObject` Bones (`1–18`):** `1` Spine, `2` Head, `3` Left Upper Arm, `4` Right Upper Arm, `5` Left Hand, `6` Right Hand, `7` Left Thigh, `8` Right Thigh, `9` Left Foot, `10` Right Foot, `11` Right Calf, `12` Left Calf, `13` Left Forearm, `14` Right Forearm, `15` Left Clavicle, `16` Right Clavicle, `17` Neck, `18` Jaw. *(Distinct from GTA:SA internal RenderWare skeleton frame indices used by `CPed::GetBonePosition`.)*

## 3. Dialog Styles & Special Actions

- **Dialog Styles (`sampShowDialog` / `sampGetCurrentDialogType`):** `0` MsgBox, `1` Input, `2` List (`0`-based), `3` Password (`*`), `4` Tablist, `5` Tablist Headers.
- **Special Actions (`sampGetPlayerSpecialAction` / `sampSetSpecialAction`):** `0` None, `1` Duck (RO), `2` Jetpack, `3` Enter Vehicle (RO), `4` Exit Vehicle (RO), `5–8` Dance 1–4, `10` Handsup, `11` Use Cellphone, `12` Sitting (RO), `13` Stop Cellphone, `20` Drink Beer, `21` Smoke Ciggy, `22` Drink Wine, `23` Drink Sprunk, `24` Cuffed, `25` Carry, `68` Pissing.

## 4. `game.keys` (`require 'game.keys'`) & `moonloader` Constants

- **On-foot (`keys.player`):** `GOLEFT_GORIGHT=0`, `GOFORWARD_GOBACK=1`, `ANSWERPHONE_FIREWEAPONALT=4`, `CYCLEWEAPONLEFT_SNIPERZOOMIN=5`, `LOCKTARGET=6`, `CYCLEWEAPONRIGHT_SNIPERZOOMOUT=7`, `GROUPCONTROLFWD=8`, `GROUPCONTROLBWD=9`, `CONVERSATIONNO=10`, `CONVERSATIONYES=11`, `CHANGECAMERAVIEW=13`, `JUMP=14`, `ENTERVEHICLE=15`, `SPRINT=16`, `FIREWEAPON=17`, `CROUCH=18`, `LOOKBEHIND=19`, `WALK=21`
- **In-car (`keys.vehicle`):** `GOLEFT_GORIGHT=0`, `STEERUP_STEERDOWN=1`, `TURRETLEFT_TURRETRIGHT=2`, `TURRETUP_TURRETDOWN=3`, `FIREWEAPONALT=4`, `LOOKLEFT=5`, `HANDBRAKE=6`, `LOOKBEHIND_LOOKRIGHT=7`, `RADIOSTATIONUP=8`, `RADIOSTATIONDOWN=9`, `CONVERSATIONNO=10`, `CONVERSATIONYES=11`, `CHANGECAMERAVIEW=13`, `BRAKE=14`, `EXITVEHICLE=15`, `ACCELERATE=16`, `FIREWEAPON=17`, `HORN=18`, `TOGGLESUBMISSION=19`
- **`moonloader` constants (`require 'moonloader'`):**
  - `TAG`: `TYPE_INFO=1`, `TYPE_DEBUG=2`, `TYPE_ERROR=3`, `TYPE_WARN=4`, `TYPE_SYSTEM=5`, `TYPE_FATAL=6`, `TYPE_EXCEPTION=7`
  - `font_flag`: `NONE=0x0`, `BOLD=0x1`, `ITALICS=0x2`, `BORDER=0x4`, `SHADOW=0x8`, `UNDERLINE=0x10`, `STRIKEOUT=0x20`
  - `d3d_prim_type`: `POINTLIST=1`, `LINELIST=2`, `LINESTRIP=3`, `TRIANGLELIST=4`, `TRIANGLESTRIP=5`, `TRIANGLEFAN=6`
  - `audiostream_state`: `STOP=0`, `PLAY=1`, `PAUSE=2`, `RESUME=3` | `audiostream_status`: `STOPPED=-1`, `PLAYING=1`, `PAUSED=2`
