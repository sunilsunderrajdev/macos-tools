-- Move window to left half
hs.hotkey.bind({"ctrl", "alt"}, "left", function()
    local win = hs.window.focusedWindow()
    local f = win:frame()
    local screen = win:screen():frame()
    f.x = screen.x
    f.y = screen.y
    f.w = screen.w / 2
    f.h = screen.h
    win:setFrame(f)
end)

-- Move window to right half
hs.hotkey.bind({"ctrl", "alt"}, "right", function()
    local win = hs.window.focusedWindow()
    local f = win:frame()
    local screen = win:screen():frame()
    f.x = screen.x + screen.w / 2
    f.y = screen.y
    f.w = screen.w / 2
    f.h = screen.h
    win:setFrame(f)
end)

-- Fullscreen window
hs.hotkey.bind({"ctrl", "alt"}, "up", function()
    local win = hs.window.focusedWindow()
    local f = win:frame()
    local screen = win:screen():frame()
    f.x = screen.x
    f.y = screen.y
    f.w = screen.w
    f.h = screen.h
    win:setFrame(f)
end)

-- Maximize all windows across all screens
hs.hotkey.bind({"ctrl", "alt"}, "down", function()
    for _, win in ipairs(hs.window.allWindows()) do
        local screen = win:screen():frame()
        win:setFrame(screen)
    end
end)

-- App layout config: map app name to "left" or "right"
local appLayout = {
    ["Google Chrome"] = "left",
    ["Safari"]        = "right",
    -- add more apps here
    -- ["iTerm2"]     = "left",
    -- ["Slack"]      = "right",
}

local function applyAppLayout()
    for appName, side in pairs(appLayout) do
        local app = hs.application.get(appName)
        if app then
            for _, win in ipairs(app:allWindows()) do
                local screen = win:screen():frame()
                local f = win:frame()
                f.y = screen.y
                f.h = screen.h
                f.w = screen.w / 2
                f.x = side == "left" and screen.x or screen.x + screen.w / 2
                win:setFrame(f)
            end
        end
    end
end

-- Trigger with ctrl+option+cmd+down, or call applyAppLayout() directly
hs.hotkey.bind({"ctrl", "alt", "cmd"}, "down", applyAppLayout)

-- Automatically position windows when an app is launched
hs.application.watcher.new(function(appName, event, app)
    if event == hs.application.watcher.launched and appLayout[appName] then
        hs.timer.doAfter(1, applyAppLayout) -- slight delay for the window to appear
    end
end):start()

