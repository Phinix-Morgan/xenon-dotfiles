hl.bind("CTRL+SUPER+ALT+Slash", hl.dsp.exec_cmd("xdg-open ~/.config/hypr/custom/keybinds.lua"), {description = "Edit user keybinds"} )
-- ############################################
-- # CUSTOM: Float-aware SUPER + D             #
-- ############################################
--
-- Native SUPER + D (hyprland/keybinds.lua) maximizes in tile mode, but on a
-- floating window it expands the window while it stays floating. We want:
--   * tiled window  -> unchanged: toggle maximize-in-tile
--   * floating win  -> re-tile (like SUPER+ALT+Space), then maximize-in-tile
-- Unbind the base bind first, re-bind ours right after (this file loads last).
--
hl.unbind("SUPER + D")
hl.bind(
    "SUPER + D",
    function()
        local w = hl.get_active_window()
        if w and w.floating then
            -- drop any floating state (incl. maximized/true-fullscreen floaters);
            -- after this the window is guaranteed tiled (fs<=1)
            hl.dispatch(hl.dsp.window.float({ action = "toggle" }))
            -- deterministic maximize-in-tile (toggle would cancel the fs=1 that
            -- unfloating a fs=1/2 floater already applied)
            hl.dispatch(hl.dsp.window.fullscreen({ mode = "maximized", action = "set" }))
        else
            -- identical to the native maximize toggle on tiled windows
            hl.dispatch(hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
        end
    end,
    {
        description = "Window: Maximize (tiles a floating window first)",
    }
)

-- ############################################
-- # CUSTOM: App launchers                     #
-- ############################################
--
-- Dedicated binds for browsers/editors (plain launch, like stock SUPER+W):
--   CTRL+SUPER+B -> Brave   CTRL+SUPER+F -> Firefox
--   CTRL+SUPER+N -> nvim (LazyVim, via kitty+fish like other TUI app binds)
--   CTRL+SUPER+Z -> Zed (zeditor)
--
hl.bind("CTRL + SUPER + B", hl.dsp.exec_cmd("brave"), { description = "App: Brave" })
hl.bind("CTRL + SUPER + F", hl.dsp.exec_cmd("firefox"), { description = "App: Firefox" })
hl.bind("CTRL + SUPER + N", hl.dsp.exec_cmd("kitty -1 fish -c nvim"), { description = "App: Nvim (LazyVim)" })
hl.bind("CTRL + SUPER + Z", hl.dsp.exec_cmd("zeditor"), { description = "App: Zed" })
