-- ╔═══════════════════════════════════════════════╗
--   ✦ EXO HUB | UI Framework Test
--   discord.gg/TzNds43vb
-- ╚═══════════════════════════════════════════════╝

if not game:IsLoaded() then game.Loaded:Wait() end

local Players        = game:GetService("Players")
local TweenService   = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService     = game:GetService("RunService")

local player         = Players.LocalPlayer

-- ╔══════════════════════════════════╗
--   THEME
-- ╚══════════════════════════════════╝

local Theme = {
    -- Backgrounds
    BG          = Color3.fromRGB(8,  11, 20),   -- Main window
    BG_CARD     = Color3.fromRGB(12, 16, 28),   -- Feature rows
    BG_SIDEBAR  = Color3.fromRGB(6,  9,  18),   -- Sidebar
    BG_HEADER   = Color3.fromRGB(10, 14, 24),   -- Header

    -- Accents
    CYAN        = Color3.fromRGB(56,  189, 248), -- Primary glow
    CYAN_DIM    = Color3.fromRGB(30,  100, 140), -- Dimmed accent
    MINT        = Color3.fromRGB(52,  211, 153), -- Toggle ON
    PURPLE      = Color3.fromRGB(139, 92,  246), -- Accent 2
    RED         = Color3.fromRGB(248, 68,  68),  -- Danger/close

    -- Text
    TEXT        = Color3.fromRGB(241, 245, 249), -- Primary text
    TEXT_MUTED  = Color3.fromRGB(100, 116, 139), -- Secondary text
    TEXT_DIM    = Color3.fromRGB(51,  65,  85),  -- Very dim

    -- Toggle
    TOGGLE_OFF  = Color3.fromRGB(20,  26,  44),
    TOGGLE_ON   = Color3.fromRGB(56,  189, 248),
}

-- ╔══════════════════════════════════╗
--   ICON ASSET IDs
--   Replace these with your own IDs
--   when you upload them to Roblox!
-- ╚══════════════════════════════════╝

local Icons = {
    -- Sidebar categories
    home      = "rbxassetid://11963537778",  -- Home
    shield    = "rbxassetid://11963557836",  -- God Mode / Survival
    rocket    = "rbxassetid://11963544123",  -- Movement
    eye       = "rbxassetid://11963522914",  -- Visuals / ESP
    settings  = "rbxassetid://11963556463",  -- Settings
    teleport  = "rbxassetid://11963548914",  -- Teleport

    -- Features
    heart     = "rbxassetid://11963530583",  -- God Mode
    lightning = "rbxassetid://11963534298",  -- Speed
    wings     = "rbxassetid://11963561234",  -- Fly
    ghost     = "rbxassetid://11963526871",  -- Noclip
    star      = "rbxassetid://11963558912",  -- Fullbright
    target    = "rbxassetid://11963546231",  -- ESP Players
    skull     = "rbxassetid://11963553219",  -- ESP Monsters

    -- Window controls
    close     = "rbxassetid://11963519871",
    minimize  = "rbxassetid://11963538921",

    -- Logo background (replace with your Exo Hub logo!)
    logo_bg   = "rbxassetid://0",
}

-- ╔══════════════════════════════════╗
--   HELPERS
-- ╚══════════════════════════════════╝

local function tween(obj, t, props)
    TweenService:Create(obj, TweenInfo.new(t, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), props):Play()
end

local function corner(obj, r)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, r or 10)
    c.Parent = obj
    return c
end

local function stroke(obj, color, thickness, transparency)
    local s = Instance.new("UIStroke")
    s.Color = color or Theme.CYAN
    s.Thickness = thickness or 1
    s.Transparency = transparency or 0.5
    s.LineJoinMode = Enum.LineJoinMode.Round
    s.Parent = obj
    return s
end

local function label(parent, text, size, color, font, xalign)
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextSize = size or 13
    l.TextColor3 = color or Theme.TEXT
    l.Font = font or Enum.Font.GothamMedium
    l.TextXAlignment = xalign or Enum.TextXAlignment.Left
    l.TextTruncate = Enum.TextTruncate.AtEnd
    l.Parent = parent
    return l
end

local function image(parent, id, size, pos)
    local img = Instance.new("ImageLabel")
    img.BackgroundTransparency = 1
    img.Image = id
    img.Size = size or UDim2.new(0, 20, 0, 20)
    img.Position = pos or UDim2.new(0, 0, 0, 0)
    img.ImageColor3 = Theme.CYAN
    img.ScaleType = Enum.ScaleType.Fit
    img.Parent = parent
    return img
end

-- ╔══════════════════════════════════╗
--   BUILD GUI
-- ╚══════════════════════════════════╝

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ExoHubUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = player.PlayerGui

-- ╔══════════════════════════════════╗
--   MAIN WINDOW
-- ╚══════════════════════════════════╝

