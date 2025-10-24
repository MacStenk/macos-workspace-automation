-- macOS Workspace Automation - Launch Workspace
-- This script launches all your apps and positions windows automatically
-- Customize this template with your own apps and positions

-- ========================================
-- PART 1: Start Applications
-- ========================================

tell application "Finder" to activate
delay 0.5

tell application "Notes" to activate
delay 0.5

tell application "Visual Studio Code" to activate
delay 1

-- Add your apps here:
-- tell application "YOUR_APP_NAME" to activate
-- delay 0.5

-- ========================================
-- PART 2: Position Windows
-- ========================================

tell application "System Events"
    
    -- Finder
    tell process "Finder"
        set position of window 1 to {2540, 207}
        set size of window 1 to {1218, 665}
    end tell
    
    -- Notes
    tell process "Notes"
        set position of window 1 to {1832, 31}
        set size of window 1 to {719, 464}
    end tell
    
    -- Visual Studio Code (process name is "Electron")
    tell process "Electron"
        set position of window 1 to {6, 222}
        set size of window 1 to {2026, 1203}
    end tell
    
    -- Add your window positions here:
    -- tell process "YOUR_PROCESS_NAME"
    --     set position of window 1 to {x, y}
    --     set size of window 1 to {width, height}
    -- end tell
    
end tell

-- ========================================
-- PART 3: Notification
-- ========================================

display notification "All apps launched and positioned!" with title "Workspace Ready! 🚀"
