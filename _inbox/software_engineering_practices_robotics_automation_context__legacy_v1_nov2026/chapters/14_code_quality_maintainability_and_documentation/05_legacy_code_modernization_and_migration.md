## Legacy Code Modernization and Migration


### Overview

**Legacy code** is code that is valuable, in production, and difficult to change safely. It is commonly defined by the absence of tests and the loss of institutional knowledge rather than by age alone. **Modernization** is the deliberate, incremental process of bringing such a system up to current standards for language versions, dependencies, architecture, tooling, and operability. **Migration** is the act of moving functionality, data, or infrastructure from an old platform, language, or framework to a new one.

In robotics and automation, legacy systems are the norm rather than the exception. Factory cells run for decades; control software is entangled with vendor SDKs, proprietary fieldbus protocols, PLC logic, and undocumented calibration constants; and the original authors may be long gone. Typical examples include:

- Python 2 scripts driving lab or production equipment
- ROS 1 packages that must move to ROS 2
- Monolithic C/C++ controllers with hardware access scattered throughout
- Vendor-locked PLC or HMI programs with logic that only exists in the running system
- Ad hoc shell and Perl glue that orchestrates test stands and data collection

**Key Points**

- The goal is to reduce risk and cost of change while keeping the system operating; it is not to produce a "prettier" rewrite.
- Incremental strategies (strangler fig, branch by abstraction, seams) are generally lower risk than big-bang rewrites, though the right choice depends on context.
- A safety net (characterization tests, recorded-data replay, simulation, shadow mode) must exist before behavior-affecting change.
- In systems that move physical equipment, migration plans must include rollback, staged hardware validation, and independent safety layers.

---

### Modernization Decision Framework

Before choosing a technique, decide whether and how to modernize. Not every legacy system deserves the same investment.

```mermaid
flowchart TD
    A[Legacy system identified] --> B[Assess business value and risk]
    B --> C{Is it still needed?}
    C -->|no| D[Retire / decommission]
    C -->|yes| E{Is it changing often?}
    E -->|rarely and stable| F[Encapsulate and wrap; minimal change]
    E -->|often or blocking work| G{Can it be tested and understood?}
    G -->|no| H[Characterize: tests, docs, telemetry]
    H --> G
    G -->|yes| I{Scope of change}
    I -->|dependency / language upgrade| J[Refactor and upgrade in place]
    I -->|new platform or architecture| K[Incremental migration: strangler / abstraction]
    I -->|fundamentally unfit| L[Rewrite in bounded pieces]
```

### The Options Spectrum

| Strategy | Description | Best when | Main risk |
| --- | --- | --- | --- |
| **Retire** | Decommission the system | Function is obsolete | Hidden consumers still depend on it |
| **Retain / Encapsulate** | Leave code as is; wrap with a stable interface | Stable, low change, high risk to touch | Growing maintenance gap; unsupported platforms |
| **Rehost** | Move to new hardware or VM/container without code change | Aging infrastructure is the problem | Environment differences (drivers, timing, device access) |
| **Refactor** | Improve structure without changing behavior | Code is understood and testable | Behavior drift without tests |
| **Replatform / Upgrade** | Move to a newer runtime or library version with minimal change | Language or dependency is end-of-life | Subtle semantic differences between versions |
| **Rearchitect** | Change structure (for example monolith to nodes or services) | Architecture blocks required features | Scope creep, long dual maintenance |
| **Rewrite / Replace** | Build new, retire old | Legacy is unfit and cannot be evolved | Lost implicit behavior, schedule overruns |

These categories echo common cloud-migration taxonomies ("the R's"); naming and count vary between sources.

**Key Points**

- Rewrites tend to underestimate the volume of implicit behavior (edge cases, timing, quirks compensating for hardware) embedded in the old code. [Inference] Teams commonly report rewrites taking longer than projected, but the extent varies by project and is not a fixed rule.
- Combining strategies is normal: encapsulate first, then refactor behind the boundary, then migrate piece by piece.

---

### Phase 1: Understand the System

You cannot safely change what you do not understand. Invest first in discovery.

### Inventory

Catalog what exists and what it touches:

