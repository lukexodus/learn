## Conformance Test Concepts


### 1. Overview

**Conformance testing** is the process of checking whether an implementation of a specification (a protocol stack, a device, or a software component) behaves as the specification requires. It answers the question: "Does this product do what the standard says it must do, and nothing the standard forbids?"

It is one part of a wider verification landscape:

| Activity | Question answered | Reference |
| --- | --- | --- |
| Conformance testing | Does the implementation meet the specification's requirements? | Specification and its conformance clause |
| Interoperability testing | Do two or more implementations work together to achieve a function? | Use cases and profiles |
| Performance testing | Does it meet quantitative limits (latency, throughput, cycle accuracy)? | Performance requirements |
| Robustness / negative testing | Does it tolerate malformed or unexpected input safely? | Error-handling requirements |
| Security testing | Does it resist defined threats? | Security requirements (for example, IEC 62443-4-2 component requirements) |
| Validation | Does the product meet user needs in its real application? | Requirements of the plant or machine |
| Certification | Has an authorized third party attested to a defined conformance result? | Certification scheme rules |
| Compliance (regulatory) | Does it satisfy legal requirements (EMC, safety directives)? | Regulations |

**Key Points**

- Conformance testing is **black-box**: the tester stimulates and observes the externally visible behavior of the implementation, not its internal code.
- A conformance test result is only meaningful relative to a **specific version** of the specification, a **specific version** of the test suite, and a **specific declared configuration** of the implementation.
- Passing conformance tests increases confidence in interoperability but does not guarantee it, because specifications contain options, ambiguities, and combinations that tests cannot exhaustively cover.
- Conformance programs in industrial networking are typically operated by the technology's governing organization (for example, a user organization or consortium) through approved test labs.

### 2. Why Conformance Testing Matters in Industrial Networks

- **Multi-vendor plants:** Controllers, drives, I/O modules, and gateways from different vendors must exchange data cyclically and acyclically with predictable behavior.
- **Scalability of verification:** If $N$ implementations must interoperate, exhaustive pairwise interoperability testing requires $\binom{N}{2} = N(N-1)/2$ combinations. Testing each against a common reference test suite requires $N$ campaigns. For $N = 20$ implementations, pairwise testing needs 190 combinations versus 20 conformance campaigns.
- **Long product lifecycles:** Field devices stay in service for decades, and replacement parts from another vendor must behave identically at the protocol level.
- **Safety and availability:** A device that mishandles a malformed frame, a connection abort, or a timeout can stall a production line or create a hazardous state.
- **Procurement:** Certificates and declarations of conformity give buyers objective evidence.

### 3. Core Concepts and Vocabulary

The foundational methodology is defined by the multi-part standard **ISO/IEC 9646** (Conformance Testing Methodology and Framework), originally developed for OSI protocols and later adopted widely, including in the TTCN-3 language family. The following terms are used across industrial test programs, sometimes under different names.

| Term | Meaning |
| --- | --- |
| IUT (Implementation Under Test) | The specific implementation of the protocol or function being tested |
| SUT (System Under Test) | The system containing the IUT (for example, the whole device, including hardware and firmware) |
| Specification / base standard | The document defining the required behavior |
| Conformance requirement | A statement in the specification that the implementation must satisfy |
| Conformance clause | The part of the specification that states what claiming conformance means (mandatory, optional, conditional features) |
| PICS (Protocol Implementation Conformance Statement) | The vendor's declaration of which capabilities and options the implementation supports |
| PIXIT (Protocol Implementation eXtra Information for Testing) | Additional information needed to run tests (addresses, timers, parameter values, configuration, how to trigger events) |
| Static conformance review | Checking that the PICS is consistent with the specification's mandatory and conditional rules |
| Dynamic conformance | Behavioral testing of the running implementation |
| Test purpose | A short description of what a test is meant to verify, tied to a requirement |
| Abstract Test Suite (ATS) | Implementation-independent set of test cases (often in TTCN-3, tables, or structured text) |
| Executable Test Suite (ETS) | The ATS realized for a concrete tool and hardware |
| Test case | A procedure with stimuli, expected responses, and verdict assignment |
| PCO (Point of Control and Observation) | An interface where the tester sends stimuli and observes responses |
| ASP / PDU | Abstract Service Primitive (interaction at a service boundary) / Protocol Data Unit (message on the wire) |
| Lower tester / Upper tester | Tester part acting at the lower interface (peer-protocol side) / at the upper interface (service user side) |
| Preamble / body / postamble | Steps that bring the IUT to the required state / the checks / steps that return it to a known state |
| Verdict | The result assigned to a test case |

