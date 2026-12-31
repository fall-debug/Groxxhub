--[[
    ====================================================================
    GROXX BOOM // OFFICIAL SCRIPT HUB v1.1 (TRUE ARCEUS X V5 / NEO UI)
    Author  : boom groxx (fall-debug)
    Mission : 100% Free, Keyless & Open-Source Roblox Safety Hub.
    Notice  : Pure Luau UI wrapper. No webhooks, no cookie loggers.
    ====================================================================
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

if PlayerGui:FindFirstChild("GroxxBoom_V5_UI") then
    PlayerGui.GroxxBoom_V5_UI:Destroy()
end

-- State Sistem Pelindung
local AntiFlingOn = true
local AntiVoidOn = true
local LastSafeCFrame = nil
local BlockedEvents = 0
local ConsoleLogs = {
    "[SYSTEM] Groxx Boom V5 Hub Initialized...",
    "[SHIELD] Kinetic Anti-Fling & Anti-Void: ACTIVE",
    "[AUTHOR] boom groxx (fall-debug) // 100% Open-Source"
}

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GroxxBoom_V5_UI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

-- 1. Floating Icon Kotak-Tumpul Khas Arceus X V5 / NEO
local FloatBtn = Instance.new("TextButton")
FloatBtn.Name = "ArceusFloat"
FloatBtn.Size = UDim2.new(0, 44, 0, 44)
FloatBtn.Position = UDim2.new(0.03, 0, 0.22, 0)
FloatBtn.BackgroundColor3 = Color3.fromRGB(13, 13, 18)
FloatBtn.BackgroundTransparency = 0.08
FloatBtn.Text = "GB"
FloatBtn.TextColor3 = Color3.fromRGB(235, 35, 65)
FloatBtn.Font = Enum.Font.GothamBlack
FloatBtn.TextSize = 16
FloatBtn.Active = true
FloatBtn.Draggable = true
FloatBtn.Parent = ScreenGui

local FloatCorner = Instance.new("UICorner", FloatBtn)
FloatCorner.CornerRadius = UDim.new(0, 12)

local FloatStroke = Instance.new("UIStroke", FloatBtn)
FloatStroke.Color = Color3.fromRGB(235, 35, 65)
FloatStroke.Thickness = 1.8

-- 2. Main Container (Hitam Pekat Transparan + Garis Aksen Merah V5)
local MainFrame = Instance.new("Frame")
MainFrame.Name = "V5MainFrame"
MainFrame.Size = UDim2.new(0, 420, 0, 255)
MainFrame.Position = UDim2.new(0.5, -210, 0.22, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(11, 11, 15)
MainFrame.BackgroundTransparency = 0.06
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner", MainFrame)
MainCorner.CornerRadius = UDim.new(0, 10)

local MainStroke = Instance.new("UIStroke", MainFrame)
MainStroke.Color = Color3.fromRGB(40, 40, 52)
MainStroke.Thickness = 1.2

-- Garis Neon Merah Tipis di Paling Atas (Ciri Khas V5)
local TopAccent = Instance.new("Frame", MainFrame)
TopAccent.Size = UDim2.new(1, -20, 0, 2)
TopAccent.Position = UDim2.new(0, 10, 0, 0)
TopAccent.BackgroundColor3 = Color3.fromRGB(235, 35, 65)
TopAccent.BorderSizePixel = 0

-- Top Bar Minimalis
local TopBar = Instance.new("Frame", MainFrame)
TopBar.Size = UDim2.new(1, -54, 0, 32)
TopBar.Position = UDim2.new(0, 54, 0, 2)
TopBar.BackgroundTransparency = 1

local HeaderTitle = Instance.new("TextLabel", TopBar)
HeaderTitle.Size = UDim2.new(1, -70, 1, 0)
HeaderTitle.Position = UDim2.new(0, 6, 0, 0)
HeaderTitle.BackgroundTransparency = 1
HeaderTitle.Text = "GROXX BOOM <font color='#EB2341'>V5</font>  |  <font color='#8E8E9E'>SHIELD & HUB</font>"
HeaderTitle.RichText = true
HeaderTitle.TextColor3 = Color3.fromRGB(240, 240, 245)
HeaderTitle.Font = Enum.Font.GothamBold
HeaderTitle.TextSize = 12
HeaderTitle.TextXAlignment = Enum.TextXAlignment.Left

local MinBtn = Instance.new("TextButton", TopBar)
MinBtn.Size = UDim2.new(0, 24, 0, 22)
MinBtn.Position = UDim2.new(1, -56, 0, 5)
MinBtn.BackgroundColor3 = Color3.fromRGB(24, 24, 32)
MinBtn.Text = "—"
MinBtn.TextColor3 = Color3.fromRGB(200, 200, 210)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 11
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 5)

local CloseBtn = Instance.new("TextButton", TopBar)
CloseBtn.Size = UDim2.new(0, 24, 0, 22)
CloseBtn.Position = UDim2.new(1, -28, 0, 5)
CloseBtn.BackgroundColor3 = Color3.fromRGB(235, 35, 65)
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 11
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 5)

-- 3. Sidebar Ikon Vertikal Super Ramping 48px di Sisi Kiri (Arceus X V5 / NEO Rail)
local IconRail = Instance.new("Frame", MainFrame)
IconRail.Name = "IconRail"
IconRail.Size = UDim2.new(0, 48, 1, -4)
IconRail.Position = UDim2.new(0, 2, 0, 2)
IconRail.BackgroundColor3 = Color3.fromRGB(16, 16, 22)
IconRail.BorderSizePixel = 0
Instance.new("UICorner", IconRail).CornerRadius = UDim.new(0, 9)

local RailDivider = Instance.new("Frame", IconRail)
RailDivider.Size = UDim2.new(0, 1, 1, -12)
RailDivider.Position = UDim2.new(1, 0, 0, 6)
RailDivider.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
RailDivider.BorderSizePixel = 0

-- Logo Kecil di Atas Rail
local RailLogo = Instance.new("TextLabel", IconRail)
RailLogo.Size = UDim2.new(1, 0, 0, 34)
RailLogo.BackgroundTransparency = 1
RailLogo.Text = "GB"
RailLogo.TextColor3 = Color3.fromRGB(235, 35, 65)
RailLogo.Font = Enum.Font.GothamBlack
RailLogo.TextSize = 15

local RailButtonsContainer = Instance.new("Frame", IconRail)
RailButtonsContainer.Size = UDim2.new(1, 0, 1, -42)
RailButtonsContainer.Position = UDim2.new(0, 0, 0, 38)
RailButtonsContainer.BackgroundTransparency = 1

local RailLayout = Instance.new("UIListLayout", RailButtonsContainer)
RailLayout.Padding = UDim.new(0, 8)
RailLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center

-- Area Konten Utama (Kanan Rail)
local ContentPanel = Instance.new("Frame", MainFrame)
ContentPanel.Size = UDim2.new(1, -58, 1, -40)
ContentPanel.Position = UDim2.new(0, 54, 0, 34)
ContentPanel.BackgroundColor3 = Color3.fromRGB(16, 16, 22)
ContentPanel.BorderSizePixel = 0
Instance.new("UICorner", ContentPanel).CornerRadius = UDim.new(0, 8)

-- Sistem Navigasi Tab + Indikator Garis Merah Menyala di Samping Ikon
local Pages = {}
local RailItems = {}

local function CreatePage(name)
    local pg = Instance.new("ScrollingFrame", ContentPanel)
    pg.Name = name .. "_Page"
    pg.Size = UDim2.new(1, -12, 1, -12)
    pg.Position = UDim2.new(0, 6, 0, 6)
    pg.BackgroundTransparency = 1
    pg.ScrollBarThickness = 3
    pg.ScrollBarImageColor3 = Color3.fromRGB(235, 35, 65)
    pg.Visible = false
    Pages[name] = pg
    return pg
end

local HomePage = CreatePage("HOME")
local ExecPage = CreatePage("EXEC")
local HubPage = CreatePage("HUB")
local ConsolePage = CreatePage("CONSOLE")

local function SelectTab(tabName)
    for name, pg in pairs(Pages) do
        pg.Visible = (name == tabName)
    end
    for name, item in pairs(RailItems) do
        local isSelected = (name == tabName)
        item.Indicator.Visible = isSelected
        item.Button.BackgroundColor3 = isSelected and Color3.fromRGB(30, 18, 24) or Color3.fromRGB(22, 22, 30)
        item.Button.TextColor3 = isSelected and Color3.fromRGB(235, 35, 65) or Color3.fromRGB(150, 150, 165)
    end
end

local function AddRailIcon(tabName, iconSymbol)
    local holder = Instance.new("Frame", RailButtonsContainer)
    holder.Size = UDim2.new(1, 0, 0, 34)
    holder.BackgroundTransparency = 1

    -- Garis indikator merah menyala di kiri ikon (Ciri khas Arceus X V5)
    local indicator = Instance.new("Frame", holder)
    indicator.Size = UDim2.new(0, 3, 0, 22)
    indicator.Position = UDim2.new(0, 1, 0.5, -11)
    indicator.BackgroundColor3 = Color3.fromRGB(235, 35, 65)
    indicator.BorderSizePixel = 0
    indicator.Visible = false
    Instance.new("UICorner", indicator).CornerRadius = UDim.new(1, 0)

    local btn = Instance.new("TextButton", holder)
    btn.Size = UDim2.new(0, 34, 0, 34)
    btn.Position = UDim2.new(0.5, -17, 0, 0)
    btn.BackgroundColor3 = Color3.fromRGB(22, 22, 30)
    btn.Text = iconSymbol
    btn.TextColor3 = Color3.fromRGB(150, 150, 165)
    btn.Font = Enum.Font.Code
    btn.TextSize = 14
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)

    btn.MouseButton1Click:Connect(function()
        SelectTab(tabName)
    end)

    RailItems[tabName] = {Button = btn, Indicator = indicator}
