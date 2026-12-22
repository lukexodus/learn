## Safety and Security Design Patterns


### Overview

Cyber-Physical Systems (CPS) in Industry 4.0 couple computation and networking with physical processes, so a defect or an attack can produce physical harm, environmental damage, or production loss. Two complementary disciplines address this:

- **Safety**: Protection of people, assets, and the environment from harm caused by the system (the system must not harm the world, including through random hardware faults and systematic design faults). Governed by standards such as IEC 61508, ISO 26262, ISO 13849, IEC 62061, IEC 61511, and DO-178C.
- **Security**: Protection of the system from harm caused by intentional, malicious actions (the world must not harm the system). Governed by standards such as IEC 62443, ISO/SAE 21434, NIST SP 800-82, and NIST SP 800-53.

A **design pattern** is a reusable, proven architectural solution to a recurring design problem, documented with its intent, structure, consequences, and trade-offs. Safety and security patterns are architectural tactics that establish fault tolerance, fault detection, controlled failure, isolation, authentication, confidentiality, integrity, and resilience.

**Key Points**

- Safety addresses **accidental** faults with probabilistic models; security addresses **intentional** adversaries who adapt, so probabilistic independence assumptions do not hold.
- Safety and security interact: a security breach can violate a safety goal, and a safety mechanism (for example, an emergency override) can become an attack surface. Co-engineering is required.
- Patterns are combined into **defense in depth**: multiple independent layers so that no single failure or compromise leads to a hazardous event.
- Patterns have costs (latency, complexity, resources, availability) that must be weighed against the assessed risk (SIL, ASIL, PL, or security level SL-T).

---

### Core Concepts

#### Safety vs. Security Terminology

| Concept | Safety Perspective | Security Perspective |
| --- | --- | --- |
| Cause | Random hardware fault, systematic fault, misuse | Attacker action, vulnerability exploitation |
| Model | Fault, error, failure; failure rates | Threat, vulnerability, attack, asset, risk |
| Assurance level | SIL (IEC 61508), ASIL (ISO 26262), PL (ISO 13849) | Security Level SL 1 to 4 (IEC 62443), CAL (ISO/SAE 21434) |
| Analysis methods | FMEA, FTA, HAZOP, STPA, DFA | STRIDE, attack trees, TARA, threat modeling |
| Key property | Absence of unacceptable risk of harm | Confidentiality, integrity, availability (CIA), authenticity |
| Priority in OT | Safety and availability first | Historically availability > integrity > confidentiality (reverse of typical IT) |

#### Risk Quantification

Risk combines likelihood and consequence:

$$R = P(\text{event}) \times S(\text{consequence})$$

For safety, IEC 61508 low-demand mode expresses the requirement as a target average probability of failure on demand (PFDavg); for a 1oo1 channel with dangerous undetected failure rate $\lambda_{DU}$ and proof-test interval $T_1$:

$$PFD_{avg} \approx \frac{\lambda_{DU} \, T_1}{2}$$

For security, likelihood is not a stable statistical rate; it depends on attacker capability, motivation, and exposure. Risk ratings are therefore typically ordinal (for example, attack feasibility levels from TARA) and updated over time.

#### Safe State and Fail-Safe Behavior

A **safe state** is a system condition that is free from unreasonable risk. Examples: de-energized actuator, Safe Torque Off (STO), closed valve, stopped conveyor. Not every system has a passive safe state (an aircraft cannot simply stop), in which case **fail-operational** designs are needed.

| Behavior | Description | Example |
| --- | --- | --- |
| Fail-safe | On failure, move to safe state | Emergency stop, normally-closed valve |
| Fail-silent | On failure, cease outputs | Duplex node with comparison |
| Fail-operational | Continue with full or reduced function after failure | Steer-by-wire with redundant channels |
| Fail-secure | On failure, keep protection in place | Access door stays locked on power loss |
| Fail-open | On failure, permit access | Fire exit unlocks on power loss |

