--[[
    Example.lua

    Demonstrates every component exposed by Source.lua.
    Load Source.lua first (either via loadstring + HttpGet from your
    GitHub raw link, or via require if you're using it as a ModuleScript).
]]

-- // Load the library
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/brskofdp/secretservice-remake-roblox/refs/heads/main/Source.lua", true))()
-- If you're testing locally instead, replace the line above with:
-- local Library = require(path.to.Source)

-- // Create the window
local Window = Library:Create({
    title = "Example Window",
})

-- // Tabs + Sections
local MainTab = Window:Tab("main")

local LeftSection  = MainTab:Section("controls", "left")
local RightSection = MainTab:Section("info", "right")

-- // Button
LeftSection:Button({
    title = "click me",
    callback = function()
        print("button clicked")
    end,
})

-- // Toggle (with an optional attached keybind)
local MyToggle = LeftSection:Toggle({
    title = "enabled",
    default = false,
    callback = function(state)
        print("toggle state:", state)
    end,
})

MyToggle:Keybind({
    title = "toggle keybind",
    callback = function(key)
        print("toggle bound to:", key)
    end,
})

-- // Slider
LeftSection:Slider({
    title = "value",
    min = 0,
    max = 100,
    float = 1,
    default = 50,
    suffix = "%",
    callback = function(value)
        print("slider value:", value)
    end,
})

-- // Dropdown (single select)
LeftSection:Dropdown({
    title = "mode",
    values = { "one", "two", "three" },
    default = "one",
    multi = false,
    callback = function(value)
        print("dropdown selected:", value)
    end,
})

-- // Dropdown (multi select)
LeftSection:Dropdown({
    title = "options",
    values = { "alpha", "beta", "gamma" },
    multi = true,
    callback = function(values)
        print("dropdown multi selected:", values)
    end,
})

-- // Colorpicker
LeftSection:Colorpicker({
    title = "accent color",
    default = Color3.fromRGB(255, 255, 255),
    transparency = 0,
    callback = function(color, transparency)
        print("color changed:", color, transparency)
    end,
})

-- // TextBox
LeftSection:TextBox({
    title = "username",
    default = "",
    callback = function(value)
        print("textbox value:", value)
    end,
})

-- // Standalone Keybind
LeftSection:Keybind({
    title = "open menu",
    key = "RightShift",
    mode = "Toggle",
    callback = function(key)
        print("keybind pressed:", key)
    end,
})

-- // Label (supports rich text)
LeftSection:Label('plain label text')
local StatusLabel = RightSection:Label('status: <font color="rgb(0,255,0)">ready</font>', true)
-- Update it later with:
-- StatusLabel:ChangeText("status: updated")

-- // PlayerList
local PlayerListWidget = RightSection:PlayerList()
-- PlayerListWidget:GetCurrentPlayer() -> currently selected player name (or nil)
-- PlayerListWidget:GetPlayers()       -> table of listed player names

-- // Watermark (top-left corner overlay)
local Watermark = Window:Watermark("my script")
-- Watermark:ChangeText("my script | 60 fps")
-- Watermark:SetVisibility(true)
-- Watermark:SetPosition(Vector2.new(10, 10))

-- // Keybinds list (bottom-left HUD showing bound keys + their state)
local KeybindsList = Window:KeybindsList()
KeybindsList:Add("toggle keybind", "off")
-- KeybindsList:SetMode("toggle keybind", "on")
-- KeybindsList:SetVisibility("toggle keybind", true)
-- KeybindsList:SetInterfaceVisibility(true)

-- // Config saving/loading (returns/consumes a JSON string)
-- local savedConfig = Window:GetConfig()
-- Window:LoadConfig(savedConfig)

print("UI loaded")
