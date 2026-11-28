--====================================================
--              ADRIC HUB V2
--                DARK EDITION
--                  BY ADRIAN
--====================================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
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
    animations = true,
    autoExecute = false
}

pcall(function()
    if isfile and readfile and isfile(FileName) then
        local data = HttpService:JSONDecode(readfile(FileName))
        for key,value in pairs(data) do
            if Settings[key] ~= nil then
                Settings[key] = value
            end
        end
    end
end)

local Accent = Themes[Settings.theme] or Themes.CHERRY

-- CLEAN OLD GUI
pcall(function()
    local old = game:GetService("CoreGui"):FindFirstChild("ADRIC_HUB_V2")
    if old then old:Destroy() end
end)

-- GUI
local GUI = Instance.new("ScreenGui")
GUI.Name = "ADRIC_HUB_V2"
GUI.ResetOnSpawn = false
GUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local success = pcall(function()
    GUI.Parent = game:GetService("CoreGui")
end)

if not success or not GUI.Parent then
    GUI.Parent = Player:WaitForChild("PlayerGui")
end

local Connections = {}

local function Track(connection)
    table.insert(Connections,connection)
    return connection
end

local function New(class,props,parent)
    local obj = Instance.new(class)
    for k,v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local function Round(obj,radius)
    New("UICorner",{
        CornerRadius = UDim.new(0,radius or 8)
    },obj)
end

local function Outline(obj)
    return New("UIStroke",{
        Color = Accent,
        Thickness = 1.3
    },obj)
end

local function CopyText(value)
    local copied = pcall(function()
        if setclipboard then
            setclipboard(tostring(value))
        elseif toclipboard then
            toclipboard(tostring(value))
        else
            error("Clipboard unavailable")
        end
    end)
    return copied
end

local function Notify(message)
    local toast = New("TextLabel",{
        Size = UDim2.fromOffset(255,40),
        Position = UDim2.new(1,-270,1,-55),
        BackgroundColor3 = Color3.fromRGB(25,25,32),
        Text = "ADRIC HUB  |  "..message,
        TextColor3 = Accent,
        TextSize = 12,
        Font = Enum.Font.GothamBold,
        BorderSizePixel = 0,
        ZIndex = 50
    },GUI)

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

local Scale = New("UIScale",{
    Scale = 1
},Main)

local function UpdateScale()
    local camera = workspace.CurrentCamera
    if camera then
        Scale.Scale = math.clamp(camera.ViewportSize.X/620,0.65,1)
    end
end

UpdateScale()

if workspace.CurrentCamera then
    Track(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(UpdateScale))
end

-- FLOATING TAB
local Floating = New("Frame",{
    Size = UDim2.fromOffset(135,38),
    Position = UDim2.new(0,15,0.5,0),
    BackgroundColor3 = Color3.fromRGB(20,20,27),
    Visible = false,
    BorderSizePixel = 0,
    ZIndex = 30
},GUI)

Round(Floating,9)
local FloatingStroke = Outline(Floating)

local Reopen = New("TextButton",{
    Size = UDim2.new(1,-36,1,0),
    BackgroundTransparency = 1,
    Text = "ADRIC HUB",
    TextColor3 = Accent,
    TextSize = 12,
    Font = Enum.Font.GothamBold,
    BorderSizePixel = 0,
    ZIndex = 31
},Floating)

local Close = New("TextButton",{
    Size = UDim2.fromOffset(29,30),
    Position = UDim2.new(1,-32,0,4),
    BackgroundColor3 = Color3.fromRGB(170,35,45),
    Text = "X",
    TextColor3 = Color3.new(1,1,1),
    TextSize = 13,
    Font = Enum.Font.GothamBold,
    BorderSizePixel = 0,
    ZIndex = 32
},Floating)

Round(Close,7)

-- HEADER
local Header = New("Frame",{
    Size = UDim2.new(1,0,0,48),
    BackgroundColor3 = Color3.fromRGB(25,25,33),
    BorderSizePixel = 0
},Main)

Round(Header,12)

local HeaderTitle = New("TextLabel",{
    Size = UDim2.new(1,-55,1,0),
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

-- DRAG MAIN
local dragging = false
local dragStart
local startPosition

Track(Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
    end
end))

Track(UIS.InputChanged:Connect(function(input)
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
end))

Track(UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end))

