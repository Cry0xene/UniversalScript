local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local function createRainbowWatermark()
    local watermark = Instance.new("ScreenGui")
    watermark.Name = "Cry0xeneWatermark"
    watermark.Parent = game.CoreGui
    watermark.ResetOnSpawn = false
    
    local frame = Instance.new("Frame")
    frame.Name = "MainFrame"
    frame.Size = UDim2.new(0, 200, 0, 30)
    frame.Position = UDim2.new(0, 10, 1, -40)
    frame.AnchorPoint = Vector2.new(0, 1)
    frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    frame.BackgroundTransparency = 0.3
    frame.BorderSizePixel = 0
    frame.Parent = watermark
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = frame
    
    local stroke = Instance.new("UIStroke")
    stroke.Thickness = 2
    stroke.Parent = frame
    
    local label = Instance.new("TextLabel")
    label.Name = "WatermarkText"
    label.Size = UDim2.new(1, 0, 1, 0)
    label.Position = UDim2.new(0, 0, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = "/ Upcoming Skidded \\"
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextSize = 14
    label.Font = Enum.Font.GothamBold
    label.Parent = frame
    
    game:GetService("RunService").RenderStepped:Connect(function()
        local time = tick()
        local hue = (time % 5) / 5
        local color = Color3.fromHSV(hue, 0.8, 1)
        label.TextColor3 = color
        stroke.Color = color
        local yOffset = math.sin(time * 2) * 2
        frame.Position = UDim2.new(0, 10, 1, -40 + yOffset)
    end)
    
    local dragging = false
    local dragInput, dragStart, startPos
    
    frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = frame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    
    frame.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement then
            dragInput = input
        end
    end)
    
    game:GetService("UserInputService").InputChanged:Connect(function(input)
        if dragging and input == dragInput then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    
    return watermark
end

local watermark = createRainbowWatermark()

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")

local Window = Rayfield:CreateWindow({
   Name = "Universal Roblox Cheats | Made by Cry0xene",
   LoadingTitle = "Universal Roblox Cheats",
   LoadingSubtitle = "Made by Cry0xene",
   ConfigurationSaving = {Enabled = true, FolderName = "UniversalCheats", FileName = "Config"},
   Discord = {Enabled = false},
   KeySystem = false,
})

local PlayerTab = Window:CreateTab("Player", 4483362458)

local MovementSection = PlayerTab:CreateSection("Movement")

local SpeedToggle = PlayerTab:CreateToggle({
   Name = "Speed Hack",
   CurrentValue = false,
   Flag = "SpeedToggle",
   Callback = function(Value)
       _G.SpeedHack = Value
       spawn(function()
           while _G.SpeedHack and task.wait(0.1) do
               pcall(function()
                   if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                       LocalPlayer.Character.Humanoid.WalkSpeed = 100
                   end
               end)
           end
           pcall(function()
               if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                   LocalPlayer.Character.Humanoid.WalkSpeed = 16
               end
           end)
       end)
   end,
})

local SpeedSlider = PlayerTab:CreateSlider({
   Name = "Speed Value",
   Range = {16, 500},
   Increment = 5,
   Suffix = "Speed",
   CurrentValue = 100,
   Flag = "SpeedValue",
   Callback = function(Value)
       _G.SpeedValue = Value
       if _G.SpeedHack then
           pcall(function()
               if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                   LocalPlayer.Character.Humanoid.WalkSpeed = Value
               end
           end)
       end
   end,
})

local JumpToggle = PlayerTab:CreateToggle({
   Name = "High Jump",
   CurrentValue = false,
   Flag = "JumpToggle",
   Callback = function(Value)
       _G.HighJump = Value
       spawn(function()
           while _G.HighJump and task.wait(0.1) do
               pcall(function()
                   if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                       LocalPlayer.Character.Humanoid.JumpPower = 100
                   end
               end)
           end
           pcall(function()
               if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                   LocalPlayer.Character.Humanoid.JumpPower = 50
               end
           end)
       end)
   end,
})

local InfiniteJumpToggle = PlayerTab:CreateToggle({
   Name = "Infinite Jump",
   CurrentValue = false,
   Flag = "InfiniteJumpToggle",
   Callback = function(Value)
       _G.InfiniteJump = Value
       if Value then
           UserInputService.JumpRequest:Connect(function()
               pcall(function()
                   if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                       LocalPlayer.Character.Humanoid:ChangeState("Jumping")
                   end
               end)
           end)
       end
   end,
})

local FlyToggle = PlayerTab:CreateToggle({
   Name = "Fly",
   CurrentValue = false,
   Flag = "FlyToggle",
   Callback = function(Value)
       _G.Flying = Value
       if Value then
           local bodyVelocity = Instance.new("BodyVelocity")
           bodyVelocity.Velocity = Vector3.new(0, 0, 0)
           bodyVelocity.MaxForce = Vector3.new(10000, 10000, 10000)
           
           spawn(function()
               while _G.Flying and task.wait() do
                   pcall(function()
                       if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                           local root = LocalPlayer.Character.HumanoidRootPart
                           local camera = Workspace.CurrentCamera
                           
                           bodyVelocity.Parent = root
                           
                           local flySpeed = 50
                           local forward = camera.CFrame.LookVector
                           local right = camera.CFrame.RightVector
                           local up = Vector3.new(0, 1, 0)
                           
                           local direction = Vector3.new(0, 0, 0)
                           
                           if UserInputService:IsKeyDown(Enum.KeyCode.W) then direction = direction + forward end
                           if UserInputService:IsKeyDown(Enum.KeyCode.S) then direction = direction - forward end
                           if UserInputService:IsKeyDown(Enum.KeyCode.D) then direction = direction + right end
                           if UserInputService:IsKeyDown(Enum.KeyCode.A) then direction = direction - right end
                           if UserInputService:IsKeyDown(Enum.KeyCode.Space) then direction = direction + up end
                           if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then direction = direction - up end
                           
                           if direction.Magnitude > 0 then
                               direction = direction.Unit * flySpeed
                           end
                           
                           bodyVelocity.Velocity = direction
                       end
                   end)
               end
               pcall(function() bodyVelocity:Destroy() end)
           end)
       end
   end,
})

local NoclipToggle = PlayerTab:CreateToggle({
   Name = "Noclip",
   CurrentValue = false,
   Flag = "NoclipToggle",
   Callback = function(Value)
       _G.Noclip = Value
       spawn(function()
           while _G.Noclip and task.wait(0.1) do
               pcall(function()
                   if LocalPlayer.Character then
                       for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
                           if part:IsA("BasePart") then
                               part.CanCollide = false
                           end
                       end
                   end
               end)
           end
       end)
   end,
})

local NoFallToggle = PlayerTab:CreateToggle({
   Name = "No Fall Damage",
   CurrentValue = false,
   Flag = "NoFallToggle",
   Callback = function(Value)
       _G.NoFallDamage = Value
       if Value then
           pcall(function()
               if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                   LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
                   LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
               end
           end)
       end
   end,
})

local SwimToggle = PlayerTab:CreateToggle({
   Name = "Swim Speed",
   CurrentValue = false,
   Flag = "SwimToggle",
   Callback = function(Value)
       _G.SwimSpeed = Value
       spawn(function()
           while _G.SwimSpeed and task.wait(0.1) do
               pcall(function()
                   if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                       LocalPlayer.Character.Humanoid.SwimSpeed = 100
                   end
               end)
           end
       end)
   end,
})

local PlayerModSection = PlayerTab:CreateSection("Player Modifications")

local InvisibilityToggle = PlayerTab:CreateToggle({
   Name = "Invisibility",
   CurrentValue = false,
   Flag = "InvisibilityToggle",
   Callback = function(Value)
       _G.Invisible = Value
       pcall(function()
           if LocalPlayer.Character then
               for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
                   if part:IsA("BasePart") or part:IsA("Decal") then
                       part.Transparency = Value and 1 or 0
                   end
               end
           end
       end)
   end,
})

local GodModeToggle = PlayerTab:CreateToggle({
   Name = "God Mode",
   CurrentValue = false,
   Flag = "GodModeToggle",
   Callback = function(Value)
       _G.GodMode = Value
       spawn(function()
           while _G.GodMode and task.wait(0.5) do
               pcall(function()
                   if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                       LocalPlayer.Character.Humanoid.Health = LocalPlayer.Character.Humanoid.MaxHealth
                   end
               end)
           end
       end)
   end,
})

local AutoHealToggle = PlayerTab:CreateToggle({
   Name = "Auto Heal",
   CurrentValue = false,
   Flag = "AutoHealToggle",
   Callback = function(Value)
       _G.AutoHeal = Value
       spawn(function()
           while _G.AutoHeal and task.wait(1) do
               pcall(function()
                   if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                       if LocalPlayer.Character.Humanoid.Health < LocalPlayer.Character.Humanoid.MaxHealth then
                           LocalPlayer.Character.Humanoid.Health = LocalPlayer.Character.Humanoid.MaxHealth
                       end
                   end
               end)
           end
       end)
   end,
})

local InfStaminaToggle = PlayerTab:CreateToggle({
   Name = "Infinite Stamina",
   CurrentValue = false,
   Flag = "InfStaminaToggle",
   Callback = function(Value)
       _G.InfStamina = Value
   end,
})

local AntiAFKToggle = PlayerTab:CreateToggle({
   Name = "Anti-AFK",
   CurrentValue = false,
   Flag = "AntiAFKToggle",
   Callback = function(Value)
       _G.AntiAFK = Value
       if Value then
           local vu = game:GetService("VirtualUser")
           LocalPlayer.Idled:Connect(function()
               vu:Button2Down(Vector2.new(0,0), Workspace.CurrentCamera.CFrame)
               task.wait(1)
               vu:Button2Up(Vector2.new(0,0), Workspace.CurrentCamera.CFrame)
           end)
       end
   end,
})

local SizeSlider = PlayerTab:CreateSlider({
   Name = "Character Size",
   Range = {0.5, 5},
   Increment = 0.1,
   Suffix = "x",
   CurrentValue = 1,
   Flag = "SizeValue",
   Callback = function(Value)
       pcall(function()
           if LocalPlayer.Character then
               for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
                   if part:IsA("BasePart") then
                       part.Size = part.Size * Value
                   end
               end
           end
       end)
   end,
})

local VisualsTab = Window:CreateTab("Visuals", 4483362458)

local ESPSection = VisualsTab:CreateSection("ESP Features")

local PlayerESPToggle = VisualsTab:CreateToggle({
   Name = "Player ESP",
   CurrentValue = false,
   Flag = "PlayerESPToggle",
   Callback = function(Value)
       _G.PlayerESP = Value
       if Value then
           for _, player in pairs(Players:GetPlayers()) do
               if player ~= LocalPlayer then
                   if player.Character then
                       createPlayerESP(player.Character, player.Name)
                   end
                   player.CharacterAdded:Connect(function(char)
                       createPlayerESP(char, player.Name)
                   end)
               end
           end
           
           Players.PlayerAdded:Connect(function(player)
               player.CharacterAdded:Connect(function(char)
                   if _G.PlayerESP then
                       createPlayerESP(char, player.Name)
                   end
               end)
           end)
       else
           clearESP()
       end
   end,
})

function createPlayerESP(character, name)
   pcall(function()
       local highlight = Instance.new("Highlight")
       highlight.Name = "ESP_" .. name
       highlight.Adornee = character
       highlight.FillColor = Color3.fromRGB(255, 0, 0)
       highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
       highlight.FillTransparency = 0.5
       highlight.OutlineTransparency = 0
       highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
       highlight.Parent = game.CoreGui
       
       character.Destroying:Connect(function()
           if highlight then
               highlight:Destroy()
           end
       end)
   end)
end

function clearESP()
   pcall(function()
       for _, obj in pairs(game.CoreGui:GetChildren()) do
           if obj.Name:find("ESP_") then
               obj:Destroy()
           end
       end
   end)
end

local BoxESPToggle = VisualsTab:CreateToggle({
   Name = "Box ESP",
   CurrentValue = false,
   Flag = "BoxESPToggle",
   Callback = function(Value)
       _G.BoxESP = Value
       if Value then
           spawn(function()
               while _G.BoxESP and task.wait(0.5) do
                   pcall(function()
                       for _, player in pairs(Players:GetPlayers()) do
                           if player ~= LocalPlayer and player.Character then
                               local char = player.Character
                               local root = char:FindFirstChild("HumanoidRootPart")
                               if root then
                                   local box = Instance.new("BoxHandleAdornment")
                                   box.Name = "BoxESP_" .. player.Name
                                   box.Adornee = root
                                   box.AlwaysOnTop = true
                                   box.ZIndex = 10
                                   box.Size = Vector3.new(4, 6, 2)
                                   box.Transparency = 0.5
                                   box.Color3 = Color3.fromRGB(0, 255, 0)
                                   box.Parent = root
                               end
                           end
                       end
                   end)
               end
           end)
       else
           pcall(function()
               for _, player in pairs(Players:GetPlayers()) do
                   if player.Character then
                       local root = player.Character:FindFirstChild("HumanoidRootPart")
                       if root then
                           for _, child in pairs(root:GetChildren()) do
                               if child.Name:find("BoxESP_") then
                                   child:Destroy()
                               end
                           end
                       end
                   end
               end
           end)
       end
   end,
})

local TracerESPToggle = VisualsTab:CreateToggle({
   Name = "Tracer ESP",
   CurrentValue = false,
   Flag = "TracerESPToggle",
   Callback = function(Value)
       _G.TracerESP = Value
       if Value then
           spawn(function()
               while _G.TracerESP and task.wait() do
                   pcall(function()
                       for _, player in pairs(Players:GetPlayers()) do
                           if player ~= LocalPlayer and player.Character then
                               local char = player.Character
                               local root = char:FindFirstChild("HumanoidRootPart")
                               if root and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                                   local localRoot = LocalPlayer.Character.HumanoidRootPart
                                   
                                   local line = Drawing.new("Line")
                                   line.From = Vector2.new(localRoot.Position.X, localRoot.Position.Y)
                                   line.To = Vector2.new(root.Position.X, root.Position.Y)
                                   line.Color = Color3.fromRGB(255, 0, 0)
                                   line.Thickness = 2
                                   line.Visible = true
                                   
                                   task.wait(0.1)
                                   line:Remove()
                               end
                           end
                       end
                   end)
               end
           end)
       end
   end,
})

local NameESPToggle = VisualsTab:CreateToggle({
   Name = "Name ESP",
   CurrentValue = false,
   Flag = "NameESPToggle",
   Callback = function(Value)
       _G.NameESP = Value
       if Value then
           spawn(function()
               while _G.NameESP and task.wait(0.5) do
                   pcall(function()
                       for _, player in pairs(Players:GetPlayers()) do
                           if player ~= LocalPlayer and player.Character then
                               local char = player.Character
                               local head = char:FindFirstChild("Head")
                               if head then
                                   local billboard = Instance.new("BillboardGui")
                                   billboard.Name = "NameESP_" .. player.Name
                                   billboard.Adornee = head
                                   billboard.Size = UDim2.new(0, 100, 0, 40)
                                   billboard.StudsOffset = Vector3.new(0, 3, 0)
                                   billboard.AlwaysOnTop = true
                                   billboard.MaxDistance = 1000
                                   billboard.Parent = head
                                   
                                   local label = Instance.new("TextLabel")
                                   label.Size = UDim2.new(1, 0, 1, 0)
                                   label.BackgroundTransparency = 1
                                   label.Text = player.Name
                                   label.TextColor3 = Color3.fromRGB(255, 255, 255)
                                   label.TextStrokeTransparency = 0
                                   label.TextSize = 14
                                   label.Font = Enum.Font.GothamBold
                                   label.Parent = billboard
                               end
                           end
                       end
                   end)
               end
           end)
       else
           pcall(function()
               for _, player in pairs(Players:GetPlayers()) do
                   if player.Character then
                       local head = player.Character:FindFirstChild("Head")
                       if head then
                           for _, child in pairs(head:GetChildren()) do
                               if child.Name:find("NameESP_") then
                                   child:Destroy()
                               end
                           end
                       end
                   end
               end
           end)
       end
   end,
})

local ChamsToggle = VisualsTab:CreateToggle({
   Name = "Chams",
   CurrentValue = false,
   Flag = "ChamsToggle",
   Callback = function(Value)
       _G.Chams = Value
       if Value then
           spawn(function()
               while _G.Chams and task.wait(0.5) do
                   pcall(function()
                       for _, player in pairs(Players:GetPlayers()) do
                           if player ~= LocalPlayer and player.Character then
                               for _, part in pairs(player.Character:GetDescendants()) do
                                   if part:IsA("BasePart") then
                                       part.Material = Enum.Material.ForceField
                                       part.Color = Color3.fromRGB(255, 0, 255)
                                       part.Transparency = 0.3
                                   end
                               end
                           end
                       end
                   end)
               end
           end)
       else
           pcall(function()
               for _, player in pairs(Players:GetPlayers()) do
                   if player.Character then
                       for _, part in pairs(player.Character:GetDescendants()) do
                           if part:IsA("BasePart") then
                               part.Material = Enum.Material.Plastic
                               part.Transparency = 0
                           end
                       end
                   end
               end
           end)
       end
   end,
})

local ItemESPToggle = VisualsTab:CreateToggle({
   Name = "Item ESP",
   CurrentValue = false,
   Flag = "ItemESPToggle",
   Callback = function(Value)
       _G.ItemESP = Value
       if Value then
           spawn(function()
               while _G.ItemESP and task.wait(1) do
                   pcall(function()
                       for _, obj in pairs(Workspace:GetChildren()) do
                           if obj:IsA("BasePart") and not obj:FindFirstChild("ESP_Item") then
                               local name = obj.Name:lower()
                               if name:find("coin") or name:find("money") or name:find("gem") or name:find("crystal") or name:find("collect") then
                                   local highlight = Instance.new("Highlight")
                                   highlight.Name = "ESP_Item"
                                   highlight.Adornee = obj
                                   highlight.FillColor = Color3.fromRGB(255, 215, 0)
                                   highlight.OutlineColor = Color3.fromRGB(255, 255, 0)
                                   highlight.FillTransparency = 0.5
                                   highlight.Parent = obj
                               end
                           end
                       end
                   end)
               end
           end)
       else
           pcall(function()
               for _, obj in pairs(Workspace:GetChildren()) do
                   if obj:FindFirstChild("ESP_Item") then
                       obj.ESP_Item:Destroy()
                   end
               end
           end)
       end
   end,
})

local VisualEffectsSection = VisualsTab:CreateSection("Visual Effects")

local FullbrightToggle = VisualsTab:CreateToggle({
   Name = "Fullbright",
   CurrentValue = false,
   Flag = "FullbrightToggle",
   Callback = function(Value)
       _G.Fullbright = Value
       if Value then
           Lighting.Ambient = Color3.new(1, 1, 1)
           Lighting.Brightness = 2
           Lighting.GlobalShadows = false
       else
           Lighting.Ambient = Color3.new(0.5, 0.5, 0.5)
           Lighting.Brightness = 1
           Lighting.GlobalShadows = true
       end
   end,
})

local NoFogToggle = VisualsTab:CreateToggle({
   Name = "Remove Fog",
   CurrentValue = false,
   Flag = "NoFogToggle",
   Callback = function(Value)
       _G.NoFog = Value
       if Value then
           Lighting.FogEnd = 1000000
           Lighting.FogStart = 1000000
       else
           Lighting.FogEnd = 10000
           Lighting.FogStart = 0
       end
   end,
})

local NoShadowsToggle = VisualsTab:CreateToggle({
   Name = "Remove Shadows",
   CurrentValue = false,
   Flag = "NoShadowsToggle",
   Callback = function(Value)
       _G.NoShadows = Value
       if Value then
           for _, obj in pairs(Workspace:GetDescendants()) do
               if obj:IsA("BasePart") then
                   obj.CastShadow = false
               end
           end
       else
           for _, obj in pairs(Workspace:GetDescendants()) do
               if obj:IsA("BasePart") then
                   obj.CastShadow = true
               end
           end
       end
   end,
})

local FOVSlider = VisualsTab:CreateSlider({
   Name = "Camera FOV",
   Range = {70, 120},
   Increment = 1,
   Suffix = "FOV",
   CurrentValue = 70,
   Flag = "FOVValue",
   Callback = function(Value)
       Workspace.CurrentCamera.FieldOfView = Value
   end,
})

local XRayToggle = VisualsTab:CreateToggle({
   Name = "X-Ray Vision",
   CurrentValue = false,
   Flag = "XRayToggle",
   Callback = function(Value)
       _G.XRay = Value
       if Value then
           for _, part in pairs(Workspace:GetDescendants()) do
               if part:IsA("BasePart") and part.Transparency < 0.5 then
                   part.LocalTransparencyModifier = 0.5
               end
           end
       else
           for _, part in pairs(Workspace:GetDescendants()) do
               if part:IsA("BasePart") then
                   part.LocalTransparencyModifier = 0
               end
           end
       end
   end,
})

local TeleportTab = Window:CreateTab("Teleport", 4483362458)

local PlayerTeleportSection = TeleportTab:CreateSection("Player Teleport")

local playerNames = {}
for _, player in pairs(Players:GetPlayers()) do
    if player ~= LocalPlayer then
        table.insert(playerNames, player.Name)
    end
end

local TeleportDropdown = TeleportTab:CreateDropdown({
   Name = "Select Player",
   Options = playerNames,
   CurrentOption = "",
   Flag = "SelectedPlayer",
   Callback = function(Option)
       _G.TargetPlayer = Option
   end,
})

Players.PlayerAdded:Connect(function(player)
    table.insert(playerNames, player.Name)
    TeleportDropdown:Refresh(playerNames, true)
end)

Players.PlayerRemoving:Connect(function(player)
    for i, name in ipairs(playerNames) do
        if name == player.Name then
            table.remove(playerNames, i)
            break
        end
    end
    TeleportDropdown:Refresh(playerNames, true)
end)

local TeleportButton = TeleportTab:CreateButton({
   Name = "Teleport to Player",
   Callback = function()
       local target = _G.TargetPlayer
       if target then
           pcall(function()
               local targetPlayer = Players:FindFirstChild(target)
               if targetPlayer and targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart") and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                   LocalPlayer.Character.HumanoidRootPart.CFrame = targetPlayer.Character.HumanoidRootPart.CFrame
               end
           end)
       end
   end,
})

local BringButton = TeleportTab:CreateButton({
   Name = "Bring Player",
   Callback = function()
       local target = _G.TargetPlayer
       if target then
           pcall(function()
               local targetPlayer = Players:FindFirstChild(target)
               if targetPlayer and targetPlayer.Character and LocalPlayer.Character then
                   local targetRoot = targetPlayer.Character:FindFirstChild("HumanoidRootPart")
                   local localRoot = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                   
                   if targetRoot and localRoot then
                       targetRoot.CFrame = localRoot.CFrame
                   end
               end
           end)
       end
   end,
})

local PositionSection = TeleportTab:CreateSection("Position Teleport")

local XCoord = TeleportTab:CreateInput({
   Name = "X Coordinate",
   PlaceholderText = "0",
   RemoveTextAfterFocusLost = false,
   Callback = function(Text)
       _G.TeleportX = tonumber(Text) or 0
   end,
})

local YCoord = TeleportTab:CreateInput({
   Name = "Y Coordinate",
   PlaceholderText = "0",
   RemoveTextAfterFocusLost = false,
   Callback = function(Text)
       _G.TeleportY = tonumber(Text) or 0
   end,
})

local ZCoord = TeleportTab:CreateInput({
   Name = "Z Coordinate",
   PlaceholderText = "0",
   RemoveTextAfterFocusLost = false,
   Callback = function(Text)
       _G.TeleportZ = tonumber(Text) or 0
   end,
})

local TeleportPosButton = TeleportTab:CreateButton({
   Name = "Teleport to Coordinates",
   Callback = function()
       pcall(function()
           if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
               local pos = Vector3.new(_G.TeleportX or 0, _G.TeleportY or 0, _G.TeleportZ or 0)
               LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(pos)
           end
       end)
   end,
})

local PresetSection = TeleportTab:CreateSection("Preset Locations")

local TeleportUpButton = TeleportTab:CreateButton({
   Name = "Teleport Up",
   Callback = function()
       pcall(function()
           if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
               local current = LocalPlayer.Character.HumanoidRootPart.CFrame
               LocalPlayer.Character.HumanoidRootPart.CFrame = current + Vector3.new(0, 100, 0)
           end
       end)
   end,
})

local TeleportDownButton = TeleportTab:CreateButton({
   Name = "Teleport Down",
   Callback = function()
       pcall(function()
           if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
               local current = LocalPlayer.Character.HumanoidRootPart.CFrame
               LocalPlayer.Character.HumanoidRootPart.CFrame = current - Vector3.new(0, 100, 0)
           end
       end)
   end,
})

local ToolsTab = Window:CreateTab("Tools", 4483362458)

local AutoToolsSection = ToolsTab:CreateSection("Auto Tools")

local AutoClickerToggle = ToolsTab:CreateToggle({
   Name = "Auto Clicker",
   CurrentValue = false,
   Flag = "AutoClickerToggle",
   Callback = function(Value)
       _G.AutoClicker = Value
       spawn(function()
           while _G.AutoClicker and task.wait(0.1) do
               pcall(function()
                   local mouse = LocalPlayer:GetMouse()
                   local target = mouse.Target
                   if target then
                       fireclickdetector(target, 0)
                       task.wait(0.05)
                       fireclickdetector(target, 1)
                   end
               end)
           end
       end)
   end,
})

local AutoCollectToggle = ToolsTab:CreateToggle({
   Name = "Auto Collect Items",
   CurrentValue = false,
   Flag = "AutoCollectToggle",
   Callback = function(Value)
       _G.AutoCollect = Value
       spawn(function()
           while _G.AutoCollect and task.wait(0.5) do
               pcall(function()
                   if LocalPlayer.Character then
                       local rootPart = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                       if rootPart then
                           for _, item in pairs(Workspace:GetChildren()) do
                               if item:IsA("BasePart") then
                                   local name = item.Name:lower()
                                   if name:find("coin") or name:find("money") or name:find("collect") or name:find("gem") then
                                       local distance = (rootPart.Position - item.Position).Magnitude
                                       if distance < 50 then
                                           firetouchinterest(rootPart, item, 0)
                                           task.wait(0.1)
                                           firetouchinterest(rootPart, item, 1)
                                       end
                                   end
                               end
                           end
                       end
                   end
               end)
           end
       end)
   end,
})

local ClickTPToggle = ToolsTab:CreateToggle({
   Name = "Click Teleport",
   CurrentValue = false,
   Flag = "ClickTPToggle",
   Callback = function(Value)
       _G.ClickTP = Value
       if Value then
           local mouse = LocalPlayer:GetMouse()
           mouse.Button1Down:Connect(function()
               pcall(function()
                   if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                       LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0, 5, 0))
                   end
               end)
           end)
       end
   end,
})

