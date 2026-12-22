## Test Automation for Physical Hardware


### Overview

**Test automation for physical hardware** is the practice of driving real devices (controllers, sensors, actuators, robots, and full machines) through scripted, repeatable, software-controlled tests, and judging the results with instruments and sensors rather than only with software state. It differs from pure software testing in four ways:

- **The test environment is physical.** Power, wiring, temperature, mechanical wear, and electrical noise all affect results.
- **Time is real.** Motors take time to move, supplies take time to settle, and boards take time to boot, so tests need explicit synchronization and timeouts.
- **Resources are scarce and shared.** A rig may be the only one of its kind, so access must be scheduled and serialized.
- **The measurement system is part of the test.** Instruments have limited accuracy, drift, and can fail independently of the device under test (DUT).

**Key Points**

- Treat the rig as a **measuring instrument**: calibrate it, self-test it, and version it.
- Separate **what is tested** (test cases) from **how the rig is driven** (hardware abstraction layer) and **vendor-specific drivers**.
- Prefer **independent measurement channels** over trusting the DUT's own telemetry.
- Replace fixed `sleep` calls with **condition polling and timeouts**.
- Always return the rig and the DUT to a **safe state**, even when a test crashes.
- Classify failures as **product failures**, **infrastructure failures**, or **inconclusive** so that rig problems do not masquerade as firmware bugs.

### Where Hardware Test Automation Fits

| Level | What runs on real hardware | Typical purpose | Throughput |
| --- | --- | --- | --- |
| Unit / SIL tests | Nothing (host PC) | Logic verification, fast regression | Very high |
| Target / on-device tests | Firmware on the real MCU or SoC | Peripheral drivers, timing, memory | High |
| Hardware-in-the-Loop (HIL) | Real controller with a simulated plant, meaning a real-time simulation of motors and sensors wired to the controller's I/O | Closed-loop and fault-handling behavior | Medium |
| Functional board / module test | Assembled boards with instruments and fixtures | Electrical and functional verification | Medium |
| Subsystem / robot-level test | Real actuators, sensors, and mechanics | Motion accuracy, payload, endurance | Low |
| Environmental / endurance | Full unit in a chamber or on a stand | Reliability, thermal, vibration | Very low |

A sound strategy pushes most checks to the cheapest level that can expose the defect and reserves physical rigs for what only hardware can reveal: electrical interfaces, timing, mechanical behavior, and integration.

### Test Rig Architecture