-- SIDEBAR
local Sidebar = New("Frame",{
    Size = UDim2.new(0,145,1,-60),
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
    Size = UDim2.new(1,-170,1,-65),
    Position = UDim2.fromOffset(160,55),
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

local function TextBox(parent,placeholder)
    local box = New("TextBox",{
        Size = UDim2.new(1,0,0,38),
        BackgroundColor3 = Color3.fromRGB(30,30,40),
        Text = "",
        PlaceholderText = placeholder,
        PlaceholderColor3 = Color3.fromRGB(150,150,160),
        TextColor3 = Color3.new(1,1,1),
        TextSize = 12,
        Font = Enum.Font.Gotham,
        ClearTextOnFocus = false,
        BorderSizePixel = 0
    },parent)
    Round(box,7)
    Outline(box)
    return box
end

-- SIX PAGES
local ScriptsPage = CreatePage("SCRIPTS")
local RDMPage = CreatePage("ADRIC AUTO RDM")
local AutoPage = CreatePage("AUTO EXECUTE")
local AdminPage = CreatePage("ADMINS")
local ToolsPage = CreatePage("ADRIC TOOLS")
local ThemesPage = CreatePage("THEMES")

-- SCRIPTS: ON / OFF SWITCHES
Section(ScriptsPage,"SCRIPT CONTROLS")

local ScriptStates = {
    speed = false,
    jump = false,
    esp = false,
    grab = false
}

local function MakeToggle(parent,label,key)
    local toggleButton

    toggleButton = Button(parent,label..": OFF",function()
        ScriptStates[key] = not ScriptStates[key]

        toggleButton.Text = label..": "..(
            ScriptStates[key] and "ON" or "OFF"
        )

        Notify(label.." "..(
            ScriptStates[key] and "ON" or "OFF"
        ))
    end)

    return toggleButton
end

MakeToggle(ScriptsPage,"SPEED BOOST","speed")
MakeToggle(ScriptsPage,"INFINITE JUMP","jump")
MakeToggle(ScriptsPage,"ESP PLAYERS","esp")
MakeToggle(ScriptsPage,"AUTO GRAB","grab")

-- VISUAL EFFECTS
Section(ScriptsPage,"LIGHTING EFFECTS")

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

BloomButton = Button(ScriptsPage,
    "BLOOM: "..(Settings.bloom and "ON" or "OFF"),
    function()
        Settings.bloom = not Settings.bloom
        ApplyEffects()
        BloomButton.Text = "BLOOM: "..(Settings.bloom and "ON" or "OFF")
    end
)

CorrectionButton = Button(ScriptsPage,
    "COLOR CORRECTION: "..(Settings.correction and "ON" or "OFF"),
    function()
        Settings.correction = not Settings.correction
        ApplyEffects()
        CorrectionButton.Text = "COLOR CORRECTION: "..(Settings.correction and "ON" or "OFF")
    end
)

-- ADRIC AUTO RDM
Section(RDMPage,"ADRIC AUTO RDM")

local rdmEnabled = false
local Codes = {}

local RDMStatus = New("TextLabel",{
    Size = UDim2.new(1,0,0,34),
    BackgroundColor3 = Color3.fromRGB(25,45,30),
    Text = "AUTO RDM: OFF",
    TextColor3 = Color3.fromRGB(100,255,130),
    TextSize = 13,
    Font = Enum.Font.GothamBold
},RDMPage)
Round(RDMStatus,7)

local RDMWindow = New("Frame",{
    Size = UDim2.fromOffset(175,65),
    Position = UDim2.new(0,15,0.5,-30),
    BackgroundColor3 = Color3.fromRGB(15,35,22),
    BorderSizePixel = 0,
    Visible = false,
    ZIndex = 30
},GUI)
Round(RDMWindow,9)

New("UIStroke",{
    Color = Color3.fromRGB(70,255,110),
    Thickness = 1.5
},RDMWindow)

New("TextLabel",{
    Size = UDim2.new(1,0,1,0),
    BackgroundTransparency = 1,
    Text = "ADRIC AUTO RDM\nSTATUS: ON",
    TextColor3 = Color3.fromRGB(100,255,130),
    TextSize = 12,
    Font = Enum.Font.GothamBold,
    ZIndex = 31
},RDMWindow)

Button(RDMPage,"AUTO RDM: ON / OFF",function()
    rdmEnabled = not rdmEnabled
    RDMStatus.Text = "AUTO RDM: "..(rdmEnabled and "ON" or "OFF")
    RDMWindow.Visible = rdmEnabled
    Notify("AUTO RDM "..(rdmEnabled and "ON" or "OFF"))
end)

Section(RDMPage,"CODE LIST")
local CodeInput = TextBox(RDMPage,"Enter a code manually...")

local CodeList = New("ScrollingFrame",{
    Size = UDim2.new(1,0,0,125),
    BackgroundColor3 = Color3.fromRGB(27,27,36),
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    CanvasSize = UDim2.new(0,0,0,0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y
},RDMPage)
Round(CodeList,7)

New("UIListLayout",{
    Padding = UDim.new(0,5),
    SortOrder = Enum.SortOrder.LayoutOrder
},CodeList)

New("UIPadding",{
    PaddingTop = UDim.new(0,6),
    PaddingLeft = UDim.new(0,6),
    PaddingRight = UDim.new(0,6)
},CodeList)

local function RefreshCodes()
    for _,child in ipairs(CodeList:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end

    for _,code in ipairs(Codes) do
        local b = New("TextButton",{
            Size = UDim2.new(1,-5,0,30),
            BackgroundColor3 = Color3.fromRGB(40,40,50),
            Text = code.."  |  COPY",
            TextColor3 = Color3.new(1,1,1),
            TextSize = 11,
            Font = Enum.Font.GothamBold,
            BorderSizePixel = 0
        },CodeList)
        Round(b,6)
        b.MouseButton1Click:Connect(function()
            if CopyText(code) then
                Notify("Code copied")
            else
                Notify("Clipboard unavailable")
            end
        end)
    end
end

Button(RDMPage,"ADD CODE TO LIST",function()
    local code = CodeInput.Text
    if code == "" then
        Notify("Enter a code first")
        return
    end
    table.insert(Codes,code)
    CodeInput.Text = ""
    RefreshCodes()
    Notify("Code added")
end)

Button(RDMPage,"CLEAR CODE LIST",function()
    table.clear(Codes)
    RefreshCodes()
    Notify("Code list cleared")
end)

New("TextLabel",{
    Size = UDim2.new(1,0,0,48),
    BackgroundTransparency = 1,
    Text = "Add codes manually. This panel does not intercept other players' messages.",
    TextColor3 = Color3.fromRGB(180,180,190),
    TextSize = 11,
    TextWrapped = true,
    Font = Enum.Font.Gotham
},RDMPage)

-- AUTO EXECUTE
Section(AutoPage,"AUTO EXECUTE PREFERENCES")

local AutoButton
AutoButton = Button(AutoPage,
    "AUTO EXECUTE: "..(Settings.autoExecute and "ON" or "OFF"),
    function()
        Settings.autoExecute = not Settings.autoExecute
        AutoButton.Text = "AUTO EXECUTE: "..(Settings.autoExecute and "ON" or "OFF")
        Notify("Preference updated")
    end
)

Button(AutoPage,"SAVE SETTINGS",function()
    local saved = pcall(function()
        writefile(FileName,HttpService:JSONEncode(Settings))
    end)
    Notify(saved and "Settings saved!" or "Save unavailable")
end)

New("TextLabel",{
    Size = UDim2.new(1,0,0,48),
    BackgroundTransparency = 1,
    Text = "Saves your preference locally. Does not inject scripts or bypass protections.",
    TextColor3 = Color3.fromRGB(180,180,190),
    TextSize = 11,
    TextWrapped = true,
    Font = Enum.Font.Gotham
},AutoPage)

-- ADMINS
Section(AdminPage,"ADMIN UTILITIES")

Button(AdminPage,"COPY HUB ID",function()
    if CopyText(game.PlaceId) then
        Notify("Hub ID copied")
    else
        Notify("Clipboard unavailable")
    end
end)

Button(AdminPage,"COPY USERNAME",function()
    local username = "@"..Player.Name
    if CopyText(username) then
        Notify("Username copied: "..username)
    else
        Notify("Clipboard unavailable")
    end
end)

local UsernameLabel = New("TextLabel",{
    Size = UDim2.new(1,0,0,35),
    BackgroundColor3 = Color3.fromRGB(34,34,44),
    Text = "USERNAME: @"..Player.Name,
    TextColor3 = Accent,
    TextSize = 12,
    Font = Enum.Font.GothamBold
},AdminPage)
Round(UsernameLabel,7)

-- ADRIC TOOLS
Section(ToolsPage,"PLAYER INFORMATION")

local PlayerInfo = New("Frame",{
    Size = UDim2.new(1,0,0,100),
    BackgroundColor3 = Color3.fromRGB(30,30,40),
    BorderSizePixel = 0
},ToolsPage)
Round(PlayerInfo,8)
Outline(PlayerInfo)

New("TextLabel",{
    Size = UDim2.new(1,-15,1,-10),
    Position = UDim2.fromOffset(8,5),
    BackgroundTransparency = 1,
    Text = "PLAYER: "..Player.Name..
        "\nUSERNAME: @"..Player.Name..
        "\nUSER ID: "..tostring(Player.UserId),
    TextColor3 = Color3.fromRGB(240,240,245),
    TextSize = 12,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left
},PlayerInfo)

Button(ToolsPage,"COPY PLAYER ID",function()
    if CopyText(Player.UserId) then
        Notify("Player ID copied")
    else
        Notify("Clipboard unavailable")
    end
end)

Button(ToolsPage,"COPY USERNAME",function()
    if CopyText("@"..Player.Name) then
        Notify("Username copied")
    else
        Notify("Clipboard unavailable")
    end
end)

Section(ToolsPage,"LIVE FPS COUNTER")

local FPSOverlay = New("TextLabel",{
    Size = UDim2.fromOffset(115,28),
    Position = UDim2.new(0,8,0,8),
    BackgroundColor3 = Color3.fromRGB(15,15,20),
    BackgroundTransparency = 0.15,
    Text = "FPS: --",
    TextColor3 = Color3.fromRGB(255,55,55),
    TextSize = 14,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Center,
    ZIndex = 100
},GUI)
Round(FPSOverlay,6)

New("UIStroke",{
    Color = Color3.fromRGB(150,35,35),
    Thickness = 1
},FPSOverlay)

local frames = 0
local elapsed = 0

Track(RunService.RenderStepped:Connect(function(dt)
    frames = frames+1
    elapsed = elapsed+dt
    if elapsed >= 1 then
        FPSOverlay.Text = "FPS: "..tostring(math.floor(frames/elapsed))
        frames = 0
        elapsed = 0
    end
end))

Button(ToolsPage,"TOGGLE FPS DISPLAY",function()
    FPSOverlay.Visible = not FPSOverlay.Visible
    Notify("FPS display "..(FPSOverlay.Visible and "ON" or "OFF"))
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
    FloatingStroke.Color = Accent
    Reopen.TextColor3 = Accent
    Content.ScrollBarImageColor3 = Accent
    UsernameLabel.TextColor3 = Accent

    for _,obj in ipairs(GUI:GetDescendants()) do
        if obj:IsA("UIStroke") and obj ~= RDMWindow:FindFirstChildOfClass("UIStroke") then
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

-- SIDEBAR TABS
local TabNames = {
    "SCRIPTS",
    "ADRIC AUTO RDM",
    "AUTO EXECUTE",
    "ADMINS",
    "ADRIC TOOLS",
    "THEMES"
}

for _,name in ipairs(TabNames) do
    local tab = New("TextButton",{
        Size = UDim2.new(1,0,0,38),
        BackgroundColor3 = Color3.fromRGB(36,36,46),
        Text = name,
        TextColor3 = Color3.fromRGB(240,240,245),
        TextSize = 10,
        Font = Enum.Font.GothamBold,
        BorderSizePixel = 0
    },Sidebar)

    Round(tab,7)
    Outline(tab)

    tab.MouseButton1Click:Connect(function()
        ShowPage(name)
    end)
end

-- MINIMIZE / REOPEN
Minimize.MouseButton1Click:Connect(function()
    Main.Visible = false
    Floating.Visible = true
end)

Reopen.MouseButton1Click:Connect(function()
    Main.Visible = true
    Floating.Visible = false
end)

-- CLOSE COMPLETELY
local closed = false

Close.MouseButton1Click:Connect(function()
    if closed then return end
    closed = true

    for _,connection in ipairs(Connections) do
        pcall(function()
            connection:Disconnect()
        end)
    end

    pcall(function()
        Bloom.Enabled = false
        Correction.Enabled = false
    end)

    GUI:Destroy()
end)

-- START
ApplyTheme(Settings.theme)
ShowPage("SCRIPTS")
Notify("ADRIC HUB V2 DARK EDITION loaded!")
