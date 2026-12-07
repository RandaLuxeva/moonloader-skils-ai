script_name('Vehicle, World & Dialog Utilities Example')
script_author('moonloader-dev')
script_version('1.0.0')

require('lib.moonloader')

local UTILITY_DIALOG_ID = 9450

local function openUtilityDialog()
    local items = table.concat({
        'Repair Current Vehicle (Client)',
        'Boost Vehicle Speed (+25)',
        'Teleport to Map Waypoint',
        'Set Noon & Clear Weather (Local)',
        'Toggle Vehicle Engine State'
    }, '\n')
    sampShowDialog(UTILITY_DIALOG_ID, '{38BDF8}World & Vehicle Utilities', items, 'Select', 'Close', 2)
end

function main()
    while not isSampAvailable() do
        wait(100)
    end

    sampRegisterChatCommand('uhelper', function()
        openUtilityDialog()
    end)

    sampAddChatMessage('{38BDF8}[Utility] {FFFFFF}Loaded. Type /uhelper to open menu.', -1)

    while true do
        wait(0)
        local ok, button, listitem, _ = sampHasDialogRespond(UTILITY_DIALOG_ID)
        if ok and button == 1 then
            if listitem == 0 then
                if isCharInAnyCar(PLAYER_PED) then
                    local car = storeCarCharIsInNoSave(PLAYER_PED)
                    fixCar(car)
                    sampAddChatMessage('{22C55E}[Utility] {FFFFFF}Vehicle repaired locally.', -1)
                else
                    sampAddChatMessage('{EF4444}[Utility] {FFFFFF}You are not inside a vehicle.', -1)
                end
            elseif listitem == 1 then
                if isCharInAnyCar(PLAYER_PED) then
                    local car = storeCarCharIsInNoSave(PLAYER_PED)
                    local speed = getCarSpeed(car)
                    setCarForwardSpeed(car, speed + 25.0)
                end
            elseif listitem == 2 then
                local found, x, y, z = getTargetBlipCoordinates()
                if found then
                    local groundZ = getGroundZFor3dCoord(x, y, z + 50.0)
                    if isCharInAnyCar(PLAYER_PED) then
                        setCarCoordinates(storeCarCharIsInNoSave(PLAYER_PED), x, y, groundZ + 1.0)
                    else
                        setCharCoordinates(PLAYER_PED, x, y, groundZ + 1.0)
                    end
                    sampAddChatMessage(string.format('{22C55E}[Utility] {FFFFFF}Moved to %.1f, %.1f, %.1f', x, y, groundZ), -1)
                else
                    sampAddChatMessage('{EF4444}[Utility] {FFFFFF}Place a waypoint on the map first.', -1)
                end
            elseif listitem == 3 then
                setTimeOfDay(12, 0)
                forceWeatherNow(1)
                sampAddChatMessage('{22C55E}[Utility] {FFFFFF}Local time set to 12:00 and clear weather.', -1)
            elseif listitem == 4 then
                if isCharInAnyCar(PLAYER_PED) then
                    local car = storeCarCharIsInNoSave(PLAYER_PED)
                    setCarEngineOn(car, true)
                end
            end
        end
    end
end
