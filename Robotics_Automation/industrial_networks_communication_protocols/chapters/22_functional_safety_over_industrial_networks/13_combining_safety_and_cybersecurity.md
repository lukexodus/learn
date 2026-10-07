## Combining Safety and Cybersecurity


### Overview

Functional safety and cybersecurity protect against different things. **Functional safety** protects people, equipment, and the environment from hazards caused by failures of a system: random hardware faults, systematic design errors, and communication errors. **Cybersecurity** protects a system from intentional, malicious actions that compromise the confidentiality, integrity, or availability of its data and functions. A safety function that was validated against random faults can still be defeated by an attacker who changes a parameter, replaces firmware, or forces a signal. A security measure that is correct in an office network can break a safety function if it adds unbounded delay, blocks a safety frame, or forces a reboot of a safety controller.

In industrial networks the two disciplines meet at a specific point: the **black channel**. Safety protocols such as Safety over EtherCAT (FSoE), PROFIsafe, CIP Safety, and openSAFETY treat the transport as untrusted and detect corruption, loss, repetition, insertion, delay, and masquerade in the endpoint safety layers. These mechanisms are designed against **accidental** errors with a statistical error model. They are not designed to resist an adversary who can read traffic, compute valid CRCs, and craft frames. Safety protocols therefore do not provide authentication or confidentiality, and security must be supplied by other means.

**Key Points**

- Safety certification of a device or protocol does not imply cybersecurity, and security certification does not imply functional safety.
- An attacker who can influence a safety system can cause a hazard without any random failure occurring. Security is therefore a precondition for the validity of the safety argument, not an optional extra.
- Security controls must not invalidate safety timing or fault reactions. Every control that touches the network path of a safety connection must be assessed for its effect on latency, jitter, and availability.
- The two disciplines have conflicting default reactions: safety prefers the **safe state** (usually stopping), while security in IT contexts often prefers continuous operation of essential services or locking out a suspect party. These must be reconciled per function.
- A single integrated risk process with a shared change control is more reliable than two parallel processes.

### Foundational Concepts (Refresher)

| Concept | Concise refresher |
| --- | --- |
| Black channel | A communication approach in which cables, switches, standard controllers, and gateways are assumed to have no safety properties. Safety checks run in the safety layer inside each endpoint. |
| Safe state | A state in which no hazard arises, normally outputs de-energized or torque removed. Safety devices fall back to it on a demand or on any detected fault. |
| SIL / PL | Risk-reduction levels from IEC 61508 and IEC 62061 (SIL 1–4) and ISO 13849-1 (PL a–e). |
| CIA triad | Confidentiality, integrity, and availability, the classic security objectives. |
| Security Level (SL) | A target or achieved level (SL 1–4) in IEC 62443 describing resistance against increasingly capable attackers. |
| Zone and conduit | IEC 62443 model: a **zone** is a group of assets with common security requirements, and a **conduit** is the controlled communication path between zones. |
| Defense in depth | Layered, independent protective measures so that no single failure of a control compromises the system. |
| Threat, vulnerability, risk | A threat is a potential cause of harm, a vulnerability is a weakness it can exploit, and risk combines likelihood and consequence. |
| Systematic failure | A failure caused by a flaw in specification, design, configuration, or procedure. A successful attack on a safety system acts as a systematic or intentional cause. |
| Watchdog | A timer that forces the safe state if a valid safety message does not arrive in time. |

### Standards and Reference Documents

| Document | Relevance |
| --- | --- |
| IEC 62443 series | Security for industrial automation and control systems. Covers organizational requirements (62443-2-1), system requirements and security levels (62443-3-2, 62443-3-3), and secure product development and component requirements (62443-4-1, 62443-4-2). |
| IEC 61508 | Functional safety. Later editions and related guidance acknowledge that security threats can affect safety and call for security analysis where relevant. |
| IEC TR 63069 | Framework for the functional safety and security interface in industrial automation systems (technical report). |
| IEC TR 63074 | Security aspects related to the functional safety of safety-related control systems (technical report). |
| IEC 61511 | Process-sector safety instrumented systems. Includes a requirement to assess security vulnerabilities of the SIS. |
| ISO/SAE 21434 | Road vehicle cybersecurity engineering, an example of a domain where safety and security processes are formally coordinated (relevant for automotive comparison). |
| IEC 61784-3 and profile parts | Safety communication profiles. Defines the error model for accidental faults and notes that security is out of scope. |
| IEC 61784-4 / IEC 62443-based profiles | Security profiles for industrial communication networks [verify current scope and edition]. |
| NIST SP 800-82 | Guide to operational technology security. |
| ISO/IEC 27001 | Information security management, often used for the organizational layer. |