| Item | Questions to answer |
| --- | --- |
| Source and binaries | Where is the authoritative source? Does the deployed binary match it? |
| Build and toolchain | What compiler, interpreter, OS, and versions are required? Can it still be built? |
| Dependencies | Which libraries are pinned, unmaintained, or vendored? |
| Interfaces | Serial protocols, fieldbus, network APIs, files, databases, ROS topics |
| Hardware | Which devices, firmware versions, and calibration files are involved? |
| Configuration | Where do constants, gains, and offsets live, and who changed them last? |
| Consumers | Which scripts, operators, or downstream systems depend on outputs? |
| Operations | How is it started, monitored, restarted, and backed up? |

### Dependency and Structure Analysis

```bash
# Python: list dependencies and detect what is unmaintained or vulnerable
pip freeze > current-freeze.txt
pip list --outdated
pip-audit                      # known vulnerability scan (requires pip-audit)

# Rough size and churn overview
cloc src/                      # lines of code by language
git log --since="2 years ago" --name-only --pretty=format: -- . \
| sort | uniq -c | sort -rn | head -20     # change hotspots
```

Tool names and outputs vary by version and environment. If no version control exists, initialize a repository immediately and commit the code as found before touching anything.

### Capture Runtime Behavior

When documentation is missing, observe the running system:

- Log all inputs and outputs at system boundaries (serial frames, topic messages, file writes).
- Record sensor data and command streams for replay (for example, `rosbag` for ROS systems).
- Capture timing: loop periods, latencies, and jitter.
- Interview operators and original authors while they are still available, and write down tribal knowledge in the repository.

**Example: A boundary recorder for a serial-driven device**

```python
import json
import time
from pathlib import Path


class RecordingPort:
    """Wraps a real port and records every exchange for later replay."""

    def __init__(self, inner, log_path: Path):
        self._inner = inner
        self._log = log_path.open("a", encoding="utf-8")

    def _record(self, direction: str, payload: bytes) -> None:
        entry = {"t": time.monotonic(), "dir": direction, "hex": payload.hex()}
        self._log.write(json.dumps(entry) + "\n")
        self._log.flush()

    def write(self, data: bytes) -> int:
        self._record("tx", data)
        return self._inner.write(data)

    def readline(self) -> bytes:
        data = self._inner.readline()
        self._record("rx", data)
        return data
```

The recorded traffic later serves as ground truth for characterization tests and for validating a replacement implementation.

---

### Phase 2: Build a Safety Net

### Characterization Tests

A *characterization test* records what code currently does, quirks included, so that changes can be checked against it. It documents actual behavior, not desired behavior.

```python
import json
from pathlib import Path
import pytest

from legacy_module import process_frame

GOLDEN = Path("tests/golden/process_frame.jsonl")


def load_cases():
    with GOLDEN.open(encoding="utf-8") as fh:
        for line in fh:
            case = json.loads(line)
            yield pytest.param(case["input"], case["output"], id=case["id"])


@pytest.mark.parametrize("raw, expected", load_cases())
def test_process_frame_matches_recorded_behavior(raw, expected):
    assert process_frame(raw) == pytest.approx(expected)
```

Golden data can be generated by running the legacy code once over recorded inputs and saving outputs. Review surprising outputs individually; a value that looks like a bug may be compensating for a hardware quirk.

### Seams

A *seam* is a place where behavior can be altered without editing the surrounding code. Introducing seams is often the first refactoring in legacy code, because it enables tests.

| Seam type | Technique |
| --- | --- |
| Hardware access | Extract an interface (Protocol/abstract class) and inject a fake |
| Time | Inject a clock and sleep function |
| Filesystem/network | Pass paths and clients as parameters |
| Global state | Wrap in an object passed explicitly |
| C/C++ link seams | Substitute implementations at link time or through preprocessor guards |

```python
# Before: hardware and time hard-wired into logic
import serial, time
def calibrate():
    s = serial.Serial("/dev/ttyUSB0", 9600)
    s.write(b"CAL\n")
    time.sleep(5)
    return float(s.readline())

# After: seams for port and sleep
from typing import Callable, Protocol

class Port(Protocol):
    def write(self, data: bytes) -> int: ...
    def readline(self) -> bytes: ...

def calibrate(port: Port, sleep: Callable[[float], None]) -> float:
    port.write(b"CAL\n")
    sleep(5)
    return float(port.readline())
```

