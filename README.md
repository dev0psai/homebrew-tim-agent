<img src="img/ta-icon.png" width="80" align="right" alt="ta icon">

# homebrew-tim-agent

> **Renamed:** tim-agent is now **ta**. Install from the new tap: `brew install dev0psai/ta/ta`
> (an install from this tap moves there by itself on its next `ta update`). This tap is archived:
> its formula stays at 0.8.83, the version that moves an install to the new tap.

tim-agent (`ta`): a coding agent for the terminal.

**macOS / Linux (Homebrew):**

```
brew install dev0psai/tim-agent/tim-agent
```

**Windows:** `tim-agent-<version>-setup.exe` from this repo's releases (needs Node.js 22+).
winget: `winget install tim-agent` once the package is listed.

Updates: `tim-agent update` (or `/update` in a session) runs `brew upgrade` and reopens the session.

Releases are published here by tim-agent's release workflow: the npm tarball and its sha256, the
formula (`Formula/tim-agent.rb`), and the Windows installer. Every release passes a security gate
first: secret scan, a check of what the package contains, `npm audit`, registry signatures, OSV;
the dependency tree is pinned (`npm-shrinkwrap.json`).