Clause numbers, titles, and edition status change over time. Verify the documents and editions applicable to the project and jurisdiction.

### Differences in Objectives and Assumptions

| Aspect | Functional safety | Cybersecurity |
| --- | --- | --- |
| Protects | People, environment, assets from system hazards | Information and control functions from malicious actors |
| Threat model | Random hardware failures and systematic errors, modeled statistically | Intelligent adversary who adapts, with no fixed statistical distribution |
| Primary objective | Reach and maintain the safe state | Maintain confidentiality, integrity, availability (priority ordering differs between IT and OT) |
| Typical failure reaction | Stop, de-energize | Isolate, authenticate, patch, or keep running essential functions |
| Evidence | Certification, calculated PFH or PFD, validation records | Risk assessment, security levels, penetration tests, secure development evidence |
| Lifecycle behavior | Stable after validation, changes are tightly controlled | Continuous: new vulnerabilities appear after release, patches are needed |
| Change attitude | Resist change to preserve the validated state | Requires timely change (patching, key rotation) to stay secure |
| Failure probability model | Quantifiable (PFH, PFD) | Not reliably quantifiable as a rate |

The last two rows describe the central tension: safety wants a frozen, validated configuration, while security demands regular updates. A combined lifecycle is needed to resolve it.

### How Security Failures Cause Safety Failures

A safety function relies on assumptions. An attacker can invalidate each of them.

| Safety assumption | Attack that breaks it | Possible hazardous result |
| --- | --- | --- |
| The safety program is the validated one | Modify safety logic or parameters through an engineering interface | Interlock removed or logic changed so that a demand is ignored |
| Device identity is correct | Replace a device, spoof addresses, or clone a safety address | A safe input is replaced by a device that always reports "safe" |
| Safety layer errors are accidental | Compute valid CRCs and sequence values and inject crafted frames (masquerade) | A forged "all clear" message enables an output |
| Firmware is genuine | Install malicious or downgraded firmware | Safety diagnostics disabled |
| The network path delivers frames in time | Flood the network to cause delay or loss (denial of service) | Repeated safe-state trips (availability loss), or a response time above its bound if timing assumptions are violated |
| Time is correct | Manipulate time synchronization | Time-supervision mechanisms behave incorrectly [protocol-dependent] |
| Standard and safe data domains are separated | Use a compromised standard controller to feed crafted data into a safety interface | A non-safe signal influences a safety decision |
| Bypasses and maintenance modes are controlled | Activate a maintenance or override mode remotely | Protection defeated without anyone on site |
| Diagnostics and alarms are trustworthy | Suppress or falsify diagnostic messages | Operators unaware of a degraded safety function |
| Operators act on genuine information | Alter HMI displays | Wrong operator decisions |

A safety integrity claim that does not account for these cases rests on an incomplete threat model.

### How Security Controls Can Harm Safety

