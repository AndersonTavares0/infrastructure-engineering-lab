# Contributing

## Work intake

Use lightweight [GitHub Flow](https://docs.github.com/en/get-started/using-github/github-flow). [ROADMAP.md](ROADMAP.md) holds future capabilities. Open an issue only for a concrete bug or an accepted deliverable that needs tracking. Search first, use one issue per outcome, and keep subtasks in its checklist. A small correction can go straight to a PR. Use the project board for issue status (`Todo`, `In Progress`, `Done`) rather than copying the roadmap. Keep one implementation item in progress per maintainer by default.

## Change flow

1. Branch from current `main` with a short English name such as `feat/web-baseline` or `docs/network-plan`. Use a single short-lived branch and PR for each independently testable change.
2. Use [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/) for commit messages and the PR title (`feat(web): add health endpoint`). Link an existing issue with `Closes #…` only if the PR completes it.
3. In the PR, state the problem, verification and rollback. Update docs or an ADR when behavior or architecture changes. Keep architecture plans and measured results clearly marked.
4. Wait for `Lab checks`, update against `main` if needed, and resolve conversations. Squash merge using the PR title; GitHub deletes the merged branch. The initial ruleset requires no external approval for solo maintenance; revisit that when there is a second active maintainer.

The [ruleset definition](.github/rulesets/main.json) is versioned for review. Editing that file does not change GitHub settings: after review, a repository administrator applies it and verifies the live rules on `main`. Before renaming the required CI job, plan a two-step transition so a successful check remains available during the ruleset update.

## Checks and releases

Run `git diff --check` before staging. With Actionlint, ShellCheck, Lychee and Gitleaks installed, run these checks locally after staging new documentation:

```bash
actionlint
git ls-files -z -- '*.md' | xargs -0 lychee --offline --include-fragments --
gitleaks git --redact .
```

Gitleaks checks commits; use `gitleaks dir --redact <path>` for an uncommitted directory. Hosted CI validates the PR title, Actions workflows, local documentation links, whitespace and checked-out Git history. Inspect the job log for the specific failure and rerun after fixing it.

On `main`, manually run **Repository CI** to get a checked source archive and SHA-256 checksum as a short-lived Actions artifact. This is the initial delivery path. A versioned release requires the relevant roadmap gate, a changelog entry and a `vMAJOR.MINOR.PATCH` tag on the validated commit. The versioned interface includes the documented inventory schema and operator entry points. Compatibility is provisional during `0.x`; disclose breaking changes and never move a published version tag. See [Semantic Versioning](https://semver.org/).

Report vulnerabilities using [SECURITY.md](SECURITY.md).
