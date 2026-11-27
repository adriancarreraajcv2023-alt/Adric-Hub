
--========================================
--       ADRIC HUB | DARK EDITION
--          STEAL A BRAINROT
--========================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Player = Players.LocalPlayer

local Purple = Color3.fromRGB(155, 90, 255)
local Dark = Color3.fromRGB(20, 20, 27)
local Panel = Color3.fromRGB(30, 30, 40)
local Green = Color3.fromRGB(50, 210, 110)
local Gray = Color3.fromRGB(75, 75, 88)

local Config = {
    Speed = false,
    Jump = false,
    InfiniteJump = false,
    ESP = false
}

local Gui = Instance.new("ScreenGui")
Gui.Name = "AdricHubDark"
Gui.ResetOnSpawn = false
Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local success = pcall(function()
    Gui.Parent = gethui()
end)

if not success or not Gui.Parent then
    Gui.Parent = Player:WaitForChild("PlayerGui")
end

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromOffset(650, 420)
Main.Position = UDim2.new(0.5, -325, 0.5, -210)
Main.BackgroundColor3 = Dark
Main.BorderSizePixel = 0
Main.Parent = Gui

Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 13)

local Stroke = Instance.new("UIStroke")
Stroke.Color = Purple
Stroke.Thickness = 1.5
Stroke.Parent = Main

local Scale = Instance.new("UIScale")
Scale.Parent = Main

local function Resize()
    local camera = workspace.CurrentCamera
    if camera then
        Scale.Scale = math.min(
            camera.ViewportSize.X / 700,
            camera.ViewportSize.Y / 470,
            1
        )
    end
end

Resize()
workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(Resize)

-- HEADER

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 55)
Header.BackgroundColor3 = Panel
Header.BorderSizePixel = 0
Header.Parent = Main
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 13)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -110, 1, 0)
Title.Position = UDim2.fromOffset(18, 0)
Title.BackgroundTransparency = 1
Title.Text = "ADRIC HUB  |  DARK EDITION"
Title.TextColor3 = Purple
Title.TextSize = 19
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local Close = Instance.new("TextButton")
Close.Size = UDim2.fromOffset(35, 35)
Close.Position = UDim2.new(1, -45, 0, 10)
Close.BackgroundColor3 = Color3.fromRGB(180, 55, 65)
Close.Text = "X"
Close.TextColor3 = Color3.new(1, 1, 1)
Close.Font = Enum.Font.GothamBold
Close.TextSize = 16
Close.Parent = Header
Instance.new("UICorner", Close).CornerRadius = UDim.new(0, 8)

local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.fromOffset(35, 35)
Minimize.Position = UDim2.new(1, -87, 0, 10)
Minimize.BackgroundColor3 = Gray
Minimize.Text = "-"
Minimize.TextColor3 = Color3.new(1, 1, 1)
Minimize.Font = Enum.Font.GothamBold
Minimize.TextSize = 20
Minimize.Parent = Header
Instance.new("UICorner", Minimize).CornerRadius = UDim.new(0, 8)

-- DRAG WINDOW

local dragging = false
local dragStart
local startPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- SIDEBAR

local Sidebar = Instance.new("Frame")
Sidebar.Position = UDim2.fromOffset(10, 65)
Sidebar.Size = UDim2.new(0, 155, 1, -75)
Sidebar.BackgroundColor3 = Panel
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 10)

local SideLayout = Instance.new("UIListLayout")
SideLayout.Padding = UDim.new(0, 9)
SideLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
SideLayout.SortOrder = Enum.SortOrder.LayoutOrder
SideLayout.Parent = Sidebar

local SidePadding = Instance.new("UIPadding")
SidePadding.PaddingTop = UDim.new(0, 12)
SidePadding.Parent = Sidebar

-- CONTENT

