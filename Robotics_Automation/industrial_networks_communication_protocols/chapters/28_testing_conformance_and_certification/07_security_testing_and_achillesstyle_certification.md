## Security Testing and Achilles-Style Certification


### Overview

Security testing of industrial network devices checks that a controller, I/O module, drive, gateway, or switch resists attack and keeps performing its control function when it receives hostile, malformed, or excessive traffic. In industrial systems, availability and integrity of control come first, and confidentiality usually comes second. A device that reboots when it receives one malformed packet is a safety and production risk, even if no data is stolen.

**Achilles-style certification** is a product-level, black-box, repeatable test-suite approach. The tester treats the device under test (DUT) as an opaque unit, applies large structured sets of protocol-anomaly and flood test cases to its network interfaces, and judges the device by whether it stays operational. The name comes from the Achilles Communications Certification program, but the same method is used by other tools and schemes, which this reference calls "Achilles-style."

**Key Points**

- Robustness testing (also called communication robustness testing, CRT) is a core security test for industrial devices. It targets crashes, hangs, resource exhaustion, and loss of the control function.
- Achilles-style certification is one part of a larger assurance picture. Practice-based schemes (secure development lifecycle) and system-level schemes address different questions.
- Pass or fail is defined by observed device behavior, with a continuous health monitor running throughout the test.
- A certificate applies to specific hardware and firmware versions, so changes require retesting.
- All tests in this reference must be run only on devices you own or are authorized to test, in an isolated lab network.

### Security Objectives and Threat Model

IEC 62443 organizes industrial security around seven foundational requirements (FRs). Security testing maps to them as follows:

| Foundation requirement | Testing focus |
| --- | --- |
| FR 1: Identification and authentication control | Default credentials, authentication bypass, brute-force protection |
| FR 2: Use control | Authorization checks, role enforcement, privilege escalation |
| FR 3: System integrity | Input validation, software and firmware integrity, malformed-input handling |
| FR 4: Data confidentiality | Encryption configuration, key and certificate handling |
| FR 5: Restricted data flow | Segmentation, filtering, unexpected services |
| FR 6: Timely response to events | Logging, alerting, audit trail |
| FR 7: Resource availability | Denial-of-service resistance, resource limits |

Robustness testing mainly addresses FR 3 and FR 7. The typical attacker model for a network-facing device is an adversary (or a faulty neighbor) that can send arbitrary frames to any exposed interface, but has no prior credentials.

### Taxonomy of Security Tests

| Test class | What it does | Typical findings |
| --- | --- | --- |
| Communication robustness testing | Sends anomalous and flood traffic to network stack and protocols | Crashes, reboots, hangs, memory leaks |
| Protocol fuzzing | Mutates protocol fields and message sequences | Parser bugs, state machine errors |
| Vulnerability scanning | Probes for known weaknesses and open services | Outdated components, unnecessary services |
| Penetration testing | Manual, goal-driven attack by a skilled tester | Chained weaknesses, logic flaws |
| Authentication and authorization testing | Tests identity, session, and permission controls | Weak or default credentials, bypasses |
| Cryptographic testing | Reviews protocols, ciphers, certificates | Weak ciphers, missing certificate validation |
| Firmware and update testing | Checks signing, rollback protection, boot integrity | Unsigned images, debug interfaces |
| Static and dynamic code analysis | Inspects source or binaries | Memory-safety errors, hard-coded secrets |
| Software composition analysis | Lists third-party components, matches to known vulnerabilities | Vulnerable libraries |

### Robustness Testing in Depth

#### Principles

- **Black-box:** the tester needs no source code, only a working device with its documentation.
- **Systematic and repeatable:** test cases come from defined suites, so two runs against the same firmware have the same inputs.
- **Quantifiable coverage:** the suite is organized by protocol layer and field, so coverage can be stated.
- **Behavior-based verdict:** a monitor checks device health during and after each test case.