The fail-safe and fail-secure choices can conflict (a fire door must open for people, but a data-center door should stay locked); the resolution is a risk-based decision documented in the safety and security concepts.

#### Safety-Security Interaction

```mermaid
flowchart LR
    ATT[Attacker] -->|exploits vulnerability| SEC[Security Failure]
    SEC -->|corrupts data, commands, timing| FUNC[Functional Misbehavior]
    FUNC -->|leads to| HAZ[Hazardous Event]
    HAZ --> HARM[Harm to People / Environment / Assets]
    FAULT[Random / Systematic Fault] --> FUNC
    SAFE[Safety Mechanisms] -.->|detect / contain| FUNC
    SECM[Security Mechanisms] -.->|prevent / detect| SEC
```

Interaction types commonly distinguished:

1. **Security enables safety**: Authentication and integrity protection prevent malicious commands from causing hazards.
2. **Safety enables security**: Isolation and fail-safe reactions limit the impact of a compromise.
3. **Conflict**: Encryption adds latency that can violate a fault tolerant time interval (FTTI); frequent security patching may invalidate a certified safety configuration; safety overrides may bypass authentication.
4. **Independence**: Some requirements are unrelated and must be traced separately.

---

### Safety Design Patterns

#### 1. Redundancy Patterns

| Pattern | Structure | Fault Tolerance | Notes |
| --- | --- | --- | --- |
| **Homogeneous redundancy** | Identical replicas | Random hardware faults | Vulnerable to common-cause and systematic faults |
| **Heterogeneous / diverse redundancy** | Different hardware or software implementations | Also reduces systematic and common-cause faults | Higher cost; diversity effectiveness is limited when specifications are shared |
| **1oo2 (one-out-of-two)** | Two channels, either can trigger the safe action | Safe failure on one channel | Higher spurious trips |
| **2oo2** | Both channels must agree to act | Higher availability, lower safety | Used when spurious trips are costly and other measures exist |
| **2oo3 (TMR)** | Three channels with majority voting | Masks one fault, continues operation | Voter must be independent or replicated |
| **Standby (hot/warm/cold)** | Backup takes over on failure detection | Depends on detection and switchover time | State synchronization needed |

TMR reliability with a perfect voter and independent replicas of reliability $R$:

$$R_{TMR} = 3R^2 - 2R^3$$

This exceeds the single-unit reliability only when $R > 0.5$. Common-cause failures are commonly modeled with the beta-factor, where a fraction $\beta$ of the total failure rate $\lambda$ affects all channels simultaneously, bounding the achievable benefit:

$$\lambda_{CCF} = \beta\,\lambda$$

#### 2. Monitor-Actuator (Command/Monitor) Pattern

A **function channel** computes the command and an independent **monitor channel** checks plausibility or recomputes a simplified version. On disagreement, the monitor forces the safe state.

```mermaid
flowchart LR
    IN[Sensors] --> CMD[Command Channel: full function]
    IN --> MON[Monitor Channel: simplified, independent]
    CMD -->|command| SW{Safety Switch / Enable}
    MON -->|enable or veto| SW
    SW --> ACT[Actuator]
    SW -.->|veto| SAFE[Safe State]
```

Variants include 1oo1D (one channel with diagnostics), 1oo2D, and the "E-Gas" three-level monitoring concept in automotive engine control (function level, function monitoring level, controller monitoring level). The monitor should be simpler and of equal or higher integrity than the function, and should not share faults (clock, power, software) with it.

#### 3. Watchdog Pattern

A watchdog detects hung or misbehaving software by requiring periodic, correct "kicks".

| Type | Checks |
| --- | --- |
| **Simple timeout watchdog** | A kick arrives within a time window |
| **Window watchdog** | A kick arrives neither too early nor too late |
| **Q&A (challenge-response) watchdog** | External device asks questions the software must answer correctly, verifying program flow |
| **Logical / program-flow supervision** | Checkpoints are visited in the expected order |
| **Alive and deadline supervision** (AUTOSAR WdgM) | Counts of checkpoints and elapsed time between them |