local WIN_W, WIN_H = 560, 400

local win = Instance.new("Frame")
win.Size = UDim2.fromOffset(WIN_W, WIN_H)
win.Position = UDim2.new(0.5, -WIN_W/2, 0.5, -WIN_H/2)
win.BackgroundColor3 = Theme.BG
win.BorderSizePixel = 0
win.ClipsDescendants = true
win.Parent = ScreenGui
corner(win, 16)
local winStroke = stroke(win, Theme.CYAN, 1.5, 0.4)

-- Logo background image (full window behind everything)
local logoBg = Instance.new("ImageLabel")
logoBg.Size = UDim2.new(1, 0, 1, 0)
logoBg.BackgroundTransparency = 1
logoBg.Image = Icons.logo_bg
logoBg.ImageTransparency = 0.92  -- Very subtle, barely visible
logoBg.ScaleType = Enum.ScaleType.Crop
logoBg.ZIndex = 1
logoBg.Parent = win
corner(logoBg, 16)

-- Dark gradient overlay on top of logo
local overlay = Instance.new("Frame")
overlay.Size = UDim2.new(1, 0, 1, 0)
overlay.BackgroundColor3 = Theme.BG
overlay.BackgroundTransparency = 0.15
overlay.BorderSizePixel = 0
overlay.ZIndex = 2
overlay.Parent = win

-- Subtle top glow line
local topGlow = Instance.new("Frame")
topGlow.Size = UDim2.new(0.6, 0, 0, 1)
topGlow.Position = UDim2.new(0.2, 0, 0, 0)
topGlow.BackgroundColor3 = Theme.CYAN
topGlow.BackgroundTransparency = 0.3
topGlow.BorderSizePixel = 0
topGlow.ZIndex = 10
topGlow.Parent = win

-- ╔══════════════════════════════════╗
--   HEADER
-- ╚══════════════════════════════════╝

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 52)
header.BackgroundColor3 = Theme.BG_HEADER
header.BackgroundTransparency = 0.3
header.BorderSizePixel = 0
header.ZIndex = 5
header.Active = true
header.Parent = win

-- Header bottom border
local headerLine = Instance.new("Frame")
headerLine.Size = UDim2.new(1, 0, 0, 1)
headerLine.Position = UDim2.new(0, 0, 1, -1)
headerLine.BackgroundColor3 = Theme.CYAN
headerLine.BackgroundTransparency = 0.7
headerLine.BorderSizePixel = 0
headerLine.ZIndex = 6
headerLine.Parent = header

-- Logo icon in header
local headerIcon = image(header, Icons.logo_bg, UDim2.fromOffset(28, 28), UDim2.new(0, 14, 0.5, -14))
headerIcon.ZIndex = 6
headerIcon.ImageColor3 = Color3.fromRGB(255, 255, 255)
-- Fallback if no logo: show ✦ text
if Icons.logo_bg == "rbxassetid://0" then
    headerIcon.Visible = false
    local fallback = label(header, "✦", 20, Theme.CYAN, Enum.Font.GothamBold, Enum.TextXAlignment.Center)
    fallback.Size = UDim2.fromOffset(28, 28)
    fallback.Position = UDim2.new(0, 14, 0.5, -14)
    fallback.ZIndex = 6
end

-- Hub name
local hubName = label(header, "EXO HUB", 16, Theme.TEXT, Enum.Font.GothamBold)
hubName.Size = UDim2.fromOffset(100, 20)
hubName.Position = UDim2.new(0, 50, 0.5, -10)
hubName.ZIndex = 6

local nameGrad = Instance.new("UIGradient")
nameGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(1, Theme.CYAN),
})
nameGrad.Parent = hubName

-- Discord tag
local discordTag = label(header, "discord.gg/TzNds43vb", 9, Theme.TEXT_MUTED, Enum.Font.Gotham)
discordTag.Size = UDim2.fromOffset(160, 14)
discordTag.Position = UDim2.new(0, 50, 0.5, 8)
discordTag.ZIndex = 6

-- Window controls (right side)
local function makeWinBtn(xOffset, bgColor, iconText)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.fromOffset(24, 24)
    btn.Position = UDim2.new(1, xOffset, 0.5, -12)
    btn.BackgroundColor3 = bgColor
    btn.BackgroundTransparency = 0.3
    btn.Text = iconText
    btn.TextColor3 = Theme.TEXT
    btn.TextSize = 10
    btn.Font = Enum.Font.GothamBold
    btn.BorderSizePixel = 0
    btn.ZIndex = 7
    btn.Parent = header
    corner(btn, 6)
    btn.MouseEnter:Connect(function() tween(btn, 0.1, {BackgroundTransparency=0}) end)
    btn.MouseLeave:Connect(function() tween(btn, 0.1, {BackgroundTransparency=0.3}) end)
    return btn