**Verdicts.** The common verdict set is **pass**, **fail**, and **inconclusive**. In TTCN-3, the ordered verdict set is `none < pass < inconc < fail < error`, and a verdict can only be made worse, never better, during a test case (so a later `pass` cannot hide an earlier `fail`). `error` is set by the test system itself to indicate a test-environment problem.

- **Pass:** Observed behavior matches the expected behavior and the test purpose was achieved.
- **Fail:** Observed behavior violates a requirement.
- **Inconclusive:** The test purpose could not be evaluated (for example, a preamble failed, or the IUT was in an unexpected but not necessarily non-conforming state).

### 4. Test Architecture

The figure shows the standard abstract test architecture: a test system with a lower tester at the network side, an optional upper tester at the service interface, and coordination between them.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 440" width="100%" role="img">
<rect x="0" y="0" width="900" height="440" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">Conformance Test Architecture (svg_diagram)</text>
<rect x="30" y="50" width="330" height="340" rx="8" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="2" />
<text x="195" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Test System</text>
<rect x="60" y="90" width="270" height="40" rx="5" fill="#ffffff" stroke="#3b5bdb" />
<text x="195" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Test Control, Verdicts, Logging</text>
<rect x="60" y="150" width="270" height="50" rx="5" fill="#ffffff" stroke="#3b5bdb" />
<text x="195" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Upper Tester (UT)</text>
<line x1="195" y1="200" x2="195" y2="300" stroke="#3b5bdb" stroke-width="2" stroke-dasharray="6,4" />
<text x="205" y="250" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Test coordination</text>
<text x="205" y="266" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">procedures</text>
<rect x="60" y="300" width="270" height="50" rx="5" fill="#ffffff" stroke="#3b5bdb" />
<text x="195" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Lower Tester (LT)</text>
<rect x="540" y="50" width="330" height="340" rx="8" fill="#ebfbee" stroke="#2f9e44" stroke-width="2" />
<text x="705" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">System Under Test (SUT)</text>
<rect x="570" y="150" width="270" height="200" rx="5" fill="#ffffff" stroke="#2f9e44" />
<text x="705" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Implementation Under Test (IUT)</text>
<text x="705" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Described by PICS and PIXIT</text>
<text x="705" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Behavior observed, not inspected</text>
<line x1="330" y1="175" x2="570" y2="175" stroke="#e8590c" stroke-width="2" />
<text x="450" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">PCO-U (ASPs)</text>
<rect x="375" y="300" width="150" height="50" rx="5" fill="#fff9db" stroke="#f08c00" />
<text x="450" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Underlying service</text>
<text x="450" y="338" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">provider (network)</text>
<line x1="330" y1="325" x2="375" y2="325" stroke="#e8590c" stroke-width="2" />
<line x1="525" y1="325" x2="570" y2="325" stroke="#e8590c" stroke-width="2" />
<text x="450" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">PCO-L (PDUs on the wire)</text>

<text x="450" y="420" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#1a1a1a`">PCO = Point of Control and Observation; ASP = Abstract Service Primitive; PDU = Protocol Data Unit</text>

</svg>

**Common test method variants**

| Method | Description | Typical industrial use |
| --- | --- | --- |
| Local | Test system directly attached at the IUT's interfaces | Lab test of a stack with an accessible API |
| Distributed | Upper tester located in the SUT, lower tester on the network, coordinated | Devices that offer a service interface and a network interface |
| Coordinated | Standardized test coordination protocol between testers | Multi-party or remote test setups |
| Remote (single-layer) | Only the lower tester; no access to the upper interface | Embedded devices (most field devices): stimulate through the network, observe through the network |

Many field devices expose only the network interface, so industrial conformance suites commonly use the **remote method** with extra PIXIT information describing how to configure the device and how to trigger device-side events (for example, a local input change or a reset button).

### 5. Conformance Requirements and Static Review

#### 5.1 Requirement classes

A specification typically classifies features:

| Status | Meaning |
| --- | --- |
| Mandatory (M) | Must be implemented |
| Optional (O) | May be implemented; if implemented, must behave as specified |
| Conditional (C) | Mandatory or optional depending on another feature |
| Prohibited (X) | Must not be implemented |
| Out of scope (I) | Not covered by the specification |

#### 5.2 PICS example

The following is an illustrative PICS fragment for a hypothetical device implementing a request/response fieldbus service. It is not taken from any specific standard.

| Item | Feature | Reference | Status | Supported (Y/N) |
| --- | --- | --- | --- | --- |
| F1 | Read input registers service | Clause 6.3 | M | Y |
| F2 | Write multiple registers service | Clause 6.5 | O | Y |
| F3 | Exception response for illegal data value | Clause 7.2 | M | Y |
| F4 | Broadcast request handling | Clause 6.9 | O | N |
| F5 | Connection timeout configurable | Clause 8.1 | C(F2: M) | Y |

**Static conformance review** checks, for example, that every mandatory item is marked supported, that conditional items follow their conditions, and that no prohibited item is claimed. Inconsistent PICS entries are a frequent cause of failed submissions before any test is run.

#### 5.3 PIXIT example items

- IP address, subnet, and VLAN of the device under test
- Device identification data (vendor ID, device type, revision)
- Default configuration parameters and how to restore them
- Maximum number of simultaneous connections
- Timer values declared by the vendor (for example, watchdog or inactivity timeouts)
- How to create a specific input event or a specific error condition
- Whether power cycling, reset, or firmware reload is permitted in the test lab

### 6. Types of Conformance Tests

| Category | Purpose | Example |
| --- | --- | --- |
| Capability tests | Check that declared capabilities exist and match the PICS | Device answers identification and supports all mandatory services |
| Valid behavior tests | Check correct responses to valid requests in all required states | Cyclic data exchange with a valid configuration |
| Invalid behavior tests | Check correct handling of syntactically or semantically invalid input | Reserved field values, out-of-range parameters, wrong checksums |
| Inopportune behavior tests | Check handling of valid messages at the wrong time | Data frame before connection establishment |
| Timing tests | Check timers and time-dependent behavior | Timeout, retry count, response time, cycle accuracy |
| State-machine tests | Check transitions among protocol states | Establish, run, fault, recover, close |
| Robustness / stress tests | Check stability under load and abnormal input | Frame floods, malformed frames, rapid reconnects |
| Physical / electrical layer tests | Check signal levels, timing, and tolerance (PHY, cabling, connectors) | Ethernet PHY compliance, bus line levels |
| EMC and environmental tests | Check immunity and emission behavior | Regulatory-driven; separate from protocol conformance |
| Security conformance tests | Check security properties of the component | Authentication enforcement, certificate handling [scheme-dependent] |
| Regression tests | Re-run after a change | Firmware update with a protocol stack revision |

### 7. Deriving a Test Suite

The following flow shows the typical methodology from specification to executable tests.

```mermaid
flowchart TD
    A["Base specification"] --> B["Extract conformance requirements"]
    B --> C["Assign requirement IDs and status M/O/C"]
    C --> D["Define test purposes"]
    D --> E["Design Abstract Test Suite"]
    E --> F["Validate test suite against reference implementations"]
    F --> G["Realize Executable Test Suite for tool and hardware"]
    G --> H["Execute campaign against IUT using PICS and PIXIT"]
    H --> I["Analyze logs and assign verdicts"]
    I --> J["Produce conformance test report"]
    J --> K{"All required tests pass?"}
    K -->|"Yes"| L["Eligible for certification or declaration"]
    K -->|"No"| M["Vendor corrects IUT, retest affected cases"]
    M --> H
```

#### 7.1 Traceability

Each test case should map to one or more requirement IDs, and each requirement should be covered by at least one test case (or be explicitly marked as untestable by black-box means). A traceability matrix supports this:

| Requirement ID | Text (summary) | Status | Test case(s) | Result |
| --- | --- | --- | --- | --- |
| REQ-0312 | Reject quantity above maximum with exception code 3 | M | TC_RD_005, TC_RD_006 | Pass |
| REQ-0418 | Close connection after inactivity timeout | M | TC_CN_012 | Pass |
| REQ-0501 | Support broadcast | O | TC_BC_001 | Not applicable (PICS: N) |

Requirement coverage can be expressed as:

