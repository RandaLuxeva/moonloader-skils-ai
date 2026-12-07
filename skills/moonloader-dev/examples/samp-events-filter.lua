script_name('SAMP Events Filter Example')
script_author('moonloader-dev')
script_version('1.0.0')

require('lib.moonloader')
local sampev = require('samp.events')

local filterEnabled = true

function sampev.onServerMessage(color, text)
    if filterEnabled and text:find('Advertisement:') then
        return false
    end
end

function sampev.onSendCommand(command)
    if command == '/hi' then
        return {'/hello'}
    end
end

function sampev.onShowDialog(dialogId, style, title, button1, button2, text)
    if title:find('News') then
        lua_thread.create(function(id)
            wait(250)
            sampSendDialogResponse(id, 1, 0, '')
        end, dialogId)
        return false
    end
end

function main()
    while not isSampAvailable() do
        wait(100)
    end

    sampRegisterChatCommand('adfilter', function()
        filterEnabled = not filterEnabled
        sampAddChatMessage(
            string.format('{38BDF8}[Filter] {FFFFFF}Ad filter is now %s.', filterEnabled and 'ON' or 'OFF'),
            -1
        )
    end)

    sampAddChatMessage('{38BDF8}[Filter] {FFFFFF}Loaded. Toggle with /adfilter.', -1)
    wait(-1)
end
