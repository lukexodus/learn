## Packaging and Distribution (deb, Wheels, Snap, Flatpak)


Software packaging converts source code, compiled artifacts, and metadata into a distributable unit that a target system can install, upgrade, and remove in a repeatable way. In robotics and automation, packaging matters more than in most domains: deployments target heterogeneous fleets (x86 workstations, ARM64 single-board computers, industrial PCs), often run for years without reinstallation, must be updatable over unreliable networks, and frequently mix native code (C++ drivers, CUDA kernels), Python control logic, and system services.

This reference covers four formats that address different layers of the problem:

| Format | Ecosystem | Scope | Isolation | Typical Robotics Use |
| --- | --- | --- | --- | --- |
| `.deb` | Debian/Ubuntu (dpkg/APT) | System-wide | None (shared libraries) | ROS 2 packages, system daemons, drivers |
| Wheel (`.whl`) | Python (pip) | Python environment | None (environment-level) | Python libraries, SDKs, control logic |
| Snap | Canonical (snapd) | Application | Confinement (AppArmor, seccomp) | Ubuntu Core fleets, OTA-updated appliances |
| Flatpak | Freedesktop (flatpak) | Application | Sandbox (bubblewrap) | Desktop GUI tools (operator consoles, viewers) |

### Packaging Concepts

**Key Points**

- **Artifact**: the built, versioned, immutable output (a file such as `robot-driver_1.2.0_arm64.deb`).
- **Metadata**: name, version, architecture, dependencies, maintainers, and license, which allows a package manager to resolve and verify the install.
- **Dependency resolution**: the package manager computes a consistent set of versions satisfying all constraints.
- **Repository / index**: a server (APT repository, PyPI, Snap Store, Flathub) that publishes artifacts and an index of available versions.
- **Signing and provenance**: cryptographic signatures (GPG, Sigstore, store-managed keys) that let clients verify artifact origin and integrity.
- **Maintainer scripts / hooks**: code executed at install, upgrade, or removal (for example creating a service user or reloading `udev` rules).

### Versioning

Consistent versioning underpins upgrades and rollbacks. Semantic Versioning (`MAJOR.MINOR.PATCH`) is the common baseline, but each format has its own comparison rules:

- **Debian**: `[epoch:]upstream_version[-debian_revision]`, for example `1:2.4.1-3ubuntu1`. The epoch lets a package reset upstream numbering. Comparison follows the dpkg algorithm, in which `~` sorts before everything (so `1.0~rc1 < 1.0`).
- **Python (PEP 440)**: `1.2.0`, `1.2.0rc1`, `1.2.0.post1`, `1.2.0.dev3`, and local versions like `1.2.0+cu121`.
- **Snap**: `version` is a free-form display string; the store assigns a monotonically increasing **revision** number per upload.
- **Flatpak**: application versions are metadata; updates are tracked by OSTree commits on a branch (for example `stable`).

### Build and Distribution Pipeline

```mermaid
flowchart LR
    A[Source Repository] --> B[CI Build]
    B --> C{Target Format}
    C --> D[deb via dpkg-buildpackage]
    C --> E[wheel via python -m build]
    C --> F[snap via snapcraft]
    C --> G[flatpak via flatpak-builder]
    D --> H[APT Repository]
    E --> I[PyPI / Private Index]
    F --> J[Snap Store]
    G --> K[Flathub / OSTree Repo]
    H --> L[Robot Fleet]
    I --> L
    J --> L
    K --> M[Operator Workstations]
```

### Debian Packages (.deb)

#### Anatomy of a .deb

A `.deb` file is an `ar` archive containing three members:

1. `debian-binary`: the format version (`2.0`).
2. `control.tar.*`: metadata and maintainer scripts (`control`, `preinst`, `postinst`, `prerm`, `postrm`, `conffiles`, `md5sums`).
3. `data.tar.*`: the filesystem payload installed relative to `/`.

```bash
# Inspect a package
dpkg-deb --info robot-driver_1.2.0_arm64.deb
dpkg-deb --contents robot-driver_1.2.0_arm64.deb
ar t robot-driver_1.2.0_arm64.deb
```

#### The control File

