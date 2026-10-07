## Test Automation for Industrial Protocols


### Overview

Test automation for industrial protocols means executing protocol tests, such as conformance, interoperability, performance, robustness, and regression tests, under software control, with repeatable stimulus, automatic observation, objective verdicts, and stored evidence. Industrial devices and networks are tested manually in many labs, but manual testing does not scale. A single device may support several protocols (for example Modbus/TCP, OPC UA, PROFINET, EtherNet/IP, CANopen), several firmware versions, and many configurations, and each release has to be retested.

**Key Points**

- Automation is an engineering system with architecture: test cases, protocol adapters, instruments, device-under-test (DUT) control, orchestration, and reporting.
- Tests run at several fidelity levels: **software-in-the-loop (SIL)** with a simulated device, **hardware-in-the-loop (HIL)** with a real DUT and simulated plant, and full physical setups. Each level trades speed against realism.
- Official certification tools (from protocol organizations) are often tied to GUIs and lab procedures. Automation mostly wraps them and adds in-house suites that prepare for certification.
- The hard part is determinism: timing, network state, device state, and lab hardware introduce flakiness that must be engineered out or measured.
- Evidence (logs, packet captures, versions, configuration, verdicts) must be retained and traceable to requirements to support certification.

### Why Automate

| Driver | Explanation |
| --- | --- |
| Regression | Every firmware change risks breaking protocol behavior that previously worked |
| Combinatorial scale | Devices, firmware versions, protocol options, and network settings multiply |
| Repeatability | Identical stimulus and timing eliminate operator variation |
| Long-running tests | Soak, robustness, and stress tests run for hours or days |
| Precise timing | Automated instruments measure and trigger at resolutions humans cannot |
| Evidence | Automated runs produce consistent, auditable records |
| Early feedback | Tests in the build pipeline find defects when they are cheapest to fix |

Manual testing remains useful for exploratory work, initial bring-up, and cases that need physical intervention that cannot be automated.

### Test Levels and Fidelity

| Level | DUT | Plant or peers | Typical use | Speed |
| --- | --- | --- | --- | --- |
| Unit | Protocol code library | None | Encoder and decoder, state machine logic | Seconds |
| SIL | Simulated device or stack compiled for the host | Simulated | Per-commit protocol behavior checks | Seconds to minutes |
| HIL | Real device | Simulated peers and I/O | Nightly regression, timing, robustness | Minutes to hours |
| System | Real device | Real machines or process | Acceptance, interoperability | Hours to days |

A **test pyramid** approach places most tests at the cheap, fast levels and reserves HIL and system time for what only real hardware can show (timing, electrical behavior, real-stack quirks).

### Test Types in a Protocol Context

| Type | Question answered | Automation notes |
| --- | --- | --- |
| Conformance | Does the device implement the specification correctly? | Table-driven cases mapped to specification clauses |
| Interoperability | Does it work with other vendors' devices? | Matrix of partner devices, scripted scenarios |
| Functional | Does the application behave correctly over the protocol? | Scenario scripts with expected process values |
| Timing and performance | Does it meet latency, jitter, and update-time limits? | Hardware timestamps, statistical pass criteria |
| Robustness | Does it survive malformed or excessive traffic? | Fuzzing, flood, and impairment tools, with a health monitor |
| Security | Does it resist attack? | Authentication, crypto, and stack tests |
| Regression | Did a change break existing behavior? | Full suites on every change, golden captures |
| Soak | Is it stable over long durations? | Unattended runs, resource telemetry |

### Framework Architecture

