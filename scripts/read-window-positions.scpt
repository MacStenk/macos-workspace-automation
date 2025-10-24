-- macOS Workspace Automation - Read Window Positions
-- This script reads all currently open windows with their positions and sizes
-- Use this to find out where your windows are positioned

set output to ""

tell application "System Events"
    repeat with p in (every process whose visible is true)
        try
            set pName to name of p
            set wCount to count windows of p
            if wCount > 0 then
                set output to output & "========================================" & return
                set output to output & "App: " & pName & " (" & wCount & " Window(s))" & return
                set output to output & "========================================" & return
                
                repeat with i from 1 to wCount
                    try
                        tell window i of p
                            set wName to its name
                            set {x, y} to its position
                            set {w, h} to its size
                            set output to output & "Window " & i & ": " & wName & return
                            set output to output & "  Position: x=" & x & ", y=" & y & return
                            set output to output & "  Size: " & w & " x " & h & return & return
                        end tell
                    on error
                        -- Skip windows that cause errors
                    end try
                end repeat
            end if
        end try
    end repeat
end tell

return output