end

local closeBtn = makeWinBtn(-34, Theme.RED, "✕")
local minBtn   = makeWinBtn(-64, Color3.fromRGB(255,180,0), "−")

-- ╔══════════════════════════════════╗
--   LEFT SIDEBAR
-- ╚══════════════════════════════════╝

local SIDEBAR_W = 160

local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0, SIDEBAR_W, 1, -52)
sidebar.Position = UDim2.new(0, 0, 0, 52)
sidebar.BackgroundColor3 = Theme.BG_SIDEBAR
sidebar.BackgroundTransparency = 0.2
sidebar.BorderSizePixel = 0
sidebar.ZIndex = 5
sidebar.Parent = win

-- Sidebar right border
local sidebarLine = Instance.new("Frame")
sidebarLine.Size = UDim2.new(0, 1, 1, 0)
sidebarLine.Position = UDim2.new(1, 0, 0, 0)
sidebarLine.BackgroundColor3 = Theme.CYAN
sidebarLine.BackgroundTransparency = 0.75
sidebarLine.BorderSizePixel = 0
sidebarLine.ZIndex = 6
sidebarLine.Parent = sidebar

-- Sidebar scroll
local sideScroll = Instance.new("ScrollingFrame")
sideScroll.Size = UDim2.new(1, 0, 1, -54)
sideScroll.Position = UDim2.new(0, 0, 0, 8)
sideScroll.BackgroundTransparency = 1
sideScroll.BorderSizePixel = 0
sideScroll.ScrollBarThickness = 0
sideScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
sideScroll.ZIndex = 6
sideScroll.Parent = sidebar

local sideList = Instance.new("UIListLayout")
sideList.Padding = UDim.new(0, 2)
sideList.SortOrder = Enum.SortOrder.LayoutOrder
sideList.Parent = sideScroll

-- Player card at bottom of sidebar
local playerCard = Instance.new("Frame")
playerCard.Size = UDim2.new(1, 0, 0, 50)
playerCard.Position = UDim2.new(0, 0, 1, -50)
playerCard.BackgroundColor3 = Theme.BG_HEADER
playerCard.BackgroundTransparency = 0.3
playerCard.BorderSizePixel = 0
playerCard.ZIndex = 6
playerCard.Parent = sidebar

local playerLine = Instance.new("Frame")
playerLine.Size = UDim2.new(1, 0, 0, 1)
playerLine.BackgroundColor3 = Theme.CYAN
playerLine.BackgroundTransparency = 0.75
playerLine.BorderSizePixel = 0
playerLine.ZIndex = 7
playerLine.Parent = playerCard

-- Player avatar circle
local avatarBg = Instance.new("Frame")
avatarBg.Size = UDim2.fromOffset(32, 32)
avatarBg.Position = UDim2.new(0, 10, 0.5, -16)
avatarBg.BackgroundColor3 = Theme.CYAN_DIM
avatarBg.BorderSizePixel = 0
avatarBg.ZIndex = 7
avatarBg.Parent = playerCard
corner(avatarBg, 16)

local avatarImg = Instance.new("ImageLabel")
avatarImg.Size = UDim2.new(1, 0, 1, 0)
avatarImg.BackgroundTransparency = 1
avatarImg.Image = string.format("https://www.roblox.com/headshot-thumbnail/image?userId=%d&width=48&height=48&format=png", player.UserId)
avatarImg.ZIndex = 8
avatarImg.Parent = avatarBg
corner(avatarImg, 16)

local playerName = label(playerCard, player.Name, 11, Theme.TEXT, Enum.Font.GothamBold)
playerName.Size = UDim2.new(1, -54, 0, 16)
playerName.Position = UDim2.new(0, 48, 0, 10)
playerName.ZIndex = 7

local playerSub = label(playerCard, "@" .. string.lower(player.Name), 9, Theme.TEXT_MUTED, Enum.Font.Gotham)
playerSub.Size = UDim2.new(1, -54, 0, 12)
playerSub.Position = UDim2.new(0, 48, 0, 28)
playerSub.ZIndex = 7

-- ╔══════════════════════════════════╗
--   RIGHT CONTENT PANEL
-- ╚══════════════════════════════════╝

local content = Instance.new("Frame")
content.Size = UDim2.new(1, -SIDEBAR_W, 1, -52)
content.Position = UDim2.new(0, SIDEBAR_W, 0, 52)
content.BackgroundTransparency = 1
content.BorderSizePixel = 0
content.ZIndex = 5
content.Parent = win

local contentScroll = Instance.new("ScrollingFrame")
contentScroll.Size = UDim2.new(1, -16, 1, -16)
contentScroll.Position = UDim2.new(0, 8, 0, 8)
contentScroll.BackgroundTransparency = 1
contentScroll.BorderSizePixel = 0
contentScroll.ScrollBarThickness = 2
contentScroll.ScrollBarImageColor3 = Theme.CYAN_DIM
contentScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
contentScroll.ZIndex = 6
contentScroll.Parent = content

