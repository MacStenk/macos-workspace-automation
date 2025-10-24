-- macOS Workspace Automation - Example Configuration
-- This is a complete example workspace setup for a developer with dual monitors
-- Apps included: Finder, Notes, Comet Browser, Wispr Flow, VS Code, Docker Desktop

-- ========================================
-- PART 1: Start Applications
-- ========================================

tell application "Finder" to activate
delay 0.5

tell application "Notes" to activate
delay 0.5

tell application "Comet" to activate
delay 0.5

tell application "Wispr Flow" to activate
delay 0.5

tell application "Visual Studio Code" to activate
delay 1

tell application "Docker Desktop" to activate
delay 2

-- ========================================
-- PART 2: Position Windows
-- ========================================

tell application "System Events"
    
    -- Finder: dev folder window on second monitor
    tell process "Finder"
        set position of window "dev" to {2540, 207}
        set size of window "dev" to {1218, 665}
    end tell
    
    -- Notes: Top right on second monitor for quick reference
    tell process "Notes"
        set position of window 1 to {1832, 31}
        set size of window 1 to {719, 464}
    end tell
    
    -- Comet Browser: Main browser spanning across monitors
    tell process "Comet"
        set position of window 1 to {45, 31}
        set size of window 1 to {2080, 1299}
    end tell
    
    -- Wispr Flow: Status window bottom center
    tell process "Wispr Flow"
        set position of window "Status" to {1060, 1140}
        set size of window "Status" to {440, 300}
    end tell
    
    -- Visual Studio Code: Main editor on left monitor
    -- Note: VS Code's process name is "Electron"
    tell process "Electron"
        set position of window 1 to {6, 222}
        set size of window 1 to {2026, 1203}
    end tell
    
    -- Docker Desktop: Bottom right for container monitoring
    tell process "Docker Desktop"
        set position of window 1 to {754, 97}
        set size of window 1 to {1740, 1323}
    end tell
    
end tell

-- ========================================
-- PART 3: Notification
-- ========================================

display notification "Workspace loaded successfully!" with title "Ready to code! 🚀"