```text
Package: robot-driver
Version: 1.2.0-1
Section: misc
Priority: optional
Architecture: arm64
Depends: libc6 (>= 2.35), libstdc++6 (>= 12), python3 (>= 3.10), ${misc:Depends}
Recommends: robot-tools
Maintainer: Robotics Team <robotics@example.org>
Description: Motor controller driver for the example robot
 Provides a userspace driver and systemd service for the
 CAN-bus motor controller. Long descriptions are indented
 by one space.
```

Common relationship fields:

| Field | Meaning |
| --- | --- |
| `Depends` | Must be installed for this package to function |
| `Pre-Depends` | Must be installed and configured *before* unpacking |
| `Recommends` | Installed by default, but can be skipped |
| `Suggests` | Optional enhancement |
| `Conflicts` | Cannot be co-installed |
| `Breaks` | Other package versions are broken by this one |
| `Replaces` | Allows overwriting files owned by another package |
| `Provides` | Declares a virtual package name |

#### Source Package Layout (Debhelper)

```text
robot-driver/
├── CMakeLists.txt
├── src/
└── debian/
    ├── changelog
    ├── control
    ├── copyright
    ├── rules
    ├── compat            # or Build-Depends: debhelper-compat (= 13)
    ├── robot-driver.service
    ├── robot-driver.udev
    ├── postinst
    └── source/format
```

**Example: `debian/rules` (CMake project using debhelper)**

```makefile
#!/usr/bin/make -f
%:
	dh $@ --buildsystem=cmake

override_dh_auto_configure:
	dh_auto_configure -- -DCMAKE_BUILD_TYPE=Release

override_dh_installsystemd:
	dh_installsystemd --name=robot-driver --restart-after-upgrade
```

**Example: `debian/changelog`**

```text
robot-driver (1.2.0-1) jammy; urgency=medium

  * Add CAN FD support.
  * Fix watchdog timeout on startup.

 -- Robotics Team <robotics@example.org>  Tue, 30 Sep 2026 09:00:00 +0000
```

The changelog's first entry defines the package version, so the top line must match the intended release.

#### Building

```bash
# Install build tooling
sudo apt install build-essential debhelper devscripts fakeroot

# Build binary package from the source tree (unsigned, for local testing)
dpkg-buildpackage -us -uc -b

# Lint the result
lintian ../robot-driver_1.2.0-1_arm64.deb

# Clean-room build in a chroot (recommended for reproducibility)
sbuild -d jammy --arch=arm64 robot-driver_1.2.0-1.dsc
```

For cross-building (for example building `arm64` on an `amd64` CI runner), use `dpkg-buildpackage -aarm64` with multiarch enabled, or build inside a QEMU/`binfmt_misc` chroot. Behavior depends on toolchain and dependency multiarch support.

#### Maintainer Scripts

Scripts receive an action argument (`configure`, `remove`, `upgrade`, and so on). Debhelper can generate the common parts via `#DEBHELPER#`.

```bash
#!/bin/sh
# debian/postinst
set -e

case "$1" in
  configure)
    if ! getent passwd robot >/dev/null; then
      adduser --system --group --no-create-home robot
    fi
    ;;
esac

#DEBHELPER#
exit 0
```

**Key Points**

- Maintainer scripts must be **idempotent**; they can run multiple times across upgrades and failed installs.
- Avoid network access and long-running work inside them.
- Configuration files listed in `conffiles` (auto-detected under `/etc` by debhelper) are preserved and prompt the administrator on conflicting upgrades.

#### Hosting an APT Repository

```bash
# Simple flat repository using dpkg-scanpackages
mkdir -p repo/pool
cp *.deb repo/pool/
cd repo
dpkg-scanpackages --multiversion pool /dev/null > Packages
gzip -k -f Packages
apt-ftparchive release . > Release
gpg --clearsign -o InRelease Release
gpg -abs -o Release.gpg Release
```

For production, tools such as `reprepro`, `aptly`, or a hosted service manage suites, components, and signing more robustly.

**Client configuration (modern, keyring-scoped):**

```bash
sudo install -m 0755 -d /etc/apt/keyrings
sudo cp robotics-archive.gpg /etc/apt/keyrings/robotics-archive.gpg

echo "deb [signed-by=/etc/apt/keyrings/robotics-archive.gpg arch=arm64] \
https://apt.example.org/ubuntu jammy main" \
| sudo tee /etc/apt/sources.list.d/robotics.list

sudo apt update && sudo apt install robot-driver
```

Scoping the key with `signed-by` avoids trusting it for every repository on the system, which the deprecated `apt-key` mechanism did.