According to published industry descriptions, Achilles-style suites contain very large numbers of test cases organized in a structured process and evaluate the security and robustness of a controller's network stack. Level 1 certification has been described as showing robustness at network layers two through four (Ethernet, IP, and transport layers). [dale-peterson](https://dale-peterson.com/?p=1147)[controleng](https://www.controleng.com/?p=85465)

#### Test Bed Architecture

(svg_diagram) shows a typical bed. The test platform has two roles: it generates test traffic, and it independently monitors the DUT's control function so that a failure caused by a test case is detected.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 340" width="780" height="340" role="img">
<title>Robustness Test Bed (svg_diagram)</title>
<rect width="780" height="340" fill="#ffffff" />
<text x="390" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Robustness Test Bed (svg_diagram)</text>
<rect x="20" y="60" width="210" height="190" rx="8" fill="#e8f1fb" stroke="#2b5d9b" />
<text x="125" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Test Platform</text>
<rect x="40" y="95" width="170" height="40" rx="5" fill="#ffffff" stroke="#2b5d9b" />
<text x="125" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Test Case Generator</text>
<rect x="40" y="145" width="170" height="40" rx="5" fill="#ffffff" stroke="#2b5d9b" />
<text x="125" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Health Monitor</text>
<rect x="40" y="195" width="170" height="40" rx="5" fill="#ffffff" stroke="#2b5d9b" />
<text x="125" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Logger and Capture</text>
<rect x="320" y="110" width="140" height="90" rx="8" fill="#fff4d6" stroke="#b58900" />
<text x="390" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Isolated Switch</text>
<text x="390" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(mirror port to capture)</text>
<rect x="550" y="60" width="210" height="190" rx="8" fill="#e9f7ec" stroke="#2e7d32" />
<text x="655" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Device Under Test</text>
<rect x="570" y="95" width="170" height="40" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="655" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Network Stack</text>
<rect x="570" y="145" width="170" height="40" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="655" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Control Application</text>
<rect x="570" y="195" width="170" height="40" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="655" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Physical I/O Loop</text>
<line x1="230" y1="115" x2="320" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />
<line x1="460" y1="140" x2="550" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />
<path d="M230,165 H300 V175 H320" fill="none" stroke="#2b5d9b" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#a1)" />
<path d="M460,175 H530 V165 H550" fill="none" stroke="#2b5d9b" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#a1)" />
<text x="275" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">test traffic</text>
<text x="390" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">liveness traffic</text>
<text x="390" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">I/O loop output is also observed by the monitor to confirm the control function</text>
</svg>

Setup rules:

- **Isolation:** no connection to production networks. A stray flood or malformed frame must not escape the lab.
- **Independent health observation:** the monitor should use a different path or protocol from the test traffic where possible, for example a cyclic read of a process value or a physical output toggled by the control application.
- **Known-good baseline:** before each test case, confirm the DUT is in a defined operating state (configured, running, cyclic exchange active).
- **Packet capture:** record all test traffic and responses so failures can be reproduced and analyzed.
- **Power control:** a switchable power supply lets the harness recover a hung DUT automatically.

#### Test Suites by Layer

| Layer | Example anomaly families | Objective |
| --- | --- | --- |
| Ethernet (L2) | Runt and oversize frames, invalid EtherTypes, VLAN tag anomalies, broadcast and multicast storms | Frame handling robustness |
| ARP | Malformed ARP, gratuitous ARP floods, conflicting replies | Address-resolution robustness |
| IP (L3) | Invalid header length, bad checksums, fragmentation anomalies (overlap, tiny fragments, missing fragments), source equal to destination, option abuse | IP parser and reassembly robustness |
| ICMP | Oversized or malformed echo, redirects, unreachable floods | ICMP handling |
| UDP | Zero-length and oversized datagrams, port scans, floods | Datagram handling |
| TCP | Invalid flag combinations (SYN+FIN, null, Xmas), out-of-window segments, SYN floods, zero-window and sequence anomalies, half-open connection exhaustion | State machine and connection table robustness |
| Application protocol | Field mutation, invalid lengths, illegal function codes, sequence violations | Parser and state robustness |

