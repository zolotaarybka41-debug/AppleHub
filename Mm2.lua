-- APPLE HUB MM2 - PROFESSIONAL
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
local Main = Instance.new("Frame", ScreenGui)
Main.Size, Main.Position = UDim2.new(0, 260, 0, 360), UDim2.new(0.5, -130, 0.5, -180)
Main.BackgroundColor3 = Color3.fromRGB(240, 255, 240) -- Бело-салатовый фон
Main.Active, Main.Draggable = true, true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)

local Title = Instance.new("TextLabel", Main)
Title.Size = UDim2.new(1, 0, 0, 50)
Title.BackgroundTransparency = 1
Title.Text = "AppleHub"
Title.TextColor3 = Color3.fromRGB(50, 205, 50) -- Салатовый
Title.Font = Enum.Font.GothamBold
Title.TextSize = 22
Title.Parent = Main

local function createBtn(text)
    local btn = Instance.new("TextButton", Main)
    btn.Size = UDim2.new(0, 230, 0, 40)
    btn.Position = UDim2.new(0, 15, 0, 55 + (#Main:GetChildren() - 3) * 45)
    btn.BackgroundColor3 = Color3.fromRGB(50, 205, 50) -- Салатовые функции
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.Text = text
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
    btn.Parent = Main
    return btn
end

local lp = game.Players.LocalPlayer
local status = Instance.new("TextLabel", Main)
status.Size, status.Position = UDim2.new(1, 0, 0, 30), UDim2.new(0, 0, 0, 320)
status.BackgroundTransparency = 1
status.TextColor3 = Color3.fromRGB(50, 205, 50)
status.Text = "Coins: 0 | Status: Idle"

-- ФУНКЦИИ
_G.Speed = 25
_G.Farm = false
_G.Fling = true
_G.AFK = true

local FarmBtn = createBtn("Auto-Farm: OFF")
local SpeedSlider = createBtn("Speed: 25 (20-30)")

-- ЛОГИКА ПОИСКА И ФАРМА
FarmBtn.MouseButton1Click:Connect(function()
    _G.Farm = not _G.Farm
    FarmBtn.Text = _G.Farm and "Auto-Farm: ON" or "Auto-Farm: OFF"
    while _G.Farm do
        task.wait(0.1)
        local container = workspace:FindFirstChild("CoinContainer", true)
        if container then
            local coins = container:GetChildren()
            for _, coin in pairs(coins) do
                if _G.Farm and coin:IsA("BasePart") then
                    lp.Character.HumanoidRootPart.CFrame = coin.CFrame - Vector3.new(0, 8, 0)
                    status.Text = "Coins: "..(lp.leaderstats.Coins.Value).." | Status: Farming"
                end
            end
        end
        if lp.leaderstats.Coins.Value >= 40 then lp.Character:BreakJoints() end
    end
end)

-- СКОРОСТЬ
SpeedSlider.MouseButton1Click:Connect(function()
    _G.Speed = _G.Speed + 5
    if _G.Speed > 30 then _G.Speed = 20 end
    lp.Character.Humanoid.WalkSpeed = _G.Speed
    SpeedSlider.Text = "Speed: ".._G.Speed.." (20-30)"
end)

-- ANTI-AFK И FLING
lp.Idled:Connect(function() game:GetService("VirtualUser"):Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame) end)
task.spawn(function()
    while true do
        if _G.Fling then
            for _, p in pairs(game.Players:GetPlayers()) do
                if p ~= lp and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                    p.Character.HumanoidRootPart.CanCollide = false
                end
            end
        end
        task.wait(1)
    end
end)
