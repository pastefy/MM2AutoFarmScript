local MainGui = {};

local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local DefaultStatus = "❄ Happy Holidays! ❄"
local Gold = Color3.fromRGB(255, 215, 90)

-- ========= HELPERS =========
local function Corner(Parent, Radius)
    local C = Instance.new("UICorner", Parent)
    C.CornerRadius = UDim.new(0, Radius)
    return C
end

local function Stroke(Parent, Color, Thickness, Mode)
    local S = Instance.new("UIStroke", Parent)
    S.Color = Color
    S.Thickness = Thickness
    S.ApplyStrokeMode = Mode or Enum.ApplyStrokeMode.Contextual
    return S
end

-- ========= SCREEN GUI =========
MainGui["1"] = Instance.new("ScreenGui", CoreGui);
MainGui["1"]["IgnoreGuiInset"] = true;
MainGui["1"]["DisplayOrder"] = 999999999;
MainGui["1"]["ScreenInsets"] = Enum.ScreenInsets.DeviceSafeInsets;
MainGui["1"]["ZIndexBehavior"] = Enum.ZIndexBehavior.Sibling;
MainGui["1"]["ResetOnSpawn"] = false;

-- ========= MAIN FRAME =========
MainGui["2"] = Instance.new("Frame", MainGui["1"]);
MainGui["2"]["BorderSizePixel"] = 0;
MainGui["2"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
MainGui["2"]["Size"] = UDim2.new(0, 290, 0, 136);
MainGui["2"]["Position"] = UDim2.new(0.18619, 0, 0.25468, 0);
MainGui["2"]["ClipsDescendants"] = true;
Corner(MainGui["2"], 14)

local BgGradient = Instance.new("UIGradient", MainGui["2"])
BgGradient.Rotation = 90
BgGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(16, 78, 45)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(6, 28, 17)),
})

-- Candy cane border (red/white stripes, umiikot)
local Border = Stroke(MainGui["2"], Color3.fromRGB(255, 255, 255), 3)
local Stripes = {}
local StripeCount = 10
for i = 0, StripeCount - 1 do
    local Col = (i % 2 == 0) and Color3.fromRGB(220, 30, 45) or Color3.fromRGB(255, 255, 255)
    table.insert(Stripes, ColorSequenceKeypoint.new(i == 0 and 0 or (i / StripeCount + 0.0005), Col))
    table.insert(Stripes, ColorSequenceKeypoint.new(i == StripeCount - 1 and 1 or ((i + 1) / StripeCount), Col))
end
local BorderGradient = Instance.new("UIGradient", Border)
BorderGradient.Color = ColorSequence.new(Stripes)
task.spawn(function()
    while MainGui["1"] and MainGui["1"].Parent do
        BorderGradient.Rotation = (BorderGradient.Rotation + 1) % 360
        task.wait(0.03)
    end
end)

-- ========= CHRISTMAS LIGHTS =========
local LightsHolder = Instance.new("Frame", MainGui["2"])
LightsHolder.BackgroundTransparency = 1
LightsHolder.BorderSizePixel = 0
LightsHolder.Size = UDim2.new(1, 0, 0, 10)
LightsHolder.Position = UDim2.new(0, 0, 0, 5)
LightsHolder.Name = "Lights"