The watchdog must be independent of the supervised function (external device, separate clock) and must trigger a defined reaction (reset, safe state) within the FTTI:

$$t_{detect} + t_{react} \le \text{FTTI}$$

#### 4. Safe State and Emergency Stop Pattern

- **Safe Torque Off (STO)**, **Safe Stop 1/2 (SS1/SS2)**, and **Safely Limited Speed (SLS)** are drive-integrated safety functions (IEC 61800-5-2).
- Hard-wired or dual-channel safety circuits provide a path to the safe state that does not depend on complex software.
- Fault reactions are staged: warning, degraded operation, controlled stop, immediate stop.

#### 5. Error Detection and Correction Patterns

| Mechanism | Purpose |
| --- | --- |
| ECC memory (SECDED) | Correct single-bit and detect double-bit errors |
| CRC / checksums | Detect data corruption |
| Lockstep dual-core | Detect execution errors by cycle-delayed comparison |
| Memory and CPU built-in self test (BIST, LBIST/MBIST) | Detect latent hardware faults at start-up or periodically |
| Range and plausibility checks | Detect invalid sensor values |
| Analytical redundancy | Compare sensor values against a model-based estimate |
| Program-flow monitoring | Detect control-flow errors |
| Stack and memory guards | Detect overflow |

#### 6. Graceful Degradation Pattern

When a component fails, the system continues with reduced capability. Degradation levels are predefined in a state machine, with each level having its own hazard analysis.

```mermaid
stateDiagram-v2
    [*] --> Normal
    Normal --> Degraded: non-critical fault detected
    Degraded --> Limp: further fault or sensor loss
    Limp --> SafeStop: critical fault or timeout
    Degraded --> Normal: fault cleared and verified
    Normal --> SafeStop: critical fault
    SafeStop --> [*]
```

#### 7. Simplex / Runtime Assurance Pattern

A high-performance but unverified controller is paired with a simple, formally verified **safety controller** and a **decision module** that switches to the safety controller when the system state approaches the boundary of a certified safe (recoverable) region.

```mermaid
flowchart LR
    ST[Plant State] --> DM{Decision Module}
    ST --> HPC[High-Performance Controller: complex, unverified]
    ST --> SC[Safety Controller: simple, verified]
    HPC --> DM
    SC --> DM
    DM -->|selected command| PLANT[Plant]
    PLANT --> ST
```

The switching condition is typically derived from a Lyapunov function $V(x)$ for the safety controller: the decision module switches when $V(x) \ge c_{switch}$ where $\{x : V(x) \le c_{max}\}$ is a set from which the safety controller can guarantee invariance, with $c_{switch} < c_{max}$ leaving margin for decision latency. This pattern is widely used for machine-learning-enabled controllers, where the learned component cannot be fully verified.

#### 8. Safety Shell / Safety Envelope Pattern

An independent layer enforces limits (position, speed, force, temperature, energy) irrespective of upstream commands. It sits between the application and the actuators, for example a safety PLC that clamps setpoints or a robot controller enforcing speed-and-separation limits (ISO 10218, ISO/TS 15066).

#### 9. Partitioning and Isolation Pattern

Fault containment regions and spatial, temporal, and communication partitioning (MPU/MMU, hypervisors, ARINC 653 windows, AUTOSAR OS timing protection) provide freedom from interference between functions of different criticality. See also the security counterpart, segmentation.

#### 10. Black Channel Pattern

Safety communication treats the underlying network as untrusted and detects corruption, repetition, loss, insertion, reordering, delay, and masquerade at the endpoints.

| Threat | Countermeasure |
| --- | --- |
| Corruption | CRC |
| Repetition, loss, insertion, reordering | Sequence counter |
| Delay | Timeout |
| Masquerade | Connection/data ID |
| Wrong address | Source and destination identifiers |

