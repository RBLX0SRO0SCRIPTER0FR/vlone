
local _LocalPlayer = game:GetService('Players').LocalPlayer
local u2 = {
    Idle1 = 1149612882,
    Idle2 = 1150842221,
    Walk = 1151231493,
    Run = 1150967949,
    Jump = 1148811837,
    Climb = 1148811837,
    Fall = 1148863382,
    Swim = 1151204998,
    SwimIdle = 1151221899,
}

local function v5(p3)
    task.spawn(function()
        local _Animate = p3:WaitForChild('Animate', 10)

        if _Animate then
            pcall(function()
                if _Animate.idle.Animation1 then
                    _Animate.idle.Animation1.AnimationId = 'rbxassetid://' .. u2.Idle1
                end
                if _Animate.idle.Animation2 then
                    _Animate.idle.Animation2.AnimationId = 'rbxassetid://' .. u2.Idle2
                end
                if _Animate.walk.WalkAnim then
                    _Animate.walk.WalkAnim.AnimationId = 'rbxassetid://' .. u2.Walk
                end
                if _Animate.run.RunAnim then
                    _Animate.run.RunAnim.AnimationId = 'rbxassetid://' .. u2.Run
                end
                if _Animate.jump.JumpAnim then
                    _Animate.jump.JumpAnim.AnimationId = 'rbxassetid://' .. u2.Jump
                end
                if _Animate.climb.ClimbAnim then
                    _Animate.climb.ClimbAnim.AnimationId = 'rbxassetid://' .. u2.Climb
                end
                if _Animate.fall.FallAnim then
                    _Animate.fall.FallAnim.AnimationId = 'rbxassetid://' .. u2.Fall
                end
                if _Animate.swim.Swim then
                    _Animate.swim.Swim.AnimationId = 'rbxassetid://' .. u2.Swim
                end
                if _Animate.swimidle.SwimIdle then
                    _Animate.swimidle.SwimIdle.AnimationId = 'rbxassetid://' .. u2.SwimIdle
                end
            end)
        end
    end)
end

if _LocalPlayer.Character then
    v5(_LocalPlayer.Character)
end

_LocalPlayer.CharacterAdded:Connect(v5)
