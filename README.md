# Simple UI Library

A lightweight, tab/section-based UI library for Roblox scripts. Two-column
layout, dark theme, no external dependencies. Everything script-specific has
been stripped out — this is just the window/tab/section/component framework.

## Files

- **`Source.lua`** — the library itself. Host this raw on GitHub and load it
  with `loadstring(game:HttpGet(...))()`.
- **`Example.lua`** — a full walkthrough that exercises every component.

## Getting started

Upload `Source.lua` to a GitHub repo, then grab the raw link
(`https://raw.githubusercontent.com/<user>/<repo>/<branch>/Source.lua`) and
load it:

```lua
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/<user>/<repo>/<branch>/Source.lua", true))()

local Window = Library:Create({ title = "My Script" })
local MainTab = Window:Tab("main")
local Left = MainTab:Section("controls", "left")

Left:Button({ title = "click me", callback = function()
    print("clicked")
end })
```

## API

### `Library:Create(options)`

Creates the window and returns it.

| option  | type   | default        |
|---------|--------|----------------|
| `title` | string | `"UI Library"` |

### `Window:Tab(name)`

Adds a tab button and returns a tab object.

### `Tab:Section(name, side)`

Adds a column inside the tab. `side` is `"left"` or `"right"`. Returns a
section object — this is what you attach components to.

### Components (called on a `Section`)

All components take a single config table and return a control object with
methods to update it later.

**`Section:Button({ title, callback })`**
Fires `callback()` on click.

**`Section:Toggle({ title, default, callback })`**
Fires `callback(state: boolean)`. The returned object exposes
`:Keybind({ title, callback })` to bind a key that flips the toggle.

**`Section:Slider({ title, min, max, float, default, suffix, mintext, maxtext, callback })`**
Fires `callback(value: number)`.

**`Section:Dropdown({ title, values, default, multi, callback })`**
Fires `callback(value)` — a string normally, or a table of strings when
`multi = true`.

**`Section:Colorpicker({ title, default, transparency, callback })`**
Fires `callback(color: Color3, transparency: number)`.

**`Section:TextBox({ title, default, placeholder, cleartextonfocus, callback })`**
Fires `callback(text: string)` on input.

**`Section:Keybind({ title, key, mode, keybindlist, keybindname, callback })`**
Fires `callback(key)` when pressed. `mode` is `"Toggle"` or `"Hold"`.

**`Section:Label(text, richtext)`**
Static text. Pass `richtext = true` to enable Roblox rich text tags. Returns
an object with `:ChangeText(newText)`.

**`Section:PlayerList()`**
A searchable, selectable list of current players. Returns an object with:
- `:GetPlayers()` — table of listed player names
- `:GetCurrentPlayer()` — currently selected player name, or `nil`
- `:Refresh()` — rebuild the list
- `:Clear()` — clear the selection

### Window-level extras

**`Window:Watermark(text)`**
Small overlay in the top-left corner. Returns an object with
`:ChangeText(text)`, `:SetVisibility(bool)`, `:SetPosition(Vector2)`.

**`Window:KeybindsList()`**
A HUD panel (bottom-left) listing bound keys and their state. Returns an
object with `:Add(title, state)`, `:SetMode(title, state)`,
`:SetVisibility(title, bool)`, `:SetInterfaceVisibility(bool)`.

**`Window:GetConfig()` / `Window:LoadConfig(json)`**
Serializes/restores every flagged component's value as a JSON string, so you
can save and reload user settings.

## Notes

- Uses Roblox's `Font.new(...)` API (SourceSansPro), so it targets clients
  running a reasonably current Roblox version.
- The default open/close keybind is `RightShift`.
- No analytics, telemetry, or external calls beyond whatever HTTP source you
  load `Source.lua` from.
