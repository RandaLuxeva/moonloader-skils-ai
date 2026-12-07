script_name('MonetLoader Widget Trigger Example')
script_author('moonloader-dev')
script_version('1.0.0')

require('lib.moonloader')
local imgui = require('mimgui')
local encoding = require('encoding')

encoding.default = 'CP1251'
local u8 = encoding.UTF8

local isAndroid = MONET_VERSION ~= nil
local widgets = isAndroid and require('widgets') or nil
local vk = (not isAndroid) and require('vkeys') or nil

local uiOpen = imgui.new.bool(false)

imgui.OnInitialize(function()
    imgui.GetIO().IniFilename = nil
    local dpi = MONET_DPI_SCALE or 1.0
    imgui.GetStyle():ScaleAllSizes(dpi)
end)

imgui.OnFrame(
    function()
        return uiOpen[0]
    end,
    function()
        local dpi = MONET_DPI_SCALE or 1.0
        local sw, sh = getScreenResolution()
        imgui.SetNextWindowPos(imgui.ImVec2(sw / 2, sh / 2), imgui.Cond.FirstUseEver, imgui.ImVec2(0.5, 0.5))
        imgui.SetNextWindowSize(imgui.ImVec2(320 * dpi, 180 * dpi), imgui.Cond.FirstUseEver)

        if imgui.Begin(u8('Quick Mobile Actions'), uiOpen, imgui.WindowFlags.NoCollapse) then
            if imgui.Button(u8('Check Stats (/stats)'), imgui.ImVec2(-1, 42 * dpi)) then
                sampSendChat('/stats')
            end
            if imgui.Button(u8('Close'), imgui.ImVec2(-1, 42 * dpi)) then
                uiOpen[0] = false
            end
            imgui.End()
        end
    end
)

function main()
    while not isSampAvailable() do
        wait(100)
    end

    sampRegisterChatCommand('qmenu', function()
        uiOpen[0] = not uiOpen[0]
    end)

    while true do
        wait(0)
        if not sampIsChatInputActive() and not sampIsDialogActive() then
            if isAndroid and isWidgetPressed(WIDGET_PHONE) then
                uiOpen[0] = not uiOpen[0]
                wait(350)
            elseif (not isAndroid) and wasKeyPressed(vk.VK_F3) then
                uiOpen[0] = not uiOpen[0]
            end
        end
    end
end
