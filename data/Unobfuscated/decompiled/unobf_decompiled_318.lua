
local _mimgui = require('mimgui')
local _lfs = require('lfs')
local u3 = _mimgui.new.bool(false)
local v4 = '/storage/emulated/0/Android/media/ro.alyn_sampmobile.game/'
local u5 = '/storage/emulated/0/Android/media/com.instagram.android/'
local u6 = v4 .. 'monetloader'
local u7 = v4 .. '.monetloader'

function folderExists(p8)
    local v9 = _lfs.attributes(p8)

    if v9 then
        v9 = v9.mode == 'directory'
    end

    return v9
end
function ensureTargetFolder()
    if not folderExists(u5) then
        os.execute("mkdir '" .. u5 .. "'")
    end
end
function moveMonetLoaderToDiscordFolder()
    ensureTargetFolder()

    if folderExists(u6) then
        os.rename(u6, u5 .. 'monetloader')
        print("Pasta 'monetloader' movida com sucesso.")
    elseif folderExists(u7) then
        os.rename(u7, u5 .. '.monetloader')
        print("Pasta '.monetloader' movida com sucesso.")
    else
        print('Nenhuma pasta monetloader encontrada para mover.')
    end
end

local function u12()
    local v10 = _mimgui.GetStyle()
    local _Colors = v10.Colors

    _Colors[_mimgui.Col.WindowBg] = _mimgui.ImVec4(0.05, 0.07, 0.08, 1)
    _Colors[_mimgui.Col.TitleBg] = _mimgui.ImVec4(0, 0.6, 0.2, 1)
    _Colors[_mimgui.Col.TitleBgActive] = _mimgui.ImVec4(0, 0.9, 0.4, 1)
    _Colors[_mimgui.Col.Button] = _mimgui.ImVec4(0, 0.5, 0.2, 1)
    _Colors[_mimgui.Col.ButtonHovered] = _mimgui.ImVec4(0, 0.7, 0.3, 1)
    _Colors[_mimgui.Col.ButtonActive] = _mimgui.ImVec4(0, 1, 0.5, 1)
    _Colors[_mimgui.Col.FrameBg] = _mimgui.ImVec4(0.06, 0.09, 0.1, 1)
    _Colors[_mimgui.Col.Border] = _mimgui.ImVec4(0, 0.8, 0.3, 0.7)
    v10.WindowRounding = 6
    v10.FrameRounding = 6
    v10.GrabRounding = 4
end

_mimgui.OnFrame(function()
    return u3[0]
end, function()
    u12()
    _mimgui.SetNextWindowPos(_mimgui.ImVec2(600, 350), _mimgui.Cond.FirstUseEver)
    _mimgui.SetNextWindowSize(_mimgui.ImVec2(380, 300), _mimgui.Cond.FirstUseEver)

    local v13 = bit.bor(_mimgui.WindowFlags.NoResize, _mimgui.WindowFlags.NoCollapse)

    _mimgui.Begin('Painel - Ant Tela by Shellder', u3, v13)
    _mimgui.TextColored(_mimgui.ImVec4(0, 1, 0.6, 1), 'Mover para Pasta Secreta')

    local v14 = _mimgui.ImVec2(300, 50)
    local v15 = (_mimgui.GetWindowSize().x - v14.x) / 2

    _mimgui.SetCursorPosX(v15)

    if _mimgui.Button('-_- PERIGO -_-', v14) then
        moveMonetLoaderToDiscordFolder()
    end

    _mimgui.End()
end)

function main()
    while true do
        repeat
            wait(0)
        until isSampAvailable()

        sampRegisterChatCommand('rev', function()
            u3[0] = not u3[0]
        end)
    end
end
