# Incident library

This is a catalog of controlled failure exercises for the isolated lab. All entries below are **planned**. An exercise is **simulated** after a recorded run and **validated** after its expected failure, recovery and rollback checks have passed against a named lab revision. Record a failed or partial run as such.

| ID | Candidate exercise | Earliest phase | Evidence to capture |
| --- | --- | --- | --- |
| INC-001 | One web service unavailable | v0.1 | Health state and backend identity before, during and after |
| INC-002 | Both web backends unavailable; HTTP 503 | v0.1 | HTTP status, health checks and recovery |
| INC-003 | Service file permission blocks reads | v0.1 | Ownership, service log and successful read after undo |
| INC-004 | Configuration automation fails validation | v0.1 | Task error, applied state and successful re-run |
| INC-005 | DNS record fails to resolve | v0.2 | Resolver selected, DNS result and corrected lookup |
| INC-006 | Wrong route to lab subnet | v0.2 | Route selection and connectivity before and after |
| INC-007 | Lab client rejects an expired test certificate | v0.2 | Validation error, validity interval and trusted replacement |
| INC-008 | One lab VM unavailable | v0.3 | VM state, signal from the service and recovery time |
| INC-009 | A disposable volume runs out of space | v0.4 | Free space, service signal and post-cleanup recovery |
| INC-010 | A resource-limited test service hits its memory limit | v0.4 | Service signal, memory counters and recovered response |
| INC-011 | Latency rises under bounded synthetic load | v0.4 | Load profile, latency percentiles and resource usage |
| INC-012 | Backup or restore verification fails | v0.5 | Backup identifier, integrity check and restore/rebuild result |
| INC-013 | Upstream returns an invalid response; HTTP 502 | v0.6 | Proxy/upstream logs, actual response and recovered contract |
| INC-014 | App cannot reach a lab dependency | v0.7 | Service logs, dependency health and restored communication |
| INC-015 | Database pool is exhausted in a test instance | v0.7 | Pool usage, application error and healthy transactions |

Start with INC-001. Use one approved change at a time, a disposable target, a bounded observation window and a rollback ready at the console. Confirm the healthy baseline before simulating, then verify both service recovery and cleanup. Storage and memory exercises require limits scoped to the guest or test service. Do not use personal, corporate or public infrastructure as a target.

## Record format

| Field | What to record |
| --- | --- |
| ID, title, state and lab revision | Include component versions and UTC timestamps for the run |
| Context and affected architecture | Topology, dependencies, target, intended failure and abort conditions |
| Symptoms and impact | Observed response, affected user path and duration; label predicted effects |
| Hypotheses and investigation | Tests that support or reject each hypothesis, in order |
| Evidence | Sanitized command output, logs or metrics; note any missing evidence |
| Root cause and resolution | Confirmed causal change, mitigation, repair and rollback |
| Validation | Before/during/after checks including any unexpected result |
| Detection and recovery times | `first observed signal − failure start`; `verified recovery − failure start`. Also record `recovery − detection` if useful; mark unmeasured values as unmeasured |
| Prevention and lessons | Actions, owners when assigned, and what to investigate next |