Level 2 style extensions generally add more protocols and greater depth beyond layers two to four [Inference].

#### Flood Testing and Line-Rate Arithmetic

Flood tests push traffic at or near line rate to exhaust CPU, buffers, and connection tables. The maximum frame rate on a link of speed $R$ bit/s for frames of length $L$ bytes (excluding 20 bytes of preamble and inter-frame gap) is:

$$PPS_{max} = \frac{R}{8\,(L + 20)}$$

For 64-byte frames, this gives about 148,810 frames per second at 100 Mbit/s and about 1,488,095 frames per second at 1 Gbit/s.

During a flood, the DUT is judged on whether it:

- Keeps its cyclic communication and control outputs within tolerance.
- Recovers fully when the flood ends, without a manual restart.
- Avoids memory growth that persists after the flood.

Some degradation, such as delayed non-critical services, may be acceptable depending on the certification criteria. Real-time traffic should remain unaffected where the design claims it is protected.

#### Pass and Fail Criteria

A typical verdict scale after each test case or group:

| Verdict | Meaning |
| --- | --- |
| Pass | No observable effect on control function or services |
| Degraded (acceptable) | Temporary effect within defined limits, automatic full recovery |
| Fail | Crash, reboot, hang, loss of control function, state corruption, or required manual intervention |

Certification programs generally require **no failures** in the required suites for the claimed level, but the exact criteria belong to the program document and version [Inference].

#### Health Monitoring Methods

- **Liveness probe:** a request-response exchange (for example an ICMP echo or a protocol read) with a short timeout.
- **Cyclic I/O continuity:** a continuous exchange (for example a PROFINET or EtherNet/IP I/O connection, or a Modbus polling loop) checked for gaps.
- **Uptime counter:** a monotonic uptime read before and after to detect silent reboots.
- **Physical output:** a toggled output measured with a logic analyzer or data acquisition device.
- **Resource telemetry:** where available, CPU load, free memory, and connection counts.
- **Diagnostic buffer or log:** inspection for watchdog resets and fault entries.

#### Planning Time and Scale

If a suite contains $N$ test cases, the total run time is:

$$T_{total} = N\,(t_{send} + t_{observe} + t_{recover})$$

**Example**

A suite of 2,000,000 test cases with 0.5 s per case (send, observe, health check) needs $2\times10^{6} \times 0.5 = 10^{6}$ s, about 11.6 days of continuous testing. This is why platforms support parallel DUT instances, test case prioritization, and automatic resume after a failure.

### Practical Examples

The following examples are for authorized lab use on an isolated test network. They show the structure of a harness and are not a replacement for a certified test suite.

#### Liveness Monitor (Modbus/TCP read)

```python
import socket, struct, time

DUT_IP, DUT_PORT = "192.168.10.50", 502

def alive(timeout=1.0):
    """Return True if the DUT answers a Modbus read holding register request."""
    req = struct.pack(">HHHBBHH", 1, 0, 6, 1, 3, 0, 1)   # MBAP + FC3, addr 0, qty 1
    try:
        with socket.create_connection((DUT_IP, DUT_PORT), timeout=timeout) as s:
            s.settimeout(timeout)
            s.sendall(req)
            resp = s.recv(256)
            return len(resp) >= 9 and resp[7] == 3
    except OSError:
        return False

if __name__ == "__main__":
    while True:
        print(f"{time.time():.3f} alive={alive()}", flush=True)
        time.sleep(0.2)
```

Run this in a separate process during all tests, and log the timestamps so any outage can be correlated with a test case.

#### Layer 2 to 4 Anomaly Cases with Scapy

