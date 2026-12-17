# Infrastructure Engineering Lab

A hands-on infrastructure engineering portfolio: build a service, see how it fails, and verify that the recovery worked.

[Leia em português](README.pt-BR.md)

## Case 01 — The server was running, but the page was gone

An Nginx process can be running while its users still can't get the page they need. In this exercise, a test moved the page aside in a disposable Debian container. The readiness endpoint returned **HTTP 503**. Reapplying the Ansible playbook restored the file; readiness returned **HTTP 200**, and the served page matched the original byte for byte.

| What the run verified | Observed result |
| --- | --- |
| A healthy service serves the expected page. | HTTP 200 and matching content |
| An unchanged configuration stays unchanged. | `changed=0` on the second apply |
| A missing page makes the service unready, and automation restores it. | Readiness `200 → 503 → 200`; one task changed during recovery |

[See the passing CI run](https://github.com/AndersonTavares0/infrastructure-engineering-lab/actions/runs/50045518088/job/154278408265) · [Run it locally](docs/runbooks/foundation.md#run-the-http-proof) · [Inspect the test](labs/http-foundation/verify.sh)

## Where it goes next

The next case asks whether the same service can be operated on a single isolated Proxmox VM: configure it over SSH, manage it with systemd, and check which network paths are reachable. That's planned. The container run demonstrates HTTP behavior and content recovery within the sandbox.

**Behind the cases:** [Roadmap](ROADMAP.md) · [Architecture](docs/architecture/foundation.md) · [Runbook](docs/runbooks/foundation.md) · [Incident library](incidents/README.md) · [Research](docs/research/initial-survey.md)

Independent project using synthetic data. [Contributing](CONTRIBUTING.md) · [Security](SECURITY.md) · [MIT License](LICENSE)