### Approval and Snapshot Testing

For outputs too large to assert by hand (reports, trajectories, generated files), compare against stored approved snapshots and review diffs deliberately.

### Simulation and Replay

- Replay recorded sensor streams through the code and compare command outputs to the baseline.
- Where a simulator exists (Gazebo and similar tools), run regression scenarios.
- Timing-sensitive behavior may differ between replay, simulation, and real hardware, so treat replay as necessary but not sufficient.

### Baseline Metrics

Before changing anything, measure and store baseline figures such as loop period statistics, CPU usage, memory footprint, and error rates. These make performance regressions visible after migration.

---

### Phase 3: Choose a Migration Pattern

### Strangler Fig

New functionality is built alongside the legacy system behind a routing layer. Traffic or responsibility moves to the new implementation piece by piece until the legacy system can be removed.

```mermaid
flowchart LR
    C[Clients / operators / other nodes] --> F[Facade / router]
    F -->|migrated features| N[New implementation]
    F -->|remaining features| L[Legacy implementation]
    N --> H[(Hardware / data)]
    L --> H
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 200" width="720" height="200" font-family="sans-serif" font-size="13">
<text x="360" y="20" text-anchor="middle" font-weight="bold">Strangler Fig Migration Over Time (svg_diagram)</text>
<rect x="30" y="45" width="200" height="30" rx="4" fill="#fdecea" stroke="#c0392b" />
<text x="130" y="65" text-anchor="middle">T0: 100% legacy</text>
<rect x="30" y="90" width="200" height="30" rx="4" fill="#fdecea" stroke="#c0392b" />
<text x="30" y="85" font-size="1"> </text>
<rect x="30" y="90" width="120" height="30" rx="4" fill="#fdecea" stroke="#c0392b" />
<rect x="150" y="90" width="80" height="30" rx="4" fill="#e6f4ea" stroke="#3b8a4e" />
<text x="130" y="110" text-anchor="middle">T1: 60% legacy | 40% new</text>
<rect x="30" y="135" width="60" height="30" rx="4" fill="#fdecea" stroke="#c0392b" />
<rect x="90" y="135" width="140" height="30" rx="4" fill="#e6f4ea" stroke="#3b8a4e" />
<text x="130" y="155" text-anchor="middle">T2: 30% | 70%</text>
<text x="300" y="65" font-size="12">Legacy shrinks as routing shifts</text>
<text x="300" y="110" font-size="12">Both run; facade decides who handles what</text>
<text x="300" y="155" font-size="12">Legacy removed when nothing routes to it</text>
</svg>

**Robotics adaptation**: The "facade" may be a ROS bridge, a message broker, a protocol adapter in front of a device, or a supervisor process that selects which controller owns each axis or cell. For actuators, only one controller may command a given device at a time, so ownership hand-off must be explicit and safe.

### Branch by Abstraction

Introduce an abstraction over the component to replace, migrate callers to it, build the new implementation behind the abstraction, switch, then delete the old one. All work stays on the main branch and the system remains releasable.

**Example**

```python
from typing import Protocol

class PositionEstimator(Protocol):
    def update(self, sample: "ImuSample") -> "Pose": ...

class LegacyEstimator:            # existing implementation
    def update(self, sample): ...

class NewEstimator:               # replacement, developed incrementally
    def update(self, sample): ...

def build_estimator(config) -> PositionEstimator:
    if config.get("use_new_estimator", False):    # feature flag
        return NewEstimator()
    return LegacyEstimator()
```

Remove the flag and the legacy class once the new path is proven; long-lived flags become their own source of complexity.

### Parallel Run and Shadow Mode

Run old and new implementations on the same inputs and compare outputs, with only the legacy output acting on hardware.

```python
import logging

LOG = logging.getLogger("shadow")

def control_step(sample, legacy, candidate, tolerance):
    legacy_cmd = legacy.compute(sample)
    try:
        candidate_cmd = candidate.compute(sample)        # never sent to actuators
        if abs(candidate_cmd - legacy_cmd) > tolerance:
            LOG.warning("Divergence: legacy=%.4f candidate=%.4f input=%r",
                        legacy_cmd, candidate_cmd, sample)
    except Exception:
        LOG.exception("Candidate failed in shadow mode")
    return legacy_cmd                                    # only legacy drives hardware