local BulbColors = {
    Color3.fromRGB(255, 60, 60),
    Color3.fromRGB(70, 230, 100),
    Color3.fromRGB(255, 215, 70),
    Color3.fromRGB(80, 170, 255),
}
local BulbCount = 11
for i = 1, BulbCount do
    local Bulb = Instance.new("Frame", LightsHolder)
    Bulb.BorderSizePixel = 0
    Bulb.Size = UDim2.new(0, 8, 0, 8)
    Bulb.AnchorPoint = Vector2.new(0.5, 0)
    Bulb.Position = UDim2.new(i / (BulbCount + 1), 0, 0, (i % 2 == 0) and 2 or 0)
    Bulb.BackgroundColor3 = BulbColors[((i - 1) % #BulbColors) + 1]
    Corner(Bulb, 4)
    TweenService:Create(
        Bulb,
        TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true, i * 0.1),
        {BackgroundTransparency = 0.65}
    ):Play()
end

-- ========= TITLE =========
local Title = Instance.new("TextLabel", MainGui["2"])
Title.BackgroundTransparency = 1
Title.BorderSizePixel = 0
Title.Size = UDim2.new(1, 0, 0, 22)
Title.Position = UDim2.new(0, 0, 0, 16)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16
Title.TextColor3 = Gold
Title.Text = "🎄 MERRY CHRISTMAS 🎄"
Title.Name = "Title"
Stroke(Title, Color3.fromRGB(140, 15, 25), 1.5)

local SubTitle = Instance.new("TextLabel", MainGui["2"])
SubTitle.BackgroundTransparency = 1
SubTitle.BorderSizePixel = 0
SubTitle.Size = UDim2.new(1, 0, 0, 14)
SubTitle.Position = UDim2.new(0, 0, 0, 36)
SubTitle.Font = Enum.Font.GothamMedium
SubTitle.TextSize = 11
SubTitle.TextColor3 = Color3.fromRGB(235, 245, 235)
SubTitle.Text = "🎅 MM2 Script 🎅"
SubTitle.Name = "SubTitle"

-- ========= STAT CARDS =========
local Cards = {
    {Key = "3", Icon = "🎁", Title = "Coins", Name = "CoinsCollected", Text = "0",
        Top = Color3.fromRGB(200, 35, 50), Bottom = Color3.fromRGB(120, 12, 25)},
    {Key = "4", Icon = "⭐", Title = "Per Hour", Name = "CoinsPerHour", Text = "0",
        Top = Color3.fromRGB(35, 150, 80), Bottom = Color3.fromRGB(14, 90, 45)},
    {Key = "5", Icon = "⏰", Title = "Timer", Name = "Timer", Text = "00:00",
        Top = Color3.fromRGB(200, 35, 50), Bottom = Color3.fromRGB(120, 12, 25)},
}

for Index, Data in ipairs(Cards) do
    local Card = Instance.new("Frame", MainGui["2"])
    Card.BorderSizePixel = 0
    Card.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Card.Size = UDim2.new(0, 84, 0, 50)
    Card.Position = UDim2.new(0, 13 + (Index - 1) * 90, 0, 54)
    Card.Name = Data.Name .. "Card"
    Corner(Card, 10)
    Stroke(Card, Gold, 1.5)

    local CardGradient = Instance.new("UIGradient", Card)
    CardGradient.Rotation = 90
    CardGradient.Color = ColorSequence.new(Data.Top, Data.Bottom)

    local Label = Instance.new("TextLabel", Card)
    Label.BackgroundTransparency = 1
    Label.BorderSizePixel = 0
    Label.Size = UDim2.new(1, 0, 0, 16)
    Label.Position = UDim2.new(0, 0, 0, 5)
    Label.Font = Enum.Font.GothamBold
    Label.TextSize = 10
    Label.TextColor3 = Color3.fromRGB(255, 240, 200)
    Label.Text = Data.Icon .. " " .. Data.Title
    Label.Name = "Label"

    -- value label (ito yung ginagamit ng farming logic)
    local Value = Instance.new("TextLabel", Card)
    Value.TextWrapped = true
    Value.BorderSizePixel = 0
    Value.BackgroundTransparency = 1
    Value.Size = UDim2.new(1, 0, 0, 24)
    Value.Position = UDim2.new(0, 0, 0, 21)
    Value.Font = Enum.Font.GothamBold
    Value.TextSize = 18
    Value.TextColor3 = Color3.fromRGB(255, 255, 255)
    Value.Text = Data.Text
    Value.Name = Data.Name
    Stroke(Value, Color3.fromRGB(0, 0, 0), 1).Transparency = 0.6

    MainGui[Data.Key] = Value
end

-- ========= FOOTER / STATUS =========
local Footer = Instance.new("TextLabel", MainGui["2"])
Footer.BackgroundTransparency = 1
Footer.BorderSizePixel = 0
Footer.Size = UDim2.new(1, 0, 0, 18)
Footer.Position = UDim2.new(0, 0, 1, -24)
Footer.Font = Enum.Font.GothamMedium
Footer.TextSize = 11
Footer.TextColor3 = Color3.fromRGB(210, 235, 255)
Footer.Text = DefaultStatus
Footer.Name = "Footer"

local function SetStatus(Text)
    if Footer and Footer.Parent then
        Footer.Text = Text
    end
end

-- ========= FALLING SNOW =========
local SnowHolder = Instance.new("Frame", MainGui["2"])
SnowHolder.BackgroundTransparency = 1
SnowHolder.BorderSizePixel = 0
SnowHolder.Size = UDim2.new(1, 0, 1, 0)
SnowHolder.ClipsDescendants = true
SnowHolder.ZIndex = 5
SnowHolder.Name = "Snow"

for i = 1, 14 do
    local Flake = Instance.new("TextLabel", SnowHolder)
    Flake.BackgroundTransparency = 1
    Flake.BorderSizePixel = 0
    Flake.Size = UDim2.new(0, 14, 0, 14)
    Flake.Font = Enum.Font.Gotham
    Flake.Text = "❄"
    Flake.TextSize = math.random(8, 14)
    Flake.TextColor3 = Color3.fromRGB(255, 255, 255)
    Flake.TextTransparency = math.random(10, 50) / 100
    Flake.ZIndex = 5
    Flake.Position = UDim2.new(0, 0, 0, -30)

    task.spawn(function()
        task.wait(math.random() * 6)
        while SnowHolder.Parent do
            local X = math.random()
            Flake.Rotation = 0
            Flake.Position = UDim2.new(X, 0, 0, -20)
            local Fall = TweenService:Create(
                Flake,
                TweenInfo.new(math.random(40, 90) / 10, Enum.EasingStyle.Linear),
                {
                    Position = UDim2.new(math.clamp(X + (math.random() - 0.5) * 0.15, 0, 1), 0, 1, 10),
                    Rotation = math.random(-180, 180),
                }
            )
            Fall:Play()
            Fall.Completed:Wait()
        end
    end)
end

-- ========= DRAGGING =========
local Dragging = false
local DragStart, StartPos

MainGui["2"].InputBegan:Connect(function(Input)
    if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
        Dragging = true
        DragStart = Input.Position
        StartPos = MainGui["2"].Position
        Input.Changed:Connect(function()
            if Input.UserInputState == Enum.UserInputState.End then
                Dragging = false
            end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(Input)
    if Dragging and (Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch) then
        local Delta = Input.Position - DragStart
        MainGui["2"].Position = UDim2.new(
            StartPos.X.Scale,
            StartPos.X.Offset + Delta.X,
            StartPos.Y.Scale,
            StartPos.Y.Offset + Delta.Y
        )
    end
end)

-- ========= FARMING LOGIC =========
local Player = Players.LocalPlayer
local IsFarming = false
local FarmingThread = nil
local TimerThread = nil
local CoinsCollected = 0
local StartTime = os.time()
local FarmRun = 0
local CurrentTween = nil
local CombatBusy = false -- true pag may ginagawa yung kill/gun; naka-pause ang farm

local function GetParts()
    local Char = Player.Character
    if Char then
        local Root = Char:FindFirstChild("HumanoidRootPart")
        local Hum = Char:FindFirstChild("Humanoid")
        if Root and Hum then
            return Root, Hum
        end
    end
    return nil, nil
end

local function GetMap()
    while true do
        for _, Obj in ipairs(workspace:GetChildren()) do
            if Obj:GetAttribute("MapID") and Obj:FindFirstChild("CoinContainer") then
                return Obj
            end
        end
        task.wait()
    end
end

local function GetNearest(Root)
    if not Root then return nil end
    local Map = GetMap()
    local Closest, Dist = nil, math.huge
    for _, Coin in ipairs(Map.CoinContainer:GetChildren()) do
        local Visual = Coin:FindFirstChild("CoinVisual")
        if Visual and not Visual:GetAttribute("Collected") then
            local D = (Root.Position - Coin.Position).Magnitude
            if D < Dist then
                Closest = Coin
                Dist = D
            end
        end
    end
    return Closest
end

local function MoveTo(Root, Hum, Target)
    if not Root or not Hum then return end
    Hum:ChangeState(11)
    local D = (Root.Position - Target.Position).Magnitude
    local Tween = TweenService:Create(Root, TweenInfo.new(D / 25, Enum.EasingStyle.Linear), {CFrame = Target.CFrame})
    CurrentTween = Tween
    Tween:Play()
    Tween.Completed:Wait()
    if CurrentTween == Tween then
        CurrentTween = nil
    end
end

local function StartFarming()
    if FarmingThread then return end

    FarmRun = FarmRun + 1
    local Run = FarmRun
    local function Active()
        return IsFarming and Run == FarmRun
    end

    CoinsCollected = 0
    StartTime = os.time()
    MainGui["3"].Text = "0"
    MainGui["4"].Text = "0"
    MainGui["5"].Text = "00:00"

    TimerThread = task.spawn(function()
        while Active() do
            local Elapsed = os.time() - StartTime
            local Minutes = string.format("%02d", math.floor(Elapsed / 60))
            local Seconds = string.format("%02d", Elapsed % 60)
            if MainGui["5"] and MainGui["5"].Parent then
                MainGui["5"].Text = Minutes .. ":" .. Seconds
            end
            task.wait(1)
        end
    end)

    FarmingThread = task.spawn(function()
        while Active() do
            local Success, Err = pcall(function()
                while Active() do
                    if CombatBusy then
                        task.wait(0.2)
                        continue
                    end

                    local Root, Hum = GetParts()
                    if not Root or not Hum or not Player:GetAttribute("Alive") then
                        task.wait(0.5)
                        continue
                    end

                    local Target = GetNearest(Root)
                    if Target then
                        MoveTo(Root, Hum, Target)
                        if not Active() then break end

                        local Visual = Target:FindFirstChild("CoinVisual")
                        local CollectedByUs = false

                        if Visual and not Visual:GetAttribute("Collected") then
                            while Visual and not Visual:GetAttribute("Collected") and Visual.Parent and Active() do
                                if CombatBusy then break end
                                if not Player:GetAttribute("Alive") or not GetParts() then break end
                                local Next = GetNearest(Root)
                                if Next and Next ~= Target then
                                    break
                                end
                                task.wait()
                            end

                            if not Visual or not Visual.Parent or Visual:GetAttribute("Collected") then
                                CollectedByUs = true
                            end
                        end

                        if CollectedByUs then
                            CoinsCollected = CoinsCollected + 1
                            if MainGui["3"] and MainGui["3"].Parent then
                                MainGui["3"].Text = tostring(CoinsCollected)
                            end
                        end

                        local Elapsed = os.time() - StartTime
                        if Elapsed > 0 then
                            local Cph = math.floor((CoinsCollected / Elapsed) * 3600)
                            if MainGui["4"] and MainGui["4"].Parent then
                                MainGui["4"].Text = tostring(Cph)
                            end
                        else
                            if MainGui["4"] and MainGui["4"].Parent then
                                MainGui["4"].Text = "0"
                            end
                        end
                    else
                        task.wait(0.5)
                    end
                end
            end)

            if not Active() then break end
            if Err then
                warn("Farming error: " .. tostring(Err))
                task.wait(1)
            end
        end
    end)
end

local function StopFarming()
    IsFarming = false
    if CurrentTween then
        CurrentTween:Cancel()
        CurrentTween = nil
    end
    if FarmingThread then
        FarmingThread = nil
    end
    if TimerThread then
        TimerThread = nil
    end
end

-- ========= COMBAT (auto kill / auto gun) =========
-- Murderer (may Knife)  -> sasaksakin lahat ng buhay           
-- Sheriff  (may Gun)    -> babarilin yung murderer              
-- Innocent (wala)       -> kukunin yung GunDrop tapos babarilin 
local KillOn = false
local GunOn = false
local CombatRunning = false
local GunVariant = nil -- natututunan kung anong args ng Shoot ang gumana

local function HasTool(Plr, Name)
    local Char = Plr.Character
    if Char then
        local Tool = Char:FindFirstChild(Name)
        if Tool then return Tool end
    end
    local Bp = Plr:FindFirstChild("Backpack")
    if Bp then
        return Bp:FindFirstChild(Name)
    end
    return nil
end

local function IsAlive(Plr)
    if Plr:GetAttribute("Alive") == false then return false end
    local Char = Plr.Character
    if not Char then return false end
    local Hum = Char:FindFirstChildOfClass("Humanoid")
    local Root = Char:FindFirstChild("HumanoidRootPart")
    return Hum ~= nil and Root ~= nil and Hum.Health > 0
end

local function GetRole()
    if HasTool(Player, "Knife") then return "Murderer" end
    if HasTool(Player, "Gun") then return "Sheriff" end
    return "Innocent"
end

local function GetTargets(Mode)
    local List = {}
    for _, Plr in ipairs(Players:GetPlayers()) do
        if Plr ~= Player and IsAlive(Plr) then
            if Mode == "All" or (Mode == "Murderer" and HasTool(Plr, "Knife")) then
                table.insert(List, Plr)
            end
        end
    end
    return List
end

local function Equip(Tool)
    local _, Hum = GetParts()
    if not Hum or not Tool then return false end
    if Tool.Parent ~= Player.Character then
        Hum:EquipTool(Tool)
        task.wait(0.1)
    end
    return Tool.Parent == Player.Character
end

local function BeginCombat()
    CombatBusy = true
    if CurrentTween then
        CurrentTween:Cancel()
        CurrentTween = nil
    end
end

local function KnifeKill(Target)
    local Knife = HasTool(Player, "Knife")
    if not Knife then return end

    local Started = os.clock()
    while KillOn and IsAlive(Target) and IsAlive(Player) and os.clock() - Started < 3 do
        local Root = GetParts()
        local TRoot = Target.Character and Target.Character:FindFirstChild("HumanoidRootPart")
        if not Root or not TRoot then break end

        if Equip(Knife) then
            -- pumuwesto sa likod ng target, nakaharap sa kanya
            local Behind = (TRoot.CFrame * CFrame.new(0, 0, 2.5)).Position
            Root.CFrame = CFrame.lookAt(Behind, TRoot.Position)
            Root.AssemblyLinearVelocity = Vector3.zero
            Knife:Activate()
        end
        task.wait(0.1)
    end
end

local function GunKill(Target)
    local Gun = HasTool(Player, "Gun")
    if not Gun then return end

    for Attempt = 1, 8 do
        if not (KillOn or GunOn) or not IsAlive(Target) or not IsAlive(Player) then break end
        local Root = GetParts()
        local TRoot = Target.Character and Target.Character:FindFirstChild("HumanoidRootPart")
        if not Root or not TRoot then break end

        if Equip(Gun) then
            -- tumayo sa likod ng murderer, malapit pero hindi dikit
            local Stand = (TRoot.CFrame * CFrame.new(0, 0, 8)).Position
            Root.CFrame = CFrame.lookAt(Stand, TRoot.Position)
            Root.AssemblyLinearVelocity = Vector3.zero
            task.wait(0.1)

            local Origin = CFrame.lookAt(Root.Position, TRoot.Position)
            local Variant = GunVariant or ((Attempt % 2 == 1) and 1 or 2)
            local Shoot = Gun:FindFirstChild("Shoot")
            if Shoot then
                pcall(function()
                    if Variant == 1 then
                        Shoot:FireServer(Origin, CFrame.new(TRoot.Position))
                    else
                        Shoot:FireServer(Origin, TRoot.Position)
                    end
                end)
            end

            -- fallback: harapin ng camera tapos Activate para yung game mismo ang bumaril
            local Cam = workspace.CurrentCamera
            if Cam then
                Cam.CFrame = CFrame.lookAt(Cam.CFrame.Position, TRoot.Position)
            end
            Gun:Activate()

            task.wait(0.4)
            if not IsAlive(Target) then
                GunVariant = Variant
                break
            end
        end
        task.wait(0.6)
    end
end

local function FindGunDrop()
    -- yung totoong drop ay direct child ng workspace (yung nasa Workshop ay display lang)
    local Drop = workspace:FindFirstChild("GunDrop")
    if Drop and Drop.Parent then
        return Drop
    end
    return nil
end

local function PickupGun()
    local Drop = FindGunDrop()
    if not Drop then return false end
    local Part = Drop:IsA("BasePart") and Drop or Drop:FindFirstChildWhichIsA("BasePart", true)
    if not Part then return false end

    for _ = 1, 20 do
        if not GunOn or HasTool(Player, "Gun") or not Drop.Parent or not IsAlive(Player) then break end
        local Root = GetParts()
        if not Root then break end
        Root.CFrame = Part.CFrame + Vector3.new(0, 2, 0)
        if firetouchinterest then
            pcall(function()
                firetouchinterest(Root, Part, 0)
                firetouchinterest(Root, Part, 1)
            end)
        end
        task.wait(0.15)
    end
    return HasTool(Player, "Gun") ~= nil
end

local function CombatLoop()
    CombatRunning = true
    while KillOn or GunOn do
        local Ok, Err = pcall(function()
            if not IsAlive(Player) or not GetParts() then
                SetStatus("Waiting for round...")
                CombatBusy = false
                return
            end

            local Role = GetRole()

            if Role == "Murderer" then
                if not KillOn then
                    SetStatus("Murderer (Auto Kill is OFF)")
                    CombatBusy = false
                    return
                end
                local Targets = GetTargets("All")
                if #Targets == 0 then
                    SetStatus("Murderer: no targets")
                    CombatBusy = false
                    return
                end
                BeginCombat()
                SetStatus("🔪 Killing " .. #Targets .. " player(s)")
                for _, Target in ipairs(Targets) do
                    if not KillOn then break end
                    if IsAlive(Target) then
                        KnifeKill(Target)
                    end
                end

            elseif Role == "Sheriff" then
                local Murderers = GetTargets("Murderer")
                if #Murderers == 0 then
                    SetStatus("Sheriff: murderer not found")
                    CombatBusy = false
                    return
                end
                BeginCombat()
                SetStatus("🔫 Shooting murderer")
                for _, Target in ipairs(Murderers) do
                    if not (KillOn or GunOn) then break end
                    if IsAlive(Target) then
                        GunKill(Target)
                    end
                end

            else -- Innocent
                if GunOn and FindGunDrop() then
                    BeginCombat()
                    SetStatus("🎁 Grabbing the gun...")
                    PickupGun()
                else
                    SetStatus("Innocent: waiting for gun drop")
                    CombatBusy = false
                end
            end
        end)

        if not Ok then
            CombatBusy = false
            warn("Combat error: " .. tostring(Err))
        end
        task.wait(0.25)
    end
    CombatBusy = false
    CombatRunning = false
    SetStatus(DefaultStatus)
end

-- ========= AUTO START (lahat automatic na) =========
KillOn = true
GunOn = true
task.spawn(CombatLoop)

IsFarming = true
StartFarming()

return MainGui["1"], require;