local contentList = Instance.new("UIListLayout")
contentList.Padding = UDim.new(0, 6)
contentList.SortOrder = Enum.SortOrder.LayoutOrder
contentList.Parent = contentScroll

-- ╔══════════════════════════════════╗
--   TOGGLE ROW BUILDER
-- ╚══════════════════════════════════╝

local states = {}

local function makeToggle(feat, index)
    states[feat.key] = false

    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 52)
    row.BackgroundColor3 = Theme.BG_CARD
    row.BackgroundTransparency = 0.2
    row.BorderSizePixel = 0
    row.LayoutOrder = index
    row.ZIndex = 7
    row.Parent = contentScroll
    corner(row, 10)
    local rowStroke = stroke(row, feat.color, 1, 0.85)

    -- Icon background
    local iconBg = Instance.new("Frame")
    iconBg.Size = UDim2.fromOffset(34, 34)
    iconBg.Position = UDim2.new(0, 10, 0.5, -17)
    iconBg.BackgroundColor3 = feat.color
    iconBg.BackgroundTransparency = 0.8
    iconBg.BorderSizePixel = 0
    iconBg.ZIndex = 8
    iconBg.Parent = row
    corner(iconBg, 8)

    -- Icon image
    local iconImg = image(iconBg, feat.icon, UDim2.new(0, 20, 0, 20), UDim2.new(0.5, -10, 0.5, -10))
    iconImg.ImageColor3 = feat.color
    iconImg.ZIndex = 9
    -- Fallback text if image doesn't load
    local iconFallback = label(iconBg, feat.fallback or "•", 16, feat.color, Enum.Font.GothamBold, Enum.TextXAlignment.Center)
    iconFallback.Size = UDim2.new(1, 0, 1, 0)
    iconFallback.ZIndex = 9

    -- Feature name
    local featName = label(row, feat.name, 13, Theme.TEXT, Enum.Font.GothamBold)
    featName.Size = UDim2.new(1, -130, 0, 18)
    featName.Position = UDim2.new(0, 52, 0, 9)
    featName.ZIndex = 8

    -- Feature desc
    local featDesc = label(row, feat.desc, 9, Theme.TEXT_MUTED, Enum.Font.Gotham)
    featDesc.Size = UDim2.new(1, -130, 0, 14)
    featDesc.Position = UDim2.new(0, 52, 0, 29)
    featDesc.ZIndex = 8
    featDesc.TextTruncate = Enum.TextTruncate.AtEnd

    -- Toggle pill
    local pill = Instance.new("Frame")
    pill.Size = UDim2.fromOffset(42, 22)
    pill.Position = UDim2.new(1, -52, 0.5, -11)
    pill.BackgroundColor3 = Theme.TOGGLE_OFF
    pill.BorderSizePixel = 0
    pill.ZIndex = 8
    pill.Parent = row
    corner(pill, 11)
    local pillStroke = stroke(pill, Theme.TEXT_DIM, 1, 0)

    local dot = Instance.new("Frame")
    dot.Size = UDim2.fromOffset(16, 16)
    dot.Position = UDim2.new(0, 3, 0.5, -8)
    dot.BackgroundColor3 = Theme.TEXT_MUTED
    dot.BorderSizePixel = 0
    dot.ZIndex = 9
    dot.Parent = pill
    corner(dot, 8)

    -- Click
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.ZIndex = 10
    btn.Parent = row

    btn.MouseButton1Click:Connect(function()
        states[feat.key] = not states[feat.key]
        local on = states[feat.key]

        tween(pill, 0.25, {BackgroundColor3 = on and feat.color or Theme.TOGGLE_OFF})
        tween(dot, 0.25, {
            Position = on and UDim2.new(0, 23, 0.5, -8) or UDim2.new(0, 3, 0.5, -8),
            BackgroundColor3 = on and Color3.fromRGB(255,255,255) or Theme.TEXT_MUTED
        })
        tween(rowStroke, 0.2, {Transparency = on and 0.4 or 0.85})
        tween(iconBg, 0.2, {BackgroundTransparency = on and 0.5 or 0.8})
        tween(iconImg, 0.2, {ImageTransparency = on and 0 or 0.3})

        if on and feat.onEnable then feat.onEnable() end
        if not on and feat.onDisable then feat.onDisable() end
    end)

    row.MouseEnter:Connect(function()
        tween(row, 0.15, {BackgroundTransparency = 0.05})
    end)
    row.MouseLeave:Connect(function()
        tween(row, 0.15, {BackgroundTransparency = 0.2})
    end)
end

-- ╔══════════════════════════════════╗
--   SIDEBAR BUTTON BUILDER
-- ╚══════════════════════════════════╝