end

AddRailIcon("HOME", "⌂")
AddRailIcon("EXEC", ">_")
AddRailIcon("HUB", "❖")
AddRailIcon("CONSOLE", "≡")

-- Fungsi Log ke Console
local ConsoleLabel
local function LogMsg(msg)
    table.insert(ConsoleLogs, msg)
    if #ConsoleLogs > 15 then
        table.remove(ConsoleLogs, 1)
    end
    if ConsoleLabel then
        ConsoleLabel.Text = table.concat(ConsoleLogs, "\n")
    end
end

-- === TAB 1: HOME / SHIELD CONTROL ===
local HomeLayout = Instance.new("UIListLayout", HomePage)
HomeLayout.Padding = UDim.new(0, 6)

local Banner = Instance.new("Frame", HomePage)
Banner.Size = UDim2.new(1, -4, 0, 48)
Banner.BackgroundColor3 = Color3.fromRGB(24, 16, 22)
Instance.new("UICorner", Banner).CornerRadius = UDim.new(0, 7)
local BannerStroke = Instance.new("UIStroke", Banner)
BannerStroke.Color = Color3.fromRGB(235, 35, 65)
BannerStroke.Thickness = 1

local BannerText = Instance.new("TextLabel", Banner)
BannerText.Size = UDim2.new(1, -16, 1, 0)
BannerText.Position = UDim2.new(0, 10, 0, 0)
BannerText.BackgroundTransparency = 1
BannerText.Text = "Welcome, " .. LocalPlayer.Name .. "\n<font color='#EB2341'>Groxx Boom Safety Protocol: ACTIVE (Keyless)</font>"
BannerText.RichText = true
BannerText.TextColor3 = Color3.fromRGB(235, 235, 240)
BannerText.Font = Enum.Font.GothamBold
BannerText.TextSize = 11
BannerText.TextXAlignment = Enum.TextXAlignment.Left