Implementations include PROFIsafe, CIP Safety, FSoE (Safety over EtherCAT), and AUTOSAR E2E. Note that these mechanisms address accidental faults; they do **not** by themselves provide authentication against a deliberate attacker who can recompute CRCs, so they must be complemented with security measures.

#### 11. Diverse Redundancy and N-Version Pattern

Independent teams implement the same specification with different algorithms, languages, or hardware. The benefit is limited by shared specifications and correlated human errors; [Inference: empirical studies suggest less independence than the ideal model assumes, so credit for diversity should be justified case by case].

#### 12. Time-Triggered / Deterministic Execution Pattern

A statically scheduled execution environment produces predictable timing and simplifies detection of omissions and timing faults, with bus guardians containing babbling-idiot faults.

---

### Security Design Patterns

#### Foundational Principles

| Principle | Meaning |
| --- | --- |
| **Least privilege** | Each entity gets only the permissions it needs |
| **Defense in depth** | Multiple independent layers of protection |
| **Fail secure / secure by default** | Deny by default, secure initial configuration |
| **Complete mediation** | Every access is checked |
| **Separation of duties** | Critical actions require multiple parties or roles |
| **Economy of mechanism** | Keep security mechanisms simple and small |
| **Minimize attack surface** | Disable unused services, ports, and interfaces |
| **Zero trust** | No implicit trust from network location; continuous verification |
| **Open design** | Security does not rely on secrecy of the design |

#### 1. Zones and Conduits (Network Segmentation)

IEC 62443 organizes an industrial system into **zones** (groups of assets with common security requirements) connected via **conduits** (controlled communication paths). Each zone has a target security level (SL-T), and conduits carry the enforcement (firewalls, data diodes, gateways).

```mermaid
flowchart TB
    subgraph L4[Enterprise Zone]
        ERP[ERP / MES]
    end
    subgraph DMZ[Industrial DMZ]
        HIST[Historian Replica]
        JUMP[Remote Access Gateway]
    end
    subgraph L3[Operations Zone]
        SCADA[SCADA / HMI]
    end
    subgraph L2[Control Zone]
        PLC[PLC / Controller]
    end
    subgraph SIS[Safety Zone]
        SPLC[Safety PLC]
    end
    subgraph L1[Field Zone]
        IO[Sensors and Actuators]
    end
    ERP <-->|firewall conduit| HIST
    JUMP -->|MFA and session control| SCADA
    HIST <-->|firewall conduit| SCADA
    SCADA <-->|inspected conduit| PLC
    PLC --> IO
    SPLC --> IO
    PLC -.->|restricted, validated| SPLC
```

The Purdue Enterprise Reference Architecture (PERA) levels (0 to 5) are frequently used to draw zone boundaries, although modern IIoT and cloud-connected designs increasingly cross those levels and require explicit conduit design.

#### 2. Secure Gateway and Protocol Break Pattern

A gateway terminates one protocol and re-originates it on the other side, validating messages (whitelisting function codes, value ranges, rates). It prevents direct routing of attacker traffic into the control network. Deep packet inspection for industrial protocols (Modbus, OPC UA, PROFINET, EtherNet/IP) enables command-level allow lists.

#### 3. Data Diode (Unidirectional Gateway) Pattern

Hardware-enforced one-way data flow (for example, from operations zone to enterprise) prevents inbound attacks physically, at the cost of no feedback or acknowledgment channel (protocols must be adapted, e.g., using UDP-based replication).

#### 4. Authentication and Authorization Patterns

