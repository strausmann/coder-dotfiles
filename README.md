# Coder Dotfiles

Automatisches Bootstrap für Coder-Workspaces im HomeLab.

## Was wird installiert

- **Claude Code CLI** (Anthropic Max+5, OAuth-basiert)
- **GitHub CLI** + Copilot-Extension
- **code-server Settings** (Dark Theme, Format-on-Save)
- **Git-Config** (Name, Email, Rebase-Pull)

## Verwendung

In Coder unter **Settings → Dotfiles URL** eintragen:

```
https://github.com/strausmann/coder-dotfiles.git
```

Coder klont das Repo beim Workspace-Start und führt `install.sh` aus.

## Credentials

Nicht im Repo — werden beim ersten Workspace-Start interaktiv eingerichtet:

- `claude`: OAuth-Login im Browser (einmalig pro persistentem Workspace)
- `gh auth login`: GitHub-Auth (einmalig)
