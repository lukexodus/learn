## Self Hosted Runners with Attached Hardware

### Overview

A **CI runner** is the agent process that pulls jobs from a CI/CD control plane (GitHub Actions, GitLab CI, Jenkins, Buildkite) and executes them. Hosted runners are ephemeral cloud VMs with no physical peripherals. They cannot reach a USB debug probe, a CAN bus, a GPIO-driven relay, a robot arm, a depth camera, or a GPU you own. A **self-hosted runner** is a runner you install and operate on your own machine, which lets the pipeline interact with real hardware.

In robotics and automation, this enables **hardware-in-the-loop (HIL)** testing. The **device under test (DUT)**, such as an MCU board, single-board computer, motor controller, or full robot, is wired to a host that runs the CI agent. Each commit can then be flashed, exercised, and measured against real electronics.

The usual test tiers are:

| Tier | What runs | Where it typically runs |
| --- | --- | --- |
| Unit / static analysis | Pure software, no I/O | Hosted runners |
| SIL (software-in-the-loop) | Firmware or ROS 2 nodes against simulated plant (Gazebo, Renode, QEMU) | Hosted or self-hosted |
| PIL (processor-in-the-loop) | Compiled code on target CPU, simulated plant | Self-hosted with target board |
| HIL (hardware-in-the-loop) | Real DUT, real or emulated sensors and actuators | Self-hosted with attached hardware |

**Note:** Command flags, API shapes, and runner behavior described here vary by runner version, operating system, kernel, and platform release. Verify against current vendor documentation before production use. Items tagged [Inference] or [Unverified] are less certain.

---

### Core Concepts Refresher

- **Label / tag:** metadata on a runner that jobs use to select where they run. GitHub Actions uses `runs-on: [self-hosted, linux, arm64, hil]`, where labels are matched case-insensitively and a runner must carry every listed label. GitLab uses `tags:`.
- **udev:** the Linux device manager that creates `/dev` nodes and can apply stable names, permissions, and groups through rules in `/etc/udev/rules.d/`.
- **SocketCAN:** the Linux kernel's CAN bus abstraction, which exposes CAN interfaces (`can0`, `vcan0`) as network interfaces.
- **SWD/JTAG:** debug and programming protocols used by a probe (ST-Link, J-Link, CMSIS-DAP) to flash and halt MCUs.
- **Ephemeral runner:** a runner that accepts exactly one job and then deregisters, which gives a clean process and workspace per job.
- **Job hooks:** scripts the GitHub runner executes before and after every job, configured through environment variables.

---

### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="900" height="400" role="img" aria-labelledby="t1">
<title id="t1">Self-Hosted Runner Rig Architecture (svg_diagram)</title>
<rect width="900" height="400" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">Self-Hosted Runner Rig Architecture (svg_diagram)</text>
<rect x="20" y="60" width="200" height="290" rx="8" fill="#e0f2fe" stroke="#0284c7" stroke-width="2" />
<text x="120" y="85" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#0c4a6e">CI Control Plane</text>
<rect x="35" y="100" width="170" height="40" rx="5" fill="#ffffff" stroke="#0284c7" />
<text x="120" y="125" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">Job queue</text>
<rect x="35" y="155" width="170" height="40" rx="5" fill="#ffffff" stroke="#0284c7" />
<text x="120" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">Label matching</text>
<rect x="35" y="210" width="170" height="40" rx="5" fill="#ffffff" stroke="#0284c7" />
<text x="120" y="235" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">Runner groups / policy</text>
<rect x="35" y="265" width="170" height="40" rx="5" fill="#ffffff" stroke="#0284c7" />
<text x="120" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">Artifacts and logs</text>
<rect x="330" y="60" width="260" height="290" rx="8" fill="#ecfdf5" stroke="#059669" stroke-width="2" />
<text x="460" y="85" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#064e3b">Rig Host (Linux)</text>
<rect x="345" y="100" width="230" height="40" rx="5" fill="#ffffff" stroke="#059669" />
<text x="460" y="125" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">Runner service (unprivileged)</text>
<rect x="345" y="155" width="230" height="40" rx="5" fill="#ffffff" stroke="#059669" />
<text x="460" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">Job hooks: started / completed</text>
<rect x="345" y="210" width="230" height="40" rx="5" fill="#ffffff" stroke="#059669" />
<text x="460" y="235" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">udev rules + stable symlinks</text>
<rect x="345" y="265" width="230" height="40" rx="5" fill="#ffffff" stroke="#059669" />
<text x="460" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">openocd, pytest, can-utils</text>
<rect x="700" y="60" width="180" height="290" rx="8" fill="#fef3c7" stroke="#d97706" stroke-width="2" />
<text x="790" y="85" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#78350f">Device Under Test</text>
<rect x="715" y="100" width="150" height="40" rx="5" fill="#ffffff" stroke="#d97706" />
<text x="790" y="125" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">MCU / SBC / robot</text>
<rect x="715" y="155" width="150" height="40" rx="5" fill="#ffffff" stroke="#d97706" />
<text x="790" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">Debug probe</text>
<rect x="715" y="210" width="150" height="40" rx="5" fill="#ffffff" stroke="#d97706" />
<text x="790" y="235" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">UART / CAN iface</text>
<rect x="715" y="265" width="150" height="40" rx="5" fill="#ffffff" stroke="#d97706" />
<text x="790" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">Relay / E-stop / PDU</text>
<line x1="330" y1="120" x2="220" y2="120" stroke="#374151" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="275" y="106" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#374151">Outbound HTTPS</text>
<text x="275" y="140" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#374151">long-poll</text>
<line x1="590" y1="120" x2="700" y2="120" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="645" y="112" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#374151">Ethernet (ROS 2)</text>
<line x1="590" y1="175" x2="700" y2="175" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="645" y="167" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#374151">USB: SWD/JTAG</text>
<line x1="590" y1="230" x2="700" y2="230" stroke="#374151" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="645" y="222" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#374151">UART / CAN</text>
<line x1="590" y1="285" x2="700" y2="285" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="645" y="277" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#374151">GPIO / USB power</text>
<text x="450" y="380" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#374151">Flow: build artifact, flash, run tests, safe state, upload logs</text>
</svg>