(Figure) A typical automated physical test rig:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect width="780" height="360" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Automated Hardware Test Rig (svg_diagram)</text>
<rect x="20" y="60" width="170" height="130" rx="6" fill="#eef3fb" stroke="#33557a" stroke-width="1.5" />
<text x="105" y="84" text-anchor="middle" font-weight="bold" fill="#111111">Test Host</text>
<text x="105" y="108" text-anchor="middle" fill="#111111">Test runner (pytest)</text>
<text x="105" y="126" text-anchor="middle" fill="#111111">Hardware abstraction</text>
<text x="105" y="144" text-anchor="middle" fill="#111111">Scheduler / lock</text>
<text x="105" y="162" text-anchor="middle" fill="#111111">Logs and reports</text>
<rect x="250" y="60" width="200" height="130" rx="6" fill="#eef3fb" stroke="#33557a" stroke-width="1.5" />
<text x="350" y="84" text-anchor="middle" font-weight="bold" fill="#111111">Instruments and Control</text>
<text x="350" y="108" text-anchor="middle" fill="#111111">Programmable PSU, DMM</text>
<text x="350" y="126" text-anchor="middle" fill="#111111">Scope / logic analyzer</text>
<text x="350" y="144" text-anchor="middle" fill="#111111">Relay / switch matrix</text>
<text x="350" y="162" text-anchor="middle" fill="#111111">DAQ, debug probe</text>
<rect x="510" y="60" width="130" height="130" rx="6" fill="#fdf1e3" stroke="#a65e00" stroke-width="1.5" />
<text x="575" y="84" text-anchor="middle" font-weight="bold" fill="#111111">DUT</text>
<text x="575" y="112" text-anchor="middle" fill="#111111">Board / module</text>
<text x="575" y="130" text-anchor="middle" fill="#111111">in a test fixture</text>
<text x="575" y="148" text-anchor="middle" fill="#111111">(pogo pins)</text>
<rect x="670" y="60" width="90" height="130" rx="6" fill="#eaf6ea" stroke="#2f7a2f" stroke-width="1.5" />
<text x="715" y="84" text-anchor="middle" font-weight="bold" fill="#111111">Physical</text>
<text x="715" y="102" text-anchor="middle" font-weight="bold" fill="#111111">Stimulus</text>
<text x="715" y="128" text-anchor="middle" fill="#111111">Load, motion</text>
<text x="715" y="146" text-anchor="middle" fill="#111111">stage, camera,</text>
<text x="715" y="164" text-anchor="middle" fill="#111111">load cell</text>
<line x1="190" y1="110" x2="250" y2="110" stroke="#33557a" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="250" y1="140" x2="190" y2="140" stroke="#33557a" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="450" y1="110" x2="510" y2="110" stroke="#33557a" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="510" y1="140" x2="450" y2="140" stroke="#33557a" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="640" y1="125" x2="670" y2="125" stroke="#33557a" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="670" y1="150" x2="640" y2="150" stroke="#33557a" stroke-width="1.5" marker-end="url(#arr2)" />
<rect x="20" y="220" width="740" height="30" rx="4" fill="#f2f2f2" stroke="#777777" />
<text x="390" y="240" text-anchor="middle" fill="#111111">DUT console / bus: UART, CAN, Ethernet, debug port (flash, logs, diagnostics)</text>
<rect x="20" y="268" width="360" height="30" rx="4" fill="#f2f2f2" stroke="#777777" />
<text x="200" y="288" text-anchor="middle" fill="#111111">Time base: timestamps, hardware triggers</text>
<rect x="400" y="268" width="360" height="30" rx="4" fill="#fbeaea" stroke="#a63030" />
<text x="580" y="288" text-anchor="middle" fill="#111111">Safety: e-stop, interlocks, current limits</text>
<rect x="20" y="316" width="740" height="30" rx="4" fill="#f2f2f2" stroke="#777777" />
<text x="390" y="336" text-anchor="middle" fill="#111111">Artifacts: results database, captures, firmware hash, calibration records</text>
</svg>

**Core elements**

- **Test host:** Runs the test runner, scenario definitions, and the reservation or locking logic.
- **Instruments:** Programmable power supplies, multimeters, oscilloscopes, DAQ cards, and relay matrices, usually controlled over USB, LAN, or GPIB using SCPI (Standard Commands for Programmable Instruments) through a VISA (Virtual Instrument Software Architecture) layer or vendor SDKs.
- **Fixture:** Mechanically holds the DUT and connects it through pogo pins or connectors. Fixtures wear out, so contact resistance is itself something to monitor.
- **Control channels:** Debug probe (JTAG/SWD) for flashing, UART console for logs and commands, and CAN, Ethernet, or EtherCAT for application-level interaction.
- **Physical stimulus and reference sensors:** Motion stages, loads, heaters, cameras, and torque or force sensors that apply conditions and measure outcomes independently of the DUT.
- **Safety layer:** Hardware-level protections that do not depend on test software.

### Layered Software Architecture

Use three layers so test cases survive instrument swaps and can also run against simulators.

1. **Test cases:** Express intent ("device boots within 3 s after power-on").
2. **Hardware abstraction layer (HAL):** Defines interfaces such as `PowerSupply`, `Multimeter`, `DutConsole`, and `MotionStage`.
3. **Drivers:** SCPI, serial, CAN, or vendor-specific implementations, plus **fake drivers** that simulate behavior for software-only runs.

**Example**

