
--====================================================
--              ADRIC HUB V2
--                DARK EDITION
--                  BY ADRIAN
--====================================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")
local HttpService = game:GetService("HttpService")

local Player = Players.LocalPlayer
local FileName = "AdricHubV2_Settings.json"

local Themes = {
    ["CHERRY"] = Color3.fromRGB(230,55,85),
    ["RAINBOW WATER"] = Color3.fromRGB(60,210,220),
    ["BLOOD MOON"] = Color3.fromRGB(180,20,35),
    ["PURPLE HAZE"] = Color3.fromRGB(155,90,255),
    ["CYBER NEON"] = Color3.fromRGB(0,255,200),
    ["OCEAN DEEP"] = Color3.fromRGB(30,110,210),
    ["FROZEN ICE"] = Color3.fromRGB(130,220,255),
    ["TOXIC GREEN"] = Color3.fromRGB(100,255,50),
    ["GOLDEN LUX"] = Color3.fromRGB(255,190,50),
    ["LAVA FLOW"] = Color3.fromRGB(255,95,25),
    ["PINK DREAM"] = Color3.fromRGB(255,105,190),
    ["GALAXY"] = Color3.fromRGB(130,80,230),
    ["DARK MATTER"] = Color3.fromRGB(110,110,150),
    ["EMERALD NIGHT"] = Color3.fromRGB(20,190,120),
    ["SUNSET GLOW"] = Color3.fromRGB(255,130,70),
    ["COTTON CANDY"] = Color3.fromRGB(255,150,220),
    ["SHADOW PURPLE"] = Color3.fromRGB(110,60,180),
    ["CRIMSON NIGHT"] = Color3.fromRGB(200,35,65),
    ["SILVER STORM"] = Color3.fromRGB(180,195,210),
    ["AQUA DREAM"] = Color3.fromRGB(30,220,200)
}

local Settings = {
    theme = "CHERRY",
    bloom = false,
    correction = false,
    animations = true
}

-- LOAD SETTINGS
pcall(function()
    if isfile and readfile and isfile(FileName) then
        local data = HttpService:JSONDecode(readfile(FileName))
        for key, value in pairs(data) do
            if Settings[key] ~= nil then
                Settings[key] = value
            end
        end
    end
end)

local Accent = Themes[Settings.theme] or Themes.CHERRY

-- REMOVE OLD GUI
local GUI_PARENT = game:GetService("CoreGui")
local GUI = Instance.new("ScreenGui")
GUI.Name = "ADRIC_HUB_V2"
GUI.ResetOnSpawn = false
GUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local success = pcall(function()
    GUI.Parent = GUI_PARENT
end)

if not success or not GUI.Parent then
    GUI.Parent = Player:WaitForChild("PlayerGui")
end

