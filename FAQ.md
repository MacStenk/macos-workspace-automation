# Frequently Asked Questions (FAQ)

> 📚 **Related Documentation:**
> - [README.md](README.md) - Quick start guide
> - [DOCUMENTATION.md](DOCUMENTATION.md) - Detailed German guide
> - [SETUP-GUIDE.md](SETUP-GUIDE.md) - GitHub setup instructions
> - [CONTRIBUTING.md](CONTRIBUTING.md) - How to contribute

---

## General Questions

### Q: Do I need to install additional software?
**A:** No! This solution uses only native macOS features (AppleScript and System Events). No third-party tools required.

### Q: Does this work on Apple Silicon (M1/M2/M3/M4) Macs?
**A:** Yes! AppleScript works identically on both Intel and Apple Silicon Macs.

### Q: What macOS versions are supported?
**A:** macOS 10.15 (Catalina) and newer. The scripts use standard System Events APIs that have been stable for years. Tested on:
- ✅ macOS 15 (Sequoia)
- ✅ macOS 14 (Sonoma)
- ✅ macOS 13 (Ventura)
- ✅ macOS 12 (Monterey)
- ✅ macOS 11 (Big Sur)
- ✅ macOS 10.15 (Catalina)

### Q: Is this safe to use?
**A:** Yes! All code is visible and runs locally on your Mac. No network access, no data collection, no telemetry. Everything stays on your computer.

### Q: Will this slow down my Mac?
**A:** No. AppleScript has minimal overhead. Once apps are positioned, the script exits completely.

---

## Setup Questions

### Q: Why isn't the script working?
**A:** Most common issue: Missing Accessibility permission for Script Editor.

**Solution:**
1. Go to: **System Settings** → **Privacy & Security** → **Accessibility**
2. Click the lock icon to make changes
3. Enable **"Script Editor"**
4. Restart Script Editor
5. Try running the script again

**Still not working?** Check [DOCUMENTATION.md](DOCUMENTATION.md) for detailed troubleshooting.

### Q: The window positions are wrong after running the script
**A:** This usually happens when:

**1. Apps haven't fully loaded**
```applescript
-- Increase delay values:
tell application "Heavy App" to activate
delay 2  -- Increase from 0.5 to 2 seconds
```

**2. Monitor resolution changed**
- Re-run the `read-window-positions.scpt` to get new coordinates
- Update your workspace script with new values

**3. Different monitor arrangement**
- Positions are absolute coordinates
- Check: System Settings → Displays → Arrangement
- Primary monitor should be where you expect

### Q: How do I find the correct process name for an app?
**A:** Run the `read-window-positions.scpt` script with the app open. The output shows the exact process name.

**Common gotchas:**
| App Name (German) | Process Name | Notes |
|------------------|--------------|-------|
| Aktivitätsanzeige | Activity Monitor | English process name |
| Systemeinstellungen | System Settings | English process name |
| Visual Studio Code | Electron | Generic Electron process |
| Slack | Electron | Generic Electron process |
| Discord | Discord | Sometimes "Electron" |
| Mail | Mail | Correct! |
| Safari | Safari | Correct! |

**Pro Tip:** The read script shows both app name AND process name!

### Q: Can I run this without saving as an Application?
**A:** Yes! Run directly from Script Editor or via Terminal:

```bash
osascript ~/path/to/your-script.scpt
```

---

## Customization Questions

### Q: Can I have multiple workspace configurations?
**A:** Yes! Create multiple scripts for different scenarios:

```
~/Applications/
├── workspace-coding.app      # Your coding setup
├── workspace-meetings.app    # Browser + Zoom + Notes
├── workspace-writing.app     # Focused writing
└── workspace-design.app      # Design tools
```

Each saved as a separate application. Launch whichever you need!

### Q: How do I position windows on specific monitors?
**A:** Use the `read-window-positions.scpt` to get exact coordinates.

**Key points:**
- **Primary monitor:** X starts at 0
- **Secondary monitor (right):** X starts at primary width (e.g., 1920 if primary is 1920px wide)
- **Secondary monitor (left):** X is negative (e.g., -1920)
- **Y coordinate:** Usually 23 (menu bar height) or 0