local function AddHomeToggle(title, sub, btnText, callback)
    local row = Instance.new("Frame", HomePage)
    row.Size = UDim2.new(1, -4, 0, 42)
    row.BackgroundColor3 = Color3.fromRGB(22, 22, 30)
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 7)

    local t = Instance.new("TextLabel", row)
    t.Size = UDim2.new(1, -82, 0, 18)
    t.Position = UDim2.new(0, 10, 0, 4)
    t.BackgroundTransparency = 1
    t.Text = title
    t.TextColor3 = Color3.fromRGB(240, 240, 245)
    t.Font = Enum.Font.GothamBold
    t.TextSize = 11
    t.TextXAlignment = Enum.TextXAlignment.Left

    local s = Instance.new("TextLabel", row)
    s.Size = UDim2.new(1, -82, 0, 15)
    s.Position = UDim2.new(0, 10, 0, 22)
    s.BackgroundTransparency = 1
    s.Text = sub
    s.TextColor3 = Color3.fromRGB(145, 145, 160)
    s.Font = Enum.Font.Gotham
    s.TextSize = 10
    s.TextXAlignment = Enum.TextXAlignment.Left

    local b = Instance.new("TextButton", row)
    b.Size = UDim2.new(0, 66, 0, 24)
    b.Position = UDim2.new(1, -74, 0.5, -12)
    b.BackgroundColor3 = Color3.fromRGB(235, 35, 65)
    b.Text = btnText
    b.TextColor3 = Color3.fromRGB(255, 255, 255)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 10
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)

    b.MouseButton1Click:Connect(function()
        callback(b)
    end)