| Security control | Potential harm to safety | Mitigation |
| --- | --- | --- |
| Deep packet inspection or intrusion prevention on the safety path | Adds latency and jitter, may drop or delay safety frames, may reset connections on false positives | Place such controls outside the safety segment, or use passive monitoring (taps, mirror ports), and re-measure response time with the control in place |
| Firewalls with stateful tracking | Connection table limits or timeouts break long-lived connections | Use dedicated rules and sized tables for safety traffic, validate under load |
| Encryption or authentication added to the safety path | Adds processing time and changes frame sizes | Account for the added time in the response time budget, and use only combinations that the safety device manufacturer supports |
| Automatic patching and reboots | Unplanned restart of a safety controller or remote node | Controlled maintenance windows, validated patch procedure, safe state handling during restart |
| Account lockout and password expiry | Locks out the person who must acknowledge or reset a safety function in an emergency | Role design that preserves emergency access, separate procedures |
| Antivirus and endpoint agents on engineering stations | Scans interfere with real-time tools or with safety project signature checks | Use application allow-listing, validated exclusions |
| Network segmentation changes | New hops or load change timing | Treat topology changes as safety-relevant changes |
| Network time protocol hardening | Time source changes affect time-based supervision | Validate time architecture against the protocol's requirements |
| Remote access with approval workflows | Delays access needed for urgent maintenance | Defined emergency procedure with logging |
| Logging at high volume | Extra load on constrained devices | Rate limit, use dedicated logging path |

The rule is that any change made for security on the path or the endpoints of a safety connection triggers the impact analysis and re-validation process that safety changes require.

### Integrated Risk Assessment

Safety and security risk assessment should share inputs and results.

```mermaid
flowchart TD
    A["Define system under consideration and boundaries"] --> B["Hazard and risk analysis: safety functions, SIL or PL"]
    A --> C["Security risk assessment: assets, threats, vulnerabilities"]
    B --> D["Identify safety functions whose failure causes harm"]
    C --> E["Identify threats that could affect those functions"]
    D --> F["Joint analysis: can a security event cause a hazardous event?"]
    E --> F
    F --> G["Derive security requirements for safety-relevant assets: zones, conduits, target SL"]
    F --> H["Derive safety requirements for security measures: timing, failure reaction"]
    G --> I["Design: safety layer plus security controls"]
    H --> I
    I --> J["Joint verification and validation"]
    J --> K["Operation: proof tests, patching, monitoring, incident response"]
    K --> L{"Change, vulnerability, or incident?"}
    L -- "Yes" --> F
    L -- "No" --> K
```

**Procedure**

1. **Identify safety-relevant assets**: safety controllers, safe I/O, safe drives, engineering stations holding safety projects, programming interfaces, and the network paths between them.
2. **Assess threats to those assets** using a recognized method, considering attacker capability and access paths (remote, adjacent network, physical, supply chain, insider).
3. **Evaluate the consequence in safety terms**: for each plausible attack, determine whether it can defeat or degrade a safety function and the resulting severity.
4. **Set security requirements** (target security level per zone and conduit) based on the **safety consequence**. A zone whose compromise can cause serious injury warrants a higher target than its IT value alone suggests.
5. **Set safety requirements on security measures**: maximum added delay, required behavior on failure, and allowed interactions with safety traffic.
6. **Verify and validate both** in one plan.

**Example: Joint Analysis Table (illustrative)**

| Safety function | Attack scenario | Safety consequence | Security measure | Residual concern |
| --- | --- | --- | --- | --- |
| Guard door interlock (PL d) | Attacker modifies the safety project to ignore door input | Door open during motion, serious injury | Write protection of the safety program, signature check, role-based access, engineering station hardening | Insider with legitimate access |
| Emergency stop chain | Forged frame reports "e-stop released" | Machine enabled while stop is active | Network segmentation, restricted access to the safety network, device authentication where the product supports it, hardwired layer for the e-stop | Residual risk from insider with physical access |
| Light curtain via remote I/O | Network flooding delays safety frames | Spurious trips, or lost availability | Rate limiting, traffic prioritization, dedicated safety VLAN or physical segment | Flooding from inside the zone |
| Safe drive STO | Malicious firmware on drive | STO function disabled | Signed firmware, controlled update procedure, supply chain controls | Trust in the manufacturer's signing process |

### Architecture for Combined Safety and Security

#### Zones and Conduits

