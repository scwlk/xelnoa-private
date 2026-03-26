-- [[ 👑 xelnoa private - HYPER GLIDE EDITION 👑 ]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ProximityPromptService = game:GetService("ProximityPromptService")
local p = Players.LocalPlayer
local pGui = p:WaitForChild("PlayerGui")

-- UIリセット
for _, v in pairs(pGui:GetChildren()) do if v.Name:find("Sakana") or v.Name:find("xelnoa") then v:Destroy() end end

local screenGui = Instance.new("ScreenGui", pGui)
screenGui.Name = "xelnoa_private_glide"
screenGui.ResetOnSpawn = false

local activeSteal = false
local activeSpeed = false
local activeESP = false
local minimized = false
local isGrabbing = false

-- --- ★ カラー設定 ---
local COLOR_MAIN_BLUE = Color3.fromRGB(0, 100, 255)
local COLOR_ON_BLUE = Color3.fromRGB(0, 150, 255)
local COLOR_OFF_GRAY = Color3.fromRGB(40, 40, 45)
local COLOR_BG = Color3.fromRGB(0, 0, 0)

-- --- ★ Arcadeテキスト生成 ---
local function CreateArcadeText(text, parent, size, color, isLogo, isCenter)
    local l = Instance.new("TextLabel", parent)
    l.Size = UDim2.new(1, 0, 1, 0); l.BackgroundTransparency = 1; l.Font = Enum.Font.Arcade; l.TextSize = size; l.RichText = true
    l.TextXAlignment = isCenter and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
    l.Position = isCenter and UDim2.new(0, 0, 0, 0) or UDim2.new(0, 10, 0, 0)
    if isLogo then
        l.Text = '<b><font color="rgb(0, 100, 255)">xelnoa</font> <font color="rgb(255, 255, 255)">private</font></b>'
    else
        l.Text = "<b>" .. text .. "</b>"; l.TextColor3 = color
    end
    return l
end

-- --- ★ UIフレーム (丸みをさらに強化) ---
local main = Instance.new("Frame", screenGui)
main.Size = UDim2.new(0, 240, 0, 300); main.Position = UDim2.new(0.05, 0, 0.3, 0)
main.BackgroundColor3 = COLOR_BG; main.BackgroundTransparency = 0.4; main.Active = true; main.Draggable = true
local mainCorner = Instance.new("UICorner", main); mainCorner.CornerRadius = UDim.new(0, 16) -- 丸みを16pxにアップ
local mStroke = Instance.new("UIStroke", main); mStroke.Color = COLOR_MAIN_BLUE; mStroke.Thickness = 2.5

local titleArea = Instance.new("Frame", main); titleArea.Size = UDim2.new(1, 0, 0, 45); titleArea.BackgroundTransparency = 1
CreateArcadeText("", titleArea, 20, Color3.new(1,1,1), true, false)

-- 最小化ボタン (白文字固定)
local miniBtn = Instance.new("TextButton", main)
miniBtn.Size = UDim2.new(0, 30, 0, 30); miniBtn.Position = UDim2.new(1, -35, 0, 7); miniBtn.BackgroundTransparency = 1
miniBtn.Font = Enum.Font.Arcade; miniBtn.Text = "➖"; miniBtn.TextColor3 = Color3.new(1, 1, 1); miniBtn.TextSize = 24

local content = Instance.new("Frame", main); content.Size = UDim2.new(1, 0, 1, -45); content.Position = UDim2.new(0, 0, 0, 45); content.BackgroundTransparency = 1

local function CreateToggle(parent, pos)
    local btn = Instance.new("TextButton", parent); btn.Size = UDim2.new(0, 45, 0, 20); btn.Position = pos; btn.BackgroundColor3 = COLOR_OFF_GRAY; btn.Text = ""; btn.AutoButtonColor = false; Instance.new("UICorner", btn).CornerRadius = UDim.new(1, 0)
    local nob = Instance.new("Frame", btn); nob.Size = UDim2.new(0, 14, 0, 14); nob.Position = UDim2.new(0, 3, 0.5, -7); nob.BackgroundColor3 = Color3.new(1, 1, 1); Instance.new("UICorner", nob).CornerRadius = UDim.new(1, 0)
    local ts = Instance.new("UIStroke", btn); ts.Thickness = 2; ts.Color = COLOR_MAIN_BLUE
    return btn, nob, ts
end

-- 各ボタン
local fpsBtn = Instance.new("TextButton", content); fpsBtn.Size = UDim2.new(0.9, 0, 0, 35); fpsBtn.Position = UDim2.new(0.05, 0, 0, 5); fpsBtn.BackgroundColor3 = COLOR_MAIN_BLUE; fpsBtn.BackgroundTransparency = 0.6; fpsBtn.Text = ""; Instance.new("UICorner", fpsBtn).CornerRadius = UDim.new(0, 8); CreateArcadeText("FPS Devour", fpsBtn, 16, Color3.new(1,1,1), false, true)
local sFrame = Instance.new("Frame", content); sFrame.Size = UDim2.new(1, 0, 0, 35); sFrame.Position = UDim2.new(0, 0, 0, 45); sFrame.BackgroundTransparency = 1; CreateArcadeText("Auto Steal", sFrame, 14, Color3.new(1,1,1), false, false)
local sBtn, sNob, sTs = CreateToggle(sFrame, UDim2.new(0.75, -10, 0.2, 0))
local spFrame = Instance.new("Frame", content); spFrame.Size = UDim2.new(1, 0, 0, 35); spFrame.Position = UDim2.new(0, 0, 0, 80); spFrame.BackgroundTransparency = 1; CreateArcadeText("Speed Boost", spFrame, 14, Color3.new(1,1,1), false, false)
local spBtn, spNob, spTs = CreateToggle(spFrame, UDim2.new(0.75, -10, 0.2, 0))
local espFrame = Instance.new("Frame", content); espFrame.Size = UDim2.new(1, 0, 0, 35); espFrame.Position = UDim2.new(0, 0, 0, 115); espFrame.BackgroundTransparency = 1; CreateArcadeText("ESP", espFrame, 14, Color3.new(1,1,1), false, false)
local espBtn, espNob, espTs = CreateToggle(espFrame, UDim2.new(0.75, -10, 0.2, 0))
local gBtn = Instance.new("Frame", content); gBtn.Size = UDim2.new(0.9, 0, 0, 35); gBtn.Position = UDim2.new(0.05, 0, 0, 155); gBtn.BackgroundColor3 = Color3.fromRGB(20,20,20); gBtn.BackgroundTransparency = 0.5; Instance.new("UICorner", gBtn).CornerRadius = UDim.new(0, 8); CreateArcadeText("Speed key: G", gBtn, 14, Color3.new(1,1,1), false, true)
local tBox = Instance.new("Frame", content); tBox.Size = UDim2.new(0.9, 0, 0, 35); tBox.Position = UDim2.new(0.05, 0, 0, 195); tBox.BackgroundColor3 = Color3.fromRGB(0, 0, 0); tBox.BackgroundTransparency = 0.6; Instance.new("UICorner", tBox).CornerRadius = UDim.new(0, 8); CreateArcadeText("Devour key: T", tBox, 14, Color3.new(1, 1, 1), false, true)

-- --- ★ 最小化アニメーション (グイーン！) ---
miniBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    content.Visible = not minimized
    
    local targetSize = minimized and UDim2.new(0, 240, 0, 45) or UDim2.new(0, 240, 0, 300)
    local style = minimized and Enum.EasingStyle.Quart or Enum.EasingStyle.Elastic -- 戻る時にElasticで「グイーン」
    
    main:TweenSize(targetSize, "Out", style, minimized and 0.3 or 0.6, true)
    miniBtn.Text = minimized and "➕" or "➖"
end)

