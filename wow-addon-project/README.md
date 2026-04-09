# Wow Addon Project

A modular **World of Warcraft addon development project** for creating multiple independent addons with shared utilities.

Perfect for:
- 🐺 Developing multiple WoW addons in one project
- 📦 Sharing code between addons (common logging, UI helpers, etc.)
- 🎯 Burning Crusade Anniversary Edition (TBC 2.5.5)
- 💻 Professional addon development workflow

## Quick Start

### Project Structure
```
addons/              # Individual addon folders
├── woff/            # Example: Follow button addon  
shared/              # Shared utilities across all addons
docs/                # Documentation & templates
```

### Create Your First Addon

1. **Read the templates:**
   - [Project Structure Guide](docs/STRUCTURE.md)
   - [Addon Template & Guide](docs/ADDON_TEMPLATE.md)

2. **Copy and modify:**
   - Use `addons/woff/` as a reference
   - Create new folder in `addons/[your-addon-name]/`

3. **Install in WoW:**
   - Create symlink/copy to `Interface/AddOns/` folder

## Features

### Current Addons
- **Woff** - Wolf-themed follow button (v1.0.0)
  - One-click target following
  - Wolf icon texture
  - Tooltip support

### Shared Utilities (shared/common.lua)
- **Logging** - Print messages with addon prefix
- **Tooltips** - Create standard WoW tooltips  
- **String Formatting** - Common text utilities

## Installation

### For Development

**Create symlinks to your addons** (PowerShell with Admin):
```powershell
# Example: Link Woff addon
New-Item -ItemType SymbolicLink `
  -Path "C:\Program Files (x86)\World of Warcraft Edition\_retail_\Interface\AddOns\Woff" `
  -Target "d:\Projekt\wow\WoWtest\wow-addon-project\addons\woff"
```

### For Distribution  

Copy individual addon folders to WoW's `Interface/AddOns/` directory.

## Game Version

- **Game:** World of Warcraft - Burning Crusade Anniversary
- **Patch:** 2.5.5
- **Interface:** 20505
- **API Level:** TBC (all addons use TBC-compatible APIs)

## Documentation

- [STRUCTURE.md](docs/STRUCTURE.md) - Detailed project structure explanation
- [ADDON_TEMPLATE.md](docs/ADDON_TEMPLATE.md) - Step-by-step guide for creating new addons

## Development Workflow

1. **Create addon folder** in `addons/[name]/`
2. **Use shared utilities** from `shared/common.lua`
3. **Follow naming conventions** (prefix globals with addon name)
4. **Test in WoW** with symlink for hot-reload capability
5. **Document features** in `docs/`

## Naming Conventions

- **Global variables**: Prefix with addon name
  - ✅ `Woff_Utils`, `MyAddon_Config`
  - ❌ `utils`, `config`
- **Addon folders**: kebab-case (`my-awesome-addon`)
- **.toc filename**: lowercase without spaces (`myaddon.toc`)
- **Functions**: camelCase in local scope

## Contributing

When adding new addons:
1. Follow the folder structure in [STRUCTURE.md](docs/STRUCTURE.md)
2. Use `WoWAddons_Common` for shared functionality
3. Update this README with new addon descriptions
4. Document in `docs/` folder

## License

MIT - Feel free to modify and distribute

## Support

For questions about:
- **Project structure** → See [STRUCTURE.md](docs/STRUCTURE.md)
- **Creating addons** → See [ADDON_TEMPLATE.md](docs/ADDON_TEMPLATE.md)
- **WoW API** → Check TBC documentation resources

## GitHub Repository Setup

This project includes GitHub repository support for connected accounts:
- `.github/workflows/ci.yml` validates Lua syntax on push and pull request
- `.github/ISSUE_TEMPLATE/` provides bug and feature issue templates
- `.github/pull_request_template.md` standardizes PR descriptions
- `LICENSE` is set to MIT for open source distribution

> To publish this project, initialize a local Git repository and push to your GitHub account using VS Code GitHub integration or GitHub CLI.

---

**Happy addon development!** 🚀🐺