The IEC 62443 zone and conduit model maps naturally onto safety architecture. Devices that share a safety function and the same security requirements form a **safety zone**. The communication paths to other zones are **conduits**, which carry the security controls.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 840 420" width="840" height="420" font-family="sans-serif" font-size="13">
<title>Safety Zone with Security Conduits (svg_diagram)</title>
<text x="420" y="26" text-anchor="middle" font-weight="bold" font-size="15">Safety Zone with Security Conduits (svg_diagram)</text>
<rect x="20" y="50" width="200" height="320" rx="8" fill="#eeeeee" stroke="#333" stroke-width="2" />
<text x="120" y="74" text-anchor="middle" font-weight="bold">Enterprise / IT zone</text>
<rect x="40" y="95" width="160" height="40" rx="5" fill="#fff" stroke="#999" />
<text x="120" y="120" text-anchor="middle">Business systems</text>
<rect x="40" y="150" width="160" height="40" rx="5" fill="#fff" stroke="#999" />
<text x="120" y="175" text-anchor="middle">Remote access gateway</text>
<rect x="270" y="50" width="200" height="320" rx="8" fill="#fff3e0" stroke="#e65100" stroke-width="2" />
<text x="370" y="74" text-anchor="middle" font-weight="bold">Control zone (standard)</text>
<rect x="290" y="95" width="160" height="40" rx="5" fill="#fff" stroke="#e65100" />
<text x="370" y="120" text-anchor="middle">Standard PLC / HMI</text>
<rect x="290" y="150" width="160" height="40" rx="5" fill="#fff" stroke="#e65100" />
<text x="370" y="175" text-anchor="middle">Engineering station</text>
<rect x="520" y="50" width="300" height="320" rx="8" fill="#e8f4e8" stroke="#2e7d32" stroke-width="3" />
<text x="670" y="74" text-anchor="middle" font-weight="bold">Safety zone (highest target SL)</text>
<rect x="540" y="95" width="260" height="40" rx="5" fill="#fff" stroke="#2e7d32" />
<text x="670" y="120" text-anchor="middle">Safety controller (FSoE / PROFIsafe master)</text>
<rect x="540" y="150" width="260" height="40" rx="5" fill="#fff" stroke="#2e7d32" />
<text x="670" y="175" text-anchor="middle">Remote safe I/O and safe drives</text>
<rect x="540" y="205" width="260" height="40" rx="5" fill="#fff" stroke="#2e7d32" />
<text x="670" y="230" text-anchor="middle">Safety network (black channel)</text>
<text x="670" y="280" text-anchor="middle" font-size="12">Safety layer: accidental errors</text>
<text x="670" y="298" text-anchor="middle" font-size="12">Security controls: intentional threats</text>
<line x1="220" y1="170" x2="268" y2="170" stroke="#b71c1c" stroke-width="3" marker-end="url(#s1)" />
<text x="244" y="160" text-anchor="middle" font-size="11" fill="#b71c1c">firewall</text>
<line x1="470" y1="170" x2="518" y2="170" stroke="#b71c1c" stroke-width="3" marker-end="url(#s1)" />
<text x="494" y="160" text-anchor="middle" font-size="11" fill="#b71c1c">firewall</text>
<text x="420" y="400" text-anchor="middle" font-size="12">Red arrows are conduits with security controls. Safety traffic stays inside the safety zone.</text>
</svg>

**Design principles**

- Keep **safety traffic inside a dedicated zone** (separate physical network or a strictly controlled segment). The fewer devices and paths touch it, the smaller the attack surface and the more predictable its timing.
- Allow only the **minimum conduits** into the safety zone: typically the interface to the standard controller for status data and the engineering access path.
- Make the engineering path to the safety controller a **controlled conduit**: authenticated users, logged sessions, and an explicit action to enable program changes.
- Prefer **unidirectional or data-diode style** exports for diagnostics leaving the safety zone where the architecture allows it, to avoid a return path for attacks.

#### Defense in Depth for Safety Systems

| Layer | Example measures |
| --- | --- |
| Physical | Locked cabinets, tamper-evident seals, controlled access, port blocking on switches and devices, key switches for mode selection |
| Network | Segmentation, VLANs, firewalls at conduits, disabled unused ports, restricted protocols, passive monitoring |
| Device | Secure boot and signed firmware where available, disabled unused services, role-based access, program write protection, change-detection |
| Application | Safety project signature verification, certified function blocks, separation of safe and standard data, input validation at interfaces |
| Organizational | Change management, access control procedures, incident response, supplier management, training |
| Independent safety layer | Hardwired emergency stop or independent safety function so that a total network compromise still leaves a protective path for the highest risks |