```

Shadow mode surfaces implicit behavior before the new code is trusted. Overhead from running both paths can affect timing in real-time loops, so measure it.

### Anti-Corruption Layer

When new code must talk to legacy interfaces, isolate the legacy model behind an adapter so its data structures, units, and naming do not leak into the new design.

```python
@dataclass(frozen=True)
class Pose:                       # clean domain type, explicit units
    x_m: float
    y_m: float
    yaw_rad: float

def from_legacy_pose(raw: dict) -> Pose:
    """Legacy system reports millimetres and degrees under cryptic keys."""
    return Pose(
        x_m=raw["px"] / 1000.0,
        y_m=raw["py"] / 1000.0,
        yaw_rad=math.radians(raw["th"]),
    )
```

### Big-Bang Rewrite (Use With Caution)

Sometimes a rewrite is justified (unsupported platform with no path forward, fundamentally unsafe architecture), but mitigate risk by rewriting bounded components, keeping the old system runnable for comparison, and defining acceptance in terms of recorded-behavior equivalence.

### Choosing a Pattern

| Situation | Suggested pattern |
| --- | --- |
| Replace one component inside a program | Branch by abstraction |
| Replace a whole application gradually | Strangler fig with a facade |
| Need confidence before cutting over | Shadow mode or parallel run |
| New code must coexist with an awkward old API | Anti-corruption layer |
| Platform unsupported and code small and well specified | Bounded rewrite |
| Infrastructure aging but code fine | Rehost with validation |

---

### Language and Runtime Migrations

### Python 2 to Python 3

Python 2 reached end of life on January 1, 2020, so migrations remain common for old lab and test-stand code.

Common semantic differences:

| Area | Python 2 behavior | Python 3 behavior |
| --- | --- | --- |
| `print` | Statement | Function |
| Integer division | `5 / 2 == 2` | `5 / 2 == 2.5`; use `//` for floor division |
| Strings | `str` is bytes; `unicode` separate | `str` is Unicode; `bytes` is separate |
| `dict.keys()` etc. | Return lists | Return views |
| `xrange` | Lazy range | Removed; `range` is lazy |
| Exceptions | `except E, e` | `except E as e` |
| Comparison | Mixed-type ordering allowed | Raises `TypeError` |
| `input` | `raw_input` reads a string | `input` reads a string |

The **bytes/str split** is the highest-risk area for hardware code, because serial and network protocols exchange bytes:

```python
# Python 2 era code: str doubles as bytes
ser.write("MOVE 100\n")
line = ser.readline()
if line.startswith("OK"):
    ...

# Python 3: be explicit at the boundary
ser.write(b"MOVE 100\n")
line = ser.readline()                 # bytes
if line.startswith(b"OK"):
    ...
text = line.decode("ascii", errors="replace")
```

Integer-division changes can silently alter control math. Review every `/` in arithmetic that previously relied on integer truncation:

```python
# Legacy intent: whole encoder ticks per step
ticks = total_ticks / steps          # Python 2: int; Python 3: float
ticks = total_ticks // steps         # Python 3 equivalent of the old behavior
```

Suggested workflow:

```bash
python3 -m pip install pyupgrade ruff
pyupgrade --py310-plus $(git ls-files '*.py')       # modernize syntax
ruff check . --fix                                   # apply safe fixes
python3 -m compileall -q src                         # syntax sanity check
pytest -q                                            # against characterization tests
```

Automated converters such as `2to3` (removed from the standard library in recent Python versions) and `futurize`/`modernize` exist; behavior and availability vary by tool version. [Inference] Automated conversion handles syntax well but cannot decide bytes-versus-text intent, so manual review of I/O boundaries is required.

### Upgrading Python Versions

- Read the release notes for each intermediate version and enable warnings during tests: `python -W error::DeprecationWarning -m pytest`.
- Upgrade one minor version at a time in CI (a matrix build) so failures point to a specific change.
- Deprecated and removed standard-library modules vary by version; check the documentation for the versions involved.

### C/C++ Modernization