local function New(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local function Round(obj, radius)
    New("UICorner", {
        CornerRadius = UDim.new(0, radius or 8)
    }, obj)
end

local function Outline(obj)
    return New("UIStroke", {
        Color = Accent,
        Thickness = 1.3
    }, obj)
end

local function Notify(message)
    local toast = New("TextLabel", {
        Size = UDim2.fromOffset(255,40),
        Position = UDim2.new(1,-270,1,-55),
        BackgroundColor3 = Color3.fromRGB(25,25,32),
        Text = "ADRIC HUB  |  " .. message,
        TextColor3 = Accent,
        TextSize = 12,
        Font = Enum.Font.GothamBold,
        BorderSizePixel = 0,
        ZIndex = 20
    }, GUI)

    Round(toast,8)
    Outline(toast)

    task.delay(2.5,function()
        if toast and toast.Parent then
            toast:Destroy()
        end
    end)
end

-- MAIN WINDOW
local Main = New("Frame",{
    Size = UDim2.fromOffset(570,390),
    Position = UDim2.new(0.5,-285,0.5,-195),
    BackgroundColor3 = Color3.fromRGB(18,18,24),
    BorderSizePixel = 0
},GUI)

Round(Main,12)
local MainStroke = Outline(Main)

-- MOBILE SCALE
local Scale = New("UIScale",{
    Scale = 1
},Main)

local function UpdateScale()
    local camera = workspace.CurrentCamera
    if camera then
        Scale.Scale = math.clamp(
            camera.ViewportSize.X/620,
            0.65,
            1
        )
    end
end

UpdateScale()

if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal(
        "ViewportSize"
    ):Connect(UpdateScale)
end

-- DRAG
local dragging = false
local dragStart
local startPosition

Main.InputBegan:Connect(function(input)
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
        local delta = input.Position-dragStart
        Main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset+delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset+delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- HEADER
local Header = New("Frame",{
    Size = UDim2.new(1,0,0,48),
    BackgroundColor3 = Color3.fromRGB(25,25,33),
    BorderSizePixel = 0
},Main)

Round(Header,12)

local HeaderTitle = New("TextLabel",{
    Size = UDim2.new(1,-100,1,0),
    Position = UDim2.fromOffset(14,0),
    BackgroundTransparency = 1,
    Text = "ADRIC HUB V2 | DARK EDITION",
    TextColor3 = Accent,
    TextSize = 15,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left
},Header)

local Minimize = New("TextButton",{
    Size = UDim2.fromOffset(34,30),
    Position = UDim2.new(1,-43,0,9),
    BackgroundColor3 = Color3.fromRGB(45,45,55),
    Text = "—",
    TextColor3 = Color3.new(1,1,1),
    TextSize = 18,
    Font = Enum.Font.GothamBold,
    BorderSizePixel = 0
},Header)

Round(Minimize,7)

local Reopen = New("TextButton",{
    Size = UDim2.fromOffset(125,38),
    Position = UDim2.new(0,15,0.5,0),
    BackgroundColor3 = Color3.fromRGB(20,20,27),
    Text = "ADRIC HUB +",
    TextColor3 = Accent,
    TextSize = 13,
    Font = Enum.Font.GothamBold,
    Visible = false,
    BorderSizePixel = 0
},GUI)

Round(Reopen,9)
Outline(Reopen)

Minimize.MouseButton1Click:Connect(function()
    Main.Visible = false
    Reopen.Visible = true
end)

Reopen.MouseButton1Click:Connect(function()
    Main.Visible = true
    Reopen.Visible = false
end)

-- SIDEBAR
local Sidebar = New("Frame",{
    Size = UDim2.new(0,135,1,-60),
    Position = UDim2.fromOffset(8,54),
    BackgroundColor3 = Color3.fromRGB(23,23,30),
    BorderSizePixel = 0
},Main)

Round(Sidebar,9)

New("UIPadding",{
    PaddingTop = UDim.new(0,10),
    PaddingLeft = UDim.new(0,8),
    PaddingRight = UDim.new(0,8)
},Sidebar)

New("UIListLayout",{
    Padding = UDim.new(0,7),
    SortOrder = Enum.SortOrder.LayoutOrder
},Sidebar)

-- CONTENT
local Content = New("ScrollingFrame",{
    Size = UDim2.new(1,-160,1,-65),
    Position = UDim2.fromOffset(150,55),
    BackgroundColor3 = Color3.fromRGB(22,22,29),
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = Accent,
    CanvasSize = UDim2.new(0,0,0,0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y
},Main)

Round(Content,9)

New("UIPadding",{
    PaddingTop = UDim.new(0,12),
    PaddingLeft = UDim.new(0,12),
    PaddingRight = UDim.new(0,12),
    PaddingBottom = UDim.new(0,12)
},Content)

local Pages = {}
local CurrentPage

local function CreatePage(name)
    local page = New("Frame",{
        Name = name,
        Size = UDim2.new(1,0,0,0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        Visible = false
    },Content)

    New("UIListLayout",{
        Padding = UDim.new(0,9),
        SortOrder = Enum.SortOrder.LayoutOrder
    },page)

    Pages[name] = page
    return page
end

local function ShowPage(name)
    CurrentPage = name
    for pageName,page in pairs(Pages) do
        page.Visible = pageName == name
    end
    Content.CanvasPosition = Vector2.new(0,0)
end

local function Button(parent,label,callback)
    local b = New("TextButton",{
        Size = UDim2.new(1,0,0,38),
        BackgroundColor3 = Color3.fromRGB(36,36,46),
        Text = label,
        TextColor3 = Color3.fromRGB(240,240,245),
        TextSize = 12,
        Font = Enum.Font.GothamSemibold,
        BorderSizePixel = 0
    },parent)

    Round(b,7)
    Outline(b)
    b.MouseButton1Click:Connect(callback)
    return b
end

local function Section(parent,title)
    return New("TextLabel",{
        Size = UDim2.new(1,0,0,25),
        BackgroundTransparency = 1,
        Text = title,
        TextColor3 = Accent,
        TextSize = 13,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left
    },parent)
end

-- PAGES
local ScriptsPage = CreatePage("SCRIPTS")
local VisualPage = CreatePage("VISUAL")
local ThemesPage = CreatePage("THEMES")
local AutoPage = CreatePage("AUTO-EXEC")
local SettingsPage = CreatePage("SETTINGS")
local ExtraPage = CreatePage("EXTRA")

-- SCRIPTS
Section(ScriptsPage,"DEVELOPMENT TOOLS")

Button(ScriptsPage,"Movement tools for your own Roblox game",function()
    Notify("Use movement tools in your own experience")
end)

Button(ScriptsPage,"Speed / Jump development information",function()
    Notify("Public-game movement exploits are not included")
end)

Section(ScriptsPage,"PLAYER DEBUGGING")

Button(ScriptsPage,"ESP debugging information",function()
    Notify("ESP is reserved for your own game")
end)

-- VISUAL
Section(VisualPage,"LIGHTING EFFECTS")

local Bloom = Lighting:FindFirstChild("AdricHubBloom")
if not Bloom then
    Bloom = Instance.new("BloomEffect")
    Bloom.Name = "AdricHubBloom"
    Bloom.Intensity = 0.6
    Bloom.Size = 24
    Bloom.Threshold = 1
end

local Correction = Lighting:FindFirstChild("AdricHubCorrection")
if not Correction then
    Correction = Instance.new("ColorCorrectionEffect")
    Correction.Name = "AdricHubCorrection"
    Correction.Brightness = 0.04
    Correction.Contrast = 0.12
    Correction.Saturation = 0.15
end

local function ApplyEffects()
    Bloom.Enabled = Settings.bloom
    Correction.Enabled = Settings.correction
    Bloom.Parent = Lighting
    Correction.Parent = Lighting
end

ApplyEffects()

local BloomButton
local CorrectionButton

BloomButton = Button(VisualPage,
    "BLOOM: "..(Settings.bloom and "ON" or "OFF"),
    function()
        Settings.bloom = not Settings.bloom
        ApplyEffects()
        BloomButton.Text = "BLOOM: "..(Settings.bloom and "ON" or "OFF")
    end
)

CorrectionButton = Button(VisualPage,
    "COLOR CORRECTION: "..(Settings.correction and "ON" or "OFF"),
    function()
        Settings.correction = not Settings.correction
        ApplyEffects()
        CorrectionButton.Text =
            "COLOR CORRECTION: "..(Settings.correction and "ON" or "OFF")
    end
)

Button(VisualPage,"RESET VISUAL EFFECTS",function()
    Settings.bloom = false
    Settings.correction = false
    ApplyEffects()
    BloomButton.Text = "BLOOM: OFF"
    CorrectionButton.Text = "COLOR CORRECTION: OFF"
    Notify("Effects reset")
end)

-- THEMES
Section(ThemesPage,"20 DARK EDITION THEMES")

local ThemeNames = {}
for name in pairs(Themes) do
    table.insert(ThemeNames,name)
end
table.sort(ThemeNames)

local function ApplyTheme(name)
    if not Themes[name] then return end

    Settings.theme = name
    Accent = Themes[name]

    HeaderTitle.TextColor3 = Accent
    MainStroke.Color = Accent
    Content.ScrollBarImageColor3 = Accent

    for _,obj in ipairs(GUI:GetDescendants()) do
        if obj:IsA("UIStroke") then
            obj.Color = Accent
        end
    end

    Notify("THEME: "..name)
end

for _,name in ipairs(ThemeNames) do
    Button(ThemesPage,name,function()
        ApplyTheme(name)
    end)
end

-- AUTO EXEC
Section(AutoPage,"PREFERENCES")

Button(AutoPage,"SAVE SETTINGS",function()
    local saved = pcall(function()
        writefile(FileName,HttpService:JSONEncode(Settings))
    end)

    if saved then
        Notify("Settings saved!")
    else
        Notify("Save unavailable in this executor")
    end
end)

-- SETTINGS
Section(SettingsPage,"INTERFACE")

local AnimationButton

AnimationButton = Button(SettingsPage,
    "ANIMATIONS: "..(Settings.animations and "ON" or "OFF"),
    function()
        Settings.animations = not Settings.animations
        AnimationButton.Text =
            "ANIMATIONS: "..(Settings.animations and "ON" or "OFF")
        Notify("Animation preference updated")
    end
)

Button(SettingsPage,"RESET THEME",function()
    ApplyTheme("CHERRY")
end)

Button(SettingsPage,"CLOSE HUB",function()
    GUI:Destroy()
end)

-- EXTRA
Section(ExtraPage,"LIVE INFORMATION")

local FPSLabel = New("TextLabel",{
    Size = UDim2.new(1,0,0,35),
    BackgroundColor3 = Color3.fromRGB(34,34,44),
    Text = "FPS: calculating...",
    TextColor3 = Accent,
    TextSize = 13,
    Font = Enum.Font.GothamBold
},ExtraPage)

Round(FPSLabel,7)

local PingLabel = New("TextLabel",{
    Size = UDim2.new(1,0,0,35),
    BackgroundColor3 = Color3.fromRGB(34,34,44),
    Text = "PING: calculating...",
    TextColor3 = Accent,
    TextSize = 13,
    Font = Enum.Font.GothamBold
},ExtraPage)

Round(PingLabel,7)

local frames = 0
local elapsed = 0

RunService.RenderStepped:Connect(function(dt)
    frames = frames + 1
    elapsed = elapsed + dt

    if elapsed >= 1 then
        FPSLabel.Text = "FPS: "..tostring(math.floor(frames/elapsed))
        frames = 0
        elapsed = 0
    end
end)

task.spawn(function()
    while GUI.Parent do
        local ping = "N/A"

        pcall(function()
            ping = tostring(math.floor(
                Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
            )).." ms"
        end)

        PingLabel.Text = "PING: "..ping
        task.wait(2)
    end
end)

Button(ExtraPage,"COPY JOB ID",function()
    local copied = pcall(function()
        setclipboard(game.JobId)
    end)

    if copied then
        Notify("Job ID copied")
    else
        Notify("Clipboard unavailable")
    end
end)

Button(ExtraPage,"SHOW GAME INFORMATION",function()
    Notify("Place ID: "..tostring(game.PlaceId))
end)

Button(ExtraPage,"NOTIFICATION TEST",function()
    Notify("ADRIC HUB V2 is running!")
end)

-- SIDEBAR BUTTONS
local TabNames = {
    "SCRIPTS",
    "VISUAL",
    "THEMES",
    "AUTO-EXEC",
    "SETTINGS",
    "EXTRA"
}

for _,name in ipairs(TabNames) do
    local tab = New("TextButton",{
        Size = UDim2.new(1,0,0,38),
        BackgroundColor3 = Color3.fromRGB(36,36,46),
        Text = name,
        TextColor3 = Color3.fromRGB(240,240,245),
        TextSize = 11,
        Font = Enum.Font.GothamBold,
        BorderSizePixel = 0
    },Sidebar)

    Round(tab,7)
    Outline(tab)

    tab.MouseButton1Click:Connect(function()
        ShowPage(name)
    end)
end

-- START
ApplyTheme(Settings.theme)
ShowPage("SCRIPTS")
Notify("ADRIC HUB V2 loaded!")
