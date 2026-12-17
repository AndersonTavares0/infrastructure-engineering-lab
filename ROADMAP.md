# Roadmap

Build one small infrastructure project that a reviewer can understand, reproduce, and learn from. The first milestone is a complete portfolio piece on its own. After that, pick the next experiment based on what you want to learn, what the last exercise exposed, and what the hardware can support.

## Now — Linux service foundation (planned)

**Portfolio question:** Can a second operator build a small Linux service, diagnose a failed backend, and restore a known-good configuration using this repository?

**First proof:** run the [disposable Debian HTTP exercise](docs/runbooks/foundation.md#run-the-http-proof). Publish the CI run as evidence of deployment, idempotence, a failed readiness check, and content recovery. The container proves that behavior independently of the homelab; the next stage must validate SSH, service management, and network isolation in a real guest before claiming a virtualized deployment.

1. **Plan:** measure spare RAM, storage, and CPU under existing load; agree on isolation, capacity limits, and the rollback path before provisioning.
2. **Build:** start with one Debian web guest and a synthetic page. Automate the setup with Ansible, run it twice, and grow to the [isolated HAProxy topology](docs/architecture/foundation.md) only once there is room.
3. **Operate:** use HTTP responses, health checks, and logs to show which backend serves traffic. Where the full setup fits, document the impact and recovery of one backend failure. Restore a known-good configuration in a disposable target.
4. **Present:** link a diagram, a reproducible runbook, and one sanitized incident report from the README. Record the tested revision, observed results, and the single-host failure boundary.

If the host cannot run the full topology, a repeatable one-backend build and restore is still a useful first demonstration. Keep the additional backend and failover test marked as pending. `v0.1.0` is a working label for the first release, without a target date; tag it only when the documented scope matches the evidence.

## Next — choose one experiment

| If the next goal is… | Candidate experiment | Evidence worth publishing |
| --- | --- | --- |
| Network troubleshooting | Isolated DNS, firewall, or routing exercise | Reachability matrix and one diagnosis from symptom to recovery |
| Infrastructure automation | Rebuild a guest from a template or cloud-init; evaluate a provisioning provider only if useful | Clean rebuild from documented inputs and a second run with no unexpected changes |
| Operations and reliability | Add an availability signal or restore to a separate destination | A measured detection or recovery result with the method and limits |
| Application delivery | Package and roll back a versioned static app; consider FGTS Simulator after dependency review | Artifact checksum, checked versions, and verified rollback |

## Later — optional directions

Containers, middleware and messaging, broader observability, hybrid cloud, and multi-host resilience are possible follow-ups. Promote a topic only when it answers a specific question and fits the available capacity, time, and permissions. Changing direction or stopping after the first demonstration is a valid outcome.

## Planning and evidence

This roadmap is the source of truth for direction. Promote a concrete outcome to one issue only if it needs tracking; see [Contributing](CONTRIBUTING.md) for the PR-only workflow. Keep one active outcome at a time. Review the roadmap after each demonstrated result rather than committing to a release ladder. See the [initial research](docs/research/initial-survey.md) for the rationale and the [incident library](incidents/README.md) for evidence labels. Infrastructure work and fault exercises require separate authorization.