The runner makes **outbound** connections only. It polls the control plane over HTTPS, so the rig needs no inbound firewall holes. This is a significant security advantage for lab networks.

**Job lifecycle on a hardware rig:**

```mermaid
sequenceDiagram
    participant Dev as Developer
    participant CP as CI Control Plane
    participant R as Runner rig01
    participant H as Job Hooks
    participant D as Device Under Test
    Dev->>CP: Push or open PR
    CP->>CP: Match runs-on labels to an idle runner
    R->>CP: Long-poll for jobs over outbound HTTPS
    CP-->>R: Assign job
    R->>H: ACTIONS_RUNNER_HOOK_JOB_STARTED
    H->>D: Power-cycle and verify enumeration
    R->>D: Flash candidate firmware
    R->>D: Run HIL tests over UART, CAN, GPIO
    D-->>R: Telemetry and logs
    R->>D: Drive to safe state, always
    R->>H: ACTIONS_RUNNER_HOOK_JOB_COMPLETED
    H->>D: Cut actuator power and clean up
    R->>CP: Upload artifacts and job status
```

---

### Rig Topologies and Design Choices

| Topology | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Runner on the DUT itself** | Runner installed on a Jetson/Raspberry Pi that is also the target | Simple, no wiring, real target OS | DUT state pollutes runner; a crash or bad flash kills the runner |
| **Runner host + DUT (1:1)** | Small host (mini PC, Pi) wired to one DUT | Natural mutual exclusion (one job at a time per runner), isolation | One host per board |
| **Runner host + many DUTs** | One host with a powered USB hub and several boards, one runner per board | Cheaper per board | Needs strict device naming, per-runner device sets, hub power budget |
| **Rig farm with reservation service** | Central coordinator (labgrid, LAVA) hands out "places"; the runner requests one | Scales to many boards and heterogeneous setups | More infrastructure to run |
| **Remote attach (USB/IP, ser2net)** | Devices exported over the network to the runner host | Rig can sit away from the runner | Latency, jitter, and a larger failure surface; poor for timing-critical flashing |
| **Containerized runner with device passthrough** | Runner or job runs in Docker with `--device` | Reproducible toolchains | Hot-plug and re-enumeration complications |
| **Kubernetes (e.g., Actions Runner Controller) with device plugins** | Runner pods scheduled onto nodes that expose devices | Fleet management, autoscaling for non-hardware jobs | Hardware pinning is awkward; best for GPU and stable devices |

**Design rule:** keep the hardware stage short and isolated. Build and cross-compile on hosted or large build runners, then ship only the artifact to the rig. This minimizes rig occupancy and shrinks the attack surface.

---

### Provisioning the Host

#### Dedicated user and groups

```bash
sudo useradd --create-home --shell /bin/bash runner
sudo usermod -aG dialout,plugdev,video runner     # serial, USB probes, cameras
# GPIO / I2C / SPI group names vary by distro (gpio, i2c, spi)
sudo usermod -aG gpio,i2c runner 2>/dev/null || true
# Do NOT add runner to sudo or docker unless strictly required
```

Group membership is read when a process starts. If you change groups after the service is running, restart the runner service.

