# Working on the lab

- Read [ROADMAP.md](ROADMAP.md) for scope and [CONTRIBUTING.md](CONTRIBUTING.md) for changes, tests, and releases.
- Use English for repository content, issues, PRs, identifiers, branch names and commits. `README.pt-BR.md` is a localized copy of the canonical English README; keep them equivalent.
- Start changes on a short-lived branch from current `main`. Submit all changes through a PR, including docs and reverts. Never commit or push changes directly to `main`.
- Publish only synthetic examples and sanitized evidence. Keep secrets, personal endpoints and employer or customer material out of Git and CI.
- Treat infrastructure access, resource creation and fault injection as separately authorized lab changes. Hosted CI must not reach the homelab.
- Record whether work is planned, simulated or validated; attach commands and measured results only when observed.
