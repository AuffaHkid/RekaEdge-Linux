# RekaEdge Linux - Cubic Preparation

## 1. Project Overview

RekaEdge Linux is a custom Linux distribution
based on Ubuntu 24.04 LTS (Noble Numbat),
designed for IoT and Edge Computing.

## 2. Development Environment

| Component | Specification |
|---|---|
| Base distribution | Ubuntu 24.04.5 LTS |
| Architecture | x86_64 |
| Virtualization | Oracle VirtualBox |
| Remastering tool | Cubic |
| Repository mirror | Herza Indonesia |
| Filesystem capacity | 81 GB |
| Available storage during preparation | 54 GB |

## 3. Cubic Installation

Cubic was installed and verified on the
Ubuntu Builder virtual machine.

Verification commands:

    which cubic
    dpkg -l cubic

Result:

- Executable: /usr/bin/cubic
- Cubic installation verified.

![Cubic installation](../screenshots/07-cubic-installation.jpeg)

## 4. Remastering Environment

The Ubuntu ISO filesystem was opened
inside the Cubic virtual environment.

Verification commands:

    whoami
    cat /etc/os-release
    uname -m
    df -h /

Results:

- Root access available.
- Ubuntu 24.04.5 LTS detected.
- Noble Numbat repository compatibility.
- x86_64 architecture.
- Sufficient storage for remastering.

![Cubic environment](../screenshots/11-cubic-environment.jpeg)

## 5. Indonesian Repository Configuration

The custom ISO uses the Herza Indonesia mirror.

Repository URL:

    https://mirror.herza.id/ubuntu/

Supported suites:

- noble
- noble-updates
- noble-backports
- noble-security

Repository components:

- main
- restricted
- universe
- multiverse

Configuration file:

    /etc/apt/sources.list.d/ubuntu.sources

DNS verification successfully resolved
mirror.herza.id to 103.160.63.6.

![Repository configuration](../screenshots/12-herza-custom-iso-sources.jpeg)

## 6. Repository Update

The APT package index was updated
inside the Cubic virtual environment.

Command:

    apt-get -o Acquire::ForceIPv4=true update

Observed results:

- Downloaded data: 68.0 MB
- Duration: 39 seconds
- Transfer rate: 1725 kB/s
- Reading package lists: Done

![APT update](../screenshots/13-cubic-apt-update.jpeg)

## 7. Preparation Results

| Verification | Status |
|---|---|
| Cubic installation | PASS |
| Virtual environment access | PASS |
| Ubuntu base identification | PASS |
| Architecture verification | PASS |
| Storage availability | PASS |
| Herza repository configuration | PASS |
| DNS resolution | PASS |
| APT package index update | PASS |

The remastering environment is ready
for IoT application installation and
system customization.