```python
from scapy.all import IP, TCP, ICMP, Raw, send, fragment
import time

DUT = "192.168.10.50"

cases = {
    "ip_bad_ihl":      IP(dst=DUT, ihl=2) / ICMP(),
    "ip_land":         IP(src=DUT, dst=DUT) / TCP(sport=502, dport=502, flags="S"),
    "tcp_syn_fin":     IP(dst=DUT) / TCP(dport=502, flags="SF"),
    "tcp_null":        IP(dst=DUT) / TCP(dport=502, flags=0),
    "tcp_xmas":        IP(dst=DUT) / TCP(dport=502, flags="FPU"),
    "icmp_oversized":  fragment(IP(dst=DUT) / ICMP() / Raw(b"X" * 65000), fragsize=1480),
}

for name, pkt in cases.items():
    print(f"[+] {name}")
    send(pkt, verbose=False)
    time.sleep(2.0)            # allow the monitor to observe the effect
```

Scapy sends these packets through the host's stack, so the host's own filtering or routing may alter or drop them. A dedicated test platform or a raw-socket injection path is more reliable for exact frame control. Behavior varies by operating system and kernel version.

#### Application Protocol Fuzzing with boofuzz

```python
from boofuzz import Session, Target, TCPSocketConnection, s_initialize, s_block, \
    s_word, s_byte, s_size, s_get, BIG_ENDIAN

session = Session(
    target=Target(connection=TCPSocketConnection("192.168.10.50", 502)),
    sleep_time=0.01,
)

s_initialize("modbus_read_holding")
with s_block("mbap"):
    s_word(0x0001, name="transaction_id", endian=BIG_ENDIAN)
    s_word(0x0000, name="protocol_id", endian=BIG_ENDIAN)
    s_size("pdu", length=2, endian=BIG_ENDIAN, offset=1, name="length")
    s_byte(0x01, name="unit_id")
with s_block("pdu"):
    s_byte(0x03, name="function_code")
    s_word(0x0000, name="start_addr", endian=BIG_ENDIAN)
    s_word(0x000A, name="quantity", endian=BIG_ENDIAN)

session.connect(s_get("modbus_read_holding"))
session.fuzz()
```

The `length` field of the Modbus/TCP header counts the unit ID plus the PDU, hence the offset of 1. Library API names and defaults may differ between boofuzz versions, so check the installed version's documentation. Pair this with the liveness monitor above, because a fuzzer that only looks at its own connection can miss a crash that affects other services.

#### Automated Recovery Sketch

A harness typically follows this loop for each test case:

1. Confirm the DUT is healthy (liveness, uptime, I/O).
2. Record the uptime and resource counters.
3. Send the test case.
4. Observe for a defined window.
5. Compare health indicators with the baseline.
6. On failure, record the case identifier, capture, and logs, then power-cycle the DUT and restore its configuration.
7. Continue with the next case, or stop on failure depending on the test plan.

### Application Protocol Security Testing

| Protocol | Security considerations | Typical test focus |
| --- | --- | --- |
| Modbus/TCP | No built-in authentication or encryption | Function code and length handling, illegal addresses, write-range validation, exception handling |
| EtherNet/IP and CIP | Encapsulation and connection management, optional CIP Security (TLS/DTLS) | Session handling, malformed Forward Open, identity requests, certificate handling |
| PROFINET | Layer 2 discovery and configuration (DCP), RT frames, SNMP, web services | DCP set and reset behavior, RT frame validation, security class features |
| OPC UA | Built-in security policies, certificates, sessions | Secure channel handling, certificate validation, session and node permissions, policy downgrade |
| DNP3, IEC 60870-5-104 | Legacy protocols with optional secure extensions | Frame length and sequence handling, unsolicited response behavior |
| IEC 61850 (MMS, GOOSE, SV) | Mixed Layer 2 and TCP services | Malformed GOOSE and SV frames, MMS parser robustness, replay |
| BACnet | Building and industrial control | Object property access, broadcast handling |

### Authentication, Cryptography, and Firmware