| Pattern | Description | CPS Usage |
| --- | --- | --- |
| **Mutual TLS (mTLS)** | Both endpoints authenticate with X.509 certificates | OPC UA (application instance certificates), MQTT over TLS, REST APIs |
| **Role-based access control (RBAC)** | Permissions attached to roles | Operator, engineer, maintenance, administrator roles |
| **Attribute-based access control (ABAC)** | Decisions based on attributes (time, location, state) | Allow firmware change only in maintenance mode |
| **Multi-factor authentication** | Multiple credential types | Remote engineering access |
| **Device identity and hardware root of trust** | Keys in TPM, secure element, or HSM; secure identity provisioning (IEEE 802.1AR DevID) | Device onboarding |
| **Just-in-time / time-boxed access** | Temporary elevated privileges | Vendor remote maintenance |

Legacy fieldbus protocols (classic Modbus, PROFIBUS) have no authentication; compensating controls such as segmentation and gateways are needed.

#### 5. Secure Boot and Chain of Trust

Each boot stage verifies the digital signature of the next stage before executing it, anchored in an immutable root of trust (ROM or fuses).

```mermaid
flowchart LR
    ROM[Immutable Boot ROM + Root Key Hash] -->|verify signature| BL[Bootloader]
    BL -->|verify| OS[RTOS / Kernel]
    OS -->|verify| APP[Applications]
    APP -->|measurements| ATT[Remote Attestation]
```

Complementary mechanisms: **measured boot** (hash measurements extended into TPM PCRs), **remote attestation** (proving software state to a verifier), and **rollback protection** (monotonic counters prevent installing old vulnerable firmware).

Signature verification of an image $M$ with signature $\sigma$ and public key $pk$:

$$\text{Verify}(pk,\ H(M),\ \sigma) = \text{true}$$

where $H$ is a collision-resistant hash such as SHA-256. Algorithm choices (RSA, ECDSA, EdDSA, and post-quantum schemes such as ML-DSA or LMS/XMSS for long-lived devices) should follow current guidance and device lifetime.

#### 6. Secure Update Pattern

- Signed, versioned update packages with anti-rollback.
- A/B (dual-bank) partitions to allow atomic switch and fallback.
- Update metadata framework (for example, Uptane for automotive, based on TUF concepts) protecting against compromised repositories and key compromise.
- Safety interaction: an update may change certified behavior, so update procedures must include safety re-validation, controlled modes (for example, machine stopped), and a defined rollback.

#### 7. Cryptographic Protection of Communication

| Layer | Mechanism | Notes |
| --- | --- | --- |
| Link | MACsec (IEEE 802.1AE) | Hop-by-hop encryption on Ethernet; hardware acceleration |
| Network | IPsec | Site-to-site or device VPN |
| Transport | TLS 1.2/1.3, DTLS | Used by MQTT, OPC UA (own secure channel), HTTPS |
| Application | OPC UA Sign/SignAndEncrypt, DDS-Security, SecOC (AUTOSAR) | Message-level integrity and authentication |

Real-time constraint: the added latency of authenticating a message must fit the timing budget. In control-level communications, authentication without encryption (MAC only) is common. AUTOSAR SecOC, for example, appends a truncated MAC and a freshness value to a PDU, bounded by the small payload of CAN frames. A truncated MAC of $\ell$ bits gives a forgery probability per attempt of roughly $2^{-\ell}$, so length must be chosen against the attacker's feasible number of attempts (this is a simplified bound).

#### 8. Freshness and Replay Protection

Counters, timestamps (requires synchronized time), or nonces (challenge-response) prevent replay of captured valid messages. Counter synchronization after resets, and tolerance to loss, must be designed.

#### 9. Intrusion Detection and Anomaly Detection Pattern

| Approach | Description |
| --- | --- |
| **Signature-based** | Known attack patterns |
| **Specification-based** | Whitelist of allowed protocol behavior and message sequences |
| **Anomaly-based (statistical/ML)** | Deviation from learned baseline traffic |
| **Physics-based / process-aware** | Compares sensor data to a physical model or invariants (for example, water tank level consistent with flow in and out) |

