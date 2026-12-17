# Incident library

This is a catalog of controlled failure exercises for the isolated lab. All entries below are **planned**. An exercise is **simulated** after a recorded run and **validated** after its expected failure, recovery and rollback checks have passed against a named lab revision. Record a failed or partial run as such.

| ID | Candidate exercise | Required setup | Evidence to capture |
| --- | --- | --- | --- |
| INC-001 | One web service unavailable | Working web service | Health state and backend identity before, during and after |
| INC-002 | Both web backends unavailable; HTTP 503 | HAProxy and two backends | HTTP status, health checks and recovery |
| INC-003 | Service file permission blocks reads | Web service with a synthetic fixture | Ownership, service log and successful read after undo |
| INC-004 | Configuration automation fails validation | Ansible and a disposable guest | Task error, applied state and successful re-run |
| INC-005 | DNS record fails to resolve | Isolated test resolver | Resolver selected, DNS result and corrected lookup |
| INC-006 | Wrong route to lab subnet | Routed test segment | Route selection and connectivity before and after |
| INC-007 | Lab client rejects an expired test certificate | Test endpoint with TLS | Validation error, validity interval and trusted replacement |
| INC-008 | One lab VM unavailable | Disposable VM and service probe | VM state, signal from the service and recovery time |
| INC-009 | A disposable volume runs out of space | Size-limited volume | Free space, service signal and post-cleanup recovery |
| INC-010 | A resource-limited test service hits its memory limit | Isolated, resource-limited guest or service | Service signal, memory counters and recovered response |
| INC-011 | Latency rises under bounded synthetic load | Lab service and baseline probes | Load profile, latency percentiles and resource usage |
| INC-012 | Backup or restore verification fails | Test backup and disposable restore target | Backup identifier, integrity check and restore/rebuild result |
| INC-013 | Upstream returns an invalid response; HTTP 502 | Proxy and test upstream | Proxy/upstream logs, actual response and recovered contract |
| INC-014 | App cannot reach a lab dependency | Application and separate dependency | Service logs, dependency health and restored communication |
| INC-015 | Database pool is exhausted in a test instance | App and test database | Pool usage, application error and healthy transactions |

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