```python
# hal.py
from __future__ import annotations
from abc import ABC, abstractmethod


class PowerSupply(ABC):
    @abstractmethod
    def configure(self, volts: float, current_limit_a: float) -> None: ...

    @abstractmethod
    def output(self, on: bool) -> None: ...

    @abstractmethod
    def measure_current_a(self) -> float: ...


class Multimeter(ABC):
    @abstractmethod
    def measure_dc_volts(self) -> float: ...


class DutConsole(ABC):
    @abstractmethod
    def read_until(self, token: str, timeout_s: float) -> str | None:
        """Return text up to and including token, or None on timeout."""

    @abstractmethod
    def send(self, line: str) -> None: ...
```

```python
# drivers_scpi.py
import pyvisa
from hal import PowerSupply, Multimeter


class BenchError(RuntimeError):
    """Raised for rig faults (not product failures)."""


class ScpiInstrument:
    def __init__(self, resource: str, timeout_ms: int = 5000):
        self._rm = pyvisa.ResourceManager()
        self._inst = self._rm.open_resource(resource)
        self._inst.timeout = timeout_ms
        self._inst.write("*CLS")

    def query(self, cmd: str) -> str:
        return self._inst.query(cmd).strip()

    def write(self, cmd: str) -> None:
        self._inst.write(cmd)
        self._check_errors()

    def _check_errors(self) -> None:
        # SYST:ERR? is part of the SCPI standard, but the exact reply
        # format varies by vendor. Adapt this parsing to the instrument.
        reply = self.query("SYST:ERR?")
        if not reply.startswith("0") and not reply.startswith("+0"):
            raise BenchError(f"Instrument error: {reply}")

    def close(self) -> None:
        self._inst.close()


class ScpiPowerSupply(ScpiInstrument, PowerSupply):
    # Command mnemonics below are common but vendor-dependent.
    # Verify against the instrument's programming manual.
    def configure(self, volts, current_limit_a):
        self.write(f"VOLT {volts}")
        self.write(f"CURR {current_limit_a}")

    def output(self, on):
        self.write("OUTP ON" if on else "OUTP OFF")

    def measure_current_a(self):
        return float(self.query("MEAS:CURR?"))


class ScpiMultimeter(ScpiInstrument, Multimeter):
    def measure_dc_volts(self):
        return float(self.query("MEAS:VOLT:DC?"))
```

```python
# drivers_fake.py  (software-only runs and rig-less development)
from hal import PowerSupply


class FakePowerSupply(PowerSupply):
    def __init__(self):
        self._on = False
        self._v = 0.0

    def configure(self, volts, current_limit_a):
        self._v = volts

    def output(self, on):
        self._on = on

    def measure_current_a(self):
        return 0.12 if self._on else 0.0
```

Key points about drivers:

- **Check the instrument error queue** after configuration commands. A silently rejected `VOLT 60` can otherwise look like a product defect.
- **Set explicit I/O timeouts** and treat a timeout as a `BenchError`.
- **Fake drivers** let the test logic and the CI pipeline be developed and verified without occupying scarce hardware.

### Controlling and Observing the DUT

| Interface | Used for | Notes |
| --- | --- | --- |
| Debug probe (SWD/JTAG) | Flashing, halting, reading memory, breakpoints | Verify the flash by reading back or checking a build ID |
| UART console | Boot log, shell commands, assertions | Flush buffers between tests and match on tokens, not on exact full log text |
| CAN / CAN FD | Commands, telemetry, diagnostics | Use a bus interface with hardware timestamps where timing matters |
| Ethernet / EtherCAT / Modbus | Application and fieldbus tests | Isolate the test network |
| GPIO / relays | Reset line, boot-mode pins, button presses | Wire reset and power control into the rig so recovery needs no human |
| ROS 2 | Robot middleware interactions | `launch_testing` and topic or service assertions; QoS and discovery settings affect timing |

**Example**

```python
# utils.py
import time
from typing import Callable


def wait_until(predicate: Callable[[], bool], timeout_s: float,
               poll_s: float = 0.02) -> float:
    """Return elapsed seconds once predicate is true; raise TimeoutError otherwise."""
    start = time.monotonic()
    while True:
        if predicate():
            return time.monotonic() - start
        if time.monotonic() - start > timeout_s:
            raise TimeoutError(f"Condition not met within {timeout_s} s")
        time.sleep(poll_s)
```