A maintainable framework separates concerns so that a new protocol or instrument can be added without rewriting test cases. (svg_diagram) shows a common layering.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" role="img">
<title>Protocol Test Automation Architecture (svg_diagram)</title>
<rect width="780" height="360" fill="#ffffff" />
<text x="390" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Protocol Test Automation Architecture (svg_diagram)</text>
<rect x="20" y="44" width="430" height="48" rx="6" fill="#f3e8fb" stroke="#6a1b9a" />
<text x="235" y="73" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Orchestration and CI: scheduling, rig allocation, retries, gating</text>
<rect x="20" y="104" width="430" height="48" rx="6" fill="#e8f1fb" stroke="#2b5d9b" />
<text x="235" y="133" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Test cases: pytest, Robot Framework, TTCN-3, scenario tables</text>
<rect x="20" y="164" width="430" height="48" rx="6" fill="#e9f7ec" stroke="#2e7d32" />
<text x="235" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Protocol adapters: Modbus, OPC UA, CANopen, EtherNet/IP, PROFINET, MQTT</text>
<rect x="20" y="224" width="430" height="48" rx="6" fill="#fff4d6" stroke="#b58900" />
<text x="235" y="253" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Instruments: capture, traffic generator, impairment, time reference</text>
<rect x="20" y="284" width="430" height="48" rx="6" fill="#fde8e8" stroke="#b71c1c" />
<text x="235" y="313" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">DUT control: power, reset, flashing, console, I/O simulation</text>
<rect x="540" y="44" width="220" height="48" rx="6" fill="#ffffff" stroke="#555555" />
<text x="650" y="73" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Requirements and specs</text>
<rect x="540" y="130" width="220" height="100" rx="8" fill="#e9f7ec" stroke="#2e7d32" />
<text x="650" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">DUT or Simulator</text>
<text x="650" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">SIL, HIL, or system level</text>
<rect x="540" y="270" width="220" height="62" rx="6" fill="#ffffff" stroke="#555555" />
<text x="650" y="296" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Reports and traceability</text>
<text x="650" y="314" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">verdicts, captures, versions</text>
<line x1="540" y1="68" x2="450" y2="128" stroke="#333333" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#b1)" />
<line x1="450" y1="188" x2="540" y2="170" stroke="#333333" stroke-width="2" marker-end="url(#b1)" />
<line x1="450" y1="248" x2="540" y2="200" stroke="#333333" stroke-width="2" marker-end="url(#b1)" />
<line x1="450" y1="308" x2="540" y2="215" stroke="#333333" stroke-width="2" marker-end="url(#b1)" />
<line x1="450" y1="75" x2="650" y2="270" stroke="#555555" stroke-width="1" stroke-dasharray="3,3" />
<line x1="650" y1="230" x2="650" y2="270" stroke="#333333" stroke-width="1.5" marker-end="url(#b1)" />
</svg>

#### Layer Responsibilities

- **Orchestration:** schedules runs, allocates rigs (a physical test bench is a shared resource), triggers on commits and nightly timers, retries infrastructure failures, and gates releases on results.
- **Test cases:** describe stimulus, expected response, and tolerances in a readable form. They should not contain protocol byte details or instrument commands.
- **Protocol adapters:** wrap libraries and raw-frame builders behind stable interfaces such as `read_register()` or `send_sdo_read()`, so a test case does not depend on a library version.
- **Instruments:** packet capture with hardware timestamps, traffic generators, impairment devices, and a time reference. These are described in a hardware abstraction layer.
- **DUT control:** programmable power switching, reset lines, firmware flashing, serial console capture, and simulated field I/O, so the framework can recover a hung device automatically.
- **Reporting:** machine-readable results, linked artifacts, and requirement traceability.

### Test Case Design Approaches

| Approach | Description | Strength | Limitation |
| --- | --- | --- | --- |
| Scripted (imperative) | Python or similar code drives each test | Flexible, easy to start | Can become unstructured |
| Table-driven | Inputs and expected outputs in tables | Excellent for conformance clauses and error codes | Needs a good runner |
| Keyword-driven | Test steps use named keywords (Robot Framework style) | Readable by non-programmers | Keyword library upkeep |
| Behavior-driven (Gherkin) | Given/When/Then scenarios | Shared understanding with domain experts | Overhead for low-level tests |
| Model-based | Test cases generated from a state machine or protocol model | Systematic state and transition coverage | Requires an accurate model |
| Property-based | Random inputs checked against invariants (for example encode then decode returns the original) | Finds edge cases | Needs well-defined properties |
| TTCN-3 | Standardized test language (ETSI) for protocol conformance testing | Strong in telecommunications conformance | Smaller community in industrial automation [Inference] |

#### Parameter Space and Pairwise Reduction

If a configuration has $k$ parameters with $v_i$ values each, exhaustive combination testing needs:

$$N_{full} = \prod_{i=1}^{k} v_i$$

Five parameters with four values each give $4^5 = 1024$ combinations. **Pairwise (all-pairs) testing** covers every pair of parameter values at least once, usually with a small fraction of the cases (on the order of 16 to 30 for this example, depending on the generator) [Inference]. It is effective when most defects involve interactions of two parameters, but it does not guarantee finding defects that need three or more specific values at once.

### Practical Examples

The examples use Python. Library APIs change between versions, so confirm names against the installed version.

#### A Raw Modbus/TCP Helper

A raw frame helper avoids dependence on a client library's validation, which matters when testing how a device handles illegal requests.