#### Installing and registering a GitHub Actions runner

```bash
sudo -iu runner
mkdir actions-runner && cd actions-runner

# Use the current release for your architecture from the actions/runner releases page
curl -o runner.tar.gz -L \
  https://github.com/actions/runner/releases/download/v<VERSION>/actions-runner-linux-arm64-<VERSION>.tar.gz
tar xzf runner.tar.gz

./config.sh \
  --url https://github.com/<ORG>/<REPO> \
  --token <SHORT_LIVED_REGISTRATION_TOKEN> \
  --name rig01 \
  --labels hil,stm32h7,rig01,can0 \
  --runnergroup hil-rigs \
  --work _work \
  --unattended --replace
```

By default the runner also gets the labels `self-hosted`, an OS label (`linux`), and an architecture label (`x64`, `arm`, or `arm64`). Use `--no-default-labels` to suppress them if you want strict control.

Install as a service (as root, from the runner directory):

```bash
sudo ./svc.sh install runner
sudo ./svc.sh start
sudo ./svc.sh status
```

To deregister: `./config.sh remove --token <TOKEN>`.

#### Windows and macOS hosts

Some vendor toolchains (IAR, Keil, proprietary flashers) are Windows-only. When the runner runs as a Windows service, USB drivers (WinUSB, vendor drivers) must be installed beforehand, and GUI-dependent tools may fail because services run without an interactive desktop session. Test the full flash flow under the service account, not just from a logged-in shell.

---

### Making Hardware Reliably Addressable

The biggest source of flakiness is **unstable device identity**. `/dev/ttyUSB0` can become `/dev/ttyUSB1` after any re-enumeration.

#### Stable names with udev

Identify attributes:

```bash
udevadm info -a -n /dev/ttyUSB0 | grep -E 'idVendor|idProduct|serial|KERNELS'
```

Create `/etc/udev/rules.d/99-rig01.rules`:

```ini
# Debug UART bound to the adapter's unique serial number
SUBSYSTEM=="tty", ATTRS{idVendor}=="0403", ATTRS{idProduct}=="6001", \
  ATTRS{serial}=="<ADAPTER_SERIAL>", SYMLINK+="rig01-uart", GROUP="dialout", MODE="0660"

# ST-Link probe: allow non-root access
SUBSYSTEM=="usb", ATTR{idVendor}=="0483", ATTR{idProduct}=="374b", \
  GROUP="plugdev", MODE="0660", TAG+="uaccess"

# Stop ModemManager from probing this serial device
ENV{ID_MM_DEVICE_IGNORE}="1"
```

Apply:

```bash
sudo udevadm control --reload-rules && sudo udevadm trigger
ls -l /dev/rig01-uart
```

**Output (illustrative):**

```text
lrwxrwxrwx 1 root root 7 Oct  6 09:12 /dev/rig01-uart -> ttyUSB0
```

If several adapters share identical serial numbers (common with cheap clones), bind by physical USB port path using `KERNELS=="1-1.2"`. This ties identity to a hub port, so keep cabling stable and document it.

Two common nuisances are `ModemManager`, which probes CDC-ACM devices and can interfere with them, and `brltty` on some Ubuntu releases, which can claim certain USB-serial chips. Disable or mask them on rig hosts if they interfere.

#### CAN bus (SocketCAN)

```bash
sudo ip link set can0 up type can bitrate 500000
ip -details link show can0
candump can0 &
cansend can0 123#DEADBEEF
```

For SIL tests without hardware, use a virtual interface:

```bash
sudo modprobe vcan
sudo ip link add dev vcan0 type vcan && sudo ip link set up vcan0
```

For persistence, configure the interface with systemd-networkd (`[CAN]` section with `BitRate=`) or a oneshot service ordered before the runner. Check termination (120 Ω at each bus end) when seeing bus-off errors.

#### GPIO, relays, and E-stop control

`libgpiod` is the supported userspace interface (the legacy sysfs GPIO interface is deprecated). Command syntax differs between libgpiod v1 and v2:

```bash
# libgpiod v1 style
gpioset gpiochip0 17=1
# libgpiod v2 style
gpioset -c gpiochip0 17=1
```

#### Power cycling

A hung DUT must be recoverable without a human. Options, from simplest to most robust:

- **Per-port USB hub power switching** with `uhubctl`: `sudo uhubctl -l 1-1 -p 2 -a cycle`. Not all hubs support per-port switching.
- **GPIO-driven relay** in series with the DUT supply.
- **Network-controlled PDU or smart plug** for whole-rig power.

#### Debug probes and flashing

Common tools: OpenOCD, probe-rs, J-Link Commander, `esptool`, `dfu-util`, `west flash`. Pin the tool versions on the host and record them in the job log.

