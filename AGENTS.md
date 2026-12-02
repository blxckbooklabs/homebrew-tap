# DOX framework - homebrew-tap

## 1. Purpose

Official Homebrew tap (`blxckbooklabs/tap`) distributing `jexxxus` (`@jexxxus/cli`) and `jexxxus-api` (`jexxx.us-api`) for macOS and Linuxbrew users so `brew upgrade` keeps JEXXXUS tooling up to date.

## 2. Ownership

Owned by JEXXXUS, LLC platform / tooling team.

## 3. Local Contracts

- `Formula/jexxxus.rb` tracks published `@jexxxus/cli` tarballs on npm (`https://registry.npmjs.org/@jexxxus/cli/-/cli-<version>.tgz`) with verified `sha256`.
- `Formula/jexxxus-api.rb` distributes the self-hosted `jexxx.us-api` vault gateway (`--HEAD` from `blxckbooklabs/jexxx.us-api`).
- Follow root `AGENTS.md` brand spelling rules strictly (`JEXXXUS`, `JEXXXUS, LLC`, `BLXCKBOOK`, `BLXCKCHAT`, `VEIL`, `wing6`, `NTX`).

## 4. Verification

- `brew audit --strict Formula/jexxxus.rb` (optional when Homebrew is installed)
- `brew install blxckbooklabs/tap/jexxxus && jexxxus --version`