**Example:**
```
Primary (1920x1080):     x=0 to x=1920
Secondary right (1920):  x=1920 to x=3840
Secondary left (1920):   x=-1920 to x=0
```

### Q: Can I open specific files or projects automatically?
**A:** Yes! Add file opening to your script:

**Open VS Code Project:**
```applescript
do shell script "code ~/Projects/my-project"
```

**Open Text File:**
```applescript
tell application "TextEdit"
    open "/Users/yourusername/Documents/notes.txt"
end tell
```

**Open Website in Browser:**
```applescript
tell application "Safari"
    open location "https://github.com/MacStenk"
end tell
```

### Q: How do I handle apps with multiple windows?
**A:** Reference them by index:

```applescript
tell application "System Events"
    tell process "Safari"
        -- Position first window (primary monitor)
        set position of window 1 to {0, 23}
        set size of window 1 to {1920, 1057}
        
        -- Position second window (secondary monitor)
        set position of window 2 to {1920, 23}
        set size of window 2 to {1920, 1057}
    end tell
end tell
```

**Note:** Window 1 is the frontmost window!

### Q: Can I minimize or hide certain windows?
**A:** Yes!

**Minimize:**
```applescript
tell application "System Events"
    tell process "Mail"
        set minimized of window 1 to true
    end tell
end tell
```

**Hide application:**
```applescript
tell application "Mail"
    activate  -- Start it
end tell
delay 1
tell application "System Events"
    set visible of process "Mail" to false
end tell
```

---

## Troubleshooting

### Q: Error: "Window 1 of process 'AppName' can't be read"
**A:** This means one of:
1. The app has no windows open
2. The window is minimized
3. The process name is incorrect
4. The app hasn't finished loading

**Solution:**
- Ensure windows are visible (not minimized)
- Use the read script to verify process name
- Increase delay after app launch
- Check Accessibility permissions

### Q: Some windows appear but aren't positioned correctly
**A:** Heavy apps need more time to load.

**Solution:**
```applescript
tell application "Docker Desktop" to activate
delay 3  -- Increase for heavy apps
```

**Test different delays:**
- Light apps (TextEdit): 0.5s
- Medium apps (VS Code): 1s
- Heavy apps (Docker, Photoshop): 2-3s

### Q: The script works manually but not at login
**A:** Login Items execute before the system is fully ready.

**Solution 1: Add initial delay**
```applescript
-- At the very start of your script
delay 10  -- Wait for system to be ready
```

**Solution 2: Use LaunchAgent**
Better control over when it runs. See [DOCUMENTATION.md](DOCUMENTATION.md) for LaunchAgent setup.

**Solution 3: Ensure app locations**
- Apps must be in `/Applications` or `~/Applications`
- NOT on external drives
- NOT in unusual locations

### Q: Windows move but then jump back
**A:** Some apps restore their last position from preferences.

**Solution 1: Disable app's restore feature**
- Check app preferences
- Look for "Restore windows" or similar
- Disable it

**Solution 2: Position twice**
```applescript
-- Position once
set position of window 1 to {0, 23}
delay 0.5
-- Position again to override app's restore
set position of window 1 to {0, 23}
```

**Solution 3: Use app's native positioning**
Some apps (like iTerm2) have built-in window restoration. Use their features instead.

### Q: "Operation not permitted" error
**A:** Accessibility permission issue.

**Solution:**
1. System Settings → Privacy & Security → Accessibility
2. Remove Script Editor from the list
3. Add it back
4. Restart Script Editor

### Q: Script runs but nothing happens
**A:** Silent failure. Check notifications!

**Add debugging:**
```applescript
display notification "Starting workspace..." with title "Workspace Automation"

tell application "Visual Studio Code" to activate
display notification "VS Code started" with title "Workspace Automation"

-- ... rest of script
```

---

## Performance Questions