```bash
openocd -f interface/stlink.cfg -f target/stm32h7x.cfg \
  -c "program build/firmware.elf verify reset exit"
```

#### Cameras, GPUs, and networked robots

- **Cameras:** `/dev/video*` nodes are assigned in enumeration order, so use udev symlinks (`ATTRS{serial}`) or `/dev/v4l/by-id/`.
- **GPUs:** install the vendor driver on the host. For containers, use the NVIDIA Container Toolkit (`--gpus all`).
- **ROS 2 over Ethernet:** DDS discovery uses multicast, so concurrent rigs on the same LAN can cross-talk. Assign a unique `ROS_DOMAIN_ID` per rig and restrict discovery (`ROS_LOCALHOST_ONLY` on older distributions, `ROS_AUTOMATIC_DISCOVERY_RANGE` on newer ones, which is version-dependent). Prefer a dedicated VLAN or switch per rig.

#### Remote attach

`usbip` and `ser2net` can export devices over the network. [Inference] Flashing over USB/IP is more timing-sensitive than local USB, so expect more intermittent failures. Use it only when physical co-location is impossible.

---

### Routing Jobs: Labels, Groups, and Exclusivity

#### Label taxonomy

| Label class | Examples | Purpose |
| --- | --- | --- |
| Capability | `hil`, `can`, `camera`, `gpu` | What the rig can do |
| Target | `stm32h7`, `jetson-orin`, `ur5e` | Which DUT is attached |
| Revision | `board-revC` | Hardware revision |
| Identity | `rig01` | Pin a job to one rig for debugging |
| State | `quarantined` (as absence of `hil`) | Used to drain bad rigs |

A job selects by intersection: `runs-on: [self-hosted, hil, stm32h7]` lands on any idle rig carrying all three labels.

#### Runner groups

On GitHub organizations and enterprises, **runner groups** restrict which repositories and (optionally) which workflows may use a set of runners. Put hardware rigs in a dedicated group such as `hil-rigs` and grant it only to the repositories that need it.

#### Mutual exclusion on physical resources

A hardware rig is a **single physical resource**. Mechanisms:

1. **One runner per rig.** A runner executes one job at a time, so this gives natural exclusion.
2. **Lock files** when multiple runners share a resource:

```bash
   flock --timeout 900 /var/lock/rig01.lock ./run_tests.sh
```

3. **GitLab `resource_group: rig01`**, which serializes jobs per group.
4. **A reservation service** (e.g., labgrid coordinator) for pooled hardware.

**Caveat on GitHub `concurrency:`** A concurrency group allows at most one running and one pending job. A newly queued job replaces any earlier pending one in the group, and with `cancel-in-progress: true` it also cancels the running job. That is acceptable for "latest commit wins" on a branch but wrong as a generic rig lock, because jobs can be silently dropped. Cancelling mid-flash can also leave a DUT in an unknown state, which is why the cleanup and reset steps below matter.

---

### Reference Workflow (GitHub Actions)

**Example:** build on a hosted runner, then flash and test on a rig.

```yaml
name: firmware-hil
on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

permissions:
  contents: read

jobs:
  build:
    runs-on: ubuntu-24.04
    steps:
      - uses: actions/checkout@v4      # pin to a full commit SHA in production
        with:
          persist-credentials: false
      - name: Cross-compile
        run: |
          cmake --preset arm-release
          cmake --build --preset arm-release
      - uses: actions/upload-artifact@v4
        with:
          name: firmware
          path: build/firmware.elf

  hil:
    needs: build
    runs-on: [self-hosted, linux, hil, stm32h7]
    environment: hil-rig             # can require manual approval before rig access
    timeout-minutes: 20
    steps:
      - uses: actions/checkout@v4
        with:
          persist-credentials: false
      - uses: actions/download-artifact@v4
        with:
          name: firmware

      - name: Rig preflight
        run: /opt/rig/bin/rig-doctor rig01

      - name: Flash
        run: |
          openocd -f interface/stlink.cfg -f target/stm32h7x.cfg \
            -c "program firmware.elf verify reset exit"

      - name: Run HIL tests
        run: |
          python3 -m venv .venv && . .venv/bin/activate
          pip install -r tests/hil/requirements.txt
          pytest tests/hil --rig rig01 --junitxml=hil-report.xml

      - name: Drive DUT to safe state
        if: always()
        run: /opt/rig/bin/rig-safe-state rig01

      - name: Upload logs and reports
        if: always()
        uses: actions/upload-artifact@v4
        with:
          name: hil-logs
          path: |
            hil-report.xml
            logs/**
```

Key choices in this workflow:

