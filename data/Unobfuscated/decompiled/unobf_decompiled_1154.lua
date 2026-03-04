
if game:GetService('CoreGui'):FindFirstChild('ToraScript') then
    game:GetService('CoreGui').ToraScript:Destroy()
end

local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/liebertsx/Tora-Library/main/src/librarynew', true))()
local _FREEUGCOBBY = v1:CreateWindow('FREE UGC OBBY')

_FREEUGCOBBY:AddToggle({
    text = 'Auto Obby',
    flag = 'toggle',
    state = false,
    callback = function(p3)
        _G.Obby = p3

        print('Obby: ', p3)

        if p3 then
            Obby()
        end
    end,
})

function Obby()
    spawn(function()
        _G.Obby = true

        while _G.Obby do
            wait()
            pcall(function()
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(workspace.Checkpoints[game:GetService('Players').LocalPlayer.data.Current.Value + 1].Position)

                wait(1)
            end)
        end
    end)
end

_FREEUGCOBBY:AddToggle({
    text = 'Auto Bubble',
    flag = 'toggle',
    state = false,
    callback = function(p4)
        _G.Bubble = p4

        print('Bubble: ', p4)

        if p4 then
            Bubble()
        end
    end,
})

function Bubble()
    spawn(function()
        _G.Bubble = true

        while _G.Bubble do
            wait()
            pcall(function()
                game:GetService('Players').LocalPlayer.PlayerGui.PointCircles.Button.Size = UDim2.new(5, 0, 5, 0)

                local _VirtualUser = game:GetService('VirtualUser')

                _VirtualUser:Button1Down(Vector2.new(100000, 100000), workspace.CurrentCamera.CFrame)
                wait(0.1)
                _VirtualUser:Button1Up(Vector2.new(100000, 100000), workspace.CurrentCamera.CFrame)
                wait()
            end)
        end
    end)
end

_FREEUGCOBBY:AddButton({
    text = 'Anti AFK',
    flag = 'button',
    callback = function()
        wait(3)

        local _VirtualUser2 = game:service('VirtualUser')

        game:service('Players').LocalPlayer.Idled:connect(function()
            _VirtualUser2:CaptureController()
            _VirtualUser2:ClickButton2(Vector2.new())
        end)
    end,
})
_FREEUGCOBBY:AddLabel({
    text = 'YouTube: Tora IsMe',
})
v1:Init()