```python
# console_serial.py
import time
import serial  # pyserial
from hal import DutConsole


class SerialConsole(DutConsole):
    def __init__(self, port: str, baud: int = 115200):
        self._ser = serial.Serial(port, baud, timeout=0.05)

    def send(self, line: str) -> None:
        self._ser.write((line + "\n").encode())

    def read_until(self, token: str, timeout_s: float):
        buf = ""
        deadline = time.monotonic() + timeout_s
        while time.monotonic() < deadline:
            chunk = self._ser.read(256).decode(errors="replace")
            buf += chunk
            if token in buf:
                return buf
        return None

    def flush(self) -> None:
        self._ser.reset_input_buffer()
```

**Practices**

- Poll on a condition with a timeout instead of calling `sleep(5)`. This is faster when the system is fast and still robust when it is slow.
- Use `time.monotonic()` for intervals. Wall-clock time can jump.
- Capture the **full console log** for every test, and attach it to the report even when the test passes.

### Physical Stimulus and Independent Measurement

For robots and automation equipment, outcomes are physical, so verify them with reference sensors.

| Quantity | Independent reference | Typical check |
| --- | --- | --- |
| Joint position | External encoder, laser tracker, camera | Position accuracy and repeatability |
| Torque / force | Load cell, torque transducer | Torque limit, stall behavior |
| Current / power | Shunt with DMM or DAQ | Idle and peak current, brown-out behavior |
| Timing | Oscilloscope or logic analyzer on I/O lines | Reaction time to a trigger |
| Temperature | Thermocouple, thermal camera | Thermal rise under load |
| Vision output | Known targets, calibrated test charts | Detection accuracy |

If a test trusts only the DUT's own reported position, a miscalibrated encoder passes the test. An independent measurement exposes the discrepancy.

**Repeatability** of a positioning axis over $n$ trials to the same target is often summarized by the sample standard deviation:

$$s=\sqrt{\frac{1}{n-1}\sum_{i=1}^{n}\left(x_i-\bar{x}\right)^2}$$

and **accuracy** by the mean error relative to the commanded target $x_{ref}$:

$$e=\bar{x}-x_{ref}$$

Report both. A system can be repeatable but inaccurate (small $s$, large $e$), and the fixes differ (calibration versus mechanical or control improvements).

### Synchronization and Timing

Hardware tests often assert on **when** events happen. Several clocks exist: the host, each instrument, and the DUT. Their offsets and drifts add error to measured latencies.

For a reaction-time measurement from a stimulus event at host time $t_s$ to a response observed at host time $t_r$, the measured value includes observation delay:

$$t_{meas}=t_{true}+t_{obs}$$

where $t_{obs}$ includes polling interval, driver latency, and bus transport. A polling loop with period $T_p$ adds up to $T_p$ of quantization. When the requirement is tight relative to these effects:

- Use a **hardware trigger** (a digital line wired from the stimulus to the scope or logic analyzer) and measure on the instrument's time base.
- Use **hardware timestamps** from bus interfaces.
- Measure and subtract the rig's own latency using a loopback test.

A rule of thumb [Inference] is to keep measurement resolution at roughly one tenth of the tolerance being verified, which keeps timing quantization from consuming the margin.

### Measurement Uncertainty and Pass/Fail Decisions

A measured value is an estimate. For a requirement $L \le x \le U$ and a measurement with expanded uncertainty $U_m$ (for example, about 95% coverage), a result near a limit is ambiguous.

**Test uncertainty ratio (TUR):**

$$TUR=\frac{U-L}{2\,U_m}$$

A TUR of 4 or more is a widely cited calibration-industry guideline, though the required ratio depends on the standard and risk tolerance.

**Guard banding** tightens the acceptance window to reduce the risk of accepting a bad unit:

$$L+g \le x \le U-g,\qquad g = k\,u_m$$

