# Infrastructure Engineering Lab

A reproducible, local infrastructure lab for a fictional company. The goal is to demonstrate how to build, operate and recover Linux services through versioned automation, controlled failures and verifiable results.

[Leia em português](README.pt-BR.md)

## Current state

The [executable HTTP proof](docs/runbooks/foundation.md#run-the-http-proof) applies the Ansible configuration, checks the actual Nginx response, verifies a no-op second apply, and checks recovery from missing content in disposable Debian. [GitHub Actions](https://github.com/AndersonTavares0/infrastructure-engineering-lab/actions/workflows/ci.yml) records each run.

The Proxmox deployment remains **planned**. Start with one backend after measuring capacity. Extend to HAProxy and a second web server if the resources and the experiment justify it. The host has 16 GB of RAM shared with other workloads, and all guests share the same failure domain.

## Explore the lab

- [Roadmap](ROADMAP.md) — the first demonstration and optional experiments.
- [Initial research](docs/research/initial-survey.md) — public references, job requirements and trade-offs.
- [Foundation architecture](docs/architecture/foundation.md) — topology, trust boundaries, addressing and capacity planning.
- [Foundation runbook](docs/runbooks/foundation.md) — the planned build, verification and rollback sequence.
- [Incident library](incidents/README.md) — planned exercises and the evidence format.
- [Contributing](CONTRIBUTING.md) and [security policy](SECURITY.md) — change flow and private reporting.

Review the design and capacity assumptions before trying the lab. The repository uses synthetic examples and operates independently of any employer or production environment.

Licensed under the [MIT License](LICENSE).
