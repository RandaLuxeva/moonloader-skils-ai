script_name('Cross-Platform Menu Example')
script_author('moonloader-dev')
script_version('1.1.0')

require('lib.moonloader')
local imgui = require('mimgui')
local ffi = require('ffi')
local inicfg = require('inicfg')
local encoding = require('encoding')

encoding.default = 'CP1251'
local u8 = encoding.UTF8

local isAndroid = MONET_VERSION ~= nil
local widgets = isAndroid and require('widgets') or nil
local vk = (not isAndroid) and require('vkeys') or nil

local CONFIG_NAME = 'crossplatform_menu.ini'
local cfg = inicfg.load({
    settings = {
        enabled = false,
        intervalMs = 1000,
        statusText = 'Ready'
    }
}, CONFIG_NAME)
inicfg.save(cfg, CONFIG_NAME)

local new = imgui.new
local ui = {
    open = new.bool(false),
    enabled = new.bool(cfg.settings.enabled),
    intervalMs = new.int(cfg.settings.intervalMs),
    statusText = new.char[128](u8(cfg.settings.statusText))
}

imgui.OnInitialize(function()
    imgui.GetIO().IniFilename = nil
    local dpi = MONET_DPI_SCALE or 1.0
    imgui.GetStyle():ScaleAllSizes(dpi)
end)

imgui.OnFrame(
    function()
        return ui.open[0]
    end,
    function()
        local dpi = MONET_DPI_SCALE or 1.0
        local sw, sh = getScreenResolution()
        imgui.SetNextWindowPos(imgui.ImVec2(sw / 2, sh / 2), imgui.Cond.FirstUseEver, imgui.ImVec2(0.5, 0.5))
        imgui.SetNextWindowSize(imgui.ImVec2(360 * dpi, 240 * dpi), imgui.Cond.FirstUseEver)

        if imgui.Begin(u8('Cross-Platform Menu'), ui.open, imgui.WindowFlags.NoCollapse) then
            imgui.Text(u8(isAndroid and ('Android MonetLoader ' .. tostring(MONET_VERSION)) or 'PC MoonLoader'))
            imgui.Separator()

            imgui.Checkbox(u8('Enable Helper'), ui.enabled)
            imgui.SliderInt(u8('Interval (ms)'), ui.intervalMs, 250, 5000)
            imgui.InputText(u8('Status Text'), ui.statusText, ffi.sizeof(ui.statusText))

            if imgui.Button(u8('Save Settings'), imgui.ImVec2(-1, 38 * dpi)) then
                cfg.settings.enabled = ui.enabled[0]
                cfg.settings.intervalMs = ui.intervalMs[0]
                cfg.settings.statusText = u8:decode(ffi.string(ui.statusText))
                inicfg.save(cfg, CONFIG_NAME)
                sampAddChatMessage('{38BDF8}[Menu] {FFFFFF}Settings saved.', -1)
            end

            imgui.End()
        end
    end
)

local function isTypingInGame()
    if sampIsChatInputActive() or sampIsDialogActive() then
        return true
    end
    return isSampfuncsConsoleActive and isSampfuncsConsoleActive() or false
end

function main()
    while not isSampAvailable() do
        wait(100)
    end

    sampRegisterChatCommand('cmenu', function()
        ui.open[0] = not ui.open[0]
    end)

    sampAddChatMessage('{38BDF8}[Menu] {FFFFFF}Loaded. Use /cmenu' .. (isAndroid and ' or touch phone.' or ' or press F2.'), -1)

    while true do
        wait(0)
        if not isTypingInGame() then
            if isAndroid and widgets and isWidgetPressed(WIDGET_PHONE) then
                ui.open[0] = not ui.open[0]
                wait(350)
            elseif (not isAndroid) and wasKeyPressed(vk.VK_F2) then
                ui.open[0] = not ui.open[0]
            end
        end
    end
end