- `if: always()` guarantees the safe-state and log-upload steps run on failure. They do not run if the runner process dies or the machine loses power, so hardware-level safeguards are also required.
- `timeout-minutes` bounds a hung job so the rig is released.
- `persist-credentials: false` avoids leaving a token in the workspace's git config.
- `environment: hil-rig` allows required-reviewer protection, which is useful when the trigger could include untrusted contributors.
- Artifact action major versions change over time, so use current versions.

---

### HIL Test Code

A minimal pytest layer reading a UART and asserting firmware behavior:

```python
import re
import time

import pytest
import serial


def pytest_addoption(parser):
    parser.addoption("--rig", default="rig01")


@pytest.fixture(scope="session")
def uart(request):
    rig = request.config.getoption("--rig")
    port = serial.Serial(f"/dev/{rig}-uart", 115200, timeout=0.2)
    port.reset_input_buffer()
    yield port
    port.close()


def read_until(port, pattern, timeout_s=10.0):
    deadline = time.monotonic() + timeout_s
    buf = ""
    while time.monotonic() < deadline:
        buf += port.read(256).decode(errors="replace")
        if re.search(pattern, buf):
            return buf
    raise TimeoutError(f"pattern {pattern!r} not seen in {timeout_s}s; tail={buf[-200:]!r}")


def test_boot_banner(uart):
    out = read_until(uart, r"BOOT OK v\d+\.\d+\.\d+")
    assert "ERROR" not in out


def test_motor_controller_heartbeat(uart):
    uart.write(b"status\n")
    out = read_until(uart, r"heartbeat=(\d+)ms")
    assert int(re.search(r"heartbeat=(\d+)ms", out).group(1)) <= 100
```

Practices that make HIL tests dependable:

- Use **bounded waits with pattern matching**, never fixed `sleep()` calls.
- Capture raw serial and CAN traces (`candump -L`) to files and upload them on every run.
- Record tool versions, firmware hash, rig ID, and board revision in the report.
- Distinguish **infrastructure failures** (device missing, flash failed) from **product failures** (assertion failed). Use distinct exit codes so rigs can be auto-quarantined for the former.

---

### Container-Based Hardware Access

#### Docker device passthrough

```bash
docker run --rm \
  --device=/dev/rig01-uart \
  --group-add dialout \
  -v "$PWD":/work -w /work \
  my-embedded-toolchain:latest pytest tests/hil
```

Avoid `--privileged`, which grants nearly full host access. If a device re-enumerates (hot-plug, power cycle), a device node already passed into a running container may go stale, because the node is bound at container start. [Unverified] Behavior with symlinked device paths differs between Docker versions, so test it. Options for hot-plug are `--device-cgroup-rule='c 188:* rwm'` combined with a bind mount of `/dev` (weaker isolation), or restarting the container after power-cycling.

#### GitHub Actions job containers

On Linux self-hosted runners, a job can run in a container with device options:

```yaml
jobs:
  hil:
    runs-on: [self-hosted, linux, hil]
    container:
      image: ghcr.io/example/embedded-toolchain:1.4
      options: --device /dev/rig01-uart --group-add dialout
```

Container jobs are not supported on Windows or macOS runners.

#### GitLab Runner (Docker executor)

```toml
concurrent = 1

[[runners]]
  name = "rig01-docker"
  url = "https://gitlab.example.com"
  token = "<RUNNER_AUTH_TOKEN>"
  executor = "docker"
  [runners.docker]
    image = "ubuntu:24.04"
    privileged = false
    devices = ["/dev/rig01-uart"]
    group_add = ["dialout"]
```

```yaml
hil_test:
  tags: [hil, stm32h7]
  resource_group: rig01
  script:
    - pytest tests/hil --rig rig01
```

GitLab's runner registration workflow has changed across versions (authentication tokens replaced legacy registration tokens), so follow the current documentation for your server version.

#### Kubernetes

Actions Runner Controller (ARC) and similar controllers schedule runner pods onto nodes. For hardware, combine node labels/taints with a device plugin that advertises the device as an extended resource (e.g., `<vendor>/<device-class>: 1`), or fall back to `hostPath` mounts for udev symlinks with a strictly constrained security context. This model fits GPUs and stable devices better than hot-pluggable USB probes.

---

### Ephemeral Runners and State Reset

Non-ephemeral runners keep their working directory between jobs, so files, caches, and background processes from one job can affect the next. For hardware there are two kinds of state:

1. **Host/runner state:** workspace, processes, environment.
2. **Physical state:** DUT firmware, actuator positions, bus configuration, relay states.

A practical pattern is **ephemeral software, persistent hardware**: use just-in-time (JIT) runners for a fresh process per job, and hooks to reset the physical rig.

#### Job hooks