-- --- ★ Auto Steal (0.3秒自動) ---
ProximityPromptService.PromptShown:Connect(function(prompt)
    if activeSteal and not isGrabbing then
        isGrabbing = true
        task.spawn(function()
            prompt.HoldDuration = 0.3
            prompt:InputHoldBegin()
            task.wait(0.3)
            fireproximityprompt(prompt)
            prompt:InputHoldEnd()
            isGrabbing = false
        end)
    end
end)

-- --- ★ FPS Devour (即時発動) ---
fpsBtn.MouseButton1Click:Connect(function()
    local char = p.Character
    local bp = p:FindFirstChild("Backpack")
    if char and bp then
        fpsBtn.BackgroundColor3 = Color3.new(1, 1, 1); task.delay(0.2, function() fpsBtn.BackgroundColor3 = COLOR_MAIN_BLUE end)
        for _, t in pairs(bp:GetChildren()) do
            if t:IsA("Tool") then
                t.Parent = char
                task.spawn(function() t:Activate() end)
            end
        end
    end
end)

-- --- ★ ESP (3D Box) ---
local function UpdateESP()
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= p and player.Character then
            local root = player.Character:FindFirstChild("HumanoidRootPart")
            local existing = player.Character:FindFirstChild("xelnoa_ESP")
            if activeESP and root then
                if not existing then
                    local box = Instance.new("BoxHandleAdornment", player.Character)
                    box.Name = "xelnoa_ESP"; box.Size = player.Character:GetExtentsSize() + Vector3.new(0.2, 0.2, 0.2)
                    box.AlwaysOnTop = true; box.ZIndex = 10; box.Adornee = root; box.Color3 = COLOR_MAIN_BLUE; box.Transparency = 0.6
                end
            elseif existing then existing:Destroy() end
        end
    end
end

-- --- ★ その他イベント ---
local function AnimateToggle(active, nob, btn, strokeObj)
    local targetPos = active and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7)
    local targetColor = active and COLOR_ON_BLUE or COLOR_OFF_GRAY
    TweenService:Create(nob, TweenInfo.new(0.1), {Position = targetPos}):Play()
    TweenService:Create(btn, TweenInfo.new(0.1), {BackgroundColor3 = targetColor}):Play()
    TweenService:Create(strokeObj, TweenInfo.new(0.1), {Color = active and COLOR_ON_BLUE or COLOR_MAIN_BLUE}):Play()
end

sBtn.MouseButton1Click:Connect(function() activeSteal = not activeSteal; AnimateToggle(activeSteal, sNob, sBtn, sTs) end)
spBtn.MouseButton1Click:Connect(function() activeSpeed = not activeSpeed; AnimateToggle(activeSpeed, spNob, spBtn, spTs) end)
espBtn.MouseButton1Click:Connect(function() activeESP = not activeESP; AnimateToggle(activeESP, espNob, espBtn, espTs); UpdateESP() end)

RunService.Heartbeat:Connect(function()
    local char = p.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChild("Humanoid")
    if activeSpeed and root and hum and hum.MoveDirection.Magnitude > 0 then
        root.AssemblyLinearVelocity = Vector3.new(hum.MoveDirection.X * 29, root.AssemblyLinearVelocity.Y, hum.MoveDirection.Z * 29)
    end
    if activeESP then UpdateESP() end
end)