local Content = Instance.new("ScrollingFrame")
Content.Position = UDim2.fromOffset(175, 65)
Content.Size = UDim2.new(1, -185, 1, -75)
Content.BackgroundColor3 = Panel
Content.BackgroundTransparency = 0
Content.BorderSizePixel = 0
Content.ScrollBarThickness = 4
Content.ScrollBarImageColor3 = Purple
Content.CanvasSize = UDim2.new(0, 0, 0, 0)
Content.Parent = Main
Instance.new("UICorner", Content).CornerRadius = UDim.new(0, 10)

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0, 9)
Layout.SortOrder = Enum.SortOrder.LayoutOrder
Layout.Parent = Content

local ContentPadding = Instance.new("UIPadding")
ContentPadding.PaddingTop = UDim.new(0, 12)
ContentPadding.PaddingLeft = UDim.new(0, 12)
ContentPadding.PaddingRight = UDim.new(0, 12)
ContentPadding.Parent = Content

Layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    Content.CanvasSize = UDim2.new(0, 0, 0, Layout.AbsoluteContentSize.Y + 25)
end)

local function ClearContent()
    for _, item in ipairs(Content:GetChildren()) do
        if item:IsA("GuiObject") and item ~= Layout and item ~= ContentPadding then
            item:Destroy()
        end
    end
end

local function Section(name)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -5, 0, 30)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = Purple
    label.Font = Enum.Font.GothamBold
    label.TextSize = 16
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = Content
end

local function Toggle(name, callback)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -5, 0, 48)
    row.BackgroundColor3 = Color3.fromRGB(42, 42, 55)
    row.Parent = Content
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -100, 1, 0)
    label.Position = UDim2.fromOffset(12, 0)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = Color3.new(1, 1, 1)
    label.Font = Enum.Font.Gotham
    label.TextSize = 14
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = row

    local state = false
    local button = Instance.new("TextButton")
    button.Size = UDim2.fromOffset(58, 30)
    button.Position = UDim2.new(1, -70, 0.5, -15)
    button.BackgroundColor3 = Gray
    button.Text = "OFF"
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 12
    button.Parent = row
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 7)

    button.MouseButton1Click:Connect(function()
        state = not state
        button.Text = state and "ON" or "OFF"
        TweenService:Create(button, TweenInfo.new(0.15), {
            BackgroundColor3 = state and Green or Gray
        }):Play()
        callback(state)
    end)
end

local function Action(name, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -5, 0, 43)
    button.BackgroundColor3 = Color3.fromRGB(55, 55, 72)
    button.Text = name
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 14
    button.Parent = Content
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)
    button.MouseButton1Click:Connect(callback)
end

-- FEATURES

local function Speed(enabled)
    Config.Speed = enabled
    local char = Player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.WalkSpeed = enabled and 25 or 16
    end
end

local function Jump(enabled)
    Config.Jump = enabled
    local char = Player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.UseJumpPower = true
        hum.JumpPower = enabled and 70 or 50
    end
end

local function ESP(enabled)
    Config.ESP = enabled
    for _, target in ipairs(Players:GetPlayers()) do
        if target ~= Player then
            local char = target.Character
            if char then
                local old = char:FindFirstChild("AdricESP")
                if old then old:Destroy() end
                if enabled then
                    local h = Instance.new("Highlight")
                    h.Name = "AdricESP"
                    h.FillColor = Purple
                    h.OutlineColor = Color3.new(1, 1, 1)
                    h.FillTransparency = 0.5
                    h.Parent = char
                end
            end
        end
    end
end

UIS.JumpRequest:Connect(function()
    if Config.InfiniteJump then
        local char = Player.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)

-- TABS

local function Tab(name, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -14, 0, 43)
    button.BackgroundColor3 = Color3.fromRGB(47, 47, 62)
    button.Text = name
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 13
    button.Parent = Sidebar
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)

    button.MouseButton1Click:Connect(callback)
    return button
end

local function ShowScripts()
    ClearContent()
    Section("PLAYER FEATURES")
    Toggle("Speed Boost", Speed)
    Toggle("High Jump", Jump)
    Toggle("Infinite Jump", function(v)
        Config.InfiniteJump = v
    end)
    Toggle("Player ESP", ESP)
end