```python
import socket, struct, time

def recv_exact(sock, n):
    buf = b""
    while len(buf) < n:
        chunk = sock.recv(n - len(buf))
        if not chunk:
            raise ConnectionError("connection closed")
        buf += chunk
    return buf

def modbus_txn(sock, tid, unit, fc, payload=b""):
    """Send one Modbus/TCP request and return (tid, pid, length, unit, body)."""
    pdu = struct.pack(">B", fc) + payload
    adu = struct.pack(">HHHB", tid, 0, len(pdu) + 1, unit) + pdu
    sock.sendall(adu)
    hdr = recv_exact(sock, 7)
    r_tid, r_pid, r_len, r_unit = struct.unpack(">HHHB", hdr)
    body = recv_exact(sock, r_len - 1)
    return r_tid, r_pid, r_len, r_unit, body
```

#### Table-Driven Conformance Tests with pytest

```python
# conftest.py
import socket, pytest

DUT_HOST, DUT_PORT = "192.168.10.50", 502

@pytest.fixture
def sock():
    s = socket.create_connection((DUT_HOST, DUT_PORT), timeout=1.0)
    yield s
    s.close()
```

```python
# test_modbus_conformance.py
import struct, time, pytest
from helpers import modbus_txn

def test_read_holding_valid(sock):
    tid, pid, ln, unit, body = modbus_txn(sock, 1, 1, 0x03, struct.pack(">HH", 0, 4))
    assert (tid, pid, unit) == (1, 0, 1)         # header echoed correctly
    assert body[0] == 0x03                       # normal response function code
    assert body[1] == 8 and len(body) == 2 + 8   # byte count = 2 * quantity

@pytest.mark.parametrize("addr,qty,exc", [
    (0xFFF0, 0x0020, 0x02),   # address range beyond the register map (assumes map ends below 0xFFF0)
    (0x0000, 126,    0x03),   # quantity above the protocol maximum of 125
    (0x0000, 0,      0x03),   # quantity of zero
])
def test_read_holding_exceptions(sock, addr, qty, exc):
    tid, pid, ln, unit, body = modbus_txn(sock, 7, 1, 0x03, struct.pack(">HH", addr, qty))
    assert tid == 7 and pid == 0
    assert body[0] == 0x83 and body[1] == exc    # exception: FC | 0x80, exception code

def test_unsupported_function(sock):
    tid, pid, ln, unit, body = modbus_txn(sock, 9, 1, 0x09)
    assert body[0] == 0x89 and body[1] == 0x01   # illegal function

def test_response_time_p99(sock):
    lat = []
    for i in range(1000):
        t0 = time.perf_counter_ns()
        modbus_txn(sock, i & 0xFFFF, 1, 0x03, struct.pack(">HH", 0, 1))
        lat.append(time.perf_counter_ns() - t0)
    lat.sort()
    assert lat[int(0.99 * len(lat)) - 1] < 50_000_000   # p99 below 50 ms
```

**Output** (illustrative):



```
test_modbus_conformance.py::test_read_holding_valid PASSED
test_modbus_conformance.py::test_read_holding_exceptions[65520-32-2] PASSED
test_modbus_conformance.py::test_read_holding_exceptions[0-126-3] PASSED
test_modbus_conformance.py::test_read_holding_exceptions[0-0-3] PASSED
test_modbus_conformance.py::test_unsupported_function PASSED
test_modbus_conformance.py::test_response_time_p99 PASSED
```

The response-time test measures time at the host, which includes the host operating system and network stack. For a rigorous timing verdict, use hardware-timestamped capture, as in the real-time test methods for industrial networks.

#### Property-Based Test of a Frame Codec

Property-based testing generates many random inputs and checks an invariant. Here the invariant is that building and parsing a frame returns the original fields.

```python
import struct
from hypothesis import given, strategies as st

def build_adu(tid, unit, fc, payload):
    pdu = bytes([fc]) + payload
    return struct.pack(">HHHB", tid, 0, len(pdu) + 1, unit) + pdu

def parse_adu(adu):
    tid, pid, length, unit = struct.unpack(">HHHB", adu[:7])
    assert pid == 0 and length == len(adu) - 6
    return tid, unit, adu[7], adu[8:]

@given(tid=st.integers(0, 0xFFFF), unit=st.integers(0, 247),
       fc=st.integers(1, 127), payload=st.binary(max_size=252))
def test_adu_roundtrip(tid, unit, fc, payload):
    assert parse_adu(build_adu(tid, unit, fc, payload)) == (tid, unit, fc, payload)
```

