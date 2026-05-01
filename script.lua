-- [[ KuroS Elite Hub v6.0 - GitHub Source ]] --

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "KuroS Elite Hub",
   LoadingTitle = "Sistem Yüklendi",
   LoadingSubtitle = "by KuroS",
   ConfigurationSaving = {Enabled = false}
})

-- [ DEĞİŞKENLER ] --
local lp = game.Players.LocalPlayer
local mouse = lp:GetMouse()
local camera = workspace.CurrentCamera
local aimbot_enabled = false
local esp_enabled = false

-- [ ANA SEKMELER ] --
local Main = Window:CreateTab("Savaş", 4483362458)
local PlayerTab = Window:CreateTab("Oyuncu", 4483362458)

-- [ AIMBOT ] --
Main:CreateToggle({
   Name = "Aimbot (Otomatik Nişan)",
   CurrentValue = false,
   Callback = function(Value)
       aimbot_enabled = Value
   end,
})

-- [ ESP ] --
Main:CreateToggle({
   Name = "ESP (Duvardan Görme)",
   CurrentValue = false,
   Callback = function(Value)
       esp_enabled = Value
       while esp_enabled do
           for _, v in pairs(game.Players:GetPlayers()) do
               if v ~= lp and v.Character and not v.Character:FindFirstChild("KuroHighlight") then
                   local hl = Instance.new("Highlight", v.Character)
                   hl.Name = "KuroHighlight"
                   hl.FillColor = Color3.fromRGB(255, 0, 0) -- Kırmızı renk
               end
           end
           task.wait(1)
           if not esp_enabled then
               for _, v in pairs(game.Players:GetPlayers()) do
                   if v.Character and v.Character:FindFirstChild("KuroHighlight") then
                       v.Character.KuroHighlight:Destroy()
                   end
               end
           end
       end
   end,
})

-- [ PLAYER AYARLARI ] --
PlayerTab:CreateSlider({
   Name = "Yürüme Hızı",
   Range = {16, 300},
   Increment = 5,
   CurrentValue = 16,
   Callback = function(Value)
       lp.Character.Humanoid.WalkSpeed = Value
   end,
})

PlayerTab:CreateSlider({
   Name = "Zıplama Gücü",
   Range = {50, 500},
   Increment = 10,
   CurrentValue = 50,
   Callback = function(Value)
       lp.Character.Humanoid.JumpPower = Value
   end,
})

-- [ AIMBOT MOTORU ] --
game:GetService("RunService").RenderStepped:Connect(function()
    if aimbot_enabled then
        local target = nil
        local maxDist = 500 -- Mesafe sınırı
        
        for _, v in pairs(game.Players:GetPlayers()) do
            if v ~= lp and v.Character and v.Character:FindFirstChild("HumanoidRootPart") and v.Character.Humanoid.Health > 0 then
                local pos, onScreen = camera:WorldToScreenPoint(v.Character.HumanoidRootPart.Position)
                if onScreen then
                    local dist = (Vector2.new(mouse.X, mouse.Y) - Vector2.new(pos.X, pos.Y)).Magnitude
                    if dist < maxDist then
                        target = v.Character.HumanoidRootPart
                        maxDist = dist
                    end
                end
            end
        end
        
        if target then
            -- Kamerayı yumuşak bir şekilde hedefe odaklar
            camera.CFrame = camera.CFrame:Lerp(CFrame.new(camera.CFrame.Position, target.Position), 0.15)
        end
    end
end)

Rayfield:Notify({
   Title = "BAŞARILI",
   Content = "KuroS Hub GitHub üzerinden yüklendi!",
   Duration = 5,
   Image = 4483362458,
})