local function ShowAuto()
    ClearContent()
    Section("AUTO EXEC")
    Action("Refresh Character", function()
        Player:LoadCharacter()
    end)
    Action("Reapply Settings", function()
        Speed(Config.Speed)
        Jump(Config.Jump)
        ESP(Config.ESP)
    end)
end

local function ShowAdmin()
    ClearContent()
    Section("ADMIN")
    Action("Reset Character", function()
        local char = Player.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum.Health = 0 end
    end)
    Action("Return to Spawn", function()
        local char = Player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if root then
            root.CFrame = CFrame.new(0, 10, 0)
        end
    end)
end

local function ShowSettings()
    ClearContent()
    Section("SETTINGS")
    Action("Close ADRIC HUB", function()
        Gui:Destroy()
    end)
    Action("Reset Window Position", function()
        Main.Position = UDim2.new(0.5, -325, 0.5, -210)
    end)
end

Tab("SCRIPTS", ShowScripts)
Tab("AUTO-EXEC", ShowAuto)
Tab("ADMIN", ShowAdmin)
Tab("SETTINGS", ShowSettings)

-- MINIMIZE

local Mini = Instance.new("TextButton")
Mini.Size = UDim2.fromOffset(55, 55)
Mini.Position = UDim2.new(0, 15, 0.5, -27)
Mini.BackgroundColor3 = Dark
Mini.Text = "A"
Mini.TextColor3 = Purple
Mini.Font = Enum.Font.GothamBlack
Mini.TextSize = 25
Mini.Visible = false
Mini.Parent = Gui
Instance.new("UICorner", Mini).CornerRadius = UDim.new(1, 0)

local miniStroke = Instance.new("UIStroke")
miniStroke.Color = Purple
miniStroke.Thickness = 2
miniStroke.Parent = Mini

Minimize.MouseButton1Click:Connect(function()
    Main.Visible = false
    Mini.Visible = true
end)

Mini.MouseButton1Click:Connect(function()
    Main.Visible = true
    Mini.Visible = false
end)

Close.MouseButton1Click:Connect(function()
    Gui:Destroy()
end)

ShowScripts()

print("ADRIC HUB DARK EDITION loaded!")
--========================================
--       ADRIC HUB | DARK EDITION
--          STEAL A BRAINROT
--========================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Player = Players.LocalPlayer

local Purple = Color3.fromRGB(155, 90, 255)
local Dark = Color3.fromRGB(20, 20, 27)
local Panel = Color3.fromRGB(30, 30, 40)
local Green = Color3.fromRGB(50, 210, 110)
local Gray = Color3.fromRGB(75, 75, 88)

local Config = {
    Speed = false,
    Jump = false,
    InfiniteJump = false,
    ESP = false
}

local Gui = Instance.new("ScreenGui")
Gui.Name = "AdricHubDark"
Gui.ResetOnSpawn = false
Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local success = pcall(function()
    Gui.Parent = gethui()
end)

if not success or not Gui.Parent then
    Gui.Parent = Player:WaitForChild("PlayerGui")
end

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromOffset(650, 420)
Main.Position = UDim2.new(0.5, -325, 0.5, -210)
Main.BackgroundColor3 = Dark
Main.BorderSizePixel = 0
Main.Parent = Gui

Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 13)

local Stroke = Instance.new("UIStroke")
Stroke.Color = Purple
Stroke.Thickness = 1.5
Stroke.Parent = Main

local Scale = Instance.new("UIScale")
Scale.Parent = Main

local function Resize()
    local camera = workspace.CurrentCamera
    if camera then
        Scale.Scale = math.min(
            camera.ViewportSize.X / 700,
            camera.ViewportSize.Y / 470,
            1
        )
    end
end

Resize()
workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(Resize)