The last layer matters: for the highest-risk functions, a **non-networked, hardwired** protective path provides independence from any network attack.

### Safety Protocol Security Capabilities

Standardized safety protocols are designed for accidental errors. They provide:

- CRCs and sequence mechanisms that detect random corruption, repetition, loss, and misordering.
- Addressing and connection identifiers that detect mis-delivery and misconfiguration.
- Watchdogs for delay and loss.

They typically **do not** provide:

- Authentication of the sender against a deliberate impersonator.
- Confidentiality of frame contents.
- Protection against an attacker who knows the CRC polynomial, the frame format, and the expected counters, which are all published.

CRC-based protection is **not** a cryptographic integrity mechanism. A CRC detects accidental bit changes. An adversary can recompute a valid CRC after altering data. The residual error model in IEC 61784-3 assumes random bit errors, so its probability figures do not apply to a deliberate attack [IEC 61784-3 scope; verify against the profile in use].

| Capability | Safety protocol layer | Needed from security layer |
| --- | --- | --- |
| Detect random corruption | Yes | Not primary |
| Detect replay by accident (stale frame) | Yes (sequence) | Not primary |
| Detect deliberate replay by a capable adversary | Not designed for it | Authenticated, fresh messages |
| Authenticate sender | Address and connection identity only (not cryptographic) | Device and message authentication |
| Confidentiality | No | Encryption where needed |
| Prevent unauthorized configuration | Project signature and some device protection | Access control, authentication, audit |
| Resist denial of service | Watchdog turns it into a safe-state trip | Rate limiting, segmentation, availability protection |

Some vendors and standard groups are developing or have published secured variants or complementary mechanisms (for example secure channels for the surrounding fieldbus, or authenticated device onboarding). Their availability, certification status, and effect on timing vary by product and edition. Verify with the manufacturer before relying on them [Unverified for any specific product].

### Denial of Service: When Safety and Availability Meet

A denial-of-service attack on a safety network typically cannot cause a hazard directly, because the watchdog drives the system to the safe state. The consequence is an **availability** loss: the machine stops. This is a successful safety reaction, but it is also a successful attack on production, and repeated stops invite operators to bypass or defeat safety functions to keep running. A secure design therefore treats availability as a safety-relevant property:

- Size watchdogs from timing analysis and test them under attack-like load.
- Isolate and prioritize safety traffic so that standard traffic cannot starve it.
- Enable broadcast and multicast storm control and port rate limiting.
- Log and alert on repeated safe-state trips and treat a rising trend as a possible security incident.

**Example: Watchdog Margin Under Load**

Assume a safety connection with a 10 ms watchdog, a 1 ms network cycle, and a measured worst-case jitter of 2 ms in normal conditions. A rate-limited, prioritized design may keep jitter below 3 ms during a traffic flood, while an unprioritized network may exceed the watchdog and trip the connection:

$$t_{C,worst} + T_{jitter} + n_{loss}\,T_{cycle} \le T_{WD}$$

With $t_{C,worst} = 2\,ms$, $T_{jitter} = 3\,ms$, $n_{loss} = 2$, and $T_{cycle} = 1\,ms$:

$$2 + 3 + 2 \cdot 1 = 7\,ms \le 10\,ms$$

The margin holds only if the measured jitter assumption holds under the worst expected traffic.

### Secure Engineering and Configuration Management

The engineering station that holds the safety project is among the most valuable targets, because compromise there allows a quiet change to the safety logic.

**Controls**

- **Separate credentials** for safety program access and for standard program access, with strong authentication and individual accountability.
- **Program verification**: after every download, compare the displayed project signature with the recorded validated value, and block activation on mismatch.
- **Write protection** of the safety controller when not in a maintenance window, using a key switch, physical mode selector, or a software lock with controlled unlock.
- **Hardened engineering stations**: application allow-listing, restricted internet access, no unmanaged removable media, controlled software tooling versions.
- **Backups** of the validated project and parameters stored in a protected location, with integrity values recorded separately.
- **Change control**: every change to safety logic, parameters, firmware, network topology, or security controls on the safety path goes through impact analysis and re-validation.
- **Audit logging** of access and changes with time synchronization and retention.