end

AddHomeToggle("Kinetic Anti-Fling Shield", "Blokir otomatis tabrakan flinger", "ON", function(btn)
    AntiFlingOn = not AntiFlingOn
    btn.Text = AntiFlingOn and "ON" or "OFF"
    btn.BackgroundColor3 = AntiFlingOn and Color3.fromRGB(235, 35, 65) or Color3.fromRGB(45, 45, 58)
    LogMsg("[SHIELD] Anti-Fling set to: " .. tostring(AntiFlingOn))
end)

AddHomeToggle("Safe Recall (Anti-Void)", "Teleport balik ke titik aman terakhir", "RECALL", function()
    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if hrp and LastSafeCFrame then
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.CFrame = LastSafeCFrame
        LogMsg("[RECALL] Teleported to last safe coordinate.")
    end
end)

AddHomeToggle("UI Scale (Kecil / Normal)", "Sesuaikan ukuran panel untuk HP", "NORMAL", function(btn)
    if btn.Text == "NORMAL" then
        MainFrame.Size = UDim2.new(0, 350, 0, 215)
        btn.Text = "COMPACT"
    else
        MainFrame.Size = UDim2.new(0, 420, 0, 255)
        btn.Text = "NORMAL"
    end
end)

HomePage.CanvasSize = UDim2.new(0, 0, 0, 195)

-- === TAB 2: EXECUTOR EDITOR (GAYA V5 DARK CODE BOX) ===
local CodeScroll = Instance.new("ScrollingFrame", ExecPage)
CodeScroll.Size = UDim2.new(1, -4, 1, -34)
CodeScroll.BackgroundColor3 = Color3.fromRGB(9, 9, 13)
CodeScroll.BorderSizePixel = 0
CodeScroll.CanvasSize = UDim2.new(0, 0, 0, 320)
CodeScroll.ScrollBarThickness = 4
Instance.new("UICorner", CodeScroll).CornerRadius = UDim.new(0, 6)

local EditorBox = Instance.new("TextBox", CodeScroll)
EditorBox.Size = UDim2.new(1, -10, 1, 0)
EditorBox.Position = UDim2.new(0, 6, 0, 4)
EditorBox.BackgroundTransparency = 1
EditorBox.Text = '-- GROXX BOOM V5 EXECUTOR\nprint("Groxx Boom V5 Ready!")'
EditorBox.PlaceholderText = "-- Paste atau ketik script Lua di sini..."
EditorBox.TextColor3 = Color3.fromRGB(230, 230, 240)
EditorBox.Font = Enum.Font.Code
EditorBox.TextSize = 11
EditorBox.TextXAlignment = Enum.TextXAlignment.Left
EditorBox.TextYAlignment = Enum.TextYAlignment.Top
EditorBox.MultiLine = true
EditorBox.ClearTextOnFocus = false
EditorBox.TextWrapped = true

local ExecBtn = Instance.new("TextButton", ExecPage)
ExecBtn.Size = UDim2.new(0.32, 0, 0, 26)
ExecBtn.Position = UDim2.new(0, 0, 1, -28)
ExecBtn.BackgroundColor3 = Color3.fromRGB(235, 35, 65)
ExecBtn.Text = "EXECUTE"
ExecBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ExecBtn.Font = Enum.Font.GothamBold
ExecBtn.TextSize = 10
Instance.new("UICorner", ExecBtn).CornerRadius = UDim.new(0, 5)