Process-aware detection is CPS-specific: even a perfectly forged network message must still obey physical laws or the process invariants, so inconsistencies expose sensor spoofing or manipulation. A residual-based detector computes

$$r(k) = y(k) - \hat{y}(k), \qquad \text{alarm if } \lVert r(k) \rVert > \tau$$

where $\hat{y}$ is the model-predicted output and $\tau$ is a threshold trading false alarms against detection sensitivity. Stealthy attackers can craft attacks below the threshold, so residual detection is one layer among several.

#### 10. Secure Remote Access Pattern

Vendor and operator remote access via a hardened broker in the DMZ with MFA, session recording, just-in-time approval, protocol-level restrictions, and no direct inbound connection to the control zone; outbound-initiated tunnels are preferred where possible.

#### 11. Hardening and Attack-Surface Reduction

Disable unused services and ports, remove default credentials, restrict physical ports (USB), use allow-list application control, and apply configuration baselines (for example, CIS benchmarks and vendor hardening guides).

#### 12. Secrets and Key Management

- Keys stored in hardware secure elements, TPMs, or HSMs.
- Unique per-device credentials, not shared fleet-wide secrets.
- Automated certificate lifecycle (enrollment via EST or SCEP, rotation, revocation).
- Key hierarchies and diversification (a master key derives device-specific keys) limit compromise blast radius.

#### 13. Secure Logging and Audit

Tamper-evident, time-synchronized logs forwarded to a central collector (SIEM), with integrity protection and retention policy, supporting forensics and compliance.

#### 14. Resilience and Recovery

Backup and restore of controller logic and configuration (offline copies), tested recovery procedures, redundancy against denial of service, and manual operation fallback. IEC 62443 and NIST guidance stress recovery capability alongside prevention.

---

### Combined Safety and Security Patterns

#### 1. Secured Safety Channel

The black channel guards against accidental faults; adding a message authentication code (MAC) with freshness value also guards against deliberate tampering. Safety and security codes are evaluated independently to avoid coupling assurance arguments.

#### 2. Security Monitor Triggering Safe State

A security monitor (IDS, integrity check failure) is connected to the safety function's fault reaction path so that detected compromise results in a controlled transition to a safe state. Care is needed to avoid enabling **denial-of-service by attack-induced safe-state trips**; graduated reactions and rate limits on triggers mitigate this.

#### 3. Independent Safety Controller Beyond the Reach of Attackers

The safety controller resides in a separate zone, with a minimal interface, no remote programming enabled during run mode (key switch or hardware mode selector), and hardware-enforced write protection. The 2017 TRITON/TRISIS incident, in which attackers targeted a safety instrumented system controller, illustrates why safety controllers must be protected by security measures and not rely on obscurity.

#### 4. Security-Aware Hazard Analysis

Extend safety analysis techniques to include adversarial causes:

| Method | Extension |
| --- | --- |
| **STPA-Sec** | System-Theoretic Process Analysis with security-related causal scenarios |
| **FMVEA** | Failure Mode, Vulnerabilities and Effects Analysis |
| **SAHARA** | Security-Aware Hazard Analysis and Risk Assessment (automotive) |
| **Attack-fault trees** | Combine attack steps and component faults in one tree |
| **ISO/SAE 21434 with ISO 26262 interface** | Coordinated TARA and HARA |

#### 5. Update Windows with Safety Gating

Security patches are deployed only when the process is in a safe mode, with automatic verification (self-test, integrity check) before returning to operation, and rollback if verification fails.

#### 6. Degraded Mode under Attack

Define an explicit *cyber-degraded* state: for example, cut connectivity to the enterprise/cloud, disable remote commands, and continue local autonomous control with conservative limits.

---

### Example: Safety Command Validation with Authenticated Messages (Python)

The following example combines a safety envelope (range and rate limits), a freshness check, and a message authentication code, then selects a safe fallback on violation.