- Enable compiler warnings (`-Wall -Wextra`) and fix them before changing standards.
- Raise the language standard gradually (for example C++11 to C++14 to C++17) and use `clang-tidy` `modernize-*` checks with review.
- Replace manual memory management with RAII and smart pointers, and raw arrays with standard containers, where behavior is verified by tests.
- Use sanitizers (AddressSanitizer, UndefinedBehaviorSanitizer, ThreadSanitizer) in test builds to expose latent defects that old compilers tolerated.

```bash
clang-tidy src/*.cpp -checks='modernize-use-nullptr,modernize-use-override' -fix -- -std=c++17
```

Automated `-fix` edits should always be reviewed and tested, and results depend on the compilation flags supplied.

### Introducing Type Hints Gradually

```toml
[tool.mypy]
python_version = "3.10"
check_untyped_defs = true
disallow_untyped_defs = false        # tighten later, module by module

[[tool.mypy.overrides]]
module = "newcode.*"
disallow_untyped_defs = true
```

Typing new and touched modules first yields incremental benefit without a stalling big-bang annotation effort.

---

### Robotics-Specific Migrations

### ROS 1 to ROS 2

ROS 1 reached end of life with the Noetic distribution (support ended in 2025). Migration involves architectural differences, not just API renames.

| Concern | ROS 1 | ROS 2 |
| --- | --- | --- |
| Middleware | Custom TCPROS/UDPROS with central master | DDS-based, no central master |
| Build tooling | `catkin` | `ament` with `colcon` |
| Client libraries | `roscpp`, `rospy` | `rclcpp`, `rclpy` |
| Launch files | XML | Python, XML, or YAML |
| Lifecycle | Ad hoc | Managed (lifecycle) nodes available |
| Quality of Service | Limited | Configurable QoS policies |
| Parameters | Global parameter server | Per-node parameters |
| Real-time support | Limited | Better suited, subject to design and OS configuration |

Details vary by distribution; consult the documentation for the specific ROS 2 distribution in use.

**Migration approaches**

1. **Bridge-first (incremental)**: Run ROS 1 and ROS 2 side by side with `ros1_bridge` and migrate packages one at a time. Message-type compatibility and bridge overhead need attention.
2. **Package-by-package port**: Port leaf packages (drivers, utilities) first, then core logic, then top-level applications.
3. **Isolate ROS**: Move domain logic into ROS-independent libraries with thin ROS adapters, so future middleware changes affect only the adapters.

```python
# ROS-independent core: unchanged across a ROS 1 -> ROS 2 migration
class ObstacleAvoider:
    def compute_velocity(self, ranges_m: list[float]) -> tuple[float, float]:
        ...

# Thin ROS 2 adapter
import rclpy
from rclpy.node import Node
from sensor_msgs.msg import LaserScan
from geometry_msgs.msg import Twist

class AvoiderNode(Node):
    def __init__(self):
        super().__init__("avoider")
        self._core = ObstacleAvoider()
        self._pub = self.create_publisher(Twist, "cmd_vel", 10)
        self.create_subscription(LaserScan, "scan", self._on_scan, 10)

    def _on_scan(self, msg: LaserScan):
        linear, angular = self._core.compute_velocity(list(msg.ranges))
        cmd = Twist()
        cmd.linear.x, cmd.angular.z = linear, angular
        self._pub.publish(cmd)
```

Migration checklist items: message and service definitions, QoS settings per topic (sensor streams often use best-effort), TF usage, parameter declarations, launch files, callback-group and executor choices, and time-source handling (simulated versus wall time).

### PLC and Vendor Logic

- Export and version-control PLC projects in whatever text or archive format the vendor supports.
- Document I/O maps, interlocks, and sequences before replacing anything; ladder logic often encodes safety behavior that must be preserved exactly.
- Consider standards-based options (IEC 61131-3 languages, OPC UA interfaces) to reduce vendor lock-in, and consult the safety engineer before altering safety-rated logic. Safety functions frequently require formal validation and cannot be migrated by software convention alone.

### Hardware and Protocol Migration

- Wrap vendor SDKs behind your own interfaces (ports and adapters) so replacing a device or SDK changes one module.
- When replacing a serial or fieldbus protocol, keep the old and new message layers behind one interface and validate with recorded traffic.
- Calibration data must migrate with units and coordinate frames intact; verify with physical measurements, not only unit tests.