### Q: How long does it take to start my workspace?
**A:** Typically 5-15 seconds depending on:
- Number of apps (1-10 apps usually)
- App startup times (VS Code faster than Photoshop)
- Delay values (total of all delays)
- Mac performance (M1/M2/M3 faster)

**Real examples:**
- 3 light apps: ~5 seconds
- 5 medium apps: ~10 seconds
- 8 heavy apps: ~15-20 seconds

### Q: Can I speed up the script?
**A:** Yes, but carefully:

**1. Reduce delays:**
```applescript
delay 0.3  -- Instead of 0.5, test carefully!
```

**2. Remove notification:**
```applescript
-- Comment out or delete:
-- display notification "..." with title "..."
```

**3. Start heavy apps first:**
```applescript
-- Start slow apps first (loads in parallel)
tell application "Docker Desktop" to activate
tell application "Photoshop" to activate
delay 2
-- Then fast apps
tell application "TextEdit" to activate
delay 0.5
```

**4. Skip unnecessary apps:**
Only launch what you really need!

### Q: Does this impact system performance?
**A:** No. Once the script completes:
- It exits completely
- Zero CPU usage
- Zero memory usage
- Apps run normally

During execution, it uses ~1-2% CPU briefly.

---

## Advanced Questions

### Q: Can I integrate this with other automation tools?
**A:** Yes! Great integrations:

**Keyboard Maestro:**
```
New Macro → Execute AppleScript
→ Paste your workspace script
```

**BetterTouchTool:**
```
Add Gesture → Run AppleScript
→ Link to your .scpt file
```

**Shortcuts app:**
```
New Shortcut → Run Script
→ Select your workspace script
→ Add to Home Screen or Menu Bar
```

**Alfred:**
```
Workflows → Run Script
→ Language: osascript
→ Paste your script
```

**Hammerspoon (Lua):**
```lua
hs.applescript.applescript([[
  tell application "VS Code" to activate
  -- your script here
]])
```

### Q: Can I version control my workspace configuration?
**A:** Absolutely! Recommended setup:

```bash
# Create repo for your dotfiles
mkdir ~/dotfiles
cd ~/dotfiles
git init

# Add your workspace scripts
cp ~/your-workspace.scpt ./workspace-scripts/
git add .
git commit -m "Add workspace automation"
git push
```

**Why version control?**
- Track changes over time
- Sync between multiple Macs
- Share with team
- Rollback if something breaks

### Q: How do I share my configuration with my team?
**A:** 

**Option 1: Export as text**
```
File → Export → Format: Text (.applescript)
```
Share the .applescript file - team members can customize coordinates.

**Option 2: GitHub repo**
```
Create: team-workspace-automation
├── README.md (setup instructions)
├── coding-workspace.scpt
├── design-workspace.scpt
└── meeting-workspace.scpt
```

**Option 3: Document it**
Share your setup in [DOCUMENTATION.md](DOCUMENTATION.md) format!

### Q: Can I trigger this remotely or via SSH?
**A:** Yes, with SSH and tmux:

```bash
# SSH into your Mac
ssh you@your-mac.local

# Run script
osascript ~/your-workspace.scpt
```

**Requirements:**
- Remote Login enabled (System Settings → Sharing)
- Accessibility permission for Terminal or SSH parent process
- User must be logged in (not locked screen)

**Limitations:**
- Won't work on locked screen
- Requires active GUI session

### Q: Can I add conditional logic?
**A:** Yes! AppleScript supports conditionals:

```applescript
-- Check day of week
set today to weekday of (current date) as string

if today is "Monday" then
    -- Monday setup (meetings)
    tell application "Zoom" to activate
else if today is "Friday" then
    -- Friday setup (focused work)
    tell application "Music" to activate
else
    -- Normal day setup
    tell application "Slack" to activate
end if
```

**Other conditionals:**
- Time of day (morning vs afternoon setup)
- WiFi network (office vs home)
- Running processes (if app X is running, do Y)

### Q: How do I handle errors gracefully?
**A:** Use try-catch blocks:

```applescript
try
    tell application "Visual Studio Code" to activate
    delay 1
    tell application "System Events"
        tell process "Electron"
            set position of window 1 to {0, 23}
        end tell
    end tell
on error errMsg
    display notification errMsg with title "Workspace Error"
end try
```