Add to the runner's `.env` file (then restart the service):

```bash
ACTIONS_RUNNER_HOOK_JOB_STARTED=/opt/rig/hooks/job-started.sh
ACTIONS_RUNNER_HOOK_JOB_COMPLETED=/opt/rig/hooks/job-completed.sh
```

`/opt/rig/hooks/job-started.sh`:

```bash
#!/usr/bin/env bash
set -euo pipefail
RIG="${RIG_ID:-rig01}"

pkill -u runner -f 'openocd|picocom|candump' || true      # stray processes
sudo -n /usr/sbin/uhubctl -l 1-1 -p 2 -a cycle >/dev/null  # allow only this command in sudoers
for _ in $(seq 1 20); do
  [ -e "/dev/${RIG}-uart" ] && exit 0
  sleep 0.5
done
echo "rig ${RIG}: UART did not enumerate" >&2
exit 1                                                       # fail fast; job is not run
```

`/opt/rig/hooks/job-completed.sh`:

```bash
#!/usr/bin/env bash
set -uo pipefail
/opt/rig/bin/rig-safe-state "${RIG_ID:-rig01}" || true
rm -rf "${RUNNER_WORKSPACE:?}"/* 2>/dev/null || true
```

Hook behavior, such as whether a failing completed-hook affects job status, depends on the runner version. Verify on your version.

#### JIT runner supervisor

JIT configuration is requested through the REST API and is single-use:

```bash
#!/usr/bin/env bash
# Loop: obtain JIT config, run exactly one job, repeat
while true; do
  JIT=$(gh api -X POST repos/<ORG>/<REPO>/actions/runners/generate-jitconfig \
    -f name="rig01-$(date +%s)" \
    -F runner_group_id=1 \
    -f 'labels[]=self-hosted' -f 'labels[]=linux' -f 'labels[]=arm64' \
    -f 'labels[]=hil' -f 'labels[]=rig01' \
    -f work_folder=_work --jq .encoded_jit_config)
  ./run.sh --jitconfig "$JIT"
done
```

[Unverified] Whether default labels are added automatically for JIT runners, so list them explicitly as shown. Run this loop under systemd with `Restart=always`.

---

### Safety Engineering for Actuated Rigs

When the DUT can move mass, apply force, or switch power, CI becomes a safety-relevant system. The following are engineering practices, not a substitute for a formal risk assessment. Consult a qualified safety engineer and applicable standards (for industrial robots, e.g., ISO 10218 and ISO 13849).

- **Independent hardware E-stop.** A physical circuit that removes actuator power must not depend on CI software, the network, or the runner.
- **DUT-side watchdog.** Firmware disables outputs if a heartbeat from the test host stops, which covers runner crash, host power loss, and network drop.
- **Safe-state steps in `if: always()`** plus the completed-hook, so cancellation or failure still de-energizes outputs.
- **Bounded energy.** Current-limited bench supplies, torque/velocity limits in the test profile, mechanical hard stops, and a test envelope enforced in firmware.
- **Enclosure interlocks.** Door or light-curtain switches wired into the E-stop chain for rigs with moving parts.
- **Scheduling policy.** Restrict motion-producing tests to supervised windows, or to profiles validated as low-energy, and gate them behind GitHub Environments with required reviewers.
- **Observation.** A camera or sensor stream can help diagnose failures, but it is not a safety control.

---

### Security Hardening

A self-hosted runner executes arbitrary code from workflows on your hardware and network. Treat it as a privileged foothold.

| Risk | Mitigation |
| --- | --- |
| **Untrusted code from fork PRs** executing on the rig | Use self-hosted runners with **private repositories**. GitHub recommends against using them with public repositories. Require approval for workflow runs from outside collaborators and use environment protection rules. |
| **`pull_request_target` / `workflow_run` misuse** that checks out untrusted code with privileged context | Never run untrusted PR code in a privileged context, and keep checkout refs explicit. |
| **Persistent compromise across jobs** | Ephemeral/JIT runners, workspace wipe in hooks, rebuilding the host from an image on a schedule. |
| **Over-privileged runner account** | Unprivileged user, no general `sudo`, narrow `sudoers` entries for specific commands only, no Docker group unless unavoidable. |
| **Lateral movement into the lab/corporate network** | Dedicated VLAN, egress allow-list (CI endpoints, package mirrors), no inbound ports, no route to production systems. |
| **Secret leakage** | Keep secrets off rig disks. Use environment-scoped secrets, short-lived OIDC credentials, minimal `GITHUB_TOKEN` `permissions:`. |
| **Production signing keys on rigs** | Use test/development keys on HIL rigs and keep release signing in a separate hardened pipeline. |
| **Malicious or compromised DUT / USB device** | Treat peripherals as untrusted. Use USB port allow-listing (udev/USBGuard) and avoid plugging unvetted devices into the host. |
| **Supply-chain drift in actions** | Pin third-party actions by full commit SHA and restrict the allowed actions list in organization policy. |
| **Physical access** | Lock the lab, since a person with physical access to a rig has debug access to firmware and often to the host. |