#### Robotics Considerations for .deb

- ROS 2 distributes binary packages through the ROS build farm as `.deb` files (for example `ros-<distro>-<package>`); tooling such as `bloom` generates the `debian/` metadata from `package.xml`. Verify current tooling against the ROS documentation for your distribution.
- Ship `udev` rules, `systemd` units, and configuration defaults in the package so devices are usable immediately after installation.
- Use `Depends` on exact ABI-relevant libraries; use `Breaks`/`Replaces` deliberately when moving files between packages.

### Python Wheels

#### What a Wheel Is

A wheel (PEP 427) is a built distribution: a ZIP archive with the extension `.whl` that pip can install by unpacking it into `site-packages`, with no build step at install time. This contrasts with a source distribution (`sdist`, `.tar.gz`), which requires building on the target.

**Filename convention:**

```text
{distribution}-{version}(-{build})?-{python tag}-{abi tag}-{platform tag}.whl
```

Examples:

| Filename | Meaning |
| --- | --- |
| `robotkit-1.2.0-py3-none-any.whl` | Pure Python, any platform |
| `robotkit-1.2.0-cp311-cp311-manylinux_2_28_x86_64.whl` | CPython 3.11 extension, glibc ≥ 2.28, x86-64 |
| `robotkit-1.2.0-cp311-cp311-manylinux_2_28_aarch64.whl` | Same, for ARM64 |
| `robotkit-1.2.0-cp39-abi3-manylinux_2_28_x86_64.whl` | Stable ABI (`abi3`), usable on CPython ≥ 3.9 |

Inside the archive:

```text
robotkit/                      # package code
robotkit-1.2.0.dist-info/
├── METADATA                   # name, version, Requires-Dist, ...
├── WHEEL                      # wheel version, tags, root-is-purelib
├── RECORD                     # file hashes
└── entry_points.txt
```

#### Project Configuration with pyproject.toml

```toml
[build-system]
requires = ["setuptools>=68", "wheel"]
build-backend = "setuptools.build_meta"

[project]
name = "robotkit"
version = "1.2.0"
description = "Kinematics and control utilities for robotic manipulators"
readme = "README.md"
requires-python = ">=3.9"
license = { text = "Apache-2.0" }
dependencies = [
    "numpy>=1.24",
    "pyserial>=3.5",
]

[project.optional-dependencies]
vision = ["opencv-python-headless>=4.8"]
dev = ["pytest", "ruff", "mypy"]

[project.scripts]
robotkit-cli = "robotkit.cli:main"

[tool.setuptools.packages.find]
where = ["src"]
```

Other build backends (`hatchling`, `flit-core`, `poetry-core`, `scikit-build-core`, `maturin`) are selected through `build-backend` and follow the same PEP 517/621 interface.

#### Building and Inspecting

```bash
pip install build twine
python -m build              # produces dist/*.tar.gz and dist/*.whl
python -m build --wheel      # wheel only

# Inspect
python -m zipfile -l dist/robotkit-1.2.0-py3-none-any.whl
twine check dist/*
```

#### Native Extensions and manylinux

Wheels containing compiled code must declare a platform tag. On Linux, the `manylinux` tags (PEP 600) promise compatibility with a glibc baseline:

```bash
# Build inside the official manylinux container for a portable binary
docker run --rm -v "$PWD":/io quay.io/pypa/manylinux_2_28_x86_64 \
  /opt/python/cp311-cp311/bin/pip wheel /io -w /io/wheelhouse

# Vendor shared-library dependencies and retag
auditwheel repair wheelhouse/robotkit-*-linux_x86_64.whl -w dist/
```

`auditwheel repair` bundles non-standard shared libraries into the wheel and rewrites the platform tag to a valid `manylinux` tag. Use `cibuildwheel` to automate matrix builds across Python versions and architectures (including `aarch64` through emulation) in CI.

**Example: `cibuildwheel` configuration**

```toml
[tool.cibuildwheel]
build = "cp39-* cp310-* cp311-* cp312-*"
skip = "*-musllinux_*"
archs = ["x86_64", "aarch64"]
test-command = "python -c 'import robotkit; print(robotkit.__version__)'"
```

#### Publishing and Installing

```bash
# Publish to PyPI (prefer Trusted Publishing from CI over long-lived tokens)
twine upload dist/*

# Publish to a private index
twine upload --repository-url https://pypi.example.org/simple/ dist/*

# Install from an index, or offline from a local wheelhouse
pip install robotkit
pip install --no-index --find-links=./wheelhouse robotkit==1.2.0
```

