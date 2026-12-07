script_name('RakNet BitStream, Sync & Packet 220 CEF Example')
script_author('moonloader-dev')
script_version('1.0.0')

require('lib.moonloader')
local sampev = require('samp.events')

local logSync = false
local logCef = false

-- 1. High-level SAMP.Lua sync interception
function sampev.onBulletSync(playerId, data)
    if logSync then
        print(string.format('[BulletSync] Player=%d Weapon=%d TargetType=%d TargetID=%d',
            playerId, data.weaponId, data.targetType, data.targetId))
    end
end

function sampev.onSendPlayerSync(data)
    if logSync and data.keys.aim == 1 then
        print(string.format('[SendPlayerSync] Aiming at (%.2f, %.2f, %.2f)',
            data.position.x, data.position.y, data.position.z))
    end
end

-- 2. Low-level RakNet Packet 220 (CEF) sniffer
function onReceivePacket(id, bs)
    if id == 220 and logCef then
        local savedOffset = raknetBitStreamGetReadOffset(bs)
        raknetBitStreamIgnoreBits(bs, 8) -- Packet ID (220)
        local subType = raknetBitStreamReadInt8(bs)

        if subType == 17 then
            raknetBitStreamIgnoreBits(bs, 32)
            local len = raknetBitStreamReadInt16(bs)
            local encoded = raknetBitStreamReadInt8(bs)
            if len > 0 and len < 65535 then
                local payload
                if encoded ~= 0 and raknetBitStreamDecodeString then
                    payload = raknetBitStreamDecodeString(bs, len + encoded)
                else
                    payload = raknetBitStreamReadString(bs, len)
                end
                if payload then
                    print('[CEF Packet 220]: ' .. payload)
                end
            end
        end

        raknetBitStreamSetReadOffset(bs, savedOffset)
    end
end

function main()
    while not isSampAvailable() do
        wait(100)
    end

    sampRegisterChatCommand('logsynctest', function()
        logSync = not logSync
        sampAddChatMessage('{38BDF8}[RakNet] {FFFFFF}Sync logging: ' .. tostring(logSync), -1)
    end)

    sampRegisterChatCommand('logceftest', function()
        logCef = not logCef
        sampAddChatMessage('{38BDF8}[RakNet] {FFFFFF}CEF 220 logging: ' .. tostring(logCef), -1)
    end)

    wait(-1)
end