```python
import hmac, hashlib, struct, time

KEY = b"per-device-secret-key-32bytes!!!!"   # in practice: stored in a secure element
MAX_SPEED = 1500.0        # rpm, safety envelope upper bound
MAX_STEP  = 200.0         # rpm, maximum change per command
MAX_AGE_S = 0.050         # 50 ms freshness window
SAFE_SPEED = 0.0          # safe state: stopped

def make_cmd(counter: int, ts: float, speed: float, key=KEY) -> bytes:
    body = struct.pack(">Idd", counter, ts, speed)
    tag = hmac.new(key, body, hashlib.sha256).digest()[:16]   # truncated MAC
    return body + tag

class SafetyGate:
    def __init__(self):
        self.last_counter = -1
        self.last_speed = 0.0

    def accept(self, msg: bytes, now: float):
        body, tag = msg[:-16], msg[-16:]
        expect = hmac.new(KEY, body, hashlib.sha256).digest()[:16]
        if not hmac.compare_digest(tag, expect):
            return SAFE_SPEED, "AUTH_FAIL"
        counter, ts, speed = struct.unpack(">Idd", body)
        if counter <= self.last_counter:
            return SAFE_SPEED, "REPLAY"
        if now - ts > MAX_AGE_S or ts - now > 0.005:
            return SAFE_SPEED, "STALE"
        if not (0.0 <= speed <= MAX_SPEED):
            return SAFE_SPEED, "RANGE"
        if abs(speed - self.last_speed) > MAX_STEP:
            return SAFE_SPEED, "RATE"
        self.last_counter, self.last_speed = counter, speed
        return speed, "OK"

gate = SafetyGate()
t = time.time()
print(gate.accept(make_cmd(1, t, 100.0), t + 0.010))          # valid
print(gate.accept(make_cmd(1, t, 120.0), t + 0.012))          # replayed counter
print(gate.accept(make_cmd(2, t, 900.0), t + 0.014))          # step too large
print(gate.accept(make_cmd(3, t - 1.0, 110.0), t + 0.016))    # stale
forged = make_cmd(4, t, 110.0, key=b"attacker-guess-key-xxxxxxxxxxxxx")
print(gate.accept(forged, t + 0.018))                         # bad MAC
```

**Output**

```text
(100.0, 'OK')
(0.0, 'REPLAY')
(0.0, 'RATE')
(0.0, 'STALE')
(0.0, 'AUTH_FAIL')
```

The gate enforces authenticity, freshness, and envelope limits independently, and any violation results in the safe speed. In a real system the key resides in a hardware secure element, the counter survives resets, the clock is synchronized, and repeated rejections raise an alarm rather than only silently holding the safe state. Note also that returning to `SAFE_SPEED` on each rejected message can be exploited to induce repeated stoppages; a production design would add graduated reactions.

---

### Pattern Selection Guide

| Problem | Safety Pattern | Security Pattern |
| --- | --- | --- |
| Random hardware fault in control channel | Redundancy (2oo3, lockstep), diagnostics | n/a |
| Software hang | Window/Q&A watchdog | Resource limits, DoS protection |
| Unverified or ML-based controller | Simplex / runtime assurance, safety envelope | Model integrity protection, input validation |
| Mixed-criticality consolidation | Partitioning, freedom from interference | Hypervisor isolation, least privilege |
| Untrusted or shared network | Black channel, E2E protection | Segmentation, MACsec/TLS/SecOC, IDS |
| Malicious command injection | Safety envelope, monitor | Authentication, allow-listed commands, gateways |
| Compromised firmware | Program-flow monitoring, BIST | Secure boot, signed updates, attestation |
| Remote maintenance | Safe mode interlocks | JIT access, MFA, DMZ broker |
| Sensor spoofing | Plausibility and analytical redundancy | Sensor authentication, process-aware detection |
| Loss of connectivity | Local autonomous safe operation | Offline-capable authorization, cached policies |
| Need to recover after incident | Safe restart procedures | Immutable backups, tested incident response |