#### OPC UA Subscription Test with asyncua

This test checks that a data change reaches a subscriber after a write. It needs the `pytest-asyncio` plugin, and the node identifier is a placeholder.

```python
import asyncio, pytest
from asyncua import Client, ua

URL = "opc.tcp://192.168.10.60:4840"
NODE_ID = "ns=2;s=Setpoint"

class Handler:
    def __init__(self):
        self.q = asyncio.Queue()
    def datachange_notification(self, node, val, data):
        self.q.put_nowait(val)

@pytest.mark.asyncio
async def test_subscription_delivers_change():
    async with Client(URL) as client:
        node = client.get_node(NODE_ID)
        h = Handler()
        sub = await client.create_subscription(100, h)   # 100 ms publishing interval
        await sub.subscribe_data_change(node)
        await node.write_value(ua.Variant(42.0, ua.VariantType.Double))
        async def wait_for_value():
            while True:
                if await h.q.get() == 42.0:
                    return
        await asyncio.wait_for(wait_for_value(), timeout=2.0)
```

#### CANopen SDO Test on SocketCAN with python-can

A virtual CAN interface allows the same test to run against a simulated node without hardware.

```bash
sudo modprobe vcan
sudo ip link add dev vcan0 type vcan
sudo ip link set up vcan0
```

```python
import can, time

def sdo_read(bus, node, index, sub, timeout=1.0):
    req = can.Message(arbitration_id=0x600 + node, is_extended_id=False,
                      data=[0x40, index & 0xFF, index >> 8, sub, 0, 0, 0, 0])
    bus.send(req)
    deadline = time.monotonic() + timeout
    while (remaining := deadline - time.monotonic()) > 0:
        msg = bus.recv(timeout=remaining)
        if msg and msg.arbitration_id == 0x580 + node:
            return bytes(msg.data)
    return None

def test_device_type_object():
    with can.Bus(interface="socketcan", channel="vcan0") as bus:
        resp = sdo_read(bus, node=1, index=0x1000, sub=0)
        assert resp is not None
        assert resp[0] == 0x43                     # expedited upload, 4 bytes
        assert resp[1:4] == bytes([0x00, 0x10, 0x00])  # echoed index and subindex

def test_missing_object_aborts():
    with can.Bus(interface="socketcan", channel="vcan0") as bus:
        resp = sdo_read(bus, node=1, index=0x5FFF, sub=0)
        assert resp is not None and resp[0] == 0x80          # SDO abort
        assert resp[4:8] == bytes([0x00, 0x00, 0x02, 0x06])  # abort code 0x06020000
```

Older python-can versions use `bustype=` instead of `interface=`. The abort code 0x06020000 means the object does not exist in the object dictionary. Expected values depend on the DUT's object dictionary.

#### Keyword-Driven Test with Robot Framework

```robotframework
*** Settings ***
Library    ModbusKeywords.py    host=192.168.10.50

*** Test Cases ***
Read Holding Register Returns Setpoint
    Write Holding Register    10    1234
    ${value}=    Read Holding Register    10
    Should Be Equal As Integers    ${value}    1234

Illegal Address Returns Exception
    ${code}=    Read Holding Exception Code    65520    32
    Should Be Equal As Integers    ${code}    2
```

The `ModbusKeywords.py` library exposes Python functions as keywords. Robot Framework suits teams where test authors are domain engineers rather than programmers.

#### Automated Network Impairment

Linux traffic control can emulate delay, loss, duplication, and reordering between the test host and the DUT. Parameters apply to egress traffic of the interface, and the effect depends on the kernel and driver, so confirm with a capture.

```bash
# Apply impairment for a test, then remove it
tc qdisc add dev eth1 root netem delay 20ms 5ms loss 1% duplicate 0.5%
# ... run the test ...
tc qdisc del dev eth1 root
```

Wrap these commands in a fixture that always removes the impairment, even when a test fails.

```python
import subprocess, contextlib

@contextlib.contextmanager
def impairment(dev, spec):
    subprocess.run(["tc", "qdisc", "add", "dev", dev, "root", "netem", *spec.split()], check=True)
    try:
        yield
    finally:
        subprocess.run(["tc", "qdisc", "del", "dev", dev, "root"], check=False)
```

#### Analyzing Captures Automatically

A packet capture taken during the test can be checked by a script after the run:

```bash
tshark -r run_0421.pcapng -Y "modbus.exception_code" \
       -T fields -e frame.time_epoch -e modbus.func_code -e modbus.exception_code
```