**Example: Configuration Integrity Check (conceptual)**

The following Python sketch (Python 3.8 or later) compares exported project and parameter files against a recorded baseline of SHA-256 digests. It is an illustration for a maintenance workflow. It does not replace the safety controller's own project signature or the vendor's verification procedure.

```python
import hashlib
import json
import sys
from pathlib import Path


def sha256_of(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()


def verify(baseline_file: Path, root: Path) -> bool:
    baseline = json.loads(baseline_file.read_text(encoding="utf-8"))
    ok = True
    for rel, expected in baseline.items():
        p = root / rel
        if not p.is_file():
            print(f"MISSING  {rel}")
            ok = False
            continue
        actual = sha256_of(p)
        status = "OK      " if actual == expected else "MISMATCH"
        if actual != expected:
            ok = False
        print(f"{status} {rel}")
    return ok


if __name__ == "__main__":
    # usage: python verify_baseline.py baseline.json /path/to/exported/project
    if len(sys.argv) != 3:
        print("usage: verify_baseline.py <baseline.json> <project_dir>")
        sys.exit(2)
    sys.exit(0 if verify(Path(sys.argv[1]), Path(sys.argv[2])) else 1)
```

**Output**

```plaintext
OK       safety_project.xml
OK       io_parameters.json
MISMATCH firmware_manifest.json
```

The sketch confirms that files match a baseline. The baseline itself must be stored and protected separately, and a hash comparison proves only that content equals the recorded content, not that the recorded content was correct.

### Firmware, Patching, and Lifecycle

Safety and security meet most visibly in updates.

| Issue | Handling |
| --- | --- |
| Vulnerability announced for a safety device | Assess exposure and consequence with the manufacturer's advisory. Apply compensating measures (segmentation, access restriction) while a validated update is prepared. |
| Firmware update for a safety device | Check that the new version is covered by the certificate's conditions of use. Follow the manufacturer's procedure. Re-validate according to the impact analysis. |
| Patch to standard components on the same network | Assess the effect on timing and on the safety interface. |
| Unsupported or end-of-life components | Plan replacement. Increase isolation in the meantime. |
| Secure boot and signed firmware | Prefer devices that support them. Verify that the signing and key management processes are trustworthy. |
| Key and certificate management | Plan renewal and revocation without disrupting safety connections [relevant only where products use credentials]. |
| Software bill of materials | Request it from suppliers to identify exposure to published vulnerabilities. |

The conflict between "never change a validated system" and "patch quickly" is handled by a **pre-agreed, risk-based procedure**: classify the vulnerability by exploitability and safety consequence, choose compensating controls for the interim, and schedule a validated update with defined test scope.

### Security Level and Safety Integrity Level: Related but Not Equivalent

Teams often ask whether SL 3 corresponds to SIL 3. It does not.

| Property | SIL / PL | Security Level (IEC 62443) |
| --- | --- | --- |
| What it measures | Required reduction of risk from failures, with a quantified failure rate target | Resistance to attacks of increasing capability and resources |
| Basis | Probability of dangerous failure | Attacker capability, motivation, and means |
| Quantification | PFH or PFD limits | Qualitative requirements, no failure rate |
| Applies to | A safety function | A zone, conduit, system, or component |

The two are linked only through the risk analysis: the safety consequence of a compromise influences the required security level of the zones that contain the safety function. A high SIL does not by itself require SL 4, and an SL 4 zone does not provide any SIL.

### Incident Response and Safe-State Coordination

An incident response plan for a plant with safety systems needs answers to questions that a pure IT plan does not ask.

