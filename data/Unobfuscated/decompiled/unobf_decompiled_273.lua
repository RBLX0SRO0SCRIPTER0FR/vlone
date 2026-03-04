
local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/AnyaHubsV2/commandsV1/main/srbehr6u5yrteferthyuierthyjui7u6y5trefrgthryu765yetrg.lua'))()

if game.CoreGui:FindFirstChild('Cubix') then
    game.CoreGui:FindFirstChild('Cubix'):Destroy()
end

v1.loadUI()

getgenv().CustomMSG = function(p2, p3, p4)
    local function v10(p5, p6, p7, p8)
        local v9 = TweenInfo.new(p8, Enum.EasingStyle.Linear)

        game:GetService('TweenService'):Create(p5, v9, {
            Position = UDim2.new(p6[1], p6[2], p7[1], p7[2]),
        }):Play()
    end

    local _NFMessage = game.CoreGui.Cubix.NFMessage
    local v12 = _NFMessage.Cln.Nifocation:Clone()
    local _Message = v12.Message
    local _Copy = v12.Button.Copy
    local u15 = p3

    _Message.Text = p2
    v12.Parent = _NFMessage
    v12.Name = p2

    _Copy.MouseButton1Click:Connect(function()
        local v16, v17 = pcall(function()
            setclipboard(u15)
            print('Text copied to clipboard at:', os.time())
        end)

        if not v16 then
            print('setclipboard function not found:', v17)
        end
    end)
    v10(v12, {0.314, 0}, {0.024, 0}, 2)
    task.wait(p4 or 3)
    v10(v12, {0.314, 0}, {
        -1,
        0,
    }, 2)
    task.wait(2)
    v12:Destroy()
end
getgenv().getsenv = newcclosure(function(p18)
    local v19 = next
    local v20, v21 = getreg()

    while true do
        local v22

        v21, v22 = v19(v20, v21)

        if v21 == nil then
            break
        end
        if type(v22) == 'function' and getfenv(v22).script == p18 then
            return getfenv(v22)
        end
    end

    return {script = p18}
end)
getgenv().getmenv = getsenv

