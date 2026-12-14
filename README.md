# Homebrew Tap for devsepnine's Tools

This tap provides Homebrew formulae for various development tools.

## Installation

To install a formula from this tap:

```bash
brew install devsepnine/brew/<formula>
```

## Available Formulae

### hibiscope

[HibiScope](https://github.com/devsepnine/hibiscope) is a desktop HTTP and HTTPS debugging proxy for Apple Silicon and Intel Macs. This formula installs the standalone beta. Start it from Terminal.

```bash
brew install devsepnine/brew/hibiscope
hibiscope
```

### hibi

Graphical and terminal installer for Claude Code and Codex CLI configurations.

```bash
brew install devsepnine/brew/hibi
```

**Features:**
- Desktop and terminal interfaces on macOS and Linux
- Component-based installation
- Automatic MCP server detection

**Repository:** [devsepnine/hibi_ai](https://github.com/devsepnine/hibi_ai)

## Usage

After installation, run:

```bash
hibi
```

After the first run, search for Hibi in macOS Applications or the Linux application menu. Homebrew upgrades keep the same launcher path and clean up the previous keg when Homebrew automatic cleanup is enabled.

For the terminal interface, run `hibi --tui`.

## Development

To add this tap locally:

```bash
brew tap devsepnine/brew
```

Then you can install any formula with just:

```bash
brew install hibi
```
