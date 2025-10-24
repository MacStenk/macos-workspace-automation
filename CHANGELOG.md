# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

> 📚 **Related Documentation:**
> - [README.md](README.md) - Project overview
> - [SETUP-GUIDE.md](SETUP-GUIDE.md) - GitHub setup guide

---

## [Unreleased]

### Planned Features
- Multiple workspace profiles (select at runtime)
- Browser tab restoration integration
- Project-specific file opening
- CLI integration for command-line workflows
- GUI configuration tool
- Auto-update window positions when monitors change
- Backup/restore workspace configurations
- Export/import workspace setups

### Under Consideration
- Support for more apps (contribute your configurations!)
- Integration with Shortcuts app
- Keyboard shortcuts via Keyboard Maestro/BTT
- Terminal-based configuration
- Cross-platform support (if possible)

**Have ideas?** Open an issue with the `enhancement` label!

---

## [1.0.0] - 2025-10-24

### 🎉 Initial Release

First public release of macOS Workspace Automation!

### Added

**Core Features:**
- ✅ Window position reading script (`read-window-positions.scpt`)
- ✅ Workspace launch script (`launch-workspace.scpt`)
- ✅ Complete example configuration
- ✅ Dual/triple monitor support
- ✅ Automatic app launching
- ✅ Precise window positioning
- ✅ Auto-start on login capability

**Documentation:**
- ✅ English README with quick start guide
- ✅ Detailed German documentation (DOCUMENTATION.md)
- ✅ GitHub setup guide (SETUP-GUIDE.md)
- ✅ Comprehensive FAQ (FAQ.md)
- ✅ Contributing guidelines (CONTRIBUTING.md)
- ✅ Example configurations
- ✅ Troubleshooting section

**Project Files:**
- ✅ MIT License
- ✅ .gitignore for macOS
- ✅ Repository structure
- ✅ Code examples

### Features in Detail

**Window Management:**
- Read exact window positions and sizes
- Restore windows to precise pixel coordinates
- Support for multiple monitors
- Handle different display arrangements
- Works with menubar height offset

**App Launch:**
- Start multiple apps automatically
- Configurable delays for load times
- Notification on completion (optional)
- Error handling for missing apps

**Customization:**
- Easy to modify for your setup
- Template-based approach
- Copy & paste friendly
- Well-commented code

**Zero Dependencies:**
- Uses only native macOS features
- No third-party tools required
- Works on macOS 10.15+
- Compatible with Intel and Apple Silicon

### Known Limitations

- Electron apps share the same process name
- Some apps restore their own window positions
- Heavy apps may need longer delay values
- Accessibility permission required

See [FAQ.md](FAQ.md) for workarounds.

---

## Version History

### Version Numbering

