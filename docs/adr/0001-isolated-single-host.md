# Use homogeneous VMs on an isolated host

**Design decision; implementation pending.** The first exercise uses Debian VMs, Ansible inside the lab, and HAProxy at the boundary between the test network and the application network. A homogeneous system reduces variation in packages and controls while we study SSH, networking, and operations; separate VMs let us practice each guest’s lifecycle. This choice avoids connecting the test environment to the management network of a shared Proxmox host.

**Alternatives.** LXC uses fewer resources, but shares the host kernel and changes the administration exercise. Rocky Linux/RHEL would provide a useful comparison of SELinux, service management, and packages in a later phase; starting with two systems would double part of the troubleshooting matrix. A bridge connected to the LAN would simplify access and updates, but expand the reachable surface; packages will enter through a controlled flow documented before provisioning.

**Consequence.** The proxy and host are single points of failure. The exercise demonstrates backend recovery on one node; host failure requires another strategy, such as rebuilding/restoring to an independent destination. See [topology and gate](../architecture/foundation.md).