Restrict runner groups to specific repositories and workflows so a new repository cannot silently inherit hardware access.

---

### Reliability, Monitoring, and Maintenance

#### Rig health state machine

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Busy: job assigned
    Busy --> Reset: job completed hook
    Reset --> Idle: smoke check passes
    Reset --> Quarantined: smoke check fails
    Quarantined --> Idle: technician repair and re-verify
```

#### Smoke test ("rig doctor")

A short script that confirms the rig is trustworthy before and after jobs:

```bash
#!/usr/bin/env bash
# /opt/rig/bin/rig-doctor <rig-id>
set -euo pipefail
RIG="${1:?usage: rig-doctor <rig-id>}"

test -e "/dev/${RIG}-uart"           || { echo "FAIL uart missing";   exit 20; }
lsusb | grep -qi 'STMicroelectronics' || { echo "FAIL probe missing";  exit 21; }
ip link show can0 | grep -q 'UP'    || { echo "FAIL can0 down";      exit 22; }
df --output=pcent /home/runner | tail -1 | tr -d ' %' \
| awk '{ if ($1 > 90) { print "FAIL disk " $1 "%"; exit 1 } }' || exit 23
# Flash a known-good image and check the boot banner
/opt/rig/bin/flash-golden "${RIG}"   || { echo "FAIL golden flash";   exit 24; }
echo "OK ${RIG}"
```

**Output (illustrative):**

```text
OK rig01
```

#### Quarantine automation

When a rig fails infrastructure checks, remove its routing label so queued jobs go elsewhere:

```bash
gh api -X DELETE repos/<ORG>/<REPO>/actions/runners/<RUNNER_ID>/labels/hil
```

Alert a human, and restore the label only after a passing smoke run.

#### Monitoring

- **Runner status:** `gh api repos/<ORG>/<REPO>/actions/runners --jq '.runners[] | [.name,.status,.busy] | @tsv'`. Alert when a rig is offline longer than a threshold.
- **Host metrics:** node_exporter for CPU, disk, temperature, and USB error counters. Watch `dmesg` for `over-current`, `reset high-speed USB device`, and CAN `bus-off`.
- **Time sync:** run `chrony` or `systemd-timesyncd` so serial/CAN logs correlate across hosts.
- **Flake tracking:** record rig ID per failure. A failure pattern concentrated on one rig indicates hardware, cabling, or hub issues rather than a software regression.

#### Upkeep

- The runner auto-updates by default. The platform may refuse jobs to runners that are too old, so if you disable updates (`--disableupdate`), schedule manual upgrades.
- Rebuild or reimage hosts periodically (configuration management with Ansible or cloud-init) so rigs are reproducible.
- Cap `_work`, Docker image, and artifact growth with cleanup in hooks or a timer.
- Keep spare probes, cables, and a known-good DUT for swap diagnosis.
- Check current platform billing and policy terms for self-hosted runners, since they may change.

---

### Capacity Planning

With job arrival rate $\lambda$ (jobs per hour), mean service time per job $\bar{s}$ (hours), and $c$ identical rigs, the offered load in erlangs and per-rig utilization are:

$$a = \lambda \bar{s}, \qquad \rho = \frac{\lambda \bar{s}}{c}$$

Mean service time is approximately the sum of its phases:

$$\bar{s} = t_{\text{reset}} + t_{\text{flash}} + t_{\text{test}} + t_{\text{upload}}$$

Queueing wait grows sharply as $\rho \to 1$. Little's law relates the average number of jobs in the system $L$ to the average time in the system $W$:

$$L = \lambda W$$

To keep utilization under a target $\rho_{\text{target}}$:

$$c \ge \left\lceil \frac{\lambda \bar{s}}{\rho_{\text{target}}} \right\rceil$$

**Example:** at peak, $\lambda = 30$ jobs/hour and $\bar{s} = 8$ minutes $= \tfrac{2}{15}$ hour, so $a = 4$ erlangs. With $\rho_{\text{target}} = 0.7$, $c \ge 5.71$, so provision **6 rigs**. [Inference] A target of roughly 0.6 to 0.8 is a common rule of thumb to keep queue times tolerable and leave slack for rigs under repair. Tune it using your own wait-time data.

Reducing $\bar{s}$ (faster flashing, skipping redundant resets, splitting long suites across rigs) is often cheaper than adding rigs.

---

### Other CI Platforms

| Platform | Runner concept | Hardware routing | Notes |
| --- | --- | --- | --- |
| **GitHub Actions** | Self-hosted runner | `runs-on` labels, runner groups | Hooks, JIT/ephemeral runners, ARC for Kubernetes |
| **GitLab CI** | GitLab Runner (shell, docker, kubernetes executors) | `tags:`, `resource_group:` | Docker executor `devices`/`group_add`; shell executor for direct host access |
| **Jenkins** | Agents (SSH/inbound) | Node labels, `lock` plugin for resources | Mature for lab farms; the Lockable Resources plugin models rigs well |
| **Buildkite** | Agents | Queues and agent tags | Agent runs entirely in your infrastructure; control plane is SaaS |

Complementary tooling for hardware farms includes **labgrid** (resource/place reservation and test abstractions), **LAVA** (board farm automation), **pytest-embedded**, and simulators such as **Renode**, **QEMU**, and **Gazebo** for SIL stages.

---

### Troubleshooting

| Symptom | Likely cause | Check / fix |
| --- | --- | --- |
| Job stays queued | Label mismatch, runner offline, or runner group lacks repo access | Compare `runs-on` with runner labels, check runner status, check group repository access |
| `Permission denied: /dev/ttyACM0` | Runner user not in `dialout`, or service not restarted after group change | `id runner`, then restart the service |
| Device path changes between runs | No stable udev naming | Bind by `ATTRS{serial}` or USB port path, then use the symlink |
| Serial port unexpectedly busy | ModemManager or brltty grabbed the device | Set `ID_MM_DEVICE_IGNORE`, or disable/mask the conflicting service |
| Intermittent flash failures | Hub brownout, bad cable, ground loop | Use a powered hub, short quality cables, inspect `dmesg` for USB resets and over-current |
| Runner offline after reboot | Service not enabled, or started before network | `svc.sh status`, order the unit after `network-online.target` |
| Container loses device after power cycle | Device node bound at container start | Restart container after reset, or use cgroup rules with care |
| CAN `bus-off` | Termination, bitrate mismatch, wiring | `ip -details link show can0`, verify 120 Ω termination and matching bitrate |
| Disk fills over weeks | Workspace, artifacts, container images | Cleanup in hooks, scheduled prune, alerts at 80% |
| Runner refuses jobs after long uptime | Runner version too old | Update runner, or avoid permanently disabling auto-update |
| Logs misaligned across hosts | Clock drift | Enable chrony / NTP |

---

**Key Points**

- A self-hosted runner brings the CI agent to the hardware, enabling HIL, device flashing, CAN/UART/GPIO interaction, and GPU workloads that hosted runners cannot do.
- The runner connects outbound only, so rigs need no inbound firewall rules.
- Identify hardware with **stable udev symlinks** (serial number or port path), never raw `ttyUSB*` numbering.
- Physical rigs are single resources, so enforce exclusivity with one runner per rig, lock files, GitLab `resource_group`, or a reservation service. GitHub `concurrency:` can drop pending jobs, so it is not a lock.
- Split pipelines: build on hosted runners and run only the short hardware stage on rigs.
- Use ephemeral/JIT runners and job hooks to reset both software and physical state between jobs.
- Always drive actuators to a safe state in `if: always()`, and back it with hardware E-stops and DUT-side watchdogs.
- Do not run self-hosted runners against untrusted code. Prefer private repositories, runner groups, environment approvals, network segmentation, and unprivileged accounts.
- Automate rig health checks and quarantine so flaky hardware does not masquerade as flaky software.
- Size the fleet using $c \ge \lceil \lambda \bar{s} / \rho_{\text{target}} \rceil$ and measure real queue times.

**Conclusion**

Self-hosted runners with attached hardware turn a CI pipeline into an automated physical test lab. The engineering effort goes mainly into deterministic device identity, exclusive access, safe state handling, security isolation, and continuous rig health verification rather than into the runner software itself. Rigs designed as disposable, observable, and recoverable infrastructure give robotics teams fast, trustworthy feedback on real hardware.

**Related Topics**

- Hardware-in-the-loop test architecture and test-bench design
- Software-in-the-loop simulation (Gazebo, Renode, QEMU) in CI
- labgrid and LAVA for board farm management
- Actions Runner Controller and Kubernetes device plugins
- Infrastructure as code for rig provisioning (Ansible, cloud-init, Nix)
- Supply-chain security for CI (action pinning, SLSA, artifact provenance)
- Functional safety practices for automated test rigs
- Flaky test detection and rig-level failure analytics
- Firmware signing and secure boot in test pipelines
- ROS 2 `launch_testing` and integration testing on physical robots