---

### Verification and Validation

| Technique | Safety Use | Security Use |
| --- | --- | --- |
| Fault injection | Verify detection and reaction | Fault injection as attack (glitching) resilience |
| Penetration testing | n/a | Test for exploitable vulnerabilities |
| Fuzzing | Robustness of parsers | Discover memory-safety and protocol bugs |
| Static analysis / MISRA / CERT C | Reduce systematic faults | Reduce vulnerabilities |
| Formal verification | Prove safety properties of kernels and controllers | Prove protocol and isolation properties |
| Timing analysis | Verify FTTI | Verify security mechanism latency budgets |
| Hardware-in-the-loop | Validate reactions on real timing | Test attacks safely against a test bench |
| Red teaming / TARA review | n/a | Validate threat model completeness |
| Safety case and assurance case | GSN/CAE argument that safety goals hold | Security case linked to the safety case |

A **safety case** and **security case** should be maintained together, with explicit traceability of assumptions (for example, "the safety argument assumes no attacker can modify the safety controller's configuration").

---

### Common Pitfalls

- **Treating safety mechanisms as security controls**: CRCs and sequence counters do not stop an intelligent adversary.
- **Assuming air gaps**: Removable media, maintenance laptops, vendor access, and wireless interfaces bridge isolated networks.
- **Security added late**: Retrofitting authentication to legacy real-time buses is costly and may violate timing budgets.
- **Shared credentials and default passwords** across a device fleet.
- **Safety controller reachable from the general network**, or programmable in run mode.
- **Common-cause dependencies** in redundancy: identical firmware, shared update channel, or one shared key means one compromise defeats every replica (attackers are not bound by independent-failure statistics).
- **Untested fail-safe reactions** that cause hazards themselves (for example, abrupt stop of a heavy rotating load).
- **Attack-induced trips**: Poorly designed reactions allow an attacker to shut down production repeatedly.
- **Ignoring physical security**: Tampering, debug ports (JTAG/SWD), and side-channel access are attack vectors.
- **Patching paralysis or reckless patching**: Never patching leaves known vulnerabilities; patching without safety re-validation may compromise certification.
- **Overly complex monitors**: A monitor as complicated as the function it monitors inherits its faults.
- **Ignoring lifecycle**: Devices with 15 to 30 year lifetimes outlast cryptographic algorithms, vendor support, and staff knowledge; crypto-agility and long-term support plans are needed.
- **Neglecting human factors**: Alarm floods, bypassed interlocks, and unclear procedures undermine technical measures.

---

**Conclusion**

Safety and security design patterns give CPS architects a vocabulary of proven solutions: redundancy, monitors, watchdogs, safe states, runtime assurance, and partitioning for safety; segmentation, authentication, secure boot and update, cryptographic protection, intrusion detection, and resilience for security. Because a cyber attack can cause a physical hazard and a safety mechanism can create a cyber vulnerability, the two disciplines must be engineered together through joint analysis (STPA-Sec, TARA with HARA), layered defense in depth, and consistent assurance cases. Effective patterns are selected by risk, verified with analysis and testing, and maintained throughout a long operational lifecycle in Industry 4.0 environments.

**Related Topics**

- IEC 62443 zones, conduits, and security levels
- ISO 26262 and ISO/SAE 21434 co-engineering
- STPA and STPA-Sec hazard and threat analysis
- Runtime assurance and Simplex architecture for learning-enabled controllers
- Fault containment regions and partitioning
- Threat modeling (STRIDE, attack trees, TARA)
- Secure boot, TPM, and hardware roots of trust
- OPC UA security model and DDS-Security
- AUTOSAR SecOC and E2E protection
- Uptane and secure over-the-air updates
- Process-aware anomaly detection and attack detection in control systems
- Zero-trust architectures for OT networks
- Safety and security assurance cases (GSN)
- Post-quantum cryptography migration for long-lived devices