-- HEADER

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 55)
Header.BackgroundColor3 = Panel
Header.BorderSizePixel = 0
Header.Parent = Main
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 13)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -110, 1, 0)
Title.Position = UDim2.fromOffset(18, 0)
Title.BackgroundTransparency = 1
Title.Text = "ADRIC HUB  |  DARK EDITION"
Title.TextColor3 = Purple
Title.TextSize = 19
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local Close = Instance.new("TextButton")
Close.Size = UDim2.fromOffset(35, 35)
Close.Position = UDim2.new(1, -45, 0, 10)
Close.BackgroundColor3 = Color3.fromRGB(180, 55, 65)
Close.Text = "X"
Close.TextColor3 = Color3.new(1, 1, 1)
Close.Font = Enum.Font.GothamBold
Close.TextSize = 16
Close.Parent = Header
Instance.new("UICorner", Close).CornerRadius = UDim.new(0, 8)

local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.fromOffset(35, 35)
Minimize.Position = UDim2.new(1, -87, 0, 10)
Minimize.BackgroundColor3 = Gray
Minimize.Text = "-"
Minimize.TextColor3 = Color3.new(1, 1, 1)
Minimize.Font = Enum.Font.GothamBold
Minimize.TextSize = 20
Minimize.Parent = Header
Instance.new("UICorner", Minimize).CornerRadius = UDim.new(0, 8)

-- DRAG WINDOW

local dragging = false
local dragStart
local startPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- SIDEBAR

local Sidebar = Instance.new("Frame")
Sidebar.Position = UDim2.fromOffset(10, 65)
Sidebar.Size = UDim2.new(0, 155, 1, -75)
Sidebar.BackgroundColor3 = Panel
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 10)

local SideLayout = Instance.new("UIListLayout")
SideLayout.Padding = UDim.new(0, 9)
SideLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
SideLayout.SortOrder = Enum.SortOrder.LayoutOrder
SideLayout.Parent = Sidebar

local SidePadding = Instance.new("UIPadding")
SidePadding.PaddingTop = UDim.new(0, 12)
SidePadding.Parent = Sidebar

-- CONTENT

local Content = Instance.new("ScrollingFrame")
Content.Position = UDim2.fromOffset(175, 65)
Content.Size = UDim2.new(1, -185, 1, -75)
Content.BackgroundColor3 = Panel
Content.BackgroundTransparency = 0
Content.BorderSizePixel = 0
Content.ScrollBarThickness = 4
Content.ScrollBarImageColor3 = Purple
Content.CanvasSize = UDim2.new(0, 0, 0, 0)
Content.Parent = Main
Instance.new("UICorner", Content).CornerRadius = UDim.new(0, 10)

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0, 9)
Layout.SortOrder = Enum.SortOrder.LayoutOrder
Layout.Parent = Content

local ContentPadding = Instance.new("UIPadding")
ContentPadding.PaddingTop = UDim.new(0, 12)
ContentPadding.PaddingLeft = UDim.new(0, 12)
ContentPadding.PaddingRight = UDim.new(0, 12)
ContentPadding.Parent = Content

Layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    Content.CanvasSize = UDim2.new(0, 0, 0, Layout.AbsoluteContentSize.Y + 25)
end)

local function ClearContent()
    for _, item in ipairs(Content:GetChildren()) do
        if item:IsA("GuiObject") and item ~= Layout and item ~= ContentPadding then
            item:Destroy()
        end
    end
end

local function Section(name)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -5, 0, 30)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = Purple
    label.Font = Enum.Font.GothamBold
    label.TextSize = 16
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = Content
end

local function Toggle(name, callback)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -5, 0, 48)
    row.BackgroundColor3 = Color3.fromRGB(42, 42, 55)
    row.Parent = Content
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -100, 1, 0)
    label.Position = UDim2.fromOffset(12, 0)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = Color3.new(1, 1, 1)
    label.Font = Enum.Font.Gotham
    label.TextSize = 14
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = row

    local state = false
    local button = Instance.new("TextButton")
    button.Size = UDim2.fromOffset(58, 30)
    button.Position = UDim2.new(1, -70, 0.5, -15)
    button.BackgroundColor3 = Gray
    button.Text = "OFF"
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 12
    button.Parent = row
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 7)

    button.MouseButton1Click:Connect(function()
        state = not state
        button.Text = state and "ON" or "OFF"
        TweenService:Create(button, TweenInfo.new(0.15), {
            BackgroundColor3 = state and Green or Gray
        }):Play()
        callback(state)
    end)