where $u_m$ is the standard uncertainty and $k$ is a coverage factor, commonly 2 for about 95% coverage under a normality assumption. The right choice depends on whether false accepts or false rejects are costlier, and some standards prescribe specific decision rules.

**Process capability** for production-style testing of a measured parameter with mean $\mu$ and standard deviation $\sigma$ across units:

$$C_{pk}=\min\left(\frac{USL-\mu}{3\sigma},\;\frac{\mu-LSL}{3\sigma}\right)$$

A $C_{pk}$ near or above 1.33 is a common manufacturing target. This depends on the assumption that the data are roughly normal and the process is stable.

**Gauge repeatability and reproducibility (Gauge R&R)** studies quantify how much of the observed variation comes from the measurement system instead of the units. Run one before using a rig for acceptance decisions.

### Test Lifecycle

```mermaid
flowchart TD
    A["Reserve rig (lock)"] --> B["Rig self-test and calibration check"]
    B -->|fail| X["Mark rig faulty: infrastructure failure, stop"]
    B -->|pass| C["Flash DUT firmware and verify build ID"]
    C --> D["Power-cycle and wait for boot"]
    D --> E["Configure instruments and stimulus"]
    E --> F["Run test step with timeouts"]
    F --> G["Capture measurements, logs, traces"]
    G --> H{"Criteria met?"}
    H -->|yes| I["Record pass with metadata"]
    H -->|no| J{"Rig healthy?"}
    J -->|yes| K["Record product failure"]
    J -->|no| L["Record infrastructure failure"]
    I --> M["Return to safe state"]
    K --> M
    L --> M
    M --> N{"More tests?"}
    N -->|yes| D
    N -->|no| O["Publish report and release rig"]
```

### Test Framework Example

The following `pytest` project uses the HAL above. Environment variables select real or fake drivers. The `requirement` marker is a custom marker and must be registered in `pytest.ini`. Specific thresholds are illustrative.

```python
# conftest.py
import os
import pytest
from filelock import FileLock          # serialize access to one rig
from utils import wait_until

RIG_ID = os.environ.get("RIG_ID", "rig-01")


def pytest_configure(config):
    config.addinivalue_line("markers", "requirement(id): link test to a requirement")


@pytest.fixture(scope="session")
def rig_lock():
    # One session at a time per rig; the lock is released on exit.
    with FileLock(f"/var/lock/{RIG_ID}.lock", timeout=3600):
        yield


@pytest.fixture(scope="session")
def psu(rig_lock):
    if os.environ.get("USE_FAKES") == "1":
        from drivers_fake import FakePowerSupply
        dev = FakePowerSupply()
    else:
        from drivers_scpi import ScpiPowerSupply
        dev = ScpiPowerSupply(os.environ["PSU_RESOURCE"])
    dev.configure(volts=12.0, current_limit_a=2.0)
    yield dev
    dev.output(False)                    # always leave power off


@pytest.fixture(scope="session")
def console(rig_lock):
    from console_serial import SerialConsole
    return SerialConsole(os.environ["DUT_PORT"])


@pytest.fixture
def powered_dut(psu, console, record_property):
    console.flush()
    psu.output(True)
    banner = console.read_until("BOOT_OK", timeout_s=5.0)
    record_property("firmware_build", os.environ.get("FW_BUILD_ID", "unknown"))
    record_property("rig_id", RIG_ID)
    assert banner is not None, "DUT did not boot within 5 s"
    yield
    psu.output(False)                    # teardown runs even if the test failed
```

```python
# test_power_and_boot.py
import pytest
from utils import wait_until


@pytest.mark.requirement("REQ-PWR-004")
def test_idle_current_within_limits(powered_dut, psu):
    samples = [psu.measure_current_a() for _ in range(20)]
    mean_a = sum(samples) / len(samples)
    assert 0.05 <= mean_a <= 0.30, f"Idle current {mean_a:.3f} A out of range"


@pytest.mark.requirement("REQ-PWR-009")
@pytest.mark.parametrize("dip_v", [9.0, 8.0, 7.0])
def test_brownout_recovers(powered_dut, psu, console, dip_v):
    console.flush()
    psu.configure(volts=dip_v, current_limit_a=2.0)    # simulate a dip
    psu.configure(volts=12.0, current_limit_a=2.0)     # restore
    # Expect either continued operation or a clean reboot, never a hang.
    status = console.read_until("HEARTBEAT", timeout_s=5.0)
    assert status is not None, f"No heartbeat after dip to {dip_v} V"
```