print('\n\n\u{2591}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2557}\u{2591}\u{2588}\u{2588}\u{2557}\u{2591}\u{2591}\u{2591}\u{2588}\u{2588}\u{2557}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2557}\u{2591}\u{2588}\u{2588}\u{2557}\u{2588}\u{2588}\u{2557}\u{2591}\u{2591}\u{2588}\u{2588}\u{2557}\u{2003}\u{2003}\u{2588}\u{2588}\u{2557}\u{2591}\u{2591}\u{2591}\u{2588}\u{2588}\u{2557}\u{2591}\u{2591}\u{2588}\u{2588}\u{2588}\u{2557}\u{2591}\u{2591}\u{2591}\u{2591}\u{2591}\u{2591}\u{2591}\u{2588}\u{2588}\u{2557}\u{2588}\u{2588}\u{2557}\u{2588}\u{2588}\u{2557}\n\u{2588}\u{2588}\u{2554}\u{2550}\u{2550}\u{2588}\u{2588}\u{2557}\u{2588}\u{2588}\u{2551}\u{2591}\u{2591}\u{2591}\u{2588}\u{2588}\u{2551}\u{2588}\u{2588}\u{2554}\u{2550}\u{2550}\u{2588}\u{2588}\u{2557}\u{2588}\u{2588}\u{2551}\u{255a}\u{2588}\u{2588}\u{2557}\u{2588}\u{2588}\u{2554}\u{255d}\u{2003}\u{2003}\u{2588}\u{2588}\u{2551}\u{2591}\u{2591}\u{2591}\u{2588}\u{2588}\u{2551}\u{2591}\u{2588}\u{2588}\u{2588}\u{2588}\u{2551}\u{2591}\u{2591}\u{2591}\u{2591}\u{2591}\u{2591}\u{2588}\u{2588}\u{2554}\u{255d}\u{2588}\u{2588}\u{2551}\u{2588}\u{2588}\u{2551}\n\u{2588}\u{2588}\u{2551}\u{2591}\u{2591}\u{255a}\u{2550}\u{255d}\u{2588}\u{2588}\u{2551}\u{2591}\u{2591}\u{2591}\u{2588}\u{2588}\u{2551}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2566}\u{255d}\u{2588}\u{2588}\u{2551}\u{2591}\u{255a}\u{2588}\u{2588}\u{2588}\u{2554}\u{255d}\u{2591}\u{2003}\u{2003}\u{255a}\u{2588}\u{2588}\u{2557}\u{2591}\u{2588}\u{2588}\u{2554}\u{255d}\u{2588}\u{2588}\u{2554}\u{2588}\u{2588}\u{2551}\u{2591}\u{2591}\u{2591}\u{2591}\u{2591}\u{2588}\u{2588}\u{2554}\u{255d}\u{2591}\u{2588}\u{2588}\u{2551}\u{2588}\u{2588}\u{2551}\n\u{2588}\u{2588}\u{2551}\u{2591}\u{2591}\u{2588}\u{2588}\u{2557}\u{2588}\u{2588}\u{2551}\u{2591}\u{2591}\u{2591}\u{2588}\u{2588}\u{2551}\u{2588}\u{2588}\u{2554}\u{2550}\u{2550}\u{2588}\u{2588}\u{2557}\u{2588}\u{2588}\u{2551}\u{2591}\u{2588}\u{2588}\u{2554}\u{2588}\u{2588}\u{2557}\u{2591}\u{2003}\u{2003}\u{2591}\u{255a}\u{2588}\u{2588}\u{2588}\u{2588}\u{2554}\u{255d}\u{2591}\u{255a}\u{2550}\u{255d}\u{2588}\u{2588}\u{2551}\u{2591}\u{2591}\u{2591}\u{2591}\u{2591}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2551}\u{255a}\u{2550}\u{255d}\n\u{255a}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2554}\u{255d}\u{255a}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2554}\u{255d}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2566}\u{255d}\u{2588}\u{2588}\u{2551}\u{2588}\u{2588}\u{2554}\u{255d}\u{255a}\u{2588}\u{2588}\u{2557}\u{2003}\u{2003}\u{2591}\u{2591}\u{255a}\u{2588}\u{2588}\u{2554}\u{255d}\u{2591}\u{2591}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2557}\u{2588}\u{2588}\u{2557}\u{255a}\u{2550}\u{2550}\u{2550}\u{2550}\u{2588}\u{2588}\u{2551}\u{2588}\u{2588}\u{2557}\n\u{2591}\u{255a}\u{2550}\u{2550}\u{2550}\u{2550}\u{255d}\u{2591}\u{2591}\u{255a}\u{2550}\u{2550}\u{2550}\u{2550}\u{2550}\u{255d}\u{2591}\u{255a}\u{2550}\u{2550}\u{2550}\u{2550}\u{2550}\u{255d}\u{2591}\u{255a}\u{2550}\u{255d}\u{255a}\u{2550}\u{255d}\u{2591}\u{2591}\u{255a}\u{2550}\u{255d}\u{2003}\u{2003}\u{2591}\u{2591}\u{2591}\u{255a}\u{2550}\u{255d}\u{2591}\u{2591}\u{2591}\u{255a}\u{2550}\u{2550}\u{2550}\u{2550}\u{2550}\u{2550}\u{255d}\u{255a}\u{2550}\u{255d}\u{2591}\u{2591}\u{2591}\u{2591}\u{2591}\u{255a}\u{2550}\u{255d}\u{255a}\u{2550}\u{255d}\n\n       //UI Designers: Anya_DEV & B10\n     //Thx For Using Cubix V1.4\n--')
