script_name('Conditionals & If Checks Showcase')
script_author('moonloader-dev')
script_version('1.0.0')

require('lib.moonloader')

local isAndroid = MONET_VERSION ~= nil
local widgets = isAndroid and require('widgets') or nil
local helperEnabled = false

local function canUseInput()
    if isPauseMenuActive() or not isGameWindowForeground() then
        return false
    end
    if sampIsChatInputActive() or sampIsDialogActive() then
        return false
    end
    return true
end

local function inspectPlayerTarget(targetId)
    if not sampIsPlayerConnected(targetId) then
        sampAddChatMessage('{EF4444}[Check] {FFFFFF}Player ID ' .. targetId .. ' is offline.', -1)
        return
    end

    local ok, ped = sampGetCharHandleBySampPlayerId(targetId)
    if not ok or not doesCharExist(ped) then
        sampAddChatMessage('{F59E0B}[Check] {FFFFFF}Player is streamed out.', -1)
        return
    end

    if isCharDead(ped) then
        sampAddChatMessage('{EF4444}[Check] {FFFFFF}Player is dead.', -1)
        return
    end

    local tx, ty, tz = getCharCoordinates(ped)
    local myX, myY, myZ = getCharCoordinates(PLAYER_PED)
    local visible = isLineOfSightClear(myX, myY, myZ + 0.5, tx, ty, tz + 0.5, true, true, false, true, false)

    if isCharInAnyCar(ped) then
        local car = storeCarCharIsInNoSave(ped)
        local speed = doesVehicleExist(car) and getCarSpeed(car) or 0.0
        sampAddChatMessage(string.format('{22C55E}[Check] {FFFFFF}In vehicle (speed: %.1f, visible: %s)', speed, tostring(visible)), -1)
    else
        sampAddChatMessage(string.format('{22C55E}[Check] {FFFFFF}On foot (shooting: %s, visible: %s)', tostring(isCharShooting(ped)), tostring(visible)), -1)
    end
end

function main()
    while not isSampAvailable() do
        wait(100)
    end

    sampRegisterChatCommand('chk', function(arg)
        local id = tonumber(arg)
        if id then
            inspectPlayerTarget(id)
        else
            sampAddChatMessage('Usage: /chk [playerId]', -1)
        end
    end)

    while true do
        wait(0)
        if canUseInput() then
            if isAndroid and widgets and isWidgetPressed(WIDGET_PHONE) then
                helperEnabled = not helperEnabled
                sampAddChatMessage('{38BDF8}[Check] {FFFFFF}Helper: ' .. tostring(helperEnabled), -1)
                wait(300)
            elseif (not isAndroid) and wasKeyPressed(VK_F4) then
                helperEnabled = not helperEnabled
                sampAddChatMessage('{38BDF8}[Check] {FFFFFF}Helper: ' .. tostring(helperEnabled), -1)
            end

            if helperEnabled and isCharInAnyCar(PLAYER_PED) then
                local car = storeCarCharIsInNoSave(PLAYER_PED)
                if doesVehicleExist(car) and isCarUpsidedown(car) then
                    sampAddChatMessage('{F59E0B}[Check] {FFFFFF}Vehicle is upside down!', -1)
                    wait(1500)
                end
            end
        end
    end
end