---

## Comparison Questions

### Q: Why not use Moom/Rectangle/BetterSnapTool?
**A:** Those are excellent tools! This solution offers different advantages:

| Feature | This Script | Moom | Rectangle Pro | BetterSnapTool |
|---------|------------|------|---------------|----------------|
| **Price** | Free | $10 | $10 | $3 |
| **Customization** | Unlimited | High | Medium | Medium |
| **Dependencies** | None | App | App | App |
| **Version Control** | ✅ Git | ❌ | ❌ | ❌ |
| **Learning** | ✅ | ❌ | ❌ | ❌ |
| **App Launching** | ✅ | ❌ | ❌ | ❌ |
| **Precise Pixels** | ✅ | ✅ | ⚠️ | ⚠️ |
| **Keyboard Shortcuts** | Manual | ✅ | ✅ | ✅ |
| **Snap to Grid** | Manual | ✅ | ✅ | ✅ |

**When to use this script:**
- You want complete control
- You want to learn AppleScript
- You need app launching + positioning
- You want version control
- You're on a budget

**When to use Moom/Rectangle:**
- You want keyboard shortcuts
- You need snap-to-grid
- You prefer GUI configuration
- You want hotkeys for window management

**Or use BOTH!** They complement each other:
- This script: Morning startup routine
- Moom/Rectangle: Throughout-day adjustments

### Q: How is this different from macOS Spaces?
**A:** Completely different features that work together!

**Spaces:**
- Virtual desktops (Desktop 1, Desktop 2, etc.)
- Separate workspaces for different tasks
- Built into macOS

**This Tool:**
- Positions windows within a Space
- Can work across multiple Spaces
- Offers pixel-precise positioning
- Launches apps automatically

**Use together:**
```
Space 1 (Coding): 
└── Run coding-workspace.scpt
    └── VS Code left, Browser right

Space 2 (Design):
└── Run design-workspace.scpt
    └── Figma left, Photoshop right
```

### Q: What about Stage Manager?
**A:** Stage Manager (macOS 13+) and this tool can coexist:

**With Stage Manager OFF:**
- Traditional window management
- This script works perfectly

**With Stage Manager ON:**
- Apps grouped into "sets"
- Window positioning more limited
- This script still works but results vary

**Recommendation:** Turn OFF Stage Manager for precise control.

---

## Contributing Questions

### Q: Can I contribute improvements?
**A:** Yes! Contributions are very welcome! 🎉

