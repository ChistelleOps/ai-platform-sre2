# Milestone 1 — Linux Infrastructure Provisioning

**Date:** November 27, 2026

**Status:** Completed

## Objective

Provision a reproducible Linux virtual machine to simulate the source on-premises infrastructure for the AI platform migration.

## Infrastructure Validation

| Component | Actual result |
|---|---|
| Provisioning tool | Vagrant 2.4.3 |
| Hypervisor | VirtualBox 7.0.14 |
| Base image | bento/rockylinux-9 |
| Box version | 202510.26.0 |
| Operating system | Rocky Linux 9.6 |
| Kernel | 5.14.0-570.52.1.el9_6.x86_64 |
| Hostname | ai-platform-swarm-01 |
| CPU | 4 vCPUs |
| Usable memory | 7.7 GiB |
| Swap | 3 GiB |
| Virtual disk | 64 GiB |
| Root filesystem | 61 GiB |
| NAT IP | 10.0.2.15 |
| Private IP | 192.168.56.10 |
| Default gateway | 10.0.2.2 |

## Validation Commands

- vagrant validate
- vagrant up --provider=virtualbox
- vagrant ssh
- cat /etc/os-release
- hostnamectl
- nproc
- free -h
- lsblk
- df -h
- ip -br addr
- ip route
- ls -la /vagrant
- ping -c 3 8.8.8.8
- ping -c 3 google.com
- cat /etc/resolv.conf

Private network connectivity was also validated from the host workstation.

## Troubleshooting

### Issue: Vagrant box download failure

The rockylinux/9 box version 6.0.0 returned HTTP 404 during download.

### Investigation

Box metadata retrieval, provider selection, and architecture selection succeeded. The failure occurred when downloading the image.

### Resolution

Replaced the original box with bento/rockylinux-9 and successfully provisioned the VM.

The exact cause of the original remote download failure was not confirmed.

### Preventive improvement

Pin the successfully tested box version for reproducible provisioning.

## Known Limitations

- Single-node infrastructure; host-level high availability is not implemented.
- VirtualBox Guest Additions version differs from the host version, but shared folder access works.
- Linux configuration management and security hardening are pending.
- The operating system has not yet been patched to the latest available updates.

## Outcome

The Linux infrastructure foundation is operational and ready for automated configuration management using Ansible.