Offline installation from a wheelhouse is a common pattern for air-gapped factory networks.

#### Dependency Reproducibility

```bash
pip install pip-tools
pip-compile --generate-hashes pyproject.toml -o requirements.lock
pip install --require-hashes -r requirements.lock
```

`--require-hashes` makes pip reject any artifact whose digest does not match the lock file, protecting against tampering and unexpected upstream re-uploads.

**Key Points**

- Prefer wheels over sdists for deployment; source builds on a robot introduce compiler and header dependencies.
- Wheels do not manage non-Python system dependencies (for example `libusb` or a CUDA runtime) unless they are vendored; document or package those separately (for example via a `.deb`).
- Use virtual environments (`python -m venv`) to avoid conflicting with system-managed Python packages. Recent Debian/Ubuntu releases mark the system Python as externally managed (PEP 668), so `pip install` outside a venv may be refused by default.

### Snap

#### Concept

A snap is a self-contained, read-only SquashFS image containing an application and its runtime dependencies, managed by the `snapd` daemon. Key properties:

- **Transactional updates** with automatic rollback on failed updates.
- **Automatic background refresh** by channel (controllable via refresh hold and schedule settings).
- **Confinement** using AppArmor, seccomp, and cgroups, with access to host resources granted through **interfaces** connected to **plugs** and **slots**.
- **Channels**: `stable`, `candidate`, `beta`, `edge`, optionally with risk/branch suffixes, so a fleet can track a specific release stream.
- Snaps are the native application format for **Ubuntu Core**, a minimal, immutable OS image for embedded and IoT devices.

#### Snap Types

| Type | Description |
| --- | --- |
| `app` | Regular application |
| `base` | Runtime root filesystem (for example `core22`, `core24`) |
| `gadget` | Board-specific bootloader and partition layout (Ubuntu Core) |
| `kernel` | Kernel snap (Ubuntu Core) |
| `snapd` | The snapd daemon itself |

#### snapcraft.yaml

```yaml
name: robot-controller
base: core22
version: '1.2.0'
summary: Motion controller for the example robot
description: |
  Runs the motion control daemon and exposes a local REST API.
grade: stable          # 'devel' cannot be released to stable/candidate
confinement: strict    # or 'classic' / 'devmode'

apps:
  controller:
    command: bin/controller
    daemon: simple
    restart-condition: on-failure
    plugs:
      - network
      - network-bind
      - serial-port      # requires a matching slot/hotplug or manual connection

  cli:
    command: bin/controller-cli

parts:
  controller:
    plugin: cmake
    source: .
    cmake-parameters:
      - -DCMAKE_BUILD_TYPE=Release
    build-packages:
      - g++
      - libboost-dev
    stage-packages:
      - libboost-system1.74.0

  config:
    plugin: dump
    source: snap/local/config
    organize:
      default.yaml: etc/default.yaml
```

Structure notes:

- **`parts`** define how each component is fetched, built, and staged; **plugins** (`cmake`, `python`, `nil`, `dump`, `rust`, `go`, `colcon`, and others) encapsulate common build systems. Available plugins vary by `base` and snapcraft version; verify against current snapcraft documentation.
- **`apps`** expose commands, and `daemon:` turns an app into a managed service.
- **`plugs`** request capabilities; the `serial-port`, `network`, `hardware-observe`, and `gpio` interfaces are common for robotics.

#### Building, Installing, and Releasing

```bash
sudo snap install snapcraft --classic
snapcraft                       # builds in a managed LXD/Multipass environment
snapcraft --destructive-mode    # builds on the host (CI containers)

# Local install of an unsigned snap for testing
sudo snap install --dangerous ./robot-controller_1.2.0_amd64.snap

# Inspect and manage
snap info robot-controller
snap connections robot-controller
sudo snap connect robot-controller:serial-port :serial-port
snap logs robot-controller -f
sudo snap revert robot-controller

# Publish
snapcraft login
snapcraft upload --release=beta robot-controller_1.2.0_amd64.snap
snap install robot-controller --channel=beta
```

#### Confinement Levels