| Question | Typical answer |
| --- | --- |
| Is isolating the network a safe action? | It may trip safety connections and stop the machine, which is the safe state. This must be confirmed per machine, because stopping some processes abruptly can itself cause a hazard (for example batch reactors, hot processes). |
| Who may authorize shutdown for security reasons? | A defined role with knowledge of the process, not only the IT security team. |
| Can a suspect safety controller be restarted? | Only with a defined procedure that keeps the process in a safe state during the restart and re-verifies the project signature. |
| How is the safety state verified after an incident? | By comparing configuration with the baseline and performing a defined subset of validation tests or a full proof test, depending on what was affected. |
| How are bypasses controlled during recovery? | By the same procedure as normal operation, with a documented authorization and a removal check. |

```mermaid
stateDiagram-v2
    [*] --> Normal
    Normal --> Suspected: Security alert or anomalous safety diagnostics
    Suspected --> Contained: Isolate zone and move process to a safe state
    Suspected --> Normal: False positive, documented
    Contained --> Investigated: Collect logs, compare configuration baseline
    Investigated --> Recovered: Restore validated project and firmware
    Recovered --> Verified: Re-validate affected safety functions, proof test subset
    Verified --> Normal: Release with authorization and bypass removal check
```

### Worked Example: Machine with Remote Maintenance

**Scenario:** A packaging machine uses a safety controller, remote safe I/O, and two safe drives. The machine builder needs remote diagnostic access for service. The safety controller shares a physical network with standard I/O.

**Findings of the joint analysis (illustrative)**

| Finding | Risk | Decision |
| --- | --- | --- |
| Remote access reaches the standard PLC and, through it, the engineering interface of the safety controller | An attacker could modify safety logic from the internet | Remote access terminates at a gateway in a DMZ. Only the standard controller diagnostics are reachable. Access to the safety engineering interface requires a local, physical enable (key switch) and is not available remotely. |
| Standard and safety traffic share switches without prioritization | Flooding could trip safety connections and cause repeated stops | Safety devices move to a dedicated physical segment behind the safety controller's own interface. Standard devices stay on the standard segment. |
| Engineering station is a general-purpose laptop | A compromised laptop could download a modified safety project | A hardened, managed engineering station is designated. The project signature is compared with the validated value after every download. |
| Emergency stop signal travels only over the network | A network compromise could defeat the stop | The emergency stop also drops the contactor supply through a hardwired path, which is independent of the network. |
| Firmware updates are performed ad hoc | Possible unvalidated firmware in the safety devices | A written procedure ties updates to the manufacturer's certificate conditions and to a re-validation scope. |

**Resulting architecture (summary)**

| Zone | Contents | Conduits |
| --- | --- | --- |
| Enterprise / remote | Service workstation | VPN with multi-factor authentication to the DMZ |
| DMZ | Remote access gateway, logging | Firewall to the control zone with allow-listed diagnostic protocols only |
| Control zone | Standard PLC, HMI | Firewall to the safety zone, allowing status exchange only |
| Safety zone | Safety controller, remote safe I/O, safe drives | Local engineering port, key switch enabled, no remote path |

**Validation additions**

- Verify the response time again, with the new firewall and segmentation in place.
- Test that traffic flooding on the standard segment does not trip safety connections.
- Test that the safety controller refuses a program download when the key switch is in the run position.
- Include the remote access procedure and the incident response steps in the proof test and training plans.

### Combined Verification and Validation

Add the following to the safety validation plan when security matters to the safety argument:

| Activity | Purpose |
| --- | --- |
| Review of zone and conduit design against the joint risk analysis | Confirm that safety zones are protected as the analysis requires |
| Firewall and switch rule review | Confirm that only the intended flows reach the safety zone |
| Penetration test or vulnerability scan on a representative test system | Find weaknesses without risking the production machine. Do not scan live safety networks with aggressive tools, because some devices fail unpredictably under such traffic. |
| Timing test with security controls active | Confirm the response time budget still holds |
| Flood and fault tests | Confirm that watchdog reactions and availability meet the design |
| Access control test | Confirm that safety program changes need the intended authorization |
| Backup and restore test | Confirm that a validated project and parameters can be restored and verified |
| Incident response exercise | Confirm roles, procedures, and safe-state handling |

Passive monitoring and analysis of captured traffic from a mirror port is generally safer than active scanning on a safety network.

### Common Mistakes