local ClearBtn = Instance.new("TextButton", ExecPage)
ClearBtn.Size = UDim2.new(0.32, 0, 0, 26)
ClearBtn.Position = UDim2.new(0.34, 0, 1, -28)
ClearBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
ClearBtn.Text = "CLEAR"
ClearBtn.TextColor3 = Color3.fromRGB(220, 220, 230)
ClearBtn.Font = Enum.Font.GothamBold
ClearBtn.TextSize = 10
Instance.new("UICorner", ClearBtn).CornerRadius = UDim.new(0, 5)

local PasteBtn = Instance.new("TextButton", ExecPage)
PasteBtn.Size = UDim2.new(0.32, 0, 0, 26)
PasteBtn.Position = UDim2.new(0.68, 0, 1, -28)
PasteBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
PasteBtn.Text = "PASTE"
PasteBtn.TextColor3 = Color3.fromRGB(220, 220, 230)
PasteBtn.Font = Enum.Font.GothamBold
PasteBtn.TextSize = 10
Instance.new("UICorner", PasteBtn).CornerRadius = UDim.new(0, 5)

ExecBtn.MouseButton1Click:Connect(function()
    local fn, err = loadstring(EditorBox.Text)
    if not fn then
        LogMsg("[ERR] Syntax Error: " .. tostring(err))
        SelectTab("CONSOLE")
        return
    end
    local ok, runErr = pcall(fn)
    if ok then
        LogMsg("[EXEC] Custom script executed successfully.")
    else
        LogMsg("[ERR] Runtime Error: " .. tostring(runErr))
        SelectTab("CONSOLE")
    end
end)

ClearBtn.MouseButton1Click:Connect(function()
    EditorBox.Text = ""
end)

PasteBtn.MouseButton1Click:Connect(function()
    if getclipboard then
        EditorBox.Text = tostring(getclipboard())
    end
end)

-- === TAB 3: SCRIPT HUB (KOLEKSI KARYA BOOM GROXX / FALL-DEBUG) ===
local HubLayout = Instance.new("UIListLayout", HubPage)
HubLayout.Padding = UDim.new(0, 6)

local HubScripts = {
    {
        Title = "GroxxBoom Protector v1",
        Desc = "Full Anti-Fling + Player Blacklist Menu",
        Url = "https://raw.githubusercontent.com/fall-debug/GroxxBoom/refs/heads/main/GroxxBoom_Protector.lua"
    },
    {
        Title = "CasperLab Terminal 98 v2",
        Desc = "Retro Windows 98 Mod & Command Menu",
        Url = "https://raw.githubusercontent.com/fall-debug/CasperLab/refs/heads/main/CasperLab_Terminal98-v2.lua"
    },
    {
        Title = "GTA 1 Weapon HUD",
        Desc = "Classic Top-Down Weapon & Ammo HUD",
        Url = "https://raw.githubusercontent.com/fall-debug/Cta1hud/refs/heads/main/GTA1_WeaponHUD.lua"
    },
    {
        Title = "FallDebug Terminal v2",
        Desc = "Slash Command & Protection Hub",
        Url = "https://raw.githubusercontent.com/fall-debug/FallDebug/refs/heads/main/FallDebug-Terminal-v2.lua"
    },
    {
        Title = "Rocky Mod Pack v2",
        Desc = "All-in-One Safety & Utility Pack",
        Url = "https://raw.githubusercontent.com/fall-debug/Packrocky/refs/heads/main/RockyModPack-v2.lua"
    }
}

