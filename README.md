# homebrew-tim-agent

tim-agent (`ta`): a coding agent for the terminal, built on pi's core packages.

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