**Output**

An illustrative (not measured) summary:

```plaintext
test_power_and_boot.py::test_idle_current_within_limits PASSED
test_power_and_boot.py::test_brownout_recovers[9.0]     PASSED
test_power_and_boot.py::test_brownout_recovers[8.0]     PASSED
test_power_and_boot.py::test_brownout_recovers[7.0]     FAILED
  AssertionError: No heartbeat after dip to 7.0 V
```

A failure like the last one should trigger a rig-health check before anyone blames the firmware: Was the supply actually at 7.0 V? Did the console remain connected? Capturing the supply's measured voltage with every such test makes the answer easy to find.

### Handling Flakiness and Statistical Confidence

Physical systems are noisy, so single runs can mislead in both directions.

**Classify before retrying.** Automatic retries hide real intermittent defects. A defensible policy is:

- Retry only failures classified as **infrastructure** (communication timeouts, instrument errors), and log each retry.
- Never silently retry a **product** assertion failure. Instead, rerun it as a deliberate repeated-trial test.

**Repeated-trial testing.** When a defect is intermittent, estimate its rate. If $n$ independent trials produce zero failures, the approximate one-sided 95% upper confidence bound on the failure probability is:

$$p_{upper}\approx\frac{3}{n}$$

This "rule of three" assumes independent, identically distributed trials. With $n=100$ clean runs, the failure rate could still be as high as about 3%. For $k$ observed failures in $n$ trials, use an exact binomial interval (such as Clopper-Pearson) rather than $k/n$ alone.

**Statistical assertions.** For noisy measurements, assert on distributions: mean within tolerance, and a high percentile (for example the 99th) of latency below a bound, instead of a single sample.

**Reproducibility records.** Log random seeds for any stimulus generation, plus temperature and supply voltage, since these commonly correlate with intermittent failures.

### Continuous Integration and Scheduling

Hardware rigs are shared, stateful resources. A CI system must serialize access, run on a machine physically attached to the rig, and keep artifacts. The GitHub Actions example below shows the shape. Syntax and runner setup vary by CI system and version.

```yaml
name: hardware-tests
on:
  push:
    branches: [main]
  schedule:
    - cron: "0 2 * * *"          # nightly long suite

concurrency:
  group: rig-01                   # one job per rig at a time
  cancel-in-progress: false       # never abort a job mid-test on hardware

jobs:
  smoke:
    runs-on: [self-hosted, linux, rig-01]
    timeout-minutes: 30
    steps:
      - uses: actions/checkout@v4
      - name: Install test dependencies
        run: python -m pip install -r requirements-test.txt
      - name: Rig self-test
        run: python tools/rig_selftest.py
      - name: Flash firmware
        run: ./tools/flash_dut.sh build/firmware.elf
      - name: Run smoke suite
        run: pytest tests/hw -m "smoke" --junitxml=reports/hw.xml
      - name: Upload artifacts
        if: always()
        uses: actions/upload-artifact@v4
        with:
          name: hw-results
          path: |
            reports/
            captures/
```

**Practices**

- Gate hardware jobs behind fast software-only tests so only promising builds consume rig time.
- Maintain a **smoke suite** (minutes) per commit and a **full regression** (hours) nightly.
- Cancel-in-progress is disabled for rig jobs because aborting mid-motion or mid-flash can leave hardware in an unsafe or bricked state.
- Run a **rig self-test** first. A failed self-test marks the rig unavailable and notifies maintainers instead of generating misleading product failures.
- Store with each result: firmware hash, test version, rig ID, instrument calibration dates, ambient conditions, and the full log.

### Rig Resource Management

