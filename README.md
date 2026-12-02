# JEXXXUS Homebrew Tap

Official Homebrew tap for the **JEXXXUS** Ecosystem (`JEXXXUS, LLC`).

## Install

### JEXXXUS | CLI (End Users & Developers)
```bash
brew tap blxckbooklabs/tap
brew install jexxxus
```

Or in a single command:
```bash
brew install blxckbooklabs/tap/jexxxus
```

Then sign in (zero `.env` / zero Supabase keys required):
```bash
jexxxus auth login
jexxxus connect
jexxxus
```

### JEXXXUS | API (Self-Hosters & Operators)
```bash
brew install --HEAD blxckbooklabs/tap/jexxxus-api
```

## Upgrading
```bash
brew upgrade jexxxus
# or upgrade all Homebrew formulae (including JEXXXUS | CLI & API):
brew upgrade
```

`jexxxus update` also auto-detects Homebrew installations and runs `brew upgrade blxckbooklabs/tap/jexxxus` automatically.