### Data Migration

- Version data formats explicitly (a `schema_version` field) and write migration functions between versions.
- Migrate in a copy, validate, then switch; keep the original untouched until confidence is established.

```python
def migrate_config_v1_to_v2(cfg: dict) -> dict:
    """v1 stored gains under 'pid' as a list; v2 uses named fields."""
    kp, ki, kd = cfg["pid"]
    new = {k: v for k, v in cfg.items() if k != "pid"}
    new.update({"kp": kp, "ki": ki, "kd": kd, "schema_version": 2})
    return new
```

---

### Dependency and Build Modernization

| Problem | Modernization step |
| --- | --- |
| Unpinned or mystery dependencies | Generate a lockfile (`pip-tools`, `uv`, `poetry`); pin versions |
| `setup.py` and ad hoc scripts | Move to `pyproject.toml` with a standard build backend |
| "Works on my machine" | Containerize the toolchain (Docker, Dev Containers) |
| Manual build and deploy | Automate in CI/CD with reproducible artifacts |
| Vendored copies of libraries | Replace with managed dependencies; record local patches |
| Known vulnerabilities | Run dependency audits (`pip-audit`, `npm audit`) regularly |
| Unbuildable legacy toolchain | Preserve a container image of the old toolchain so you can rebuild the baseline |

Preserve the ability to build the *old* version throughout the migration; it is the reference implementation for comparisons and the rollback target.

```dockerfile
# Illustrative: frozen environment for the legacy baseline
FROM python:2.7-slim
WORKDIR /app
COPY requirements-legacy.txt .
RUN pip install --no-cache-dir -r requirements-legacy.txt
COPY . .
CMD ["python", "main.py"]
```

Base image availability for end-of-life runtimes can change; archive the built image in an internal registry rather than depending on a public tag.

---

### Deployment, Rollout, and Rollback

### Staged Rollout Ladder

```mermaid
flowchart LR
    A[Unit tests + replay] --> B[Simulation]
    B --> C[Shadow mode on live data]
    C --> D[Hardware bench / HIL]
    D --> E[Single cell or robot, supervised]
    E --> F[Limited production window]
    F --> G[Full rollout]
    G --> H[Retire legacy]
    E -->|regression| R[Rollback to legacy]
    F -->|regression| R
    G -->|regression| R
```

### Rollout Principles

- **Reversibility**: keep the legacy build deployable and rehearse the rollback procedure before cutover.
- **Small blast radius**: begin with one cell, robot, or shift, not the whole fleet.
- **Supervision**: humans with access to the emergency stop present during initial hardware runs.
- **Exit criteria**: define measurable go/no-go thresholds in advance (divergence rate, fault rate, cycle time, throughput).
- **Observability**: add structured logging, metrics, and health checks before cutover so regressions are detected rather than discovered by operators.
- **Independent safety layers**: emergency stops, hardware limit switches, and safety-rated controllers must not depend on the migrated software.

### Cutover Checklist

- [ ] Baseline metrics recorded from the legacy system
- [ ] Characterization and regression tests pass on the new build
- [ ] Shadow or parallel run shows acceptable divergence
- [ ] Safety review completed for any change touching limits, interlocks, or e-stop handling
- [ ] Rollback procedure documented and rehearsed
- [ ] Operators trained; runbooks updated
- [ ] Monitoring and alerts active
- [ ] Configuration and calibration data migrated and verified
- [ ] Legacy system left runnable for a defined period

---

### Managing the Human and Process Side

- **Document as you learn**: convert discoveries into architecture notes, ADRs (Architecture Decision Records), and runbooks in the repository.
- **Timebox and slice**: deliver measurable increments; long migrations without visible progress lose support.
- **Track technical debt explicitly**: maintain a prioritized backlog and connect items to business or operational risk.
- **Avoid a permanent dual system**: give each migration a defined end state and a date for deleting the old path.
- **Communicate with operators**: those who run the machine daily know the undocumented behaviors that tests miss.
- **Protect knowledge**: pair less experienced engineers with people who know the legacy system before that knowledge is lost.

### Prioritization Heuristic