- **Locking:** Use file locks, a database reservation, or the CI system's concurrency control. Handle stale locks with timeouts and explicit owner information.
- **Inventory:** Track which DUT serial numbers are on which rig, how many power cycles and flash cycles they have had, and when fixtures were last serviced.
- **Rig health monitoring:** Record periodic measurements of known references (a precision resistor, a known-good board). A drifting reference reading indicates instrument or fixture degradation before it corrupts results.
- **Remote recovery:** Where possible, provide remote power cycling, relay-controlled reset and boot-mode lines, and USB hub power control so a hung DUT does not require a site visit.

### Safety and Protection

Automated hardware moves, heats, and draws current without a person watching, so protection must not depend on test code.

- **Hardware e-stop** that removes power to actuators and loads regardless of software state.
- **Independent limits:** Current limits on supplies, torque and travel limits on motion stages, and thermal cutoffs that remain effective if the host crashes.
- **Watchdog:** If the host stops communicating, the rig transitions to a safe state (outputs off, motion stopped).
- **Fail-safe defaults** for relays and valves on loss of control power.
- **Guarded enclosures** or light curtains where moving parts or high energy are present, with interlocks that block automated runs when open.
- **Safe-state teardown** implemented in fixtures or `finally` blocks, tested by deliberately raising exceptions mid-test.
- **Operating limits for the DUT:** Prefer ramping stimuli (voltage, load, speed) and verifying each step against limits before proceeding.

Applicable safety standards depend on the equipment and jurisdiction, so consult the relevant requirements for the specific rig.

### Reporting and Traceability

- Link each test to requirement IDs and report coverage: requirements without tests, and tests without requirements.
- Produce machine-readable results (JUnit XML or JSON) plus human-readable summaries with plots of key measurements.
- Preserve raw captures (scope traces, bus logs, videos) for failed and borderline tests.
- Version everything that influences results: firmware, test code, drivers, instrument firmware, rig configuration, and calibration certificates.
- Record **inconclusive** results explicitly (rig fault, timeout in setup) so dashboards do not count them as passes or product failures.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Fixed `sleep` delays | Slow suites and intermittent failures | Poll on conditions with timeouts |
| Trusting DUT self-reported values only | Calibration errors go undetected | Add independent reference measurements |
| No instrument error-queue checks | Silent misconfiguration | Check errors after each configuration step |
| Blanket automatic retries | Intermittent product defects hidden | Retry only classified infrastructure faults |
| No guard bands near limits | False accepts or unstable pass/fail | Quantify uncertainty and set decision rules |
| Skipping rig self-tests | Rig faults reported as product bugs | Run self-tests and reference checks every session |
| Concurrent access to a rig | Corrupted runs, possible damage | Locks and CI concurrency groups |
| Teardown not guaranteed | Rig left powered or moving | Fixtures with `finally` and independent hardware limits |
| Uncontrolled environment | Temperature or supply effects mimic defects | Log ambient conditions and supply voltages |
| Test code coupled to one instrument model | Costly rewrites when hardware changes | HAL plus fake drivers |
| Worn fixtures and connectors | Rising contact resistance, flaky results | Count mating cycles, schedule replacement |

**Conclusion**

Test automation for physical hardware turns slow, manual bench work into repeatable, traceable regression testing, but only when the rig itself is engineered with the same care as the product. A layered architecture (tests, abstraction layer, drivers), condition-based synchronization, independent measurement, explicit uncertainty handling, strict separation of product and infrastructure failures, and hardware-level safety make results trustworthy. CI integration then lets teams run these tests continuously, even though the rigs are scarce and shared.

**Related Topics**

- Hardware-in-the-Loop test benches and plant simulation
- Fault injection and fault-handling time verification
- SCPI, VISA, and instrument driver design
- Measurement system analysis (Gauge R&R) and calibration management
- Statistical methods for flaky and intermittent failures
- Fixture design, bed-of-nails, and flying-probe testing
- ROS 2 `launch_testing` and integration testing for robot software
- Environmental, thermal, and endurance testing automation
- Test result databases, dashboards, and requirements traceability
- Remote rig management, device farms, and lab scheduling