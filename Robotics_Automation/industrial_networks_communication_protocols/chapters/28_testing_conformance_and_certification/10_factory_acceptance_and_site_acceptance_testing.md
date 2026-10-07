## Factory Acceptance and Site Acceptance Testing


### Overview

**Factory Acceptance Testing (FAT)** is a formal, documented test of a system performed at the supplier's premises before shipment. The customer, or a representative, witnesses the tests and decides whether the system meets the contractual and functional requirements well enough to be delivered. **Site Acceptance Testing (SAT)** repeats and extends this verification after the system has been installed at the customer's site, connected to the real plant, and powered up. For industrial networks, FAT and SAT show that the network design, devices, cabling, configuration, protocols, redundancy, performance, diagnostics, and security behave as specified.

A third stage, the **Site Integration Test (SIT)**, checks the interaction of the delivered system with other site systems, such as other automation systems, MES and ERP interfaces, and the plant network. IEC 62381 describes FAT, SAT, and SIT for automation systems in the process industry.

**Key Points**

- FAT finds defects early, when correction is cheapest and when the full engineering team and equipment are still at the factory. SAT proves that the installed system works in its real environment.
- Both rely on a written, approved test procedure with traceable requirements, defined acceptance criteria, and signed records.
- The network is verified in layers: physical (cables, optics, power), configuration (addresses, VLANs, protocol settings), communication (cyclic and acyclic exchange, redundancy, time synchronization), performance (latency, load), diagnostics, security, and application integration.
- Not everything can be tested in the factory. Field devices may be absent, the plant load is unknown, and the cabling will be installed later. The test plan must state what is deferred to SAT.
- Results feed handover: as-built documentation, configuration backups, and a recorded performance baseline for future maintenance.

### Position in the Project Lifecycle

```mermaid
flowchart TD
    A[User requirements and network design specification] --> B[Detailed design: topology, IP plan, VLANs, protocols]
    B --> C[Procurement and build at supplier]
    C --> D[Internal testing and pre-FAT dry run]
    D --> E[Formal FAT with customer witness]
    E --> F{FAT accepted?}
    F -- No --> G[Deviation list: fix and retest]
    G --> E
    F -- Yes --> H[Packing, shipment, and installation at site]
    H --> I[Installation checks and cable certification]
    I --> J[Power-up and network commissioning]
    J --> K[Formal SAT with field devices]
    K --> L{SAT accepted?}
    L -- No --> M[Punch list: fix and retest]
    M --> K
    L -- Yes --> N[Site integration test and handover]
    N --> O[Baseline recording, as-built documents, operation]
```

This matches the V-model idea that each design level has a corresponding test level: requirements are validated by SAT, detailed functional design by FAT, and component specifications by earlier component and integration tests.

### FAT and SAT Compared

| Aspect | FAT | SAT |
| --- | --- | --- |
| Location | Supplier's factory or integrator's workshop | Customer's site |
| Environment | Controlled, with test equipment and simulators | Real plant, real conditions, real disturbances |
| System state | Assembled, wired in cabinets, often partially populated | Installed, cabled, connected to field devices and plant networks |
| Field devices | Often simulated, replaced by test stands, or only partly present | Real sensors, actuators, drives, and remote I/O |
| Main objective | Confirm the delivered system matches the design and contract before shipment | Confirm the installed system works in the plant and is ready for operation |
| Typical findings | Configuration errors, firmware mismatches, wrong parameters, missing functions | Cabling faults, grounding and EMC problems, address conflicts with site systems, integration problems |
| Witnesses | Customer representatives, supplier test engineers, possibly third-party inspector | Customer operations and maintenance, supplier commissioning, plant engineers |
| Cost of a defect | Lower | Higher, including plant downtime and travel |
| Outcome | Release for shipment, with open items listed | Acceptance of the installation, start of operation, start of warranty |