$$C_{req} = \frac{N_{covered}}{N_{testable}} \times 100\%$$

where $N_{covered}$ is the number of testable requirements with at least one test case and $N_{testable}$ is the number of requirements that can be verified through the available PCOs.

#### 7.2 Finite-state-machine based test generation

Protocols with clearly defined states can be modeled as a finite-state machine (FSM) with a state set $S$ ($|S| = n$), an input alphabet $\Sigma$, and an output function. Systematic methods generate test sequences with fault-detection guarantees under stated assumptions:

- **Transition tour:** One sequence that traverses every transition at least once. It is short but does not guarantee detection of all output or transfer faults.
- **W-method:** Builds a test set from a transition cover $P$, a characterization set $W$ (input sequences that distinguish all states), and a set $Z$ of middle sequences. For an implementation assumed to have at most $m$ states:

$$T = P \cdot Z \cdot W, \qquad Z = \bigcup_{i=0}^{m-n} \Sigma^{i}$$

The test length grows exponentially with $m - n$, the assumed number of extra states in the implementation, which is why practical suites rely on additional assumptions or on partial methods (such as Wp or UIO-based sequences).

- **Distinguishing and UIO sequences:** Verify that the IUT is in the intended state after a transition by applying a sequence that uniquely identifies that state.

The practical value of FSM methods in industrial test suites is systematic coverage of connection and device state machines (for example, offline, configured, running, fault).

### 8. Writing Test Cases

#### 8.1 TTCN-3 example

TTCN-3 (Testing and Test Control Notation, standardized by ETSI and ITU-T) is a language for specifying and executing conformance tests. The example below checks that a request/response device rejects an invalid register quantity with an exception. The message structure is abstract; a real test system needs a codec to map the records to bytes on the wire.

```ttcn3
module RegisterServiceConformance {

  type record ReadReq {
    integer transactionId,
    integer unitId,
    integer startAddr,
    integer quantity
  }
  type record ReadRsp {
    integer transactionId,
    integer unitId,
    octetstring registers
  }
  type record ExceptionRsp {
    integer transactionId,
    integer unitId,
    integer functionCode,
    integer exceptionCode
  }
  type union Msg { ReadReq req, ReadRsp rsp, ExceptionRsp exc }

  type port MsgPort message { inout Msg }
  type component TesterComp {
    port MsgPort pco;
    timer tAc := 1.0;                   // maximum wait for a response [s]
  }

  template Msg m_readReq(integer p_tid, integer p_addr, integer p_qty) := {
    req := { transactionId := p_tid, unitId := 1,
             startAddr := p_addr, quantity := p_qty }
  }
  template Msg mw_exception(integer p_tid, integer p_code) := {
    exc := { transactionId := p_tid, unitId := 1,
             functionCode := ?, exceptionCode := p_code }
  }
  template Msg mw_normalRsp(integer p_tid) := {
    rsp := { transactionId := p_tid, unitId := 1, registers := ? }
  }

  // Test purpose: a request whose quantity exceeds the allowed maximum (125)
  // shall be answered with exception code 3 (illegal data value).
  testcase TC_READ_InvalidQuantity() runs on TesterComp system TesterComp {
    map(self:pco, system:pco);

    pco.send(m_readReq(7, 0, 2000));
    tAc.start;
    alt {
      [] pco.receive(mw_exception(7, 3)) { tAc.stop; setverdict(pass); }
      [] pco.receive(mw_normalRsp(7))    { tAc.stop; setverdict(fail); }
      [] pco.receive                     { tAc.stop; setverdict(fail); }
      [] tAc.timeout                     { setverdict(fail); }
    }

    unmap(self:pco, system:pco);
  }
}
```

Observations:

- The `alt` statement enumerates **all** acceptable and unacceptable outcomes; the catch-all `pco.receive` branch ensures that any unexpected message produces a `fail` instead of a hang.
- A preamble that fails to set up the IUT should produce `inconc`, not `fail`, to distinguish test-environment problems from non-conformance.
- Templates with wildcards (`?`) allow checking only the fields that the requirement constrains.

#### 8.2 Python black-box example (pytest)

Not every industrial test setup uses TTCN-3. Lightweight Python harnesses are common for lab and CI use. This example sends raw Modbus TCP frames and checks the exception response for invalid quantities (the Modbus function 0x03 "Read Holding Registers" request allows a quantity of 1 to 125).