- **Authentication and authorization:** test default accounts, lockout and rate limiting, session timeouts, role boundaries, and access to management interfaces (web, SSH, Telnet, SNMP, vendor tools).
- **Transport security:** verify protocol versions, cipher suites, certificate chain and hostname validation, and revocation behavior. Tools such as testssl.sh and sslyze can enumerate TLS configuration.
- **OPC UA:** check supported security policies and modes, and confirm that "None" can be disabled.
- **Secrets handling:** search firmware and configuration exports for hard-coded credentials, private keys, and tokens.
- **Firmware update:** confirm that updates are authenticated, that downgrade or rollback is controlled, and that unsigned images are rejected.
- **Secure boot and debug interfaces:** check for exposed JTAG, UART consoles, and bootloader access, and verify they are disabled or protected in production.
- **Software composition:** produce a software bill of materials (SBOM) in a standard format (for example SPDX or CycloneDX) and match components against vulnerability databases using a tool such as Grype, Trivy, or OSV-Scanner.

### Standards and Certification Landscape

| Scheme or standard | Scope | Relation to Achilles-style testing |
| --- | --- | --- |
| IEC 62443-4-2 | Technical security requirements for components, with security levels SL 1 to SL 4 | Defines requirements such as input validation and denial-of-service protection that robustness tests help verify |
| IEC 62443-4-1 | Secure product development lifecycle requirements | Includes security verification and validation practices (requirements testing, threat mitigation testing, vulnerability and fuzz testing, penetration testing, tester independence) |
| IEC 62443-3-3 | System security requirements | System-level counterpart, not covered by device robustness tests |
| ISASecure CSA / EDSA | Component and embedded device security assurance schemes | Include a communication robustness testing element, alongside functional security and development process assessment [verify scheme names and numbering with ISASecure] |
| UL 2900 series | Software cybersecurity for network-connectable products, including industrial control systems | Includes fuzzing, vulnerability testing, and malware and static analysis testing |
| Achilles Communications Certification | Product-level communication robustness | The original program of this style |
| EU Cyber Resilience Act | Horizontal cybersecurity requirements for products with digital elements | Creates a legal driver for documented vulnerability handling and testing, with phased application dates [verify current dates] |

#### The Achilles Program

The Achilles certification program was launched in 2007 and its certified control systems came from several major automation suppliers. Public descriptions of the program say its test platform automates black-box communication stress, protocol robustness, and vulnerability tests on the most commonly used industrial protocols. A later model let suppliers run the tests in their own accredited labs and submit the results to the program owner, who reviews them and awards the certificate. [Wurldtech, Exida in Cybersecurity Deal +2](https://www.controlglobal.com/protect/intrinsic-safety/news/11371575/cybersecurity-wurldtech-exida-in-cybersecurity-deal-control-global)

The program is generally described in two parts:

- **Achilles Communications Certification (ACC):** device-level communication robustness, offered at Level 1 and Level 2.
- **Achilles Practices Certification (APC):** assessment of the vendor's development and security practices [Inference: based on the program's naming and typical scope].

Ownership, branding, and criteria versions of the program have changed over the years, and the sources available for this reference are mainly historical. Confirm the current program owner, criteria document, and accepted labs directly before relying on the program for a procurement or compliance decision [Unverified].

#### What Achilles-Style Certification Does and Does Not Prove

| It provides evidence of | It does not by itself prove |
| --- | --- |
| Resistance of the tested interfaces and protocols to the tested anomaly and flood families | Absence of vulnerabilities in untested protocols or in application logic |
| Stable behavior of the control function under stress | Secure authentication, authorization, or cryptography |
| A repeatable, comparable test baseline across products | Secure development practices, unless practice-based certification is also present |
| Quality of the specific firmware and hardware version tested | Security of later firmware versions or of the installed system |

### Certification Process