The test then compares the extracted fields with expectations, for example confirming that every illegal request produced exactly one exception response. Field names can differ between Wireshark versions.

### Protocol-Specific Tooling Landscape

| Protocol | Common open or commercial building blocks | Official conformance tooling |
| --- | --- | --- |
| Modbus | pymodbus, libmodbus | Modbus organization test specifications |
| OPC UA | asyncua, open62541, .NET Standard stack | OPC Foundation Compliance Test Tool (CTT) |
| CANopen and CAN | python-can, canopen, SocketCAN | CiA conformance test definitions |
| EtherNet/IP and CIP | cpppo, pycomm3, OpENer | ODVA conformance test |
| PROFINET | p-net (open source device stack), Wireshark dissectors | PI test labs and certified test tools |
| EtherCAT | SOEM, IgH EtherCAT Master | EtherCAT Technology Group Conformance Test Tool |
| MQTT and Sparkplug | paho-mqtt, Eclipse tools | Eclipse Sparkplug TCK |
| IEC 61850 | libiec61850 | Test procedures in IEC 61850-10 |
| BACnet | BACpypes | BACnet Testing Laboratories procedures |
| DNP3 | opendnp3 | DNP Users Group conformance procedures |
| Packet-level | Scapy, tcpreplay, Wireshark and tshark, linuxptp | Not applicable |

Official conformance tools are often GUI-driven and designed for a certification lab workflow. Some offer scripting or batch interfaces and others do not, so check the tool documentation [Inference]. A practical pattern is to automate **pre-certification suites** in-house with open libraries, then run the official tool for the formal result.

### DUT Control and Lab Infrastructure

An unattended test rig needs automated control of the physical world:

- **Power:** a switchable power distribution unit or relay board, controlled over SNMP, HTTP, or a serial protocol.
- **Reset and boot mode:** controllable GPIO lines or a debug probe.
- **Firmware flashing:** a scripted flasher (vendor tool, JTAG, or bootloader) with verification of the installed version.
- **Console capture:** serial output logged for every run to explain crashes.
- **Simulated field I/O:** programmable signal sources or I/O simulators so the DUT sees a defined plant.
- **Resource management:** a lab-control framework such as labgrid allocates boards and rigs to jobs [Inference: capabilities differ by version and setup].
- **Time reference:** a PTP grandmaster or GNSS-disciplined clock where timing tests need a common time base.

A well-behaved rig always returns to a known state before each test: power-cycle, flash the target version, load the baseline configuration, and verify with a health check.

### Continuous Integration Pipeline

```mermaid
flowchart TD
    A[Commit or merge request] --> B[Static checks and unit tests]
    B --> C[SIL tests against simulated DUT]
    C --> D{SIL gate passed?}
    D -- No --> X[Fail fast and notify]
    D -- Yes --> E[Build firmware image]
    E --> F[HIL smoke tests on rig]
    F --> G{Smoke gate passed?}
    G -- No --> X
    G -- Yes --> H[Nightly full regression: conformance, timing, robustness]
    H --> I[Weekly soak and interoperability matrix]
    I --> J[Collect reports, captures, versions]
    J --> K[Traceability matrix and evidence pack]
    K --> L[Release decision or certification submission]
```

An example GitLab CI configuration for the same flow (illustrative, adapt to the CI system in use):

```yaml
stages: [lint, unit, sil, hil, report]

sil:
  stage: sil
  script:
    - docker compose -f sim/docker-compose.yml up -d
    - pytest tests/sil --junitxml=reports/sil.xml
  artifacts:
    when: always
    paths: [reports/]

hil:
  stage: hil
  tags: [hil-rig-01]
  resource_group: hil-rig-01        # one job at a time per physical rig
  script:
    - python tools/flash_dut.py --fw "$FW_IMAGE"
    - CAPTURE_DIR=captures pytest tests/hil --junitxml=reports/hil.xml
  artifacts:
    when: always
    paths: [reports/, captures/]
  rules:
    - if: '$CI_COMMIT_BRANCH == "main" || $CI_PIPELINE_SOURCE == "schedule"'
```

Practical points:

- Use **resource locking** so two jobs never share a rig.
- Keep **per-commit** tests short, and push long soak and robustness runs to nightly or weekly schedules.
- Always upload artifacts (captures, logs, console output) **even on failure**.
- Pin versions of test libraries, because a library upgrade can change results.

### Determinism, Flakiness, and Statistics

