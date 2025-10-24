# Contributing to macOS Workspace Automation

Thank you for your interest in contributing! 🎉

Every contribution helps make this tool better for everyone.

> 📚 **Related Documentation:**
> - [README.md](README.md) - Project overview
> - [FAQ.md](FAQ.md) - Frequently asked questions
> - [SETUP-GUIDE.md](SETUP-GUIDE.md) - GitHub setup guide

---

## Ways to Contribute

### 🐛 Reporting Bugs

Found a bug? Help us fix it!

**Before reporting:**
1. Check [existing issues](https://github.com/MacStenk/macos-workspace-automation/issues)
2. Search [closed issues](https://github.com/MacStenk/macos-workspace-automation/issues?q=is%3Aissue+is%3Aclosed)
3. Make sure it's actually a bug (check [FAQ.md](FAQ.md) first!)

**When reporting:**

Create a new issue with this information:

```markdown
**Bug Description:**
Clear description of what's wrong

**Environment:**
- macOS Version: (e.g., 14.1 Sonoma)
- Mac Model: (e.g., MacBook Pro M2)
- Monitor Setup: (e.g., Built-in + 1 external 1920x1080)

**Steps to Reproduce:**
1. Open Script Editor
2. Run workspace script
3. Observe error

**Expected Behavior:**
What should happen

**Actual Behavior:**
What actually happens

**Error Messages:**
```
[paste any error messages here]
```

**Script Excerpt:**
```applescript
[paste relevant parts of your script]
```

**Screenshots:**
[If applicable, add screenshots]
```

**Label:** Add `bug` label to your issue

---

### 💡 Suggesting Features

Have an idea for improvement? We'd love to hear it!

**Good feature requests:**
- Solve a real problem
- Are clearly described
- Include use cases
- Consider implementation complexity

**Template:**

```markdown
**Feature Request:**
Clear title

**Problem:**
What problem does this solve?

**Proposed Solution:**
How would this feature work?

**Use Case:**
When would you use this?

**Example:**
Code example or mockup if possible

**Alternatives Considered:**
Other ways to solve this?
```

**Label:** Add `enhancement` label

**Examples of good features:**
- "Add support for triple monitor setups"
- "Create GUI app for easier configuration"
- "Add keyboard shortcuts for triggering workspaces"

---

### 📝 Improving Documentation

Documentation is just as important as code!

**Areas needing help:**
- Fixing typos
- Clarifying confusing sections
- Adding examples
- Translating to other languages
- Creating video tutorials
- Writing blog posts

**How to contribute docs:**

1. Fork the repository
2. Edit the markdown files
3. Submit a Pull Request

**Documentation files:**
- `README.md` - English quick start
- `DOCUMENTATION.md` - German detailed guide
- `FAQ.md` - Frequently asked questions
- `SETUP-GUIDE.md` - GitHub setup
- `CONTRIBUTING.md` - This file
- `CHANGELOG.md` - Version history

---

### 🔀 Submitting Code

Ready to contribute code? Great!

**Process:**

1. **Fork the repository**
   - Go to [github.com/MacStenk/macos-workspace-automation](https://github.com/MacStenk/macos-workspace-automation)
   - Click "Fork" (top right)

2. **Clone your fork**
   ```bash
   git clone https://github.com/YOUR_USERNAME/macos-workspace-automation.git
   cd macos-workspace-automation
   ```

3. **Create a feature branch**
   ```bash
   git checkout -b feature/amazing-feature
   # or
   git checkout -b fix/bug-description
   ```

4. **Make your changes**
   - Edit the files
   - Test thoroughly
   - Follow code style guidelines (see below)

5. **Commit your changes**
   ```bash
   git add .
   git commit -m "Add amazing feature"
   ```

6. **Push to your fork**
   ```bash
   git push origin feature/amazing-feature
   ```

7. **Open a Pull Request**
   - Go to your fork on GitHub
   - Click "New Pull Request"
   - Fill in the PR template (see below)

---

## Code Style Guidelines

### AppleScript Style

**General principles:**
- Clear, descriptive variable names
- Comments for complex logic
- Consistent indentation (tabs or 4 spaces)
- Group related operations

**Good example:**
```applescript
-- Launch and position Visual Studio Code
tell application "Visual Studio Code" to activate
delay 1

tell application "System Events"
    tell process "Electron"
        -- Position on left monitor
        set position of window 1 to {0, 23}
        set size of window 1 to {1920, 1057}
    end tell
end tell
```

**Bad example:**
```applescript
tell application "Visual Studio Code" to activate
tell application "System Events"
tell process "Electron"
set position of window 1 to {0,23}
set size of window 1 to {1920,1057}
end tell
end tell
```

**Naming conventions:**
```applescript
-- Variables: camelCase
set myVariable to "value"
set windowPosition to {0, 23}

-- Constants: UPPER_CASE
set DEFAULT_DELAY to 0.5
set PRIMARY_MONITOR_WIDTH to 1920

-- Avoid single letters (except loop counters)
-- Good:
repeat with appIndex from 1 to 5
-- Bad:
repeat with x from 1 to 5
```

**Comments:**
```applescript
-- Single line comments for short explanations

(*
    Multi-line comments
    for longer explanations
    or documentation blocks
*)

-- Inline comments for specific values
set position of window 1 to {1920, 23}  -- Right monitor
```

### Documentation Style

**Markdown guidelines:**
- Use clear headers (h1, h2, h3)
- Code blocks with language specified
- Links to related docs
- Examples for complex topics

**Good heading structure:**
```markdown
# Main Title (h1 - only once per file)

## Major Section (h2)

### Subsection (h3)

#### Minor point (h4)
```

---

## Testing

**Before submitting:**

1. **Test on your system**
   - Run the script multiple times
   - Test with different apps
   - Verify error handling

2. **Test edge cases**
   - What if app isn't installed?
   - What if window is minimized?
   - What if monitor is disconnected?

3. **Check compatibility**
   - Test on your macOS version
   - Note any version-specific behavior

4. **Verify documentation**
   - Is your code documented?
   - Does README need updating?
   - Should FAQ be updated?

**Testing checklist:**
```markdown
- [ ] Script runs without errors
- [ ] Windows position correctly
- [ ] Apps launch successfully
- [ ] Delays are appropriate
- [ ] Error handling works
- [ ] Comments are clear
- [ ] Documentation is updated
- [ ] No breaking changes (or documented)
```

---

## Pull Request Template

When opening a PR, include:

```markdown
## Description
Brief description of changes

## Type of Change
- [ ] Bug fix
- [ ] New feature
- [ ] Documentation update
- [ ] Code refactoring
- [ ] Performance improvement

## Testing
How was this tested?

**Environment:**
- macOS Version:
- Mac Model:
- Monitor Setup:

**Test Steps:**
1. ...
2. ...

## Screenshots
If applicable

## Checklist
- [ ] Code follows style guidelines
- [ ] Self-review completed
- [ ] Comments added for complex code
- [ ] Documentation updated
- [ ] No breaking changes (or documented)
- [ ] Tested on my system

## Related Issues
Closes #123
Fixes #456
```

---

## Review Process

**What happens after you submit:**

1. **Automated checks** (if any)
   - Code quality
   - Documentation format

2. **Manual review**
   - Code style
   - Functionality
   - Documentation quality

3. **Feedback**
   - Suggestions for improvement
   - Questions about implementation
   - Approval or request for changes

4. **Merge**
   - Once approved, your PR gets merged!
   - You'll be credited as a contributor

**Timeline:**
- Initial review: Within 2-3 days
- Follow-up: Within 1 week
- Merge: Once approved

---

## Community Guidelines

### Code of Conduct

**Our Standards:**

✅ **Do:**
- Be respectful and constructive
- Help others learn
- Share knowledge freely
- Keep discussions professional
- Accept feedback gracefully
- Give credit where due

❌ **Don't:**
- Use offensive language
- Attack or insult others
- Spam or promote unrelated projects
- Share private information
- Plagiarize code without attribution

### Communication

**GitHub Discussions:**
- [Discussions](https://github.com/MacStenk/macos-workspace-automation/discussions) - Q&A, Ideas, Show & Tell

**Issues:**
- [Issues](https://github.com/MacStenk/macos-workspace-automation/issues) - Bugs & Features

**Pull Requests:**
- [Pull Requests](https://github.com/MacStenk/macos-workspace-automation/pulls) - Code contributions

---

## Recognition

**Contributors get:**
- Credit in [README.md](README.md)
- Listed in GitHub Contributors
- Our gratitude! 🙏

**Top contributors:**
- Recognition in release notes
- Mentioned in blog posts
- Community respect

---

## First-Time Contributors

**New to open source?** Welcome! Here's how to start:

**Good first issues:**
- Look for `good first issue` label
- Usually: documentation, small bugs, examples

**Learning resources:**
- [How to Contribute to Open Source](https://opensource.guide/how-to-contribute/)
- [First Contributions](https://github.com/firstcontributions/first-contributions)
- [GitHub Flow](https://guides.github.com/introduction/flow/)

**Don't be shy!**
- Ask questions in Discussions
- Request clarification on issues
- We're here to help!

---

## Development Setup

**To contribute code:**

1. **Fork & Clone** (see above)

2. **Open in Script Editor**
   ```bash
   open scripts/launch-workspace.scpt
   ```

3. **Make changes**

4. **Test**
   ```bash
   osascript scripts/launch-workspace.scpt
   ```

5. **Commit & Push**

**Tools you might need:**
- Script Editor (built into macOS)
- Text Editor (VS Code, Sublime, etc.)
- Git (command line or GUI client)
- Terminal

---

## Questions?

**Need help contributing?**

- 💬 Ask in [Discussions](https://github.com/MacStenk/macos-workspace-automation/discussions)
- 📧 Contact via [stevennoack.de](https://stevennoack.de)
- 📖 Read the [FAQ](FAQ.md)

**Not sure if your idea is good?**
- Open a Discussion first!
- Get feedback before coding
- Avoid wasted effort

---

## License

By contributing, you agree that your contributions will be licensed under the [MIT License](LICENSE).

This means:
- Your code becomes part of the project
- Available for anyone to use
- You retain copyright of your contribution
- You grant others rights to use it

---

## Thank You! 🎉

Every contribution makes this project better!

**Special thanks to all contributors:**
- See [Contributors](https://github.com/MacStenk/macos-workspace-automation/graphs/contributors)

**Your help is appreciated whether it's:**
- A single typo fix
- A major feature
- Answering questions
- Spreading the word

**Together we make better tools!** 🚀

---

## Related Projects

**Other projects by the author:**

- **[codeback.de](https://codeback.de)** - JAMstack websites for coaches & consultants
- **[quantenbeatz.com](https://quantenbeatz.com)** - Techno curation since 1991
- **More coming soon** - Check [@MacStenk](https://github.com/MacStenk) on GitHub!

---

*Last updated: 2025-10-24*  
*Questions? Open an issue or discussion!*
