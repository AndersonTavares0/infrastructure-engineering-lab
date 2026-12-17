# Architecture foundation

> **Status: planned, not validated.** Addresses below are fictional; sizing, disk availability, and free capacity still need to be measured. This topology does not authorize VM creation or network changes.

## Foundation decisions

- The [initial ADR](../adr/0001-isolated-single-host.md) explains the choice of a homogeneous Debian base and an isolated single-node topology.
- Start with one Linux web server and a synthetic static fixture. The full exercise adds a second web server and HAProxy, with a lightweight operations VM running Ansible and the validation tools.
- Two virtual bridges without uplinks or gateways: `front-ops` and `app`. The controller and proxy each have one NIC on each network; the web servers have a NIC only on `app`. Disable IPv4 and IPv6 forwarding on the controller and proxy. There is no routing between networks.
- Proxmox management is separate and not part of the lab. The PC client is separate; do not assume it can reach the isolated bridges.
- A single host means a single failure domain: no real HA, host redundancy, or guarantee of recovery from physical failure.

## Physical diagram

```mermaid
flowchart LR
  PC["Separate client PC"]
  PVE["Single Proxmox host<br/>Ryzen 3600 · 16 GB shared<br/>disk and free capacity unknown"]
  MGMT["Proxmox management network<br/>separate from the lab"]
  PVE --- MGMT
  PVE -. "authorized console/management; path undefined" .- PC
  PVE --> LAB["Isolated VMs and bridges<br/>no uplink"]
```

## Logical topology

```mermaid
flowchart TB
  subgraph PVE["Proxmox — single node"]
    subgraph FO["front-ops bridge — no uplink/gateway"]
      CTRL["Ops/test VM<br/>HTTP client · front-ops NIC"]
      PX["HAProxy VM<br/>front-ops NIC"]
    end
    subgraph APP["app bridge — no uplink/gateway"]
      PX2["HAProxy<br/>second app NIC"]
      CTRL2["Ops/test VM<br/>Ansible · second app NIC"]
      WEB1["web-1 VM<br/>static fixture"]
      WEB2["web-2 VM<br/>static fixture"]
    end
    PX -. "same VM" .- PX2
    CTRL -. "same VM" .- CTRL2
  end
  CTRL -->|"SSH/Ansible, TCP 22"| PX
  CTRL -->|"HTTP, TCP 80"| PX
  CTRL2 -->|"SSH/Ansible, TCP 22"| WEB1
  CTRL2 -->|"SSH/Ansible, TCP 22"| WEB2
  PX2 -->|"HTTP, TCP 80"| WEB1
  PX2 -->|"HTTP, TCP 80"| WEB2
```

The operations VM is also the HTTP client. The PC can open the authorized console through the existing management interface; it does not need a route to the bridges. If authorized access to the VM console is unavailable, stop before changing the network.

## Flows and dependencies

| Source → destination | Planned flow | Boundary |
|---|---|---|
| Ops/test VM → HAProxy | SSH/Ansible, TCP 22 on `front-ops` | Restrict to the operations NIC IP. |
| Ops/test VM → web-1/web-2 | SSH/Ansible, TCP 22 on `app` | Restrict to the operations NIC IP; do not expose SSH through the proxy. |
| Ops/test VM → HAProxy | HTTP, TCP 80 on `front-ops` | Client runs tests on this VM; no external access. |
| HAProxy → web-1/web-2 | HTTP, TCP 80 on `app` | Backends are reachable only on the `app` network. |
| VMs → package sources | No permanent flow | Prepare dependencies through controlled downloads outside the isolated bridges; verify source/checksum where available and transfer through an approved method. Do not open a temporary uplink without a plan/authorization and verified removal. |

Validate this minimum allowlist before use: SSH from the controller to the targets; HTTP from the proxy to the web servers; HTTP from the client to the proxy only if an approved path exists. Deny all other flows. Document how dependencies and artifacts enter, and how to verify there is no route, gateway, forwarding, or access to the LAN/management network. The exact transfer mechanism and firewall rules await validation in the environment.

## Example addressing

Fictional RFC 5737 IPs; do not configure them. Replace only after checking for overlap with LAN, VPN, host networks, and existing inventories. Masks represent isolated networks without gateways.

| Network/bridge | Example | Interfaces |
|---|---|---|
| front/ops — `front-ops` | `192.0.2.0/24` | controller/client `192.0.2.10`; HAProxy `192.0.2.20` |
| app — `app` | `198.51.100.0/24` | HAProxy `198.51.100.10`; web-1 `198.51.100.21`; web-2 `198.51.100.22`; controller `198.51.100.30` |
| Proxmox management | Not specified | Existing, separate network; never reuse the examples above as real address guidance. |

## Pending sizing and validation

Initial assumption: 1 vCPU, 1 GiB RAM, and 8–12 GiB virtual disk per VM. That is 4 GiB of guest RAM and 32–48 GiB total virtual disk, before overhead, snapshots, and backups. Measure host load and physical space during the intended usage period, preserve the headroom required by existing VMs, and validate the operations VM and one backend before bringing up the others. If there is not enough headroom, run fewer components simultaneously and do not claim the failover test is complete.

Gate checklist: confirm no IP overlap; bridges have no uplink or gateway; NICs match the diagram; forwarding is disabled; allowlist is observed; no route to LAN/management; dependency path has no permanent connectivity; deployment and restore are tested; fixtures and evidence are synthetic. Record commands and results only after execution. Until then, mark everything **planned**.

References: [Proxmox VE requirements](https://pve.proxmox.com/wiki/System_Requirements), [Proxmox VE networking](https://pve.proxmox.com/pve-docs/pve-network-plain.html), [Debian amd64 guide](https://www.debian.org/releases/stable/amd64/ch03s04.en.html), [Ansible requirements](https://docs.ansible.com/projects/ansible/latest/installation_guide/intro_installation.html), and [HAProxy health checks](https://www.haproxy.com/documentation/haproxy-configuration-tutorials/reliability/health-checks/).