Rank candidates by combining risk and payoff. A simple scoring model:

$$\text{Priority} = \frac{\text{Business Value} \times \text{Change Frequency}}{\text{Migration Effort}} \times \text{Risk Reduction}$$

This formula is an illustrative heuristic, not an established standard; each factor requires team-defined scoring scales. Hotspot analysis (code that is both complex and frequently changed) is a well-used practical variant for choosing where to invest first.

---

### Worked Example: Migrating a Python 2 Test-Stand Script

**Context**: A Python 2 script controls a motor test stand over serial, logs to CSV, and prints results. It runs on an aging PC and must be moved to Python 3 on a new machine.

**Legacy code (abridged)**

```python
import serial, time, csv

def run(port_name, target):
    s = serial.Serial(port_name, 9600, timeout=1)
    s.write("SET %d\n" % target)
    time.sleep(2)
    readings = []
    for i in xrange(10):
        s.write("READ\n")
        line = s.readline()
        if line.startswith("V="):
            readings.append(float(line[2:]))
    avg = sum(readings) / len(readings)
    print "average", avg
    f = open("out.csv", "ab")
    csv.writer(f).writerow([target, avg])
    return avg
```

**Step 1: Baseline and inventory.** Commit the code as found, freeze the environment in a container, and record a real session's serial traffic through a recording wrapper.

**Step 2: Introduce seams.** Extract port, sleep, and output destination so the logic runs without hardware.

**Step 3: Characterization tests.** Replay the recorded exchange through a fake port and store the legacy outputs as golden values.

**Step 4: Port with explicit boundaries.**

```python
import csv
import logging
import time
from pathlib import Path
from typing import Callable, Protocol

LOG = logging.getLogger(__name__)
SAMPLE_COUNT = 10
SETTLE_TIME_S = 2.0


class Port(Protocol):
    def write(self, data: bytes) -> int: ...
    def readline(self) -> bytes: ...


class NoReadingsError(RuntimeError):
    """Raised when the device returned no valid samples."""


def run(port: Port, target: int, out_path: Path,
        sleep: Callable[[float], None] = time.sleep) -> float:
    port.write(f"SET {target}\n".encode("ascii"))
    sleep(SETTLE_TIME_S)

    readings: list[float] = []
    for _ in range(SAMPLE_COUNT):
        port.write(b"READ\n")
        line = port.readline()
        if line.startswith(b"V="):
            readings.append(float(line[2:].decode("ascii")))
    if not readings:
        raise NoReadingsError("Device returned no valid samples")

    average = sum(readings) / len(readings)   # true division is intended here
    LOG.info("average %.4f", average)

    with out_path.open("a", newline="", encoding="utf-8") as fh:
        csv.writer(fh).writerow([target, average])
    return average
```

**Behavioral differences deliberately reviewed**

| Legacy behavior | Ported behavior | Decision |
| --- | --- | --- |
| `xrange` | `range` | Equivalent |
| `print` statement | Logging | Output channel changed; operators informed |
| Division by zero when no readings | Explicit `NoReadingsError` | Behavior change, recorded in the changelog |
| CSV opened in binary append mode | Text mode with `newline=""` | Required by Python 3 `csv` |
| String protocol commands | Explicit bytes | Required by Python 3 |

Note that the "no readings" handling is a **behavior change**, not a pure refactoring, so it belongs in a separate, clearly labeled commit that has been reviewed.

**Step 5: Shadow and bench validation.** Run both versions against the same device on a bench (one at a time, or with the new version reading only), compare CSV outputs, then supervise a first production run with rollback available.

**Step 6: Cutover and cleanup.** Retire the legacy container after an agreed observation period, and delete the legacy path.

**Conclusion of the example**: The migration was safe because it was staged: baseline, seams, recorded-behavior tests, explicit boundary handling, bench validation, and a reversible cutover.

---

### Tooling Overview