```mermaid
flowchart TD
    A[Define scope: DUT version, interfaces, protocols, target level] --> B[Prepare DUT: configuration, documentation, sample units]
    B --> C[Set up isolated test bed and health monitor]
    C --> D[Baseline run: confirm DUT stable with no test traffic]
    D --> E[Run layer 2 to 4 suites]
    E --> F[Run flood and resource exhaustion tests]
    F --> G[Run application protocol suites]
    G --> H{Any failures?}
    H -- Yes --> I[Triage: reproduce, capture, root cause]
    I --> J[Fix firmware or configuration]
    J --> D
    H -- No --> K[Independent review of results and logs]
    K --> L[Issue certificate bound to hardware and firmware version]
    L --> M[Maintain: retest on change, track new vulnerabilities]
```

Notes on the process:

- **Scope definition** states which interfaces are tested. Every enabled network interface and service counts, including management ports.
- **Retest scope on change:** a firmware update can invalidate the certificate. Programs normally define when a full retest is needed and when a delta test is enough [Inference].
- **Independence:** certification gains credibility when the party running or reviewing the tests is independent of the product team.

### Triage and Remediation

When a test case fails, the usual workflow is:

1. **Reproduce** the failure with the recorded packet capture and test case identifier.
2. **Minimize** the input to the smallest trigger.
3. **Collect evidence:** watchdog logs, core dumps, serial console output, and a debugger trace if available.
4. **Classify the root cause**, for example:
   - Missing bounds check or integer overflow in a parser.
   - Incorrect handling of fragmentation or reassembly state.
   - Connection table or buffer pool exhaustion with no limit.
   - Unbounded queues or memory leak under flood.
   - Task starvation where network processing prevents the control task from running.
5. **Fix and regression test.** Typical mitigations are strict input validation, bounded resource pools, rate limiting and storm control, SYN-flood protections, separation of network handling and control tasks with watchdog supervision, and protocol-state timeouts.
6. **Add the failing case to a permanent regression suite.**

### Integrating Security Testing into Development

- **Continuous integration:** run fast fuzz and anomaly smoke tests on every build, and the full suites nightly or per release candidate.
- **Hardware-in-the-loop:** automate power control, firmware flashing, and DUT reset so long suites run unattended.
- **Metrics:** track test cases executed, failures found, time to fix, and coverage per protocol and layer.
- **Threat modeling:** use it to decide which interfaces and protocols need deeper testing, and re-evaluate when features change.
- **Vulnerability handling:** link robustness findings to a coordinated disclosure and patch process.

### Common Pitfalls

- **Testing only the default configuration.** Enabled optional services (web server, SNMP, additional protocols) add attack surface.
- **No independent health monitor.** A fuzzer's own connection can stay up while the control application has failed.
- **Ignoring recovery.** A device that survives a flood but does not return to full service afterward has still failed.
- **Short runs.** Memory leaks and rare state errors appear only over long runs.
- **Test traffic altered by the test host.** Operating system stacks may drop or rewrite crafted packets.
- **Treating certification as permanent.** A certificate applies to the tested versions, and new firmware, new attacks, and new protocol features change the risk.
- **Confusing robustness with security.** A robust parser does not imply good authentication or encryption.
- **Testing outside an isolated lab.** Flood and malformed traffic can disrupt other equipment.

**Conclusion**

Security testing for industrial networks combines robustness testing, protocol fuzzing, authentication and cryptographic review, firmware assessment, and software composition analysis. Achilles-style certification contributes a structured, repeatable, black-box evaluation of how a device's network stack and protocols behave under hostile traffic, judged by whether the control function survives. It is most valuable when combined with secure development lifecycle evidence and system-level security requirements, and when certificates are tied to specific firmware versions and maintained through change control.

**Related Topics**

- IEC 62443-4-2 component requirements and security levels
- IEC 62443-4-1 secure development lifecycle and security verification practices
- ISASecure component and embedded device certification schemes
- Protocol fuzzing frameworks and coverage-guided fuzzing for embedded firmware
- Denial-of-service resilience: storm control, rate limiting, and resource management
- OPC UA, CIP Security, and PROFINET security classes
- Software bill of materials and vulnerability management for OT devices
- Penetration testing methodology for OT environments
- Interaction of safety verification and security testing
- EU Cyber Resilience Act obligations for industrial product manufacturers