| Mistake | Consequence |
| --- | --- |
| Assuming a certified safety protocol provides authentication or encryption | Forged or altered frames by a capable attacker are not covered by the safety layer's error model |
| Treating a CRC as a security mechanism | The CRC is recomputable by an adversary |
| Equating SIL with Security Level | Wrong requirements, false assurance |
| Placing intrusion prevention or deep inspection inline on the safety path without timing re-validation | Added latency, false-positive drops, unplanned trips |
| Applying IT patch and reboot policies to safety devices | Unplanned stops, unvalidated firmware |
| Leaving the safety controller's engineering interface reachable from the standard network | A single compromised workstation can change the safety logic |
| Using shared credentials for safety program access | No accountability, easy abuse |
| Ignoring physical security (open ports, no cabinet locks, no mode switch protection) | Easy local tampering |
| No independent protective layer for the highest risks | A single network compromise defeats all protection |
| Running separate, unconnected safety and security processes | Conflicting requirements and uncoordinated changes |
| Aggressive active scanning of live safety networks | Device faults or trips |
| No incident response plan that considers process safe states | Shutdown or isolation actions that create a new hazard |

### Design Best Practices

- Perform the **safety and security risk assessments together**, and let the safety consequence set the security target of each zone.
- Keep safety traffic in a **dedicated, minimal zone**, with few and well-controlled conduits.
- Treat the **engineering path** to the safety controller as the most sensitive conduit: authenticate, log, require a deliberate local enable, and verify the project signature after each download.
- Preserve **independent hardwired protection** for the highest-risk functions.
- Assess every security measure on the safety path for **timing and failure reaction**, and re-measure the response time.
- Prefer **passive monitoring** to inline inspection on the safety segment.
- Use **devices with security features** (signed firmware, access control, disabled unused services) and request security documentation, such as an IEC 62443-4-2 component assessment or an SBOM, from suppliers.
- Define a **risk-based update procedure** that reconciles patching with validated configurations.
- Keep a **single change management process** that covers both safety and security impacts.
- Plan **incident response** with the process owner, including safe-state handling and restart verification.
- Train engineers and operators in both disciplines, and make clear that bypassing a safety function to work around a security or availability problem is itself a safety incident.

### Limitations and Assumptions

- Standards in this area are evolving. Technical reports (such as IEC TR 63069 and IEC TR 63074) are guidance, not normative requirements, and editions change. Verify the current documents and any sector-specific or legal requirements (for example machinery or cyber resilience regulations in the relevant jurisdiction).
- Security cannot be expressed as a probability of failure, so combining it quantitatively with PFH or PFD figures is not meaningful. Joint assessment is qualitative and risk-based.
- The security capabilities, secured protocol variants, and timing effects of specific products vary. The manufacturer's documentation and certificates govern.
- The example architectures and tables are illustrative. Real projects need a site-specific risk assessment.
- No combination of controls guarantees immunity from attack. The aim is to reduce risk to an acceptable level, to detect compromise, and to ensure that a successful attack still leads to a safe outcome where possible.

**Conclusion**

Safety protocols guard against accidental errors on an untrusted channel, and cybersecurity guards against deliberate attack. Neither covers the other, yet a safety argument holds only if the safety program, devices, and communication cannot be altered or forged by an adversary. Combining them means analyzing both risks together, placing safety functions in tightly controlled zones, protecting the engineering and update paths, validating the timing and fault reactions of every security control that touches the safety path, preserving an independent hardwired layer for the highest risks, and running one change management and incident response process. With that discipline, the safe state remains the outcome of both random faults and malicious interference.

**Related Topics**

- IEC 62443 zones, conduits, and security level assignment for safety-relevant assets
- Secure remote access architecture for industrial machines
- Authentication and secure channel extensions for industrial Ethernet protocols
- Threat modeling methods for industrial control systems
- Secure boot, signed firmware, and key management in embedded safety devices
- Network segmentation, DMZ design, and firewall rule engineering for OT
- Passive network monitoring and anomaly detection in industrial networks
- Patch management and vulnerability handling for validated safety systems
- Safety validation and proof testing with security controls in place
- Cyber resilience and incident response planning for process and machine safety