```python
import socket
import struct
import pytest

HOST, PORT = "192.0.2.10", 502        # from PIXIT; documentation-range address


def recv_exact(sock: socket.socket, n: int) -> bytes:
    buf = b""
    while len(buf) < n:
        chunk = sock.recv(n - len(buf))
        if not chunk:
            raise ConnectionError("peer closed connection")
        buf += chunk
    return buf


def request(pdu: bytes, tid: int = 1, unit: int = 1) -> tuple[int, bytes]:
    """Send one MBAP-framed request and return (transaction id, response PDU)."""
    mbap = struct.pack(">HHHB", tid, 0, len(pdu) + 1, unit)
    with socket.create_connection((HOST, PORT), timeout=1.0) as s:
        s.sendall(mbap + pdu)
        rtid, proto, length, _unit = struct.unpack(">HHHB", recv_exact(s, 7))
        assert proto == 0, "protocol identifier must be 0"
        body = recv_exact(s, length - 1)
    return rtid, body


@pytest.mark.parametrize("qty", [0, 126, 2000])
def test_read_holding_invalid_quantity_returns_exception_03(qty):
    pdu = struct.pack(">BHH", 0x03, 0x0000, qty)
    rtid, body = request(pdu, tid=0x1234)
    assert rtid == 0x1234                      # transaction id echoed
    assert body == bytes([0x83, 0x03])         # function | 0x80, exception code 3


def test_read_holding_valid_quantity_returns_data():
    pdu = struct.pack(">BHH", 0x03, 0x0000, 2)
    _rtid, body = request(pdu)
    assert body[0] == 0x03
    assert body[1] == 4                        # byte count = 2 registers * 2
    assert len(body) == 2 + 4
```

**Output** (illustrative)

```text
============================= test session starts =============================
collected 4 items

test_conformance.py ....                                                [100%]
============================== 4 passed in 0.31s ==============================
```

Good practice for either approach: log all raw frames with timestamps (a packet capture is the primary evidence), record the test-suite and IUT versions, and make every test case independent by restoring a known state in a postamble.

### 9. Timing and Performance Conformance

Industrial protocols often define timing requirements: cycle time, response time, watchdog behavior, and synchronization accuracy. Measurement should rely on **hardware timestamps** (capture NIC or dedicated analyzer) instead of application-level timestamps.

For a nominal period $T$ and measured frame arrival times $t_i$, a common metric for cycle jitter is:

$$J_i = (t_{i+1} - t_i) - T, \qquad J_{max} = \max_i |J_i|$$

The sample standard deviation of the interval is:

$$\sigma = \sqrt{\frac{1}{N-1}\sum_{i=1}^{N}\left(\Delta t_i - \bar{\Delta t}\right)^2}$$

**Example:** A device sending cyclic frames with nominal $T = 1000\ \mu s$ is measured, giving intervals of 1000, 1002, 998, 1001, and 999 µs. The mean is 1000 µs, the deviations are 0, +2, −2, +1, −1 µs, so $J_{max} = 2\ \mu s$ and

$$\sigma = \sqrt{\frac{0 + 4 + 4 + 1 + 1}{4}} = \sqrt{2.5} \approx 1.58\ \mu s$$

The acceptance limit is defined by the specification or conformance class; the numbers above are illustrative.

```python
import numpy as np

# Frame arrival timestamps in microseconds from a hardware-timestamped capture
t = np.array([0, 1000, 2002, 3000, 4001, 5000], dtype=float)
T = 1000.0

dt = np.diff(t)
jitter = dt - T
print(f"mean interval = {dt.mean():.1f} us")
print(f"max |jitter|  = {np.abs(jitter).max():.1f} us")
print(f"std (n-1)     = {dt.std(ddof=1):.2f} us")
```

**Statistical confidence for rare events.** If a conformance requirement states that a failure probability per operation must be below $p$, and $n$ consecutive trials are executed without failure, the number of trials needed to claim $P_{fail} < p$ with confidence $C$ is:

$$n \ge \frac{\ln(1-C)}{\ln(1-p)} \approx \frac{-\ln(1-C)}{p}$$

**Example:** For $p = 10^{-3}$ and $C = 0.95$, $n \ge 2995$ trials (the "rule of three" approximation gives $n \approx 3/p = 3000$). A short test run cannot demonstrate a low failure rate; test plans should state the trial count and its statistical basis.