for _, item in ipairs(HubScripts) do
    local card = Instance.new("Frame", HubPage)
    card.Size = UDim2.new(1, -4, 0, 44)
    card.BackgroundColor3 = Color3.fromRGB(22, 22, 30)
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 7)

    local t = Instance.new("TextLabel", card)
    t.Size = UDim2.new(1, -76, 0, 18)
    t.Position = UDim2.new(0, 10, 0, 4)
    t.BackgroundTransparency = 1
    t.Text = item.Title
    t.TextColor3 = Color3.fromRGB(245, 245, 250)
    t.Font = Enum.Font.GothamBold
    t.TextSize = 11
    t.TextXAlignment = Enum.TextXAlignment.Left

    local d = Instance.new("TextLabel", card)
    d.Size = UDim2.new(1, -76, 0, 15)
    d.Position = UDim2.new(0, 10, 0, 22)
    d.BackgroundTransparency = 1
    d.Text = item.Desc
    d.TextColor3 = Color3.fromRGB(145, 145, 160)
    d.Font = Enum.Font.Gotham
    d.TextSize = 10
    d.TextXAlignment = Enum.TextXAlignment.Left

    local runBtn = Instance.new("TextButton", card)
    runBtn.Size = UDim2.new(0, 60, 0, 24)
    runBtn.Position = UDim2.new(1, -68, 0.5, -12)
    runBtn.BackgroundColor3 = Color3.fromRGB(235, 35, 65)
    runBtn.Text = "RUN"
    runBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    runBtn.Font = Enum.Font.GothamBold
    runBtn.TextSize = 10
    Instance.new("UICorner", runBtn).CornerRadius = UDim.new(0, 5)

    runBtn.MouseButton1Click:Connect(function()
        LogMsg("[HUB] Fetching " .. item.Title .. "...")
        task.spawn(function()
            local ok, err = pcall(function()
                loadstring(game:HttpGet(item.Url))()
            end)
            if ok then
                LogMsg("[HUB] Loaded: " .. item.Title)
            else
                LogMsg("[ERR] Failed to load " .. item.Title .. " (Cek Repo/File)")
                SelectTab("CONSOLE")
            end
        end)
    end)
end

HubPage.CanvasSize = UDim2.new(0, 0, 0, #HubScripts * 50)

-- === TAB 4: CONSOLE OUTPUT ===
ConsoleLabel = Instance.new("TextLabel", ConsolePage)
ConsoleLabel.Size = UDim2.new(1, -8, 1, -8)
ConsoleLabel.Position = UDim2.new(0, 4, 0, 4)
ConsoleLabel.BackgroundTransparency = 1
ConsoleLabel.Text = table.concat(ConsoleLogs, "\n")
ConsoleLabel.TextColor3 = Color3.fromRGB(130, 230, 160)
ConsoleLabel.Font = Enum.Font.Code
ConsoleLabel.TextSize = 11
ConsoleLabel.TextXAlignment = Enum.TextXAlignment.Left
ConsoleLabel.TextYAlignment = Enum.TextYAlignment.Top
ConsoleLabel.TextWrapped = true

-- Kontrol Buka / Tutup Menu
MinBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
end)

FloatBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Default Buka Tab HOME
SelectTab("HOME")

-- Loop Perlindungan Real-Time
RunService.Heartbeat:Connect(function()
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum then return end

    if hum.FloorMaterial ~= Enum.Material.Air and hrp.AssemblyLinearVelocity.Magnitude < 45 then
        LastSafeCFrame = hrp.CFrame
    end

    if AntiVoidOn and hrp.Position.Y < (workspace.FallenPartsDestroyHeight + 15) and LastSafeCFrame then
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.CFrame = LastSafeCFrame + Vector3.new(0, 3, 0)
        LogMsg("[ANTI-VOID] Saved from falling into void.")
    end

    if not AntiFlingOn then return end

    if hrp.AssemblyLinearVelocity.Magnitude > 110 then
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.AssemblyAngularVelocity = Vector3.zero
        if LastSafeCFrame then hrp.CFrame = LastSafeCFrame end
        BlockedEvents += 1
        LogMsg("[SHIELD] Fling blocked! Total: " .. tostring(BlockedEvents))
    end

    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            local thrp = plr.Character:FindFirstChild("HumanoidRootPart")
            if thrp and (thrp.AssemblyAngularVelocity.Magnitude > 50 or thrp.AssemblyLinearVelocity.Magnitude > 100) then
                for _, p in ipairs(plr.Character:GetDescendants()) do
                    if p:IsA("BasePart") then p.CanCollide = false end
                end
            end
        end
    end
end)