| Purpose | Examples |
| --- | --- |
| Python syntax modernization | `pyupgrade`, `ruff` (`UP` rules), `2to3`/`futurize`/`modernize` (where available) |
| Static typing | `mypy`, `pyright`, `monkeytype` (runtime type suggestions) |
| Dead-code detection | `vulture`, coverage analysis |
| Complexity and maintainability | `radon`, SonarQube |
| C/C++ modernization | `clang-tidy`, `clang-format`, sanitizers |
| Dependency management | `pip-tools`, `uv`, `poetry`, Renovate, Dependabot |
| Vulnerability scanning | `pip-audit`, `safety`, `trivy` |
| Behavior capture | `rosbag`/`rosbag2`, packet capture, boundary recorders |
| Reproducible environments | Docker, Dev Containers, Nix |
| Large-scale automated code edits | `libcst`, `comby`, `OpenRewrite` (JVM), `jscodeshift` (JS) |
| Documentation | Sphinx, MkDocs, ADR templates |

Tool capabilities and command-line options vary by version; verify against current documentation.

---

### Common Pitfalls

- **Rewriting without a specification**: the old code *is* the specification; capture its behavior first.
- **Big-bang cutover**: one-shot replacement of a running system with no rollback multiplies risk.
- **Losing implicit behavior**: quirks and workarounds for hardware issues are easy to drop unknowingly.
- **Mixing refactoring and behavior change**: makes regressions impossible to attribute.
- **Ignoring timing**: new abstractions, logging, garbage collection, or middleware changes can alter latency and jitter in control loops. [Inference] Real-time paths should be measured after migration rather than assumed equivalent.
- **Bytes/text and unit confusion**: the most frequent silent failures in hardware-facing Python migrations.
- **Undocumented consumers**: other scripts, spreadsheets, or operators may depend on file formats and log lines.
- **Perpetual coexistence**: keeping both systems indefinitely doubles maintenance.
- **Neglecting safety validation**: passing tests does not establish that a modified safety function is still correct.
- **Underestimating configuration and calibration data**: values embedded in old systems often carry the real behavior.

---

### Best Practices Checklist

- Decide deliberately between retire, encapsulate, rehost, refactor, rearchitect, and rewrite.
- Put the code under version control and preserve a buildable baseline of the legacy system.
- Discover before changing: inventory interfaces, dependencies, hardware, and consumers.
- Record real inputs and outputs at boundaries for replay and golden tests.
- Write characterization tests before altering behavior.
- Introduce seams (interfaces, injected clocks, injected ports) so logic runs without hardware.
- Prefer incremental patterns (strangler fig, branch by abstraction, anti-corruption layer) over big-bang rewrites.
- Use shadow mode or parallel runs to compare old and new behavior on live data.
- Separate behavior-preserving refactoring commits from behavior-changing ones.
- Isolate domain logic from middleware (ROS, vendor SDKs) behind thin adapters.
- Handle bytes/text, integer division, units, and coordinate frames explicitly.
- Roll out in stages with defined exit criteria, supervision, and a rehearsed rollback.
- Keep safety functions independent of the migrated software and review any change to them separately.
- Document decisions and discovered behavior as you go (ADRs, runbooks).
- Give every migration an end date and delete the legacy path when done.

---

**Conclusion**

Legacy modernization is fundamentally a risk-management discipline: understand what the system really does, build a safety net that captures that behavior, then change it in small, reversible, verified steps. Patterns such as seams, branch by abstraction, strangler fig, shadow mode, and anti-corruption layers allow teams to replace aging components while the system keeps running. In robotics and automation, success additionally depends on respecting timing, units, coordinate frames, hardware quirks, and independent safety layers, so that a migration that looks clean in software does not introduce hazards on the factory floor.

**Related Topics**

- Michael Feathers' legacy-code techniques (seams, characterization tests, sprout and wrap)
- Strangler fig, branch by abstraction, and feature-flag lifecycle management
- Python 2 to 3 porting details (`six`, `future`, bytes/str handling)
- ROS 1 to ROS 2 migration in depth (`ros1_bridge`, QoS, lifecycle nodes)
- Ports-and-adapters (hexagonal) architecture for hardware isolation
- Record-and-replay testing with `rosbag2` and protocol captures
- Hardware-in-the-loop and simulation-based regression testing
- IEC 61131-3 and OPC UA for PLC and vendor-neutral integration
- Functional safety standards (IEC 61508, ISO 13849) and change management
- Dependency management, lockfiles, and software supply-chain security
- Containerized and reproducible build environments
- Architecture decision records and technical debt management