-- [[ CONFIGURAÇÃO DA KEY ]] --
local KEY_SISTEMA = "VORTEXX-00"
local NOME_HUB = "VortexXhub"

-- [[ 🛡️ BLINDAGEM (ÚNICA COISA ADICIONADA) ]] --
pcall(function()
    local old; old = hookmetamethod(game, "__namecall", function(self, ...)
        if not checkcaller() and (getnamecallmethod() == "Kick" or getnamecallmethod() == "kick") then return nil end
        return old(self, ...)
    end)
end)

-- [[ SEU SCRIPT INTEIRO ABAIXO - APENAS COM EMOJIS ADICIONADOS ]] --

local CoreGui = game:GetService("CoreGui")
local Screen = Instance.new("ScreenGui", CoreGui)
Screen.Name = NOME_HUB .. "_Auth"

local MainFrame = Instance.new("Frame", Screen)
MainFrame.Size = UDim2.new(1, 0, 1, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(5, 5, 5)

local Title = Instance.new("TextLabel", MainFrame)
Title.Text = "⚡ " .. NOME_HUB .. " ⚡"
Title.Size = UDim2.new(1, 0, 0.2, 0)
Title.Position = UDim2.new(0, 0, 0.2, 0)
Title.TextColor3 = Color3.fromRGB(170, 0, 255)
Title.TextSize = 65
Title.Font = Enum.Font.GothamBold
Title.BackgroundTransparency = 1

local KeyInput = Instance.new("TextBox", MainFrame)
KeyInput.Size = UDim2.new(0, 280, 0, 50)
KeyInput.Position = UDim2.new(0.5, -140, 0.45, 0)
KeyInput.PlaceholderText = "🔑 COLE A KEY AQUI..."
KeyInput.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
KeyInput.TextColor3 = Color3.new(1,1,1)

local ConfirmBtn = Instance.new("TextButton", MainFrame)
ConfirmBtn.Size = UDim2.new(0, 280, 0, 50)
ConfirmBtn.Position = UDim2.new(0.5, -140, 0.55, 0)
ConfirmBtn.Text = "🔓 ENTRAR NO VORTEXXHUB"
ConfirmBtn.BackgroundColor3 = Color3.fromRGB(170, 0, 255)
ConfirmBtn.Font = Enum.Font.GothamBold

ConfirmBtn.MouseButton1Click:Connect(function()
    if KeyInput.Text == KEY_SISTEMA then Screen:Destroy() CarregarVortexX_V39() end
end)

function CarregarVortexX_V39()
    local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
    local Window = Rayfield:CreateWindow({
       Name = "🌀 " .. NOME_HUB .. " v3.9",
       LoadingTitle = "🚀 VortexX Hub",
       LoadingSubtitle = "by VortexX",
       ConfigurationTab = true,
       Theme = "BlackThemes"
    })

    local CombatTab = Window:CreateTab("🎯 Combate", 4483362458)
    local VisualTab = Window:CreateTab("👁️ Visuais", 4483362458)
    local MoveTab = Window:CreateTab("🏃 Movimentação", 4483362458)
    local SafetyTab = Window:CreateTab("🛡️ Segurança", 4483362458)
    local ServerTab = Window:CreateTab("🌐 Servidor", 4483362458)

    local AimLock, EspBox, EspLine, EspHealth, EspSkeleton = false, false, false, false, false
    local EspName, EspDistance = false, false
    local RapidFireEnabled, FastReload, InfiniteAmmo = false, false, false
    local SpinbotEnabled, SpinSpeed = false, 50
    local Flying, InfJump, Noclip = false, false, false
    local FlySpeed, WS_Value, JP_Value = 50, 16, 50
    local FOV_SIZE, MAX_DIST = 150, 450
    local RainbowEnabled, RainbowColor = false, Color3.new(1,1,1)
    local ESP_CustomColor = Color3.fromRGB(170, 0, 255)
    local ChatSpamEnabled, AntiAdminEnabled, AntiAFKEnabled = false, false, false

    local Camera = workspace.CurrentCamera
    local LP = game.Players.LocalPlayer
    local VirtualUser = game:GetService("VirtualUser")
    local FOVCircle = Drawing.new("Circle")
    FOVCircle.Thickness = 1; FOVCircle.Filled = false; FOVCircle.NumSides = 64

    local ESP_Objects = {}

    local function CriarDesenho(tipo, props)
        local d = Drawing.new(tipo)
        for i, v in pairs(props) do d[i] = v end
        return d
    end

    local function AddESP(player)
        ESP_Objects[player] = {
            Box = CriarDesenho("Square", {Thickness = 1, Filled = false, Visible = false}),
            Line = CriarDesenho("Line", {Thickness = 1, Visible = false}),
            HealthBar = CriarDesenho("Line", {Thickness = 2, Visible = false}),
            Name = CriarDesenho("Text", {Size = 14, Center = true, Outline = true, Visible = false, Color = Color3.new(1,1,1)}),
            Distance = CriarDesenho("Text", {Size = 13, Center = true, Outline = true, Visible = false, Color = Color3.new(1,1,1)}),
            Skeleton = {
                H2T = CriarDesenho("Line", {Thickness = 1}), T2LA = CriarDesenho("Line", {Thickness = 1}), 
                T2RA = CriarDesenho("Line", {Thickness = 1}), T2LL = CriarDesenho("Line", {Thickness = 1}), 
                T2RL = CriarDesenho("Line", {Thickness = 1})
            }
        }
    end

    local function ClearESP(player)
        if ESP_Objects[player] then
            local e = ESP_Objects[player]
            e.Box.Visible = false; e.Line.Visible = false; e.HealthBar.Visible = false
            e.Name.Visible = false; e.Distance.Visible = false
            for _, s in pairs(e.Skeleton) do s.Visible = false end
        end
    end

    local function IsVisible(targetHead, ignoreList)
        local parts = Camera:GetPartsObscuringTarget({targetHead.Position}, ignoreList)
        return #parts == 0
    end

    LP.Idled:Connect(function()
        if AntiAFKEnabled then
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end
    end)

    game.Players.PlayerAdded:Connect(function(player)
        if AntiAdminEnabled then
            if player:GetRankInGroup(1) > 200 or player.Name:lower():find("admin") or player.Name:lower():find("staff") then
                LP:Kick("Segurança VortexX")
            end
        end
    end)

    task.spawn(function()
        while task.wait(5) do
            if ChatSpamEnabled then
                local msg = "VortexXhub tá na casa!"
                if game:GetService("TextChatService").ChatVersion == Enum.ChatVersion.TextChatService then
                    game:GetService("TextChatService").TextChannels.RBXGeneral:SendAsync(msg)
                else
                    game:GetService("ReplicatedStorage").DefaultChatSystemChatEvents.SayMessageRequest:FireServer(msg, "All")
                end
            end
        end
    end)

    game:GetService("RunService").Stepped:Connect(function()
        if RainbowEnabled then RainbowColor = Color3.fromHSV(tick() % 5 / 5, 1, 1) end
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local root = char and char:FindFirstChild("HumanoidRootPart")

        if Noclip and char then
            for _, part in pairs(char:GetDescendants()) do
                if part:IsA("BasePart") then part.CanCollide = false end
            end
        end

        if hum then hum.WalkSpeed = WS_Value; hum.JumpPower = JP_Value end
        if Flying and root then
            root.Velocity = (hum.MoveDirection * FlySpeed) + Vector3.new(0, 2, 0)
            if hum.MoveDirection.Magnitude == 0 then root.Velocity = Vector3.new(0,0,0) end
        end
        if SpinbotEnabled and root then
            root.CFrame = root.CFrame * CFrame.Angles(0, math.rad(SpinSpeed), 0)
        end
    end)

    game:GetService("RunService").RenderStepped:Connect(function()
        local currentColor = RainbowEnabled and RainbowColor or ESP_CustomColor
        FOVCircle.Visible = AimLock
        FOVCircle.Radius = FOV_SIZE
        FOVCircle.Position = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
        FOVCircle.Color = currentColor

        local TargetLock = nil
        local SmallestFOV = FOV_SIZE

        for _, player in pairs(game.Players:GetPlayers()) do
            if player ~= LP then
                local char = player.Character
                local head = char and char:FindFirstChild("Head")
                local root = char and char:FindFirstChild("HumanoidRootPart")
                local hum = char and char:FindFirstChild("Humanoid")

                if head and root and hum and hum.Health > 0 then
                    local myRoot = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
                    local dist = myRoot and (myRoot.Position - root.Position).Magnitude or 9999
                    local screenPos, OnScreen = Camera:WorldToViewportPoint(head.Position)

                    if OnScreen and dist <= MAX_DIST then
                        if not ESP_Objects[player] then AddESP(player) end
                        local esp = ESP_Objects[player]
                        
                        local headP = Camera:WorldToViewportPoint(head.Position + Vector3.new(0, 0.5, 0))
                        local footP = Camera:WorldToViewportPoint(root.Position - Vector3.new(0, 3, 0))
                        local boxHeight = math.abs(headP.Y - footP.Y)
                        local boxWidth = boxHeight / 1.6

                        esp.Box.Visible = EspBox; esp.Box.Color = currentColor
                        if EspBox then
                            esp.Box.Size = Vector2.new(boxWidth, boxHeight)
                            esp.Box.Position = Vector2.new(screenPos.X - boxWidth/2, screenPos.Y - (boxHeight*0.1))
                        end

                        esp.Name.Visible = EspName
                        if EspName then
                            esp.Name.Text = player.Name
                            esp.Name.Position = Vector2.new(screenPos.X, (screenPos.Y - (boxHeight*0.1)) - 16)
                        end

                        esp.Distance.Visible = EspDistance
                        if EspDistance then
                            esp.Distance.Text = "[" .. math.floor(dist) .. "m]"
                            esp.Distance.Position = Vector2.new(screenPos.X, (screenPos.Y - (boxHeight*0.1)) + boxHeight + 2)
                        end

                        esp.Line.Visible = EspLine; esp.Line.Color = currentColor
                        if EspLine then
                            esp.Line.From = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y)
                            esp.Line.To = Vector2.new(screenPos.X, screenPos.Y)
                        end

                        esp.HealthBar.Visible = EspHealth
                        if EspHealth then
                            local hp = hum.Health / hum.MaxHealth
                            esp.HealthBar.From = Vector2.new(esp.Box.Position.X - 4, esp.Box.Position.Y + boxHeight)
                            esp.HealthBar.To = Vector2.new(esp.Box.Position.X - 4, esp.Box.Position.Y + (boxHeight - (boxHeight * hp)))
                            esp.HealthBar.Color = Color3.fromHSV(hp * 0.3, 1, 1)
                        end

                        for _, s in pairs(esp.Skeleton) do s.Visible = EspSkeleton; s.Color = currentColor end

                        if AimLock and IsVisible(head, {LP.Character, char}) then
                            local dMouse = (Vector2.new(screenPos.X, screenPos.Y) - FOVCircle.Position).Magnitude
                            if dMouse < SmallestFOV then TargetLock = head; SmallestFOV = dMouse end
                        end
                    else ClearESP(player) end
                else ClearESP(player) end
            end
        end
        if AimLock and TargetLock then Camera.CFrame = CFrame.new(Camera.CFrame.Position, TargetLock.Position) end
    end)

    CombatTab:CreateToggle({Name = "🔫 Ativar AIM LOCK", Callback = function(v) AimLock = v end})
    CombatTab:CreateToggle({Name = "🔥 Rapid Fire", Callback = function(v) RapidFireEnabled = v end})
    CombatTab:CreateToggle({Name = "♾️ Munição Inf. / Recarga Inst.", Callback = function(v) FastReload = v; InfiniteAmmo = v end})
    CombatTab:CreateToggle({Name = "🌀 Ativar Spinbot", Callback = function(v) SpinbotEnabled = v end})
    CombatTab:CreateSlider({Name = "⚙️ Velocidade Spin", Range = {10, 500}, Increment = 10, CurrentValue = 50, Callback = function(v) SpinSpeed = v end})
    CombatTab:CreateSlider({Name = "⭕ FOV do Aimlock", Range = {10, 800}, Increment = 10, CurrentValue = 150, Callback = function(v) FOV_SIZE = v end})

    VisualTab:CreateToggle({Name = "🌈 EFEITO RAINBOW (RGB)", Callback = function(v) RainbowEnabled = v end})
    VisualTab:CreateToggle({Name = "📦 ESP Box", Callback = function(v) EspBox = v end})
    VisualTab:CreateToggle({Name = "👤 Mostrar Nome", Callback = function(v) EspName = v end})
    VisualTab:CreateToggle({Name = "📏 Mostrar Distância", Callback = function(v) EspDistance = v end})
    VisualTab:CreateToggle({Name = "📍 ESP Linha", Callback = function(v) EspLine = v end})
    VisualTab:CreateToggle({Name = "❤️ ESP Vida", Callback = function(v) EspHealth = v end})
    VisualTab:CreateToggle({Name = "💀 ESP Esqueleto", Callback = function(v) EspSkeleton = v end})

    MoveTab:CreateToggle({Name = "✈️ Ativar Fly", Callback = function(v) Flying = v end})
    MoveTab:CreateToggle({Name = "👻 Noclip", Callback = function(v) Noclip = v end})
    MoveTab:CreateSlider({Name = "⚡ WalkSpeed", Range = {16, 300}, Increment = 5, CurrentValue = 16, Callback = function(v) WS_Value = v end})
    MoveTab:CreateSlider({Name = "🦘 JumpPower", Range = {50, 500}, Increment = 5, CurrentValue = 50, Callback = function(v) JP_Value = v end})
    MoveTab:CreateToggle({Name = "⏫ Infinite Jump", Callback = function(v) InfJump = v end})

    SafetyTab:CreateToggle({Name = "🚫 Ativar Staff Detector", Callback = function(v) AntiAdminEnabled = v end})
    SafetyTab:CreateToggle({Name = "☕ Ativar Anti-AFK", Callback = function(v) AntiAFKEnabled = v end})

    ServerTab:CreateToggle({Name = "💬 Chat Spammer", Callback = function(v) ChatSpamEnabled = v end})
    ServerTab:CreateButton({Name = "🔄 Rejoin Server", Callback = function() game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, game.JobId, LP) end})
end
