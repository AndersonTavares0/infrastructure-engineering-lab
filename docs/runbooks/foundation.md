# Practice guide: Linux foundation

## Run the HTTP proof

From the repository root, with Podman available:

```bash
podman build --tag localhost/lab-http-foundation:proof labs/http-foundation
podman run --rm --network none --pull never localhost/lab-http-foundation:proof
```

The build downloads Debian packages. At runtime, the container has no external network and publishes no ports. Its test runs Nginx and checks the page and readiness over loopback, reapplies Ansible and requires `changed=0`, then moves the synthetic page aside inside the container. Readiness must return `503` before reapplying and `200` after; the recovered page must match the source byte for byte. A failed assertion exits nonzero and fails `Lab checks`. Package versions and the actual results appear in the run log.

This exercise uses a local Ansible connection and starts Nginx directly. SSH, systemd, Proxmox networking, failover, and recovery from backup are not validated by this test.

## Plan the first guest

**Status:** planned. The checks below are for an authorized lab session after the corresponding stage exists. Use names and endpoints from the local inventory and record actual results.

| Step | Problem and hands-on task | Verification / completion criteria |
| --- | --- | --- |
| 1. Capacity and reachability | Estimate host headroom and space for VMs, backups, and rollback. Map paths and approve the change. Prefer an isolated environment before configuring services. | Record the capacity budget, approved network, and rollback. Confirm the test client can reach only what the design authorizes and cannot reach host management or the home network. |
| 2. First guest | Install a minimal VM, create a lab administrator account, validate the host key through the console, and enable key-based access. Replicate only after the first guest passes. | `ip -br addr` shows the expected interface and IP; `ip route` shows only planned routes; `ssh -o BatchMode=yes "$LAB_SSH_TARGET" true` confirms non-interactive access without changing the guest. |
| 3. First web service | Serve an identifiable static page and a simple health endpoint. Automate configuration and restart/reload only after validation. | `systemctl is-active "$LAB_SERVICE"` and `journalctl -u "$LAB_SERVICE" -n 30 --no-pager` confirm status and logs. `curl --fail --silent --show-error "$LAB_HEALTH_URL"` checks the HTTP status and allows comparison with the expected response. |
| 4. Automation and evidence | Apply the same revision twice. Restore the known-good test configuration to a disposable destination. Run the first applicable exercise from the [catalog](../../incidents/README.md) after authorization. | Second application with no unexpected changes, verified restore, and before/during/after evidence. Remove secrets and real addresses from published outputs. |
| 5. Second backend and proxy, if capacity allows | Add a second backend with a distinct response and proxy traffic to healthy backends. Confirm normal operation before exercising failure. | `haproxy -c -f "$LAB_HAPROXY_CONFIG"` validates syntax on the proxy guest. Observe both identities through the proxy and record the result when one backend becomes unavailable. |

## Troubleshooting and rollback

For access errors, check the route and service before changing rules. For 503, check both backends’ status and endpoints from the proxy. A successful request after recovery is not enough: confirm both backends are in the pool, health responses are good, and no changes remain pending. The proxy and VMs share one host.

Before making a change, save the last validated configuration and preserve access through the lab console. If a version-controlled change fails, revert its commit through a PR and reapply the known-good revision through the authorized controller; if the service is down, first restore the validated configuration preserved in the lab and confirm recovery before reconciling Git. If the network blocks SSH access, use the test VM console to restore the previous configuration. Hypervisor changes require their own authorization and rollback.