This project uses [Semantic Versioning](https://semver.org/):

**Format:** MAJOR.MINOR.PATCH (e.g., 1.2.3)

**MAJOR** (X.0.0)
- Incompatible API changes
- Breaking changes to script structure
- Major feature overhauls

**MINOR** (0.X.0)
- New features (backward compatible)
- Improvements to existing features
- New documentation sections

**PATCH** (0.0.X)
- Bug fixes (backward compatible)
- Documentation corrections
- Minor improvements

### Changelog Categories

**Added** - New features, scripts, or documentation

**Changed** - Changes to existing functionality

**Deprecated** - Features marked for removal in future versions

**Removed** - Features that have been removed

**Fixed** - Bug fixes and corrections

**Security** - Security-related fixes or improvements

---

## Future Roadmap

### v1.1.0 (Next Minor Release)

**Planned:**
- Multiple workspace profile templates
- More app examples
- Video tutorial
- Integration examples (Keyboard Maestro, Alfred, etc.)
- Improved error messages

**Timeline:** Within 2-3 months

### v1.2.0

**Planned:**
- CLI tool for easier configuration
- Auto-detection of monitor changes
- Workspace switcher (toggle between configs)

**Timeline:** 3-6 months

### v2.0.0 (Major)

**Ideas being explored:**
- GUI configuration app
- SwiftUI or Electron-based tool
- Visual window layout designer
- Drag & drop configuration

**Timeline:** 6-12 months

**Note:** Roadmap is subject to change based on community feedback!

---

## Contributing to Changelog

When contributing, please update this file:

1. Add your changes under `[Unreleased]`
2. Use the correct category (Added/Changed/Fixed/etc.)
3. Write clear, concise descriptions
4. Link to issues/PRs if applicable

**Example:**
```markdown
## [Unreleased]

### Added
- New example for triple monitor setup (#123)
- Spanish translation of README (@contributor)

### Fixed
- Window positioning bug on M1 Macs (#124)
```

See [CONTRIBUTING.md](CONTRIBUTING.md) for full guidelines.

---

## Release Process

**For maintainers:**

### Creating a Release

1. **Update CHANGELOG.md**
   - Move items from `[Unreleased]` to new version section
   - Add release date
   - Update comparison links at bottom

2. **Update version references**
   - README.md badges
   - Documentation mentions
   - Example scripts

3. **Create Git tag**
   ```bash
   git tag -a v1.x.x -m "Release v1.x.x"
   git push origin v1.x.x
   ```

4. **Create GitHub Release**
   - Go to [Releases](https://github.com/MacStenk/macos-workspace-automation/releases)
   - Draft new release
   - Choose tag (v1.x.x)
   - Copy changelog content
   - Publish

5. **Announce**
   - GitHub Discussions
   - Reddit (if major release)
   - Twitter/X
   - Personal blog

---

## Comparison Links

**GitHub comparison URLs for version diffs:**

[Unreleased]: https://github.com/MacStenk/macos-workspace-automation/compare/v1.0.0...HEAD
[1.0.0]: https://github.com/MacStenk/macos-workspace-automation/releases/tag/v1.0.0

---

## Release Notes Archive

### v1.0.0 - Initial Release

**Release Date:** 2025-10-24

**Highlights:**
- 🎉 First public release
- 🚀 Fully functional workspace automation
- 📚 Comprehensive documentation
- 🌍 English and German support
- 💻 Works on all modern Macs

**Stats:**
- 2 main scripts
- 5 documentation files
- 100% native AppleScript
- 0 dependencies
- ∞ customization options

**Getting Started:**
- Read the [README.md](README.md)
- Check the [FAQ.md](FAQ.md)
- Follow the [SETUP-GUIDE.md](SETUP-GUIDE.md)

**Community:**
- Star the repo if you find it useful!
- Share with others
- Contribute improvements
- Report bugs

**Thank you for using macOS Workspace Automation!** 🙏

---

## Historical Context

**Project Origin:**
- Created: October 2025
- Author: Steven Noack ([@MacStenk](https://github.com/MacStenk))
- Motivation: Automate daily workspace setup
- Philosophy: Simple, native, transparent

**Why This Project:**
- Commercial tools cost money
- Wanted complete control
- Learning opportunity
- Share with community

**Related Projects:**
- [codeback.de](https://codeback.de) - JAMstack for coaches
- [quantenbeatz.com](https://quantenbeatz.com) - Techno since 1991
- More coming soon!

---

## Statistics

### v1.0.0 Stats

**Code:**
- 2 AppleScript files
- ~200 lines of code
- ~100 lines of comments

**Documentation:**
- 5 markdown files
- ~3,000 words
- English + German

**Community:**
- 0 contributors (yet!)
- 0 stars (yet!)
- 0 issues (yet!)
- ∞ potential!

**Want to be the first contributor?** See [CONTRIBUTING.md](CONTRIBUTING.md)!

---

## FAQ about Changelog

**Q: How often are releases made?**
A: As needed. Major features = new minor version. Bug fixes = patch version.

**Q: How can I stay updated?**
A: 
- Watch the repo on GitHub (Releases only)
- Check [Releases page](https://github.com/MacStenk/macos-workspace-automation/releases)
- Follow [@MacStenk](https://github.com/MacStenk)

**Q: Can I suggest features for the roadmap?**
A: Yes! Open an issue with `enhancement` label.

**Q: What if there's a breaking change?**
A: Major version bump + clear migration guide + deprecation warnings in previous version.

---

## Credits

**Created by:**
- Steven Noack ([@MacStenk](https://github.com/MacStenk))

**Inspired by:**
- The need for a simple, free solution
- AppleScript community
- Open source philosophy

**Special Thanks:**
- macOS for providing AppleScript
- GitHub for hosting
- You for using it! 🎉

---

## Resources

**Learn More:**
- [Project README](README.md)
- [Detailed Documentation](DOCUMENTATION.md)
- [GitHub Repository](https://github.com/MacStenk/macos-workspace-automation)
- [Author's Website](https://stevennoack.de)

**Related:**
- [AppleScript Language Guide](https://developer.apple.com/library/archive/documentation/AppleScript/Conceptual/AppleScriptLangGuide/)
- [System Events Reference](https://developer.apple.com/documentation/coreservices/system_events)

---

**Keep track of what's new! Star the repo for updates.** ⭐

---

*Last updated: 2025-10-24*  
*This changelog follows the [Keep a Changelog](https://keepachangelog.com/) format*