local activeNavBtn = nil

local function makeNavBtn(cat, index)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -16, 0, 36)
    btn.Position = UDim2.new(0, 8, 0, 0)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.LayoutOrder = index
    btn.BorderSizePixel = 0
    btn.ZIndex = 7
    btn.Parent = sideScroll
    corner(btn, 8)

    -- Active indicator bar
    local indicator = Instance.new("Frame")
    indicator.Size = UDim2.new(0, 3, 0.6, 0)
    indicator.Position = UDim2.new(0, 0, 0.2, 0)
    indicator.BackgroundColor3 = Theme.CYAN
    indicator.BackgroundTransparency = 1
    indicator.BorderSizePixel = 0
    indicator.ZIndex = 8
    indicator.Parent = btn
    corner(indicator, 2)

    -- Icon
    local navIcon = image(btn, cat.icon, UDim2.fromOffset(18, 18), UDim2.new(0, 12, 0.5, -9))
    navIcon.ImageColor3 = Theme.TEXT_MUTED
    navIcon.ZIndex = 8

    -- Label
    local navLabel = label(btn, cat.name, 12, Theme.TEXT_MUTED, Enum.Font.GothamMedium)
    navLabel.Size = UDim2.new(1, -40, 1, 0)
    navLabel.Position = UDim2.new(0, 36, 0, 0)
    navLabel.ZIndex = 8

    local function setActive(on)
        tween(btn, 0.2, {BackgroundTransparency = on and 0.85 or 1, BackgroundColor3 = on and Theme.CYAN or Theme.BG})
        tween(indicator, 0.2, {BackgroundTransparency = on and 0 or 1})
        tween(navIcon, 0.2, {ImageColor3 = on and Theme.CYAN or Theme.TEXT_MUTED})
        tween(navLabel, 0.2, {TextColor3 = on and Theme.TEXT or Theme.TEXT_MUTED})
    end

    btn.MouseEnter:Connect(function()
        if btn ~= activeNavBtn then
            tween(btn, 0.15, {BackgroundTransparency = 0.93, BackgroundColor3 = Theme.CYAN})
            tween(navIcon, 0.15, {ImageColor3 = Theme.TEXT})
        end
    end)
    btn.MouseLeave:Connect(function()
        if btn ~= activeNavBtn then
            tween(btn, 0.15, {BackgroundTransparency = 1})
            tween(navIcon, 0.15, {ImageColor3 = Theme.TEXT_MUTED})
        end
    end)

    btn.MouseButton1Click:Connect(function()
        if activeNavBtn then
            -- Deactivate old
            local old = activeNavBtn
            tween(old, 0.2, {BackgroundTransparency=1})
            local oldInd = old:FindFirstChildOfClass("Frame")
            if oldInd then tween(oldInd, 0.2, {BackgroundTransparency=1}) end
            for _, c in ipairs(old:GetChildren()) do
                if c:IsA("ImageLabel") then tween(c, 0.2, {ImageColor3=Theme.TEXT_MUTED}) end
                if c:IsA("TextLabel") then tween(c, 0.2, {TextColor3=Theme.TEXT_MUTED}) end
            end
        end
        activeNavBtn = btn
        setActive(true)

        -- Clear content
        for _, c in ipairs(contentScroll:GetChildren()) do
            if not c:IsA("UIListLayout") then c:Destroy() end
        end
        contentScroll.CanvasSize = UDim2.new(0, 0, 0, 0)

        -- Load page
        cat.onSelect()
    end)

    return btn, setActive
end

-- ╔══════════════════════════════════╗
--   SECTION HEADER
-- ╚══════════════════════════════════╝

local function makeSection(title, order)
    local sec = Instance.new("Frame")
    sec.Size = UDim2.new(1, 0, 0, 28)
    sec.BackgroundTransparency = 1
    sec.LayoutOrder = order
    sec.ZIndex = 7
    sec.Parent = contentScroll

    local line1 = Instance.new("Frame")
    line1.Size = UDim2.new(0, 20, 0, 1)
    line1.Position = UDim2.new(0, 0, 0.5, 0)
    line1.BackgroundColor3 = Theme.CYAN_DIM
    line1.BackgroundTransparency = 0.3
    line1.BorderSizePixel = 0
    line1.ZIndex = 8
    line1.Parent = sec

    local secLabel = label(sec, string.upper(title), 9, Theme.CYAN_DIM, Enum.Font.GothamBold)
    secLabel.Size = UDim2.new(1, -28, 1, 0)
    secLabel.Position = UDim2.new(0, 26, 0, 0)
    secLabel.ZIndex = 8
    secLabel.TextTransparency = 0.3
end

-- ╔══════════════════════════════════╗
--   INFO PAGE
-- ╚══════════════════════════════════╝

