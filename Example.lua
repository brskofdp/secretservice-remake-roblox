-- Exemple.lua
-- This is a clean example of how to use the UI library.

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/brskofdp/secretservice-remake-roblox/refs/heads/main/Source.lua"))()
if type(Library) == "function" then
    Library = Library()
end

local Config = {
    Title = "SecretService.club",
    GameName = game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name,
    Version = "1.0",
    Image = "rbxassetid://8992230677", -- You can change this to any image ID
    Callback = function()
        -- Load main UI
        local Window = Library:Create({
            title = [[SecretService <font color="rgb(129, 127, 127)">.club</font>]]
        })

        local MainTab = Window:Tab("main")
        
        -- Example Toggles and Sliders
        MainTab:Section("Example Settings", "left"):Toggle({
            name = "Example Toggle",
            default = false,
            callback = function(val)
                print("Toggle is now: " .. tostring(val))
            end
        })
        
        MainTab:Section("Example Settings", "left"):Slider({
            name = "Example Slider",
            default = 50,
            min = 0,
            max = 100,
            callback = function(val)
                print("Slider is now: " .. tostring(val))
            end
        })

        MainTab:Section("More Settings", "right"):Dropdown({
            name = "Example Dropdown",
            options = {"Option 1", "Option 2", "Option 3"},
            default = "Option 1",
            callback = function(val)
                print("Selected: " .. tostring(val))
            end
        })

        MainTab:Section("More Settings", "right"):Colorpicker({
            name = "Example Colorpicker",
            default = Color3.fromRGB(255, 0, 0),
            callback = function(val)
                print("Color changed")
            end
        })

        -- Auto-build Settings Tab (Config, Utilities, Menu Keybind, Watermark Config)
        Library:BuildSettingsTab(Window, "SensoryConfigs")
    end
}

Library:Loader(Config)