(svg_diagram) shows where network elements are verified.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" width="780" height="330" role="img">
<title>FAT and SAT Verification Scope (svg_diagram)</title>
<rect width="780" height="330" fill="#ffffff" />
<text x="390" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">FAT and SAT Verification Scope (svg_diagram)</text>
<rect x="20" y="44" width="330" height="250" rx="8" fill="#e8f1fb" stroke="#2b5d9b" />
<text x="185" y="66" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">FAT at the factory</text>
<rect x="40" y="82" width="290" height="36" rx="5" fill="#ffffff" stroke="#2b5d9b" />
<text x="185" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Cabinets, switches, controllers, power</text>
<rect x="40" y="128" width="290" height="36" rx="5" fill="#ffffff" stroke="#2b5d9b" />
<text x="185" y="151" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Configuration, firmware, security hardening</text>
<rect x="40" y="174" width="290" height="36" rx="5" fill="#ffffff" stroke="#2b5d9b" />
<text x="185" y="197" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Redundancy, time sync, performance, diagnostics</text>
<rect x="40" y="220" width="290" height="36" rx="5" fill="#ffffff" stroke="#2b5d9b" />
<text x="185" y="243" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Simulated field devices and test stands</text>
<text x="185" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">controlled environment, full test equipment</text>
<rect x="430" y="44" width="330" height="250" rx="8" fill="#e9f7ec" stroke="#2e7d32" />
<text x="595" y="66" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">SAT at the site</text>
<rect x="450" y="82" width="290" height="36" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="595" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Installed cabling, grounding, routing, labeling</text>
<rect x="450" y="128" width="290" height="36" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="595" y="151" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Real field devices and loop checks</text>
<rect x="450" y="174" width="290" height="36" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="595" y="197" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Plant network, firewalls, MES and SCADA links</text>
<rect x="450" y="220" width="290" height="36" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="595" y="243" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Real load, EMC, operating scenarios, baseline</text>
<text x="595" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">real conditions, real disturbances</text>
<line x1="350" y1="170" x2="430" y2="170" stroke="#333333" stroke-width="2" marker-end="url(#d1)" />
<text x="390" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">ship</text>
<text x="390" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">tests not possible at the factory are explicitly assigned to SAT</text>
</svg>

### Roles and Responsibilities

| Role | Typical responsibilities |
| --- | --- |
| Owner or end user | Defines requirements, approves test procedures, witnesses tests, accepts or rejects results |
| System integrator or supplier | Builds the system, prepares and executes tests, maintains records, corrects deviations |
| Network or controls engineer | Provides design documentation, configuration files, and technical clarifications |
| Component vendors | Support firmware, configuration, and device-specific questions |
| Independent inspector (if used) | Verifies procedures and witnesses tests for compliance or contractual reasons |
| Operations and maintenance | Participates in SAT, receives training and handover |
| Cybersecurity and safety representatives | Verify security and functional safety acceptance items |

A short responsibility matrix (RACI) in the test plan removes ambiguity about who executes, who approves, and who is consulted for each test group.

### Documentation Set

**Inputs to the test plan**

- User requirements specification and functional design specification, with network requirements (availability, response times, recovery times, security level).
- Network design specification: topology drawing, device list, IP address plan, VLAN plan, protocol and QoS settings, redundancy concept, time synchronization concept.
- Bill of materials with approved hardware and firmware versions.
- Cable schedule and I/O list (device, signal, address, location).
- Cause-and-effect matrices and interlock descriptions where the network carries them.
- Applicable standards and guidelines (for example IEC 62381 for test structure, ISO/IEC 11801 or TIA-568 for balanced cabling performance, IEC 61918 and IEC 61784-5 for installation of industrial communication networks, protocol-organization installation and commissioning guidelines).

**Outputs and records**

- Approved FAT and SAT procedures with revision control.
- Completed test sheets with measured values, evidence (captures, screenshots, tester reports), signatures, and dates.
- Deviation or non-conformance reports and a punch list with severity and due dates.
- Traceability matrix linking requirements to test cases and results.
- Final test reports and acceptance certificates.
- As-built documentation, configuration backups, firmware inventory, and the performance baseline.

#### Test Sheet Structure

Every test case follows the same structure so results are comparable and auditable:

| Field | Content |
| --- | --- |
| Test ID | For example NET-FAT-07 |
| Title and objective | What is being demonstrated |
| Requirement reference | Clause in the requirements or design specification |
| Preconditions | System state, versions, configuration baseline, test equipment and its calibration status |
| Procedure | Numbered, unambiguous steps |
| Expected result and acceptance criterion | Quantitative where possible (limit values, tolerances) |
| Actual result | Measured values, observations, evidence references |
| Verdict | Pass, fail, or not tested with reason |
| Deviation reference | Link to the deviation report if not passed |
| Witness signatures and date | Supplier and customer |

**Example**

| Field | Content |
| --- | --- |
| Test ID | NET-FAT-07 |
| Title | Ring redundancy recovery after single link failure |
| Requirement | Network specification: recovery from a single link failure within 200 ms, no loss of cyclic I/O connections |
| Preconditions | Ring complete, ring manager active, 50 I/O devices exchanging cyclic data at 4 ms, capture tap at controller port |
| Procedure | 1. Start capture. 2. Disconnect the link between switch 3 and switch 4. 3. Wait 30 s. 4. Reconnect the link. 5. Wait 30 s. 6. Stop capture. 7. Analyze the largest gap in cyclic frames. 8. Repeat for every ring link |
| Acceptance | Recovery estimate ≤ 200 ms on both failure and restoration, no connection abort or alarm on any I/O device |
| Actual result | Recorded per link |
| Verdict | Pass or fail |

### Entry and Exit Criteria

**Entry criteria for FAT** typically include:

- Approved design documents and test procedures under revision control.
- System built and configured to the release baseline, with firmware versions recorded.
- Internal pre-test (a "dry run") completed and its defects corrected.
- Calibrated test equipment available.
- Required simulators and test stands ready.
- Witnesses invited with advance notice.

**Exit criteria for FAT** typically include:

- All mandatory tests executed and signed.
- No open critical defects (those affecting safety, availability, or the contract's core functions).
- Remaining minor items listed, with owner and due date, and agreed as acceptable for shipment.
- Configuration backups taken and checksummed, and the baseline frozen.
- Signed FAT report.

**Entry criteria for SAT** add:

- Installation completed and inspected, cables certified, power and grounding verified.
- FAT report closed, with transported configuration and firmware verified against the FAT baseline.
- Field devices installed and powered.
- Safety and access permits for the work.

A common classification of open items:

| Category | Meaning | Typical timing |
| --- | --- | --- |
| A (critical) | Prevents safe or correct operation | Must be fixed before shipment or start-up |
| B (major) | Affects function or performance, workaround possible | Must be fixed before acceptance or by an agreed date |
| C (minor) | Cosmetic or documentation issue | Can be closed after handover |

### FAT Test Catalogue for Industrial Networks

| Group | Typical tests | What is checked |
| --- | --- | --- |
| Visual and hardware | Nameplate and serial numbers, labeling, cabinet layout, wiring against drawings, grounding and shielding terminations, power supplies | Match to bill of materials and drawings |
| Power | Power-up sequence, redundant supply failover, UPS operation, restart behavior after power loss | Defined start-up and safe recovery |
| Firmware and software | Inventory of firmware, software, and licenses compared with the approved list | Version control |
| Configuration | IP addresses, VLANs, port settings, spanning tree or ring settings, QoS priorities, multicast filtering, port security, SNMP, NTP and PTP settings | Match to the network design specification |
| Topology | Device discovery and neighbor verification (for example via LLDP) | As-built equals as-designed |
| Cyclic communication | I/O exchange with every device or its simulator, update times, watchdog settings, data consistency | Correct data, correct timing |
| Acyclic communication | Parameterization, diagnostics, alarm transmission, engineering access | Services function and handle errors |
| Controller-to-controller | Data exchange between controllers or with gateways | Interfaces and handshakes |
| Redundancy | Link failure, switch failure, ring manager failure, controller failover, redundant power loss, recovery behavior | Recovery time, no loss of function |
| Time synchronization | Master clock selection, clock failover, offset between nodes | Time accuracy requirements |
| Performance | Latency and jitter of critical streams, load tests, update time under background traffic | Meets requirements with margin |
| Robustness | Broadcast or multicast storm response, device disconnect and reconnect, malformed or unexpected traffic from the engineering station | Defined and safe behavior |
| Diagnostics and monitoring | Alarm generation, SNMP polling, port counters, topology views, log collection | Operators can see faults |
| Security | Hardening checklist, default credentials changed, unused services and ports disabled, role-based access, logging, backup and restore, firewall rules | Security requirements |
| Safety communication | Safety connection configuration and parameter checks, safe state on communication loss | Functional safety requirements |
| Application integration | HMI and SCADA tag mapping, alarm lists, historian data flow, sequence tests | End-to-end function |
| Backup and restore | Restore of device and switch configurations on spare hardware | Recoverability |

#### Using Simulators and Test Stands

Field devices are often not at the factory. Typical stand-ins are device simulators on a laptop or rack, spare devices on a test stand with physical I/O, and software emulators of remote I/O. Document what each stand-in does not represent (for example timing accuracy, wiring, EMC) and plan the corresponding verification at SAT.

### SAT Test Catalogue for Industrial Networks

| Group | Typical tests | What is checked |
| --- | --- | --- |
| Installation inspection | Cable routing and segregation from power cables, bend radius, strain relief, connector quality, shield termination, grounding and bonding, labeling, enclosures and ingress protection | Installation quality |
| Cable certification | Copper channel or permanent link tests (wire map, length, attenuation, crosstalk, return loss), fiber loss and end-face inspection | Cabling meets category and loss budget |
| Network bring-up | Power-up order, link status, auto-negotiation results, device discovery | Network forms as designed |
| Field device integration | Connection to every real device, address assignment, parameter download | Devices respond correctly |
| Loop checks | Signal-by-signal test from the field element to the controller and operator display, and back for outputs | I/O list correctness |
| Plant network integration | Uplinks, routing, firewall and DMZ rules, name resolution, time sources, remote access | Safe interfaces to site systems |
| Performance under real load | Latency and utilization with actual traffic, error counters after a defined run time | No CRC errors, no overload |
| Redundancy in situ | Repeat of ring and failover tests with real devices and real cable lengths | Recovery in the real installation |
| Time synchronization | Verify alignment with the plant master clock | Time accuracy |
| Operating scenarios | Start-up, normal production, shutdown, emergency stop, power loss and recovery, recipe change | Operation as intended |
| Security verification | Review of firewall rules, vulnerability scan with agreed scope, access control and logging checks | Site security posture |
| Safety loop proof | End-to-end safety function tests with real sensors and actuators, measured response time | Functional safety validation |
| Site integration | MES, ERP, historian, and other system interfaces | Information flow |
| Baseline recording | Capture of utilization, error counters, and topology snapshot | Reference for future troubleshooting |
| Handover | Documentation, backups, training, spare parts | Operations readiness |

### Quantitative Checks and Calculations

#### Copper Cable Verification

For twisted-pair Ethernet, the permanent link (fixed cabling between the two connection points) is limited to 90 m and the channel (including patch cords) to 100 m under the standard structured-cabling rules. A field certifier measures wire map, length, insertion loss, near-end and far-end crosstalk, and return loss against limits for the rated category, and produces a pass or fail report per link. Industrial installations may use other connector systems and cable constructions, so apply the limits from the installation profile and cable manufacturer.

#### Fiber Loss Budget

A fiber link needs enough optical power margin. The expected loss is:

$$L_{budget} = \alpha\,\ell + N_c\,a_c + N_s\,a_s + M$$

where $\alpha$ is the fiber attenuation coefficient (dB/km), $\ell$ the length, $N_c$ and $a_c$ the number and loss of connector pairs, $N_s$ and $a_s$ the number and loss of splices, and $M$ a safety margin.

**Example**

A 3 km single-mode link uses $\alpha = 0.4$ dB/km (an assumed value, which depends on fiber type and wavelength), 4 connector pairs at 0.5 dB each, 2 splices at 0.1 dB each, and a 3 dB margin:

$$L_{budget} = 0.4 \cdot 3 + 4 \cdot 0.5 + 2 \cdot 0.1 + 3 = 6.4\ \text{dB}$$

The transceiver's power budget (transmit power minus receiver sensitivity) must exceed this value, and the measured loss from the optical test must stay below the calculated loss excluding the margin.

#### Link Utilization of Cyclic Traffic

The load of a cyclic stream on a link of rate $R$ is:

$$U = \frac{N\,(L + 20)\cdot 8\cdot f}{R}$$

where $N$ is the number of frames per cycle in one direction, $L$ the frame length in bytes, $20$ the preamble and inter-frame gap in bytes, and $f$ the update rate in Hz.

**Example**

A controller exchanges cyclic data with 50 I/O devices at a 4 ms update time ($f = 250$ Hz). Each frame is 128 bytes. Per direction at the controller port:

$$U = \frac{50 \cdot (128 + 20) \cdot 8 \cdot 250}{100\times10^{6}} = \frac{14.8\times10^{6}}{100\times10^{6}} \approx 14.8\ \%$$

Utilization on shared uplinks or ring segments is higher where many streams are aggregated, and the acceptance criteria should state the allowed sustained utilization. Many designs keep the sustained load well below saturation to leave room for bursts and recovery traffic, with a figure such as 30 to 50 % often used as a guideline [Inference: the limit is a design choice, not a universal rule].

#### Missed Cycles from an Outage Gap

If cyclic frames normally arrive every $T_c$ and the largest observed gap between two consecutive frames is $G$, the outage duration is approximately $G - T_c$, and the number of missed cycles is:

$$N_{missed} = \left\lceil \frac{G}{T_c} \right\rceil - 1$$

An outage is acceptable only if it is shorter than the consumer's watchdog (the maximum time without valid data before an I/O connection aborts) and satisfies the stated recovery requirement.

#### Typical Recovery Time Requirements

Redundancy protocols advertise recovery times that depend on the protocol and its configuration. For orientation (confirm against the standard and the device documentation):

| Mechanism | Typical recovery behavior |
| --- | --- |
| Rapid Spanning Tree (RSTP) | Typically hundreds of milliseconds to seconds, depending on topology |
| Media Redundancy Protocol (MRP) | Profiles with maximum recovery times of 500, 200, 30, or 10 ms |
| Parallel Redundancy Protocol (PRP) and High-availability Seamless Redundancy (HSR) | No recovery time on a single failure, because frames travel on two paths simultaneously |
| Vendor ring protocols | Vendor-specific, often tens to hundreds of milliseconds |

#### Soak Test Duration for a Loss Requirement

To show with confidence $c$ that a frame loss probability is at most $p$ when zero losses are observed in $n$ frames:

$$n \ge \frac{\ln(1-c)}{\ln(1-p)}$$

For $c = 0.95$ and $p = 10^{-6}$, $n \approx 3\times10^{6}$ frames. A stream at 1000 frames per second reaches this in about 50 minutes, so the soak test of a critical stream must run at least that long. Any observed loss changes the evidence, and the test should then report the loss counts and a fresh estimate.

### Practical Examples

#### Measuring Redundancy Recovery from a Capture

The cyclic frames of a stream are captured at the receiving port with hardware timestamps. Frame timestamps are extracted with tshark (in this example, PROFINET real-time frames use EtherType 0x8892 and a known source address):

```bash
tshark -r ring_break.pcapng \
       -Y "eth.src == 00:0e:8c:aa:bb:01 && eth.type == 0x8892" \
       -T fields -e frame.time_epoch > ts.txt
```

A script finds the largest gap and compares it with the requirement:

```python
import sys

def to_ns(s):
    sec, _, frac = s.partition(".")
    return int(sec) * 10**9 + int((frac + "000000000")[:9])

def analyze(path, cycle_ms, limit_ms):
    ts = sorted(to_ns(line.strip()) for line in open(path) if line.strip())
    gaps = [(b - a, a) for a, b in zip(ts, ts[1:])]
    worst, _ = max(gaps)
    worst_ms = worst / 1e6
    outage_ms = max(0.0, worst_ms - cycle_ms)
    missed = max(0, round(worst_ms / cycle_ms) - 1)
    print(f"frames={len(ts)}  max_gap={worst_ms:.3f} ms  "
          f"outage~{outage_ms:.3f} ms  missed_cycles~{missed}")
    verdict = "PASS" if outage_ms <= limit_ms else "FAIL"
    print(f"{verdict} (limit {limit_ms} ms)")
    return outage_ms

if __name__ == "__main__":
    analyze(sys.argv[1], float(sys.argv[2]), float(sys.argv[3]))
```

```bash
python gap.py ts.txt 4 200
```

**Output** (illustrative):



```
frames=15000  max_gap=118.412 ms  outage~114.412 ms  missed_cycles~29
PASS (limit 200 ms)
```

Timestamps are parsed as integers to preserve nanosecond resolution, because floating-point epoch values lose sub-microsecond precision. The result is valid only if the capture point and its timestamp accuracy are appropriate for the limit being checked, and the test is repeated for each ring link and for both failure and restoration.

#### Auditing Configuration Against the Design

Network topology and addressing can be collected automatically (for example from switch tables, SNMP, or engineering tools) and compared with the design IP plan. Neighbor information from LLDP can be read through SNMP (SNMPv3 is preferred over community-string versions):

```bash
snmpwalk -v3 -l authPriv -u audit -a SHA -A "<auth-pass>" -x AES -X "<priv-pass>" \
         10.0.0.2 1.0.8802.1.1.2.1.4.1.1.9      # lldpRemSysName
```

The comparison script checks for missing devices, unexpected devices, duplicate addresses, and mismatched fields:

```python
import csv
from collections import Counter

def load(path):
    with open(path, newline="") as f:
        return list(csv.DictReader(f))

design = load("ip_plan.csv")        # columns: name, ip, vlan, switch_port
found  = load("discovered.csv")     # same columns, collected from the live network

d = {r["name"]: r for r in design}
f = {r["name"]: r for r in found}

dups = [ip for ip, n in Counter(r["ip"] for r in found).items() if n > 1]
missing = sorted(set(d) - set(f))
unexpected = sorted(set(f) - set(d))
mismatch = [(n, k, d[n][k], f[n][k])
            for n in sorted(set(d) & set(f))
            for k in ("ip", "vlan", "switch_port") if d[n][k] != f[n][k]]

print("duplicate IPs:", dups or "none")
print("missing from network:", missing or "none")
print("not in design:", unexpected or "none")
for n, k, want, got in mismatch:
    print(f"MISMATCH {n}: {k} design={want} found={got}")

ok = not (dups or missing or unexpected or mismatch)
print("RESULT:", "PASS" if ok else "FAIL")
```

Running the same audit at FAT and again at SAT shows exactly what changed between the two stages.

#### Configuration Backup with Integrity Hash

```bash
mkdir -p backup_sat && cd backup_sat
# ... export switch and device configurations into this folder ...
sha256sum * > SHA256SUMS
sha256sum -c SHA256SUMS      # verify later or on another machine
```

The hash file recorded at the end of FAT lets SAT staff verify that the configuration at site is identical to the accepted FAT baseline, or identify and document each deliberate difference.

### Security Acceptance Items

A security checklist for FAT and SAT typically covers:

- Default accounts and passwords removed or changed, with credentials handed over through an agreed secure process.
- Unused services, ports, and protocols disabled on switches, controllers, and gateways.
- Management access restricted by role, network segment, and protocol (encrypted management protocols preferred over unencrypted ones).
- Firewall and segmentation rules match the approved zone and conduit design, with documented purpose for each rule.
- Time synchronization, logging, and alarm forwarding to the central monitoring system verified.
- Secure configuration backup and restore tested.
- Firmware verified against the approved list, with a record of known vulnerabilities and agreed mitigations.
- Removable media and engineering laptop procedures defined.
- Any vulnerability scan or penetration test conducted only with an agreed scope, a safe configuration for the live plant, and a rollback plan.

### Functional Safety Acceptance Items

When safety functions use the network, FAT and SAT include:

- Verification that safety addresses and parameters match the safety design, using the configuration signatures or checksums reported by the safety devices.
- Fault tests such as communication loss and device removal, with the observed safe state.
- Measurement of the safety function response time against the requirement, typically as a stimulus at the sensor and a measured output response.
- At SAT, proof of every safety loop with real field devices, and recording of the final configuration signatures.

### Automation and Digital Approaches

- **Scripted checks** (configuration audits, ping sweeps, capture analysis) reduce the time of FAT and make results consistent between FAT and SAT.
- **Reusing FAT scripts at SAT** with updated parameters is a direct way to show that nothing changed during transport and installation.
- **Virtual commissioning** uses emulated devices and a plant model to test controller logic and communication before hardware is complete, which shortens the physical FAT [Inference: the benefit depends on the quality of the models].
- **Remote FAT** (video-supported, with shared screens and remote instruments) can reduce travel but needs reliable evidence capture and agreement on witness procedures.
- **Evidence management:** store captures, test reports, and configurations in a controlled repository, with names that include test ID, date, and system version.

### Regulated Environments

In regulated industries such as pharmaceuticals, FAT and SAT results can form part of a validation package (for example installation qualification and operational qualification), and the test documentation must meet stricter requirements for traceability, change control, and record integrity. Check the applicable regulations and the company's validation procedures.

### Common Pitfalls

- **Test procedures written late or not approved,** leading to disputes about what "pass" means.
- **FAT performed on a system that differs from what will be shipped,** such as different firmware or incomplete configuration.
- **Insufficient simulation of field devices,** so that cyclic communication and diagnostics are never exercised at scale.
- **Skipping negative tests,** such as cable pulls, power loss, and malformed input.
- **Changes after FAT without regression testing,** especially firmware updates and "small" configuration edits.
- **Address plan conflicts discovered at SAT,** caused by site systems or DHCP servers that were unknown during design.
- **Transport damage and installation faults,** such as bent pins, crushed cable, and poor shield grounding, found only at SAT.
- **No baseline recorded,** leaving later troubleshooting without a reference.
- **Unrecorded deviations and verbal agreements,** which cannot be audited.
- **Time pressure at SAT,** which tempts teams to accept open items without owners or dates.
- **Ignoring EMC and environmental conditions,** since the factory floor and the plant differ in noise, temperature, and vibration.
- **Test equipment without valid calibration records.**

### Checklist Summary

**Before FAT**

1. Approved test procedures and acceptance criteria.
2. Frozen configuration and firmware baseline.
3. Dry run completed, defects fixed.
4. Simulators, test stands, and calibrated instruments ready.
5. Witnesses and schedule confirmed.

**After FAT**

1. All tests signed, deviations listed with severity and owner.
2. Backups with hashes taken, versions recorded.
3. Items deferred to SAT documented.
4. Shipment release and packing instructions agreed.

**Before SAT**

1. Installation inspected, cables certified, power and grounding checked.
2. Configuration at site matches the FAT baseline, or differences are approved.
3. Field devices installed and ready.
4. Site safety permits and access arranged.

**After SAT**

1. All tests signed, punch list with owners and dates.
2. As-built documents, backups, and credentials handed over.
3. Baseline recorded.
4. Training completed and spare parts delivered.
5. Acceptance certificate signed, warranty period started.

**Conclusion**

Factory and site acceptance testing turn a network design into evidence that the delivered and installed system works. FAT catches configuration, firmware, and functional defects while the system is still under the supplier's control, and SAT verifies the physical installation, real devices, plant integration, and real operating conditions. Their value depends on approved procedures with quantitative criteria, controlled baselines, thorough documentation, disciplined deviation management, and a clear handover that leaves the operator with a reference for the life of the plant.

**Related Topics**

- IEC 62381 and project-level test planning for automation systems
- Structured cabling certification and fiber testing standards
- Network commissioning guidelines of protocol organizations
- Redundancy protocol testing (MRP, RSTP, PRP, HSR)
- Network baseline and monitoring for industrial operations
- Virtual commissioning and digital twins for FAT
- Loop checking and I/O verification procedures
- Safety validation and proof testing
- Change management and regression testing after acceptance
- Validation and qualification in regulated industries