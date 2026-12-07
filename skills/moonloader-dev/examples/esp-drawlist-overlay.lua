script_name('Cross-Platform DrawList Overlay Example')
script_author('moonloader-dev')
script_version('1.0.0')

require('lib.moonloader')
local imgui = require('mimgui')

local isAndroid = MONET_VERSION ~= nil
local overlayEnabled = imgui.new.bool(false)

imgui.OnInitialize(function()
    imgui.GetIO().IniFilename = nil
end)

imgui.OnFrame(
    function()
        return overlayEnabled[0]
    end,
    function(player)
        -- Keep game camera and cursor unlocked while drawing HUD/ESP overlay
        player.HideCursor = true
        player.LockPlayer = false

        local dl = imgui.GetBackgroundDrawList()
        local dpi = MONET_DPI_SCALE or 1.0
        local sw, sh = getScreenResolution()

        local px, py, pz = getCharCoordinates(PLAYER_PED)
        local camX, camY, camZ = getActiveCameraCoordinates()

        for _, ped in ipairs(getAllChars()) do
            if ped ~= PLAYER_PED and doesCharExist(ped) and not isCharDead(ped) then
                local tx, ty, tz = getCharCoordinates(ped)
                if isPointOnScreen(tx, ty, tz, 0.5) then
                    local ok, pid = sampGetPlayerIdByCharHandle(ped)
                    if ok then
                        local sx, sy = convert3DCoordsToScreen(tx, ty, tz)
                        local dist = getDistanceBetweenCoords3d(px, py, pz, tx, ty, tz)
                        local obstructed = processLineOfSight(
                            camX, camY, camZ, tx, ty, tz + 0.5,
                            true, false, false, true, false, false, false, false
                        )

                        local color = obstructed and 0xFF4444EF or 0xFF5EEAD4 -- ABGR
                        local nick = sampGetPlayerNickname(pid) or ('ID:' .. pid)
                        local label = string.format('%s [%d] (%.1fm)', nick, pid, dist)

                        dl:AddLine(imgui.ImVec2(sw / 2, sh), imgui.ImVec2(sx, sy), color, 1.5 * dpi)
                        dl:AddCircleFilled(imgui.ImVec2(sx, sy), 4.0 * dpi, color, 12)
                        dl:AddText(imgui.ImVec2(sx + 6 * dpi, sy - 6 * dpi), 0xFFFFFFFF, label)
                    end
                end
            end
        end
    end
)

function main()
    while not isSampAvailable() do
        wait(100)
    end

    sampRegisterChatCommand('esp', function()
        overlayEnabled[0] = not overlayEnabled[0]
        sampAddChatMessage(
            string.format('{38BDF8}[Overlay] {FFFFFF}%s (%s)', overlayEnabled[0] and 'ON' or 'OFF', isAndroid and 'Android' or 'PC'),
            -1
        )
    end)

    wait(-1)
end