**See:** [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

**Ways to contribute:**
- Report bugs
- Suggest features
- Submit code improvements
- Improve documentation
- Share your workspace setup
- Answer questions in Discussions

### Q: I found a bug, where do I report it?
**A:** Open an issue on GitHub!

**URL:** [github.com/MacStenk/macos-workspace-automation/issues](https://github.com/MacStenk/macos-workspace-automation/issues)

**Include:**
- macOS version (e.g., macOS 14.1 Sonoma)
- Steps to reproduce
- Expected behavior
- Actual behavior
- Error messages (if any)
- Relevant parts of your script

**Template:**
```markdown
**macOS Version:** 14.1 Sonoma
**Mac Model:** MacBook Pro M2

**Steps to Reproduce:**
1. Run workspace script
2. ...

**Expected:** Windows should position correctly
**Actual:** Windows are positioned at wrong coordinates

**Error Message:**
```
[paste error here]
```

**Script excerpt:**
```applescript
[paste relevant part]
```
```

### Q: Can I request features?
**A:** Absolutely! Open an issue with the "enhancement" label.

**Good feature requests include:**
- Clear use case ("I want to...")
- Why it's useful ("This would help...")
- Example implementation (if you have ideas)

**Example:**
```markdown
**Feature:** Triple monitor support guide

**Use Case:** 
I have 3 monitors and need help positioning windows across all three.

**Proposal:**
Add a section in DOCUMENTATION.md explaining triple monitor coordinates.

**Example Setup:**
- Primary: 2560x1440 (center)
- Left: 1920x1080
- Right: 1920x1080
```

### Q: Can I share my workspace setup?
**A:** Yes please! Share in [Discussions](https://github.com/MacStenk/macos-workspace-automation/discussions)!

**"Show and Tell" category:**
- Post your script
- Screenshots of your setup
- Explain your workflow

This helps others learn and get ideas!

---

## Privacy & Security Questions

### Q: Is my data safe?
**A:** Yes! This tool:
- ✅ Runs 100% locally
- ✅ No network access
- ✅ No data collection
- ✅ No analytics
- ✅ No telemetry
- ✅ Open source (you can verify!)

### Q: What permissions does it need?
**A:** Only one: **Accessibility**

**Why?**
- To control other apps' windows
- Standard macOS requirement
- Same permission needed by Moom, Rectangle, etc.

**What it CAN do:**
- Read window positions
- Move windows
- Resize windows
- Start apps

**What it CANNOT do:**
- Access your files
- Read passwords
- Access network
- Send data anywhere

### Q: Can I inspect the code?
**A:** Yes! Everything is open source.

**View on GitHub:** [github.com/MacStenk/macos-workspace-automation](https://github.com/MacStenk/macos-workspace-automation)

- All scripts visible
- No compiled code
- No hidden features
- Completely transparent

---

## Installation Questions

### Q: Do I need Xcode?
**A:** No! Script Editor is built into macOS.

**Find it:**
```
Applications → Utilities → Script Editor
```

Or use Spotlight: `⌘ + Space` → type "Script Editor"

### Q: Can I use this on multiple Macs?
**A:** Yes, but you'll need to adjust coordinates for each Mac's monitors.

**Best approach:**
1. Run `read-window-positions.scpt` on each Mac
2. Create Mac-specific workspace scripts
3. Store in Git with descriptive names:
   - `workspace-macbook.scpt`
   - `workspace-imac.scpt`
   - `workspace-studio.scpt`

### Q: Will this work on a MacBook that I sometimes connect to external monitors?
**A:** Yes! But you need two versions:

**Version 1: MacBook only**
```applescript
-- Single screen layout
-- Positions: x=0 to x=1440 (MacBook display)
```

**Version 2: MacBook + External**
```applescript
-- Dual screen layout  
-- Check which monitor is primary!
```

**Dynamic version (advanced):**
```applescript
-- Detect number of monitors
tell application "System Events"
    set displayCount to count of (every display)
end tell

if displayCount is 1 then
    -- Single display layout
else
    -- Dual display layout
end if
```

---

## Still Have Questions?

### Where to Get Help

**📖 Documentation:**
- [README.md](README.md) - Quick start
- [DOCUMENTATION.md](DOCUMENTATION.md) - Detailed guide (German)
- [SETUP-GUIDE.md](SETUP-GUIDE.md) - GitHub setup

**💬 Community:**
- [GitHub Discussions](https://github.com/MacStenk/macos-workspace-automation/discussions) - Ask questions
- [Issues](https://github.com/MacStenk/macos-workspace-automation/issues) - Report bugs

**🔗 Contact:**
- Website: [stevennoack.de](https://stevennoack.de)
- GitHub: [@MacStenk](https://github.com/MacStenk)
- Email: Check stevennoack.de for contact

**📚 Learn More:**
- [AppleScript Language Guide](https://developer.apple.com/library/archive/documentation/AppleScript/Conceptual/AppleScriptLangGuide/)
- [System Events Scripting](https://developer.apple.com/documentation/coreservices/system_events)

---

## Related Projects

**Other projects by the author:**

- **[codeback.de](https://codeback.de)** - JAMstack websites for coaches & consultants
- **[quantenbeatz.com](https://quantenbeatz.com)** - Techno curation since 1991
- **More coming soon** - Check [@MacStenk](https://github.com/MacStenk) on GitHub!

---

**Can't find your question? Open an issue and we'll add it here!** 🚀

---

*Last updated: 2025-10-24*  
*Part of the [codeback.de](https://codeback.de) ecosystem*