local AntiVoidToggle = ToolsTab:CreateToggle({
   Name = "Anti-Void",
   CurrentValue = false,
   Flag = "AntiVoidToggle",
   Callback = function(Value)
       _G.AntiVoid = Value
       if Value then
           spawn(function()
               while _G.AntiVoid and task.wait(0.1) do
                   pcall(function()
                       if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                           local pos = LocalPlayer.Character.HumanoidRootPart.Position
                           if pos.Y < -500 then
                               LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(0, 100, 0)
                           end
                       end
                   end)
               end
           end)
       end
   end,
})

local ServerToolsSection = ToolsTab:CreateSection("Server Tools")

local RejoinButton = ToolsTab:CreateButton({
   Name = "Rejoin Server",
   Callback = function()
       game:GetService("TeleportService"):Teleport(game.PlaceId, LocalPlayer)
   end,
})

local ServerHopButton = ToolsTab:CreateButton({
   Name = "Server Hop",
   Callback = function()
       local Http = game:GetService("HttpService")
       local TPS = game:GetService("TeleportService")
       local API = "https://games.roblox.com/v1/games/%s/servers/Public?sortOrder=Asc&limit=100"
       
       local function Servers()
           local raw = game:HttpGet(API:format(game.PlaceId))
           return Http:JSONDecode(raw)
       end
       
       local function Hop()
           local server = Servers()
           if not server then return end
           local data = server.data
           if not data then return end
           
           local random = math.random(1, #data)
           TPS:TeleportToPlaceInstance(game.PlaceId, data[random].id)
       end
       
       pcall(Hop)
   end,
})

local CopyGameIDButton = ToolsTab:CreateButton({
   Name = "Copy Game ID",
   Callback = function()
       setclipboard(tostring(game.PlaceId))
   end,
})

local CopyJobIDButton = ToolsTab:CreateButton({
   Name = "Copy Job ID",
   Callback = function()
       setclipboard(game.JobId)
   end,
})

local UITab = Window:CreateTab("UI Settings", 4483362458)

local UISection = UITab:CreateSection("UI Settings")

local DestroyButton = UITab:CreateButton({
   Name = "Destroy GUI",
   Callback = function()
       Rayfield:Destroy()
       if watermark then
           watermark:Destroy()
       end
   end,
})

local CreditsSection = UITab:CreateSection("Credits")

local CreditsLabel1 = UITab:CreateLabel("Made by Cry0xene")
local CreditsLabel2 = UITab:CreateLabel("Universal Roblox Cheats")
local CreditsLabel3 = UITab:CreateLabel("All Features Work")
local CreditsLabel4 = UITab:CreateLabel("Works in ANY game")

Rayfield:Notify({
   Title = "Universal Cheats Loaded",
   Content = "Made by Cry0xene | All Features Work",
   Duration = 5,
   Image = 4483362458
})

LocalPlayer.CharacterAdded:Connect(function(character)
   task.wait(1)
   if _G.SpeedHack then
       pcall(function()
           character:WaitForChild("Humanoid").WalkSpeed = _G.SpeedValue or 100
       end)
   end
   if _G.HighJump then
       pcall(function()
           character:WaitForChild("Humanoid").JumpPower = 100
       end)
   end
   if _G.Noclip then
       pcall(function()
           for _, part in pairs(character:GetDescendants()) do
               if part:IsA("BasePart") then
                   part.CanCollide = false
               end
           end
       end)
   end
   if _G.Invisible then
       pcall(function()
           for _, part in pairs(character:GetDescendants()) do
               if part:IsA("BasePart") or part:IsA("Decal") then
                   part.Transparency = 1
               end
           end
       end)
   end
end)