end

local function Action(name, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -5, 0, 43)
    button.BackgroundColor3 = Color3.fromRGB(55, 55, 72)
    button.Text = name
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 14
    button.Parent = Content
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)
    button.MouseButton1Click:Connect(callback)
end

-- FEATURES

local function Speed(enabled)
    Config.Speed = enabled
    local char = Player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.WalkSpeed = enabled and 25 or 16
    end
end

local function Jump(enabled)
    Config.Jump = enabled
    local char = Player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.UseJumpPower = true
        hum.JumpPower = enabled and 70 or 50
    end
end

local function ESP(enabled)
    Config.ESP = enabled
    for _, target in ipairs(Players:GetPlayers()) do
        if target ~= Player then
            local char = target.Character
            if char then
                local old = char:FindFirstChild("AdricESP")
                if old then old:Destroy() end
                if enabled then
                    local h = Instance.new("Highlight")
                    h.Name = "AdricESP"
                    h.FillColor = Purple
                    h.OutlineColor = Color3.new(1, 1, 1)
                    h.FillTransparency = 0.5
                    h.Parent = char
                end
            end
        end
    end
end

UIS.JumpRequest:Connect(function()
    if Config.InfiniteJump then
        local char = Player.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)

-- TABS

local function Tab(name, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -14, 0, 43)
    button.BackgroundColor3 = Color3.fromRGB(47, 47, 62)
    button.Text = name
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 13
    button.Parent = Sidebar
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)

    button.MouseButton1Click:Connect(callback)
    return button
end

local function ShowScripts()
    ClearContent()
    Section("PLAYER FEATURES")
    Toggle("Speed Boost", Speed)
    Toggle("High Jump", Jump)
    Toggle("Infinite Jump", function(v)
        Config.InfiniteJump = v
    end)
    Toggle("Player ESP", ESP)
end

local function ShowAuto()
    ClearContent()
    Section("AUTO EXEC")
    Action("Refresh Character", function()
        Player:LoadCharacter()
    end)
    Action("Reapply Settings", function()
        Speed(Config.Speed)
        Jump(Config.Jump)
        ESP(Config.ESP)
    end)
end

local function ShowAdmin()
    ClearContent()
    Section("ADMIN")
    Action("Reset Character", function()
        local char = Player.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum.Health = 0 end
    end)
    Action("Return to Spawn", function()
        local char = Player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if root then
            root.CFrame = CFrame.new(0, 10, 0)
        end
    end)
end

local function ShowSettings()
    ClearContent()
    Section("SETTINGS")
    Action("Close ADRIC HUB", function()
        Gui:Destroy()
    end)
    Action("Reset Window Position", function()
        Main.Position = UDim2.new(0.5, -325, 0.5, -210)
    end)
end

Tab("SCRIPTS", ShowScripts)
Tab("AUTO-EXEC", ShowAuto)
Tab("ADMIN", ShowAdmin)
Tab("SETTINGS", ShowSettings)

-- MINIMIZE

local Mini = Instance.new("TextButton")
Mini.Size = UDim2.fromOffset(55, 55)
Mini.Position = UDim2.new(0, 15, 0.5, -27)
Mini.BackgroundColor3 = Dark
Mini.Text = "A"
Mini.TextColor3 = Purple
Mini.Font = Enum.Font.GothamBlack
Mini.TextSize = 25
Mini.Visible = false
Mini.Parent = Gui
Instance.new("UICorner", Mini).CornerRadius = UDim.new(1, 0)

local miniStroke = Instance.new("UIStroke")
miniStroke.Color = Purple
miniStroke.Thickness = 2
miniStroke.Parent = Mini

Minimize.MouseButton1Click:Connect(function()
    Main.Visible = false
    Mini.Visible = true
end)

Mini.MouseButton1Click:Connect(function()
    Main.Visible = true
    Mini.Visible = false
end)

Close.MouseButton1Click:Connect(function()
    Gui:Destroy()
end)

ShowScripts()

print("ADRIC HUB DARK EDITION loaded!")