#### Sources of Flakiness

- Timing sensitivity from host scheduling, GC pauses, and shared network load.
- DUT state left over from earlier tests (open connections, stale configuration).
- Infrastructure faults: cable, power, instrument, or license server problems.
- Clock differences between instruments.
- Dependence on external networks or services.

#### Flakiness Compounds

If each test independently fails spuriously with probability $f$, a suite of $N$ tests passes cleanly with probability:

$$P_{all\,pass} = (1 - f)^{N}$$

With $f = 0.001$ and $N = 1000$, $P_{all\,pass} \approx 0.37$, so about two thirds of the runs show at least one false failure. Reducing flakiness matters more as the suite grows.

#### Countermeasures

- Reset the DUT and network state before every test (or test group).
- Replace fixed sleeps with **condition polling** that waits for an observable state with a timeout.
- Separate **infrastructure failures** from **product failures** in the result, and retry only the former automatically.
- Track a flake rate per test and quarantine unstable tests so they do not block the pipeline, with a ticket to fix them.
- Use hardware timestamps and a shared time base for timing assertions.

#### Statistical Pass Criteria

For probabilistic requirements (for example a deadline-miss probability), a verdict needs enough samples. With zero observed failures in $n$ trials, the miss probability is at most $p$ with confidence $c$ when:

$$n \ge \frac{\ln(1-c)}{\ln(1-p)}$$

For $c = 0.95$ and $p = 10^{-4}$ this gives about 30,000 trials. A single observed failure changes the evidence, so the test should report counts and a confidence statement rather than only a pass flag.

### Coverage, Traceability, and Evidence

- **Requirement traceability:** each test case carries a requirement or specification clause identifier, and the report maps clause to result.
- **Specification coverage:** the share of specification clauses with at least one test.
- **State and transition coverage:** the share of protocol states and transitions exercised, which model-based tools can measure.
- **Negative coverage:** malformed input, illegal values, timeouts, and out-of-order messages, as well as normal cases.
- **Code coverage** on the DUT or simulator in SIL runs, where available.
- **Evidence pack** for each run: DUT hardware and firmware version, configuration, tool versions, test case versions, raw logs, packet captures, timing data, verdicts, and the date and operator or pipeline identifier.

Results should be stored in a standard form (for example JUnit XML for pass/fail and a structured format for measurements) and retained for the period required by the certification or quality process.

### Test Data and Golden Captures

- **Golden captures:** recorded exchanges with a known-good device can be replayed or compared against new runs. Replay tools may not reproduce original timing, and a replay does not react to the DUT's responses, so use replay for parsing and dissector checks rather than for stateful behavior.
- **Simulators:** a scripted simulated peer (server, controller, or device) allows reactive tests that replay cannot do.
- **Configuration as code:** device configuration, network settings, and test parameters stay in version control alongside the tests.

### Common Pitfalls

- **Tests that encode byte-level details everywhere.** Put protocol details in adapters, so a specification update changes one place.
- **Relying only on library clients.** They may validate or normalize requests and hide how a device handles illegal input.
- **No DUT recovery path.** A hung device stops the whole unattended run.
- **Sleeping instead of polling.** Fixed delays make tests slow and still flaky.
- **Mixed infrastructure and product failures** in the same verdict.
- **Unpinned tool versions,** which change behavior silently.
- **Ignoring timing measurement uncertainty,** such as host timestamps for microsecond requirements.
- **Treating the official certification tool as a substitute for regression testing.** It runs rarely and cannot cover every build.
- **Missing evidence retention,** which makes a good result unusable for certification.

**Conclusion**

Test automation for industrial protocols combines a layered framework, a ladder of test fidelity from simulation to physical rigs, reliable DUT and instrument control, and a pipeline that turns results into traceable evidence. Its value depends on controlling nondeterminism, separating protocol detail from test intent, and keeping the automated suites aligned with the specifications and official conformance procedures that certification ultimately uses.

**Related Topics**

- Hardware-in-the-loop and software-in-the-loop simulation for industrial devices
- Model-based testing and protocol state machine modeling
- TTCN-3 and standardized conformance test languages
- Official conformance tools (OPC UA CTT, ETG CTT, ODVA and PI test procedures)
- Packet capture, hardware timestamping, and automated timing analysis
- Network impairment emulation and fault injection frameworks
- Fuzzing and robustness test automation for industrial protocols
- Test rig management, labgrid, and unattended lab operation
- Requirements traceability and evidence management for certification
- Flaky test management and statistical test verdicts