### 10. Test Environment and Tooling

| Component | Role |
| --- | --- |
| Test executive / harness | Runs test cases, manages configuration, collects verdicts (TTCN-3 runtime, pytest, vendor test tools) |
| Protocol analyzer / packet capture | Independent evidence of frames and timing (for example, Wireshark with protocol dissectors; hardware-timestamped capture) |
| Traffic generator and frame builder | Creates valid and malformed frames (for example, Scapy) |
| Network impairment emulator | Adds delay, jitter, loss, duplication, reordering |
| Reference ("golden") device or stack | Provides a known-good peer and validates the test suite itself |
| Time source | PTP grandmaster or GPS-disciplined clock for timing-sensitive tests |
| Power and I/O control | Programmable power supply, relay boards, simulated field signals for triggering device events |
| Fuzzers | Robustness testing with mutated frames |
| Configuration management | Versioned record of IUT firmware, test suite version, and PIXIT |

**Example: impairing the network with Linux `netem` for timeout and retry tests**

```bash
# Add 5 ms +/- 1 ms delay and 0.1% packet loss on the test interface
sudo tc qdisc add dev eth1 root netem delay 5ms 1ms loss 0.1%

# Remove the impairment after the test
sudo tc qdisc del dev eth1 root
```

Software-based impairment has its own timing resolution limits; precision timing tests may require dedicated hardware test equipment. Behavior varies by kernel, NIC, and driver.

### 11. Certification Process

Conformance testing is the technical basis of certification, but certification adds organizational rules: who may test, who issues the certificate, how long it is valid, and what triggers re-testing.

```mermaid
flowchart LR
    A["Vendor implements specification"] --> B["Complete PICS and PIXIT"]
    B --> C["Pre-test using vendor tool or self-test suite"]
    C --> D["Submit device and documentation to authorized test lab"]
    D --> E["Static review of PICS"]
    E --> F["Dynamic conformance tests"]
    F --> G["Test report with verdicts and logs"]
    G --> H{"Certification body review"}
    H -->|"Approved"| I["Certificate issued and product listed"]
    H -->|"Rejected"| J["Corrective action by vendor"]
    J --> D
    I --> K["Re-test on relevant change or schedule"]
```

#### Examples of industrial conformance programs

Program names, conformance class definitions, and rules change between versions. Verify details against the governing organization's current documentation.

| Technology | Governing organization (typical) | Conformance mechanism (summary) |
| --- | --- | --- |
| PROFINET, PROFIBUS | PI (PROFIBUS & PROFINET International) | PI test labs, defined test specifications and conformance classes for PROFINET (for example, CC-A to CC-D), certificates for devices |
| EtherNet/IP and CIP | ODVA | ODVA conformance test software and authorized test services; declaration of conformity |
| EtherCAT | EtherCAT Technology Group (ETG) | ETG Conformance Test Tool and EtherCAT test centers for slaves |
| OPC UA | OPC Foundation | Profiles and facets built from conformance units; Compliance Test Tool (CTT); certification labs |
| CANopen | CAN in Automation (CiA) | CiA conformance test tools and test services |
| IO-Link | IO-Link Community | Device and master test specifications and test tools |
| HART | FieldComm Group | Registration and compliance testing of field devices |
| CC-Link IE | CC-Link Partner Association (CLPA) | Conformance test program for devices |
| TSN (IEEE 802.1) | IEEE defines standards; industry groups define profiles and programs | Profile-level conformance programs and interoperability events; availability and maturity vary [Unverified] |
| Modbus | Modbus Organization | Specification defines function code behavior; formal certification program scope varies [Unverified] |

**OPC UA concept example.** OPC UA decomposes its specification into small testable **conformance units** (for example, a specific service or behavior). A **profile** is a named set of conformance units that a product claims, and **facets** are smaller reusable bundles. A vendor declares the profiles it supports and the CTT verifies the corresponding behavior. This structure is a general pattern for managing optionality: define fine-grained units, group them into profiles, and test against the declared profile instead of against the entire specification.

### 12. Conformance versus Interoperability

Conformance does not guarantee interoperability, for several reasons:

- **Options:** Two conforming devices may implement different optional features, so a function that needs an option both lack cannot work.
- **Ambiguity:** The specification may admit multiple valid interpretations that tests do not distinguish.
- **Parameter mismatches:** Timers, buffer sizes, and addressing parameters can be individually valid but incompatible.
- **Test coverage limits:** Test suites sample the behavior space and cannot be exhaustive.
- **Application-layer semantics:** Protocol conformance does not verify device profile meaning (for example, units, scaling, or object semantics).

Interoperability is addressed through **profiles** (restricting options), **plugfests** (multi-vendor test events), cross-vendor test matrices, and application-level device profile tests. Conformance results should be treated as a necessary baseline, with interoperability validated in the target system configuration.

### 13. Maintaining Conformance Over the Product Lifecycle

| Trigger | Typical action |
| --- | --- |
| Protocol stack version change | Re-run full or delta conformance tests; update PICS |
| Firmware change affecting communication | Regression tests; assess whether the certificate remains valid under scheme rules |
| Hardware change (PHY, ASIC, processor) | Re-test, especially timing and physical layer |
| Specification revision or errata | Check test-suite version alignment; plan migration |
| Test suite update | Re-evaluate prior results against the new suite version |
| New option enabled | Update PICS, test the new option |

Recommended practice: automate a conformance regression suite in continuous integration, archive test logs and packet captures per firmware build, and keep the PICS under version control with the firmware.

### 14. Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Incomplete or inconsistent PICS | Rejected submission or wrong tests selected | Automated PICS consistency check against the conformance clause |
| Missing PIXIT details | Tests inconclusive or not executable | Complete PIXIT early; provide trigger methods |
| Testing only the "happy path" | Failures on invalid or inopportune input | Include negative and state-based tests |
| No state restoration between tests | Cascading failures, flaky results | Strong preambles and postambles; power-cycle fixtures |
| Application-level timestamps for timing tests | Inaccurate timing measurements | Hardware timestamping on the wire |
| Test suite not validated | False failures or false passes | Validate against reference implementations; review by multiple parties |
| Ignoring test-suite version | Non-reproducible results | Record spec, suite, tool, and IUT versions |
| Treating a pass as proof of interoperability | Integration failures in the field | Combine with interoperability and system-level testing |
| Non-deterministic IUT behavior | Intermittent verdicts | Repeat trials, define statistical criteria, analyze root cause |

### 15. Checklist for Planning a Conformance Campaign

1. Identify the exact specification version and conformance classes or profiles claimed.
2. Complete the PICS and run a static review.
3. Complete the PIXIT, including configuration and event-trigger procedures.
4. Select or build the test suite; verify traceability from requirements to test cases.
5. Validate the test environment (reference device, hardware timestamping, time source, impairment tools).
6. Define pass/fail criteria, trial counts for timing and robustness tests, and acceptance thresholds.
7. Execute, capture logs and packet traces, and archive all artifacts with version identifiers.
8. Analyze failures to separate IUT defects, test-suite defects, and environment issues.
9. Produce a report with identification of the IUT, suite versions, verdicts, and evidence.
10. Plan regression and re-certification triggers.

**Conclusion**

Conformance test concepts provide a structured, repeatable way to determine whether an implementation meets a protocol specification. The central ideas are black-box testing through defined points of control and observation, a declared implementation capability set (PICS) and test information (PIXIT), requirement-traced test purposes and test cases, well-defined verdicts, and a controlled test environment that produces reproducible evidence. In industrial networks, these concepts are applied through technology-specific programs that add test labs, conformance classes, and certification rules. Conformance results are a necessary but not sufficient condition for interoperability, so they should be complemented by profiles, interoperability events, and system-level validation.

**Related Topics**

- ISO/IEC 9646 methodology and TTCN-3 test specification language
- Interoperability testing, plugfests, and device profile validation
- OPC UA profiles, facets, and the Compliance Test Tool
- PROFINET conformance classes and PI certification workflow
- EtherCAT, EtherNet/IP, and CANopen conformance test tools
- TSN profile conformance (IEC/IEEE 60802) and timing verification
- Protocol fuzzing and robustness testing for industrial devices
- Security conformance and certification (IEC 62443-4-1 and 62443-4-2, ISASecure)
- Packet capture, hardware timestamping, and measurement uncertainty
- Test automation and regression strategies in CI for embedded firmware
- Reference implementations and test-suite validation