| Level | Behavior | Use |
| --- | --- | --- |
| `strict` | Full sandbox; access only via connected interfaces | Default for store-published snaps |
| `classic` | No sandbox, similar to a `.deb`; requires store review | IDEs, tools needing full system access |
| `devmode` | Sandbox violations are logged but not blocked | Development only; not releasable to stable |

#### Ubuntu Core and Fleet Considerations

- An Ubuntu Core device is composed entirely of snaps (`kernel`, `gadget`, `base`, and application snaps), so the whole system updates transactionally.
- Fleets can be managed through a **Dedicated Snap Store** or a **snap proxy** for controlled promotion and offline mirroring. Feature availability depends on Canonical's current offerings.
- Use **refresh control** (`snap refresh --hold`, or `refresh.hold` system options) to prevent updates during critical operations, and **validation sets** to pin fleets to tested combinations of snap revisions.
- Hardware access from a strict snap must be allowed through interfaces; a gadget snap can pre-connect required interfaces automatically.

**Key Points**

- Snaps trade disk usage and startup latency (compressed image mounting, bundled libraries) for portability and rollback safety.
- Confinement policy failures typically show up as `denied` messages in `journalctl` or `dmesg` (AppArmor); check these first when a device is inaccessible.
- Behavior of interface auto-connection differs between the Snap Store policy and local installs.

### Flatpak

#### Concept

Flatpak is a distribution and sandboxing framework for desktop applications, built on **OSTree** (content-addressed, deduplicated storage) and **bubblewrap** (namespace-based sandboxing). Its core building blocks:

- **Runtime**: a shared, versioned set of libraries (for example `org.freedesktop.Platform`, `org.gnome.Platform`, `org.kde.Platform`) that applications build against.
- **SDK**: the corresponding development tools and headers used at build time.
- **Application**: the app plus any libraries not provided by the runtime.
- **Extension**: optional add-ons (codecs, GL drivers) mounted into the runtime or app.
- **Remote / repository**: an OSTree repo such as Flathub.
- **Portals**: D-Bus services (`xdg-desktop-portal`) that let sandboxed apps request access to files, printing, screenshots, and so on with user consent.

Flatpak is oriented toward graphical desktop applications; it is generally not used for headless robot services. It is well suited to **operator consoles, log viewers, calibration GUIs, and simulation front ends** on Linux workstations.

#### Application ID and Manifest

Application IDs use reverse-DNS naming (for example `org.example.RobotConsole`). Manifests can be YAML or JSON.

```yaml
app-id: org.example.RobotConsole
runtime: org.freedesktop.Platform
runtime-version: '23.08'
sdk: org.freedesktop.Sdk
command: robot-console

finish-args:
  - --share=network
  - --socket=fallback-x11
  - --socket=wayland
  - --device=dri
  - --filesystem=xdg-documents/RobotLogs:rw
  # Serial/USB devices need explicit, minimal access, for example:
  # - --device=all      (broad; prefer narrower options when possible)

modules:
  - name: robot-console
    buildsystem: cmake-ninja
    config-opts:
      - -DCMAKE_BUILD_TYPE=Release
    sources:
      - type: git
        url: https://git.example.org/robot-console.git
        tag: v1.2.0
```

Notes:

- `finish-args` define the sandbox permissions granted at install time; request the minimum needed.
- Build modules are compiled inside the SDK with **no network access** during the build, so all sources must be declared in `sources` (for Python or Node dependencies, generator tools such as `flatpak-pip-generator` and `flatpak-node-generator` help produce offline-capable source lists).
- Runtime versions correspond to supported branches; older runtimes reach end of life, so check current status on the Flatpak/Flathub documentation.

#### Building and Running

```bash
sudo apt install flatpak flatpak-builder
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
flatpak install flathub org.freedesktop.Platform//23.08 org.freedesktop.Sdk//23.08

# Build and install locally
flatpak-builder --user --install --force-clean build-dir org.example.RobotConsole.yaml

# Run and inspect
flatpak run org.example.RobotConsole
flatpak info --show-permissions org.example.RobotConsole
flatpak override --user --device=all org.example.RobotConsole   # adjust permissions

# Export a single-file bundle for offline transfer
flatpak-builder --repo=repo --force-clean build-dir org.example.RobotConsole.yaml
flatpak build-bundle repo robot-console.flatpak org.example.RobotConsole
flatpak install --user robot-console.flatpak
```

#### Self-Hosted Repository

