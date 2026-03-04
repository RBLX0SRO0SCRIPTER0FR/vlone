
warn('Anti afk running')
game:GetService('Players').LocalPlayer.Idled:connect(function()
    warn('Anti afk ran')
    game:GetService('VirtualUser'):CaptureController()
    game:GetService('VirtualUser'):ClickButton2(Vector2.new())
end)
loadstring(game:HttpGet('https://raw.githubusercontent.com/Marco8642/science/main/ui%20libs2'))():CreateWindow({
    text = 'T ang County',
}):AddToggle('Auto Farm[Trucker]', function(p1)
    getfenv().auto = p1 and true or false

    while getfenv().auto do
        wait()
        pcall(function()
            local _Character = game.Players.LocalPlayer.Character

            if game:GetService('Players').LocalPlayer.PlayerGui.PackagesUI:FindFirstChildOfClass('BillboardGui') then
                local _Parent = game.Players.LocalPlayer.Character.Humanoid.SeatPart.Parent

                _Parent.PrimaryPart = _Parent.Body['#Weight']

                _Parent:PivotTo(game:GetService('Players').LocalPlayer.PlayerGui.PackagesUI:FindFirstChildOfClass('BillboardGui').Adornee.CFrame * CFrame.new(0, 10, -20))
                wait(2)

                local _Text = game:GetService('Players').LocalPlayer.PlayerGui.TruckingJobUI.interaction.title.Text

                if game:GetService('Players').LocalPlayer.PlayerGui.TruckingJobUI.interaction.Visible ~= true or (not string.find(_Text, 'Load') or string.find(_Text, 'Unload')) then
                    if game:GetService('Players').LocalPlayer.PlayerGui.TruckingJobUI.interaction.Visible == true and string.find(_Text, 'Unload') then
                        game:GetService('ReplicatedStorage'):WaitForChild('Packages'):WaitForChild('Shared'):WaitForChild('Network'):WaitForChild('RemoteFunctions'):WaitForChild('ClientCoalRequester'):InvokeServer('UnloadCoal')
                    end
                else
                    game:GetService('ReplicatedStorage'):WaitForChild('Packages'):WaitForChild('Shared'):WaitForChild('Network'):WaitForChild('RemoteFunctions'):WaitForChild('ClientCoalRequester'):InvokeServer('LoadCoal')
                end
            elseif not game:GetService('Players').LocalPlayer.PlayerGui.PackagesUI:FindFirstChildOfClass('BillboardGui') then
                game:GetService('ReplicatedStorage').TeamSwitch:FireServer('Civilian')
                wait(1)
                game:GetService('ReplicatedStorage').TeamSwitch:FireServer('Trucker')
                game:GetService('ReplicatedStorage'):WaitForChild('Packages'):WaitForChild('Shared'):WaitForChild('Network'):WaitForChild('RemoteFunctions'):WaitForChild('ClientRequestCoalTrucks'):InvokeServer()
                wait(1)
                game:GetService('ReplicatedStorage'):WaitForChild('Packages'):WaitForChild('Shared'):WaitForChild('Network'):WaitForChild('RemoteFunctions'):WaitForChild('ClientRequestCoalJob'):InvokeServer(workspace:WaitForChild('TruckingJob'):WaitForChild('Coal'):WaitForChild('routeA'), '2012 Shacman M3000 4X2')
                wait(2)

                repeat
                    task.wait()
                until workspace.SpanwedCars[game.Players.LocalPlayer.Name .. "'s Car"] or getfenv().auto == false
                repeat
                    wait()
                    workspace.SpanwedCars[game.Players.LocalPlayer.Name .. "'s Car"].DriveSeat:Sit(game.Players.LocalPlayer.Character.Humanoid)
                until _Character.Humanoid.SeatPart ~= nil or getfenv().auto == false
            end
        end)
    end
end)
