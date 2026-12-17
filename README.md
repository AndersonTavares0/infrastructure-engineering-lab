# Infrastructure Engineering Lab

A reproducible, local infrastructure lab for a fictional company. The goal is to demonstrate how to build, operate and recover Linux services through versioned automation, controlled failures and verifiable results.

[Leia em português](README.pt-BR.md)

## Current state

Repository governance and hosted checks are in place. The first infrastructure milestone, `v0.1.0`, is **planned**. Provisioning, failover, restore and capacity measurements are pending.

The first portfolio milestone is a reproducible Linux web service with a documented failure and recovery. Start with one backend. If the host has enough capacity, extend to HAProxy and two web servers with an Ansible controller and isolated test networks. The host has 16 GB of RAM shared with other workloads, and all guests share the same failure domain.

## Explore the lab

- [Roadmap](ROADMAP.md) — the first demonstration and optional experiments.
- [Initial research](docs/research/initial-survey.md) — public references, job requirements and trade-offs.
- [Foundation architecture](docs/architecture/foundation.md) — topology, trust boundaries, addressing and capacity planning.
- [Foundation runbook](docs/runbooks/foundation.md) — the planned build, verification and rollback sequence.
- [Incident library](incidents/README.md) — planned exercises and the evidence format.
- [Contributing](CONTRIBUTING.md) and [security policy](SECURITY.md) — change flow and private reporting.

Review the design and capacity assumptions before trying the lab. The repository uses synthetic examples and operates independently of any employer or production environment.

Licensed under the [MIT License](LICENSE).