local function buildInfoPage()
    -- Banner
    local banner = Instance.new("Frame")
    banner.Size = UDim2.new(1, 0, 0, 80)
    banner.BackgroundColor3 = Theme.CYAN
    banner.BackgroundTransparency = 0.9
    banner.BorderSizePixel = 0
    banner.LayoutOrder = 1
    banner.ZIndex = 7
    banner.Parent = contentScroll
    corner(banner, 12)
    stroke(banner, Theme.CYAN, 1, 0.5)

    local bannerGrad = Instance.new("UIGradient", banner)
    bannerGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Theme.CYAN),
        ColorSequenceKeypoint.new(0.5, Theme.PURPLE),
        ColorSequenceKeypoint.new(1, Theme.MINT),
    })
    bannerGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.85),
        NumberSequenceKeypoint.new(1, 0.95),
    })
    bannerGrad.Rotation = 45

    local bannerTitle = label(banner, "✦  EXO HUB", 22, Theme.TEXT, Enum.Font.GothamBold, Enum.TextXAlignment.Center)
    bannerTitle.Size = UDim2.new(1, 0, 0, 32)
    bannerTitle.Position = UDim2.new(0, 0, 0, 10)
    bannerTitle.ZIndex = 8
    local bg = Instance.new("UIGradient", bannerTitle)
    bg.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Theme.CYAN),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255,255,255)),
        ColorSequenceKeypoint.new(1, Theme.MINT),
    })

    local bannerSub = label(banner, "Universal Hub  ·  discord.gg/TzNds43vb", 10, Theme.TEXT_MUTED, Enum.Font.Gotham, Enum.TextXAlignment.Center)
    bannerSub.Size = UDim2.new(1, 0, 0, 16)
    bannerSub.Position = UDim2.new(0, 0, 0, 46)
    bannerSub.ZIndex = 8

    local bannerSub2 = label(banner, "Press RightShift to toggle", 9, Theme.TEXT_DIM, Enum.Font.Gotham, Enum.TextXAlignment.Center)
    bannerSub2.Size = UDim2.new(1, 0, 0, 14)
    bannerSub2.Position = UDim2.new(0, 0, 0, 62)
    bannerSub2.ZIndex = 8

    -- Info rows
    local items = {
        {icon=Icons.home,     text="Welcome to Exo Hub",        sub="Select a category on the left"},
        {icon=Icons.settings, text="RightShift",                 sub="Toggle the hub open or closed"},
        {icon=Icons.eye,      text="Join our Discord",           sub="discord.gg/TzNds43vb"},
    }
    for i, item in ipairs(items) do
        local row = Instance.new("Frame")
        row.Size = UDim2.new(1, 0, 0, 46)
        row.BackgroundColor3 = Theme.BG_CARD
        row.BackgroundTransparency = 0.3
        row.BorderSizePixel = 0
        row.LayoutOrder = i+1
        row.ZIndex = 7
        row.Parent = contentScroll
        corner(row, 8)

        local rowIcon = image(row, item.icon, UDim2.fromOffset(18, 18), UDim2.new(0, 14, 0.5, -9))
        rowIcon.ImageColor3 = Theme.CYAN
        rowIcon.ZIndex = 8

        local rowText = label(row, item.text, 12, Theme.TEXT, Enum.Font.GothamBold)
        rowText.Size = UDim2.new(1, -44, 0, 18)
        rowText.Position = UDim2.new(0, 40, 0, 6)
        rowText.ZIndex = 8

        local rowSub = label(row, item.sub, 9, Theme.TEXT_MUTED, Enum.Font.Gotham)
        rowSub.Size = UDim2.new(1, -44, 0, 14)
        rowSub.Position = UDim2.new(0, 40, 0, 26)
        rowSub.ZIndex = 8
    end

    contentScroll.CanvasSize = UDim2.new(0, 0, 0, 90 + #items * 52)
end

-- ╔══════════════════════════════════╗
--   FEATURE PAGES
-- ╚══════════════════════════════════╝

local pages = {
    {
        name = "Home",
        icon = Icons.home,
        onSelect = buildInfoPage,
    },
    {
        name = "Survival",
        icon = Icons.shield,
        onSelect = function()
            local feats = {
                {key="godMode",    name="God Mode",     desc="Health locked — you cannot die",         icon=Icons.heart,     fallback="♥", color=Theme.CYAN},
                {key="stamina",    name="Inf Stamina",  desc="Unlimited stamina and energy",            icon=Icons.star,      fallback="★", color=Theme.MINT},
                {key="fullbright", name="Fullbright",   desc="Maximum brightness at all times",         icon=Icons.eye,       fallback="◉", color=Color3.fromRGB(250,204,21)},
            }
            makeSection("Survival Features", 0)
            for i, f in ipairs(feats) do makeToggle(f, i) end
            contentScroll.CanvasSize = UDim2.new(0,0,0,#feats*58+36)
        end,
    },
    {
        name = "Movement",
        icon = Icons.rocket,
        onSelect = function()
            local feats = {
                {key="speed",  name="Speed Hack", desc="Move faster than anything in the game", icon=Icons.lightning, fallback="↯", color=Color3.fromRGB(250,204,21)},
                {key="fly",    name="Fly",         desc="Fly freely using WASD controls",         icon=Icons.wings,     fallback="▲", color=Theme.PURPLE},
                {key="noclip", name="Noclip",      desc="Phase through all walls and objects",    icon=Icons.ghost,     fallback="◈", color=Color3.fromRGB(167,139,250)},
            }
            makeSection("Movement Features", 0)
            for i, f in ipairs(feats) do makeToggle(f, i) end
            contentScroll.CanvasSize = UDim2.new(0,0,0,#feats*58+36)
        end,
    },
    {
        name = "Visuals",
        icon = Icons.eye,
        onSelect = function()
            local feats = {
                {key="espPlayers",  name="Player ESP",  desc="See all players through walls",   icon=Icons.target, fallback="◎", color=Theme.CYAN},
                {key="espMonsters", name="Entity ESP",  desc="Track all monsters and NPCs",     icon=Icons.skull,  fallback="☠", color=Color3.fromRGB(248,68,68)},
            }
            makeSection("Visual Features", 0)
            for i, f in ipairs(feats) do makeToggle(f, i) end
            contentScroll.CanvasSize = UDim2.new(0,0,0,#feats*58+36)
        end,
    },
    {
        name = "Teleport",
        icon = Icons.teleport,
        onSelect = function()
            makeSection("Teleport Locations", 0)
            local tps = {
                {name="Spawn",       pos=Vector3.new(0,5,0)},
                {name="High Ground", pos=Vector3.new(0,100,0)},
                {name="Center",      pos=Vector3.new(0,5,0)},
                {name="Edge",        pos=Vector3.new(200,5,200)},
            }
            for i, tp in ipairs(tps) do
                local row = Instance.new("Frame")
                row.Size = UDim2.new(1, 0, 0, 46)
                row.BackgroundColor3 = Theme.BG_CARD
                row.BackgroundTransparency = 0.2
                row.BorderSizePixel = 0
                row.LayoutOrder = i
                row.ZIndex = 7
                row.Parent = contentScroll
                corner(row, 10)

                local tpIcon = image(row, Icons.teleport, UDim2.fromOffset(18,18), UDim2.new(0,12,0.5,-9))
                tpIcon.ImageColor3 = Theme.CYAN; tpIcon.ZIndex = 8

                local tpName = label(row, tp.name, 12, Theme.TEXT, Enum.Font.GothamBold)
                tpName.Size = UDim2.new(1,-130,0,18); tpName.Position = UDim2.new(0,38,0,7); tpName.ZIndex = 8

                local tpCoords = label(row, string.format("%d, %d, %d", tp.pos.X, tp.pos.Y, tp.pos.Z), 9, Theme.TEXT_MUTED, Enum.Font.Gotham)
                tpCoords.Size = UDim2.new(1,-130,0,14); tpCoords.Position = UDim2.new(0,38,0,26); tpCoords.ZIndex = 8

                local tpBtn = Instance.new("TextButton")
                tpBtn.Size = UDim2.fromOffset(68, 26)
                tpBtn.Position = UDim2.new(1,-76,0.5,-13)
                tpBtn.BackgroundColor3 = Theme.CYAN
                tpBtn.BackgroundTransparency = 0.3
                tpBtn.Text = "Go"
                tpBtn.TextColor3 = Theme.TEXT
                tpBtn.TextSize = 11
                tpBtn.Font = Enum.Font.GothamBold
                tpBtn.BorderSizePixel = 0
                tpBtn.ZIndex = 8
                tpBtn.Parent = row
                corner(tpBtn, 8)

                tpBtn.MouseButton1Click:Connect(function()
                    local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
                    if hrp then hrp.CFrame = CFrame.new(tp.pos) end
                end)
                tpBtn.MouseEnter:Connect(function() tween(tpBtn,0.1,{BackgroundTransparency=0.1}) end)
                tpBtn.MouseLeave:Connect(function() tween(tpBtn,0.1,{BackgroundTransparency=0.3}) end)
            end
            contentScroll.CanvasSize = UDim2.new(0,0,0,#tps*52+36)
        end,
    },
    {
        name = "Settings",
        icon = Icons.settings,
        onSelect = function()
            makeSection("Settings", 0)
            -- Placeholder settings rows
            local settings = {
                {name="Keybind",    sub="RightShift to toggle hub",   val="RShift"},
                {name="Discord",    sub="Join for updates",            val="gg/TzNds43vb"},
                {name="Version",    sub="Current build",               val="v1.0"},
            }
            for i, s in ipairs(settings) do
                local row = Instance.new("Frame")
                row.Size = UDim2.new(1,0,0,46); row.BackgroundColor3=Theme.BG_CARD
                row.BackgroundTransparency=0.2; row.BorderSizePixel=0
                row.LayoutOrder=i; row.ZIndex=7; row.Parent=contentScroll
                corner(row, 10)

                local sName = label(row, s.name, 12, Theme.TEXT, Enum.Font.GothamBold)
                sName.Size=UDim2.new(1,-120,0,18); sName.Position=UDim2.new(0,14,0,7); sName.ZIndex=8

                local sSub = label(row, s.sub, 9, Theme.TEXT_MUTED, Enum.Font.Gotham)
                sSub.Size=UDim2.new(1,-120,0,14); sSub.Position=UDim2.new(0,14,0,26); sSub.ZIndex=8

                local sVal = label(row, s.val, 10, Theme.CYAN, Enum.Font.GothamBold, Enum.TextXAlignment.Right)
                sVal.Size=UDim2.new(0,100,1,0); sVal.Position=UDim2.new(1,-110,0,0); sVal.ZIndex=8
            end
            contentScroll.CanvasSize=UDim2.new(0,0,0,#settings*52+36)
        end,
    },
}

-- Build nav buttons
local firstBtn, firstSet
for i, page in ipairs(pages) do
    local btn, setActive = makeNavBtn(page, i)
    if i == 1 then firstBtn = btn; firstSet = setActive end
end
sideScroll.CanvasSize = UDim2.new(0, 0, 0, #pages * 40)

-- ╔══════════════════════════════════╗
--   DRAGGING
-- ╚══════════════════════════════════╝

local dragging, dragStart, startPos = false, nil, nil
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true; dragStart = input.Position; startPos = win.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local d = input.Position - dragStart
        win.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset+d.X, startPos.Y.Scale, startPos.Y.Offset+d.Y)
    end
end)

-- ╔══════════════════════════════════╗
--   WINDOW CONTROLS
-- ╚══════════════════════════════════╝

local minimized = false
local reopenBtn = Instance.new("TextButton")
reopenBtn.Size = UDim2.fromOffset(110, 30)
reopenBtn.Position = UDim2.new(0, 10, 0, 10)
reopenBtn.BackgroundColor3 = Theme.BG
reopenBtn.Text = "✦  EXO HUB"
reopenBtn.TextColor3 = Theme.CYAN
reopenBtn.TextSize = 11
reopenBtn.Font = Enum.Font.GothamBold
reopenBtn.BorderSizePixel = 0
reopenBtn.Visible = false
reopenBtn.ZIndex = 20
reopenBtn.Parent = ScreenGui
corner(reopenBtn, 8)
stroke(reopenBtn, Theme.CYAN, 1.5, 0.2)

closeBtn.MouseButton1Click:Connect(function()
    win.Visible = false; reopenBtn.Visible = true
end)
reopenBtn.MouseButton1Click:Connect(function()
    win.Visible = true; reopenBtn.Visible = false
end)
minBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    tween(win, 0.3, {Size = minimized and UDim2.fromOffset(WIN_W, 52) or UDim2.fromOffset(WIN_W, WIN_H)})
end)

UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        win.Visible = not win.Visible
        reopenBtn.Visible = not win.Visible
    end
end)

-- ╔══════════════════════════════════╗
--   PULSE ANIMATION
-- ╚══════════════════════════════════╝

local t = 0
RunService.Heartbeat:Connect(function(dt)
    t = t + dt
    local pulse = (math.sin(t * 2) + 1) / 2
    winStroke.Transparency = 0.3 + pulse * 0.35
    topGlow.BackgroundTransparency = 0.2 + pulse * 0.4
end)

-- ╔══════════════════════════════════╗
--   OPEN ANIMATION + AUTO OPEN HOME
-- ╚══════════════════════════════════╝

win.Size = UDim2.fromOffset(0, 0)
win.Position = UDim2.new(0.5, 0, 0.5, 0)
tween(win, 0.45, {
    Size = UDim2.fromOffset(WIN_W, WIN_H),
    Position = UDim2.new(0.5, -WIN_W/2, 0.5, -WIN_H/2)
})

task.wait(0.1)

-- Auto click Home
if firstBtn then firstBtn:Invoke and firstBtn:Invoke() or firstBtn.MouseButton1Click:Fire() end
if firstSet then firstSet(true) end
buildInfoPage()

pcall(function()
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "✦ EXO HUB",
        Text = "Loaded! RightShift to toggle  ·  discord.gg/TzNds43vb",
        Duration = 5
    })
end)

print("[ExoHub] UI Framework Test ✓  |  discord.gg/TzNds43vb")