```bash
flatpak build-update-repo --generate-static-deltas --gpg-sign=<KEYID> repo
# Serve repo/ over HTTPS, then on clients:
flatpak remote-add --user robotics https://flatpak.example.org/repo/robotics.flatpakrepo
flatpak install robotics org.example.RobotConsole
```

**Key Points**

- Flatpak deduplicates files across apps and runtimes via OSTree, reducing update sizes with static deltas.
- Permissions are declared in the manifest and can be overridden by the user; treat manifest permissions as the security contract.
- Direct hardware access (USB, serial, GPU compute) is limited by the sandbox and must be explicitly granted, so Flatpak is a weaker fit than `.deb` or Snap for hardware-heavy deployments.

### Comparing the Formats

| Criterion | `.deb` | Wheel | Snap | Flatpak |
| --- | --- | --- | --- | --- |
| Install scope | System (`/`) | Python environment | Isolated image (`/snap`) | Isolated (`/var/lib/flatpak` or user dir) |
| Dependency model | Shared, distro-managed | Declared Python deps, resolved by pip | Bundled + `base` snap | Bundled + shared runtime |
| Sandboxing | None | None | AppArmor/seccomp interfaces | bubblewrap + portals |
| Update mechanism | `apt` (manual or unattended-upgrades) | `pip` (manual) | `snapd` automatic, transactional | `flatpak update` (OSTree deltas) |
| Rollback | Manual (pin/downgrade) | Manual (reinstall pinned version) | Built-in (`snap revert`) | Built-in via commit checkout |
| Services / daemons | Native (`systemd` units) | Not applicable | Supported (`daemon:`) | Not intended |
| Hardware access | Unrestricted | Unrestricted | Interface-gated | Permission-gated |
| Multi-arch | Per-arch builds | Per-arch platform tags | Per-arch builds | Per-arch builds |
| Best fit | Drivers, middleware, system integration | Libraries, SDKs, scripts | OTA-managed appliances, Ubuntu Core | Desktop operator tools |

### Choosing a Strategy for a Robotics Product

```mermaid
flowchart TD
    A[What are you shipping?] --> B{Python library or SDK?}
    B -- Yes --> C[Wheel to PyPI or private index]
    B -- No --> D{Headless service on robot?}
    D -- Yes --> E{Need OTA rollback and confinement?}
    E -- Yes --> F[Snap on Ubuntu Core or Ubuntu]
    E -- No --> G[deb with systemd unit via APT]
    D -- No --> H{Desktop GUI for operators?}
    H -- Yes --> I[Flatpak or deb]
    H -- No --> J[Reassess: container image or firmware artifact]
```

Common layered patterns:

1. **Base OS layer**: `.deb` packages (drivers, ROS 2 packages, system configuration) installed from an internal APT repository.
2. **Python layer**: wheels installed into a dedicated venv, or wrapped into a `.deb` that ships the venv (for example with `dh-virtualenv`) so the whole system is managed by one tool.
3. **Application layer**: a snap bundling application logic for automatic, rollback-capable updates.
4. **Operator tooling**: Flatpak or `.deb` for GUIs on engineering workstations.

### Signing, Integrity, and Supply Chain

| Format | Integrity Mechanism |
| --- | --- |
| `.deb` / APT | GPG-signed `Release`/`InRelease` files covering package hashes; `signed-by` keyring scoping |
| Wheel / PyPI | Hashes in lock files (`--require-hashes`); PyPI Trusted Publishing and attestations (verify current availability) |
| Snap | Store-signed assertions; each revision is verified by `snapd` before mount |
| Flatpak | OSTree commit signatures (GPG) and repository metadata signing; Flathub signs its repo |

**Key Points**

- Generate a **Software Bill of Materials (SBOM)** in CI (for example with `syft` or `cyclonedx-py`) and archive it with each release artifact.
- Build in clean, pinned environments (`sbuild`, `manylinux` containers, snapcraft's managed builder) so outputs can be reproduced. Bit-for-bit reproducibility is not guaranteed by default in any of these tools and depends on timestamps, build paths, and toolchain settings [Unverified for any specific project without testing].
- Protect signing keys in an HSM or CI secret store, and rotate them on a defined schedule.

### CI/CD Example

A GitHub Actions workflow building a wheel and a `.deb` and publishing artifacts:

```yaml
name: release
on:
  push:
    tags: ['v*']

jobs:
  wheel:
    runs-on: ubuntu-22.04
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with: { python-version: '3.11' }
      - run: pip install build twine
      - run: python -m build
      - run: twine check dist/*
      - uses: actions/upload-artifact@v4
        with: { name: wheels, path: dist/*.whl }

  deb:
    runs-on: ubuntu-22.04
    steps:
      - uses: actions/checkout@v4
      - run: |
          sudo apt-get update
          sudo apt-get install -y build-essential debhelper devscripts fakeroot
          dpkg-buildpackage -us -uc -b
          mkdir -p out && mv ../*.deb out/
      - uses: actions/upload-artifact@v4
        with: { name: debs, path: out/*.deb }
```

Action versions and runner images change over time; pin versions deliberately and verify against current documentation.

### Testing Packages

- **Install/upgrade/remove tests**: run inside a fresh container or VM (`docker`, `lxd`, `multipass`) and verify that services start, files land in the correct locations, and removal is clean.
- **Debian**: `lintian` (policy checks), `piuparts` (install/upgrade/purge testing), `autopkgtest` (run tests against the installed package).
- **Wheel**: install into a clean venv and run the test suite against the *installed* package rather than the source tree, to catch missing files (for example data files omitted from the wheel).
- **Snap**: `snapcraft` lint output plus runtime tests on a target-matching VM; validate that all required interfaces connect.
- **Flatpak**: `flatpak-builder-lint` for manifest and metadata checks; run with minimal permissions and confirm the app still functions.
- **Upgrade path testing**: always test upgrading from the previous release(s) in the field, not just fresh installs.

```bash
# Example: verify a wheel in isolation
python -m venv /tmp/verify && . /tmp/verify/bin/activate
pip install dist/robotkit-1.2.0-py3-none-any.whl
python -c "import robotkit, importlib.metadata as m; print(m.version('robotkit'))"
pytest tests/ --import-mode=importlib
```

### Common Pitfalls

- **Missing native dependencies in wheels**: `manylinux` wheels work only if all non-baseline libraries are vendored; verify with `auditwheel show`.
- **Architecture mismatch**: shipping an `amd64` package to an `arm64` robot produces `Exec format error` or `no matching distribution` errors.
- **Version ordering bugs**: publishing `1.10.0` versus `1.9.0` under a naive string compare, or forgetting a Debian epoch after changing versioning schemes.
- **Non-idempotent maintainer scripts**: failed upgrades leave packages half-configured.
- **Overly broad sandbox permissions**: granting Flatpak `--filesystem=host` or a Snap `classic` confinement negates the isolation benefit.
- **Uncontrolled auto-updates**: automatic Snap refreshes during a production run can interrupt operation; use refresh holds and maintenance windows.
- **Hard-coded paths**: snaps and Flatpaks remap filesystem locations (`$SNAP`, `$SNAP_DATA`, `/app`), so applications must use environment variables or standard directories.
- **Time-dependent certificates and keys**: expired repository signing keys cause fleet-wide update failures; monitor expiry dates.

### Conclusion

Each format solves a different part of the delivery problem. `.deb` packages integrate deeply with the operating system and suit drivers, middleware, and services. Wheels distribute Python code with explicit dependency metadata. Snaps provide confined, transactional, self-updating applications suited to managed device fleets. Flatpaks deliver sandboxed desktop applications on Linux workstations. Robust robotics deployments typically combine several of these, with signed artifacts, reproducible CI builds, tested upgrade paths, and controlled rollout channels.

**Next Steps**

- Build a minimal `.deb` for a C++ node and host it in a signed private APT repository.
- Package a Python library as a `manylinux` wheel with `cibuildwheel` for `x86_64` and `aarch64`.
- Create a strict-confinement snap with a daemon and a hardware interface, then test rollback.
- Write a Flatpak manifest for a GUI tool and audit its permissions.

**Related Topics**

- Ubuntu Core image building and gadget snaps
- ROS 2 `bloom` release tooling and the ROS build farm
- `dh-virtualenv` and `fpm` for wrapping environments into system packages
- AppImage and container-image (OCI) distribution for robotics
- Over-the-air update frameworks (Mender, RAUC, SWUpdate, `ostree`-based updates)
- Software Bill of Materials (SPDX, CycloneDX) and SLSA provenance
- Reproducible builds and hermetic build environments
- Private package registries (Artifactory, Nexus, `devpi`, `aptly`)
- Semantic versioning policies and deprecation strategies