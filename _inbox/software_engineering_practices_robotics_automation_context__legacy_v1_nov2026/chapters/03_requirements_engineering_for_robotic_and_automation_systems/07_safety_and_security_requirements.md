## Safety and Security Requirements


Safety and security requirements define what a robotic or automation system must do, and must never do, to protect people, property, the environment, and the system's own data and functions. **Safety** concerns protection from harm caused by the system itself (accidental, from malfunction or misuse). **Security** concerns protection of the system from harm caused by deliberate adversaries. In robotics and automation, the two are tightly coupled because a cyber compromise of a cyber-physical system (CPS) can directly produce physical harm.

### Core Concepts and Definitions

| Term | Definition |
| --- | --- |
| **Hazard** | A potential source of harm (e.g., unexpected arm motion, stored energy, moving AGV) |
| **Hazardous event** | An occurrence in which a hazard results in a hazardous situation |
| **Risk** | Combination of the probability of harm and the severity of that harm |
| **Safety function** | A function whose failure would increase risk (e.g., protective stop, safe torque off) |
| **Safety-related control system (SRCS)** | The parts of a control system that implement safety functions |
| **Threat** | A potential cause of an unwanted security incident (attacker, malware, insider) |
| **Vulnerability** | A weakness that a threat can exploit |
| **Asset** | Anything of value to protect (data, firmware, controller, physical process) |
| **Attack surface** | The sum of points where an attacker can attempt to enter or extract data |
| **Safety integrity level (SIL) / Performance Level (PL)** | Discrete measures of the required reliability of a safety function |
| **Security level (SL)** | Discrete measure of required resistance to cyberattack (IEC 62443) |

**Key Points**

- Safety asks "what if the system fails or errs?"; security asks "what if someone tries to make it fail?"
- Requirements must be derived from a documented risk assessment, not invented ad hoc.
- Safety requirements must be verifiable: each needs a measurable acceptance criterion.
- Security failures can violate safety requirements (a spoofed command can defeat a protective stop), so the two must be analyzed together.

### Regulatory and Standards Landscape

Standards drive both the content and the evidence of safety and security requirements. Exact applicability depends on jurisdiction, product type, and edition; verify current editions before relying on them.

| Domain | Standard | Focus |
| --- | --- | --- |
| Functional safety (generic) | IEC 61508 | Safety lifecycle, SIL 1 to 4 for E/E/PE systems |
| Machinery | ISO 12100 | Risk assessment and risk reduction principles |
| Machinery control safety | ISO 13849-1 | Performance Levels (PL a to e), categories B, 1 to 4 |
| Machinery control safety | IEC 62061 | SIL-based approach for machinery |
| Industrial robots | ISO 10218-1/-2 | Robot and robot system/cell safety |
| Collaborative robots | ISO/TS 15066 | Power and force limiting, speed and separation monitoring |
| Mobile robots / AGVs | ISO 3691-4 | Driverless industrial trucks |
| Service/personal care robots | ISO 13482 | Personal care robot safety |
| Industrial cybersecurity | IEC 62443 (series) | Security levels, zones and conduits, secure development |
| Information security management | ISO/IEC 27001 | ISMS controls |
| Safety and security co-engineering | IEC TR 63069, IEC TR 63074 | Interplay of functional safety and security |
| Automotive analog (often referenced) | ISO 26262, ISO/SAE 21434 | Functional safety and cybersecurity |
| Machinery regulation (EU) | Machinery Regulation (EU) 2023/1230 | Includes cybersecurity-related essential requirements for machinery |

**Key Points**

- Harmonized standards give a presumption of conformity in some jurisdictions but do not replace a project-specific risk assessment.
- IEC 62443 organizes security around **zones** (groups of assets with equal security needs) and **conduits** (controlled communication paths).

### The Safety and Security Requirements Lifecycle

```mermaid
flowchart TD
    A[System Definition and Scope] --> B[Hazard Identification - HAZOP, FMEA, STPA]
    A --> C[Threat Modeling - STRIDE, Attack Trees]
    B --> D[Safety Risk Assessment]
    C --> E[Security Risk Assessment]
    D --> F[Safety Goals and Required SIL/PL]
    E --> G[Security Objectives and Target SL]
    F --> H[Derive Safety Requirements]
    G --> I[Derive Security Requirements]
    H --> J[Co-Analysis: Conflicts and Dependencies]
    I --> J
    J --> K[Allocate to Architecture: HW, SW, Process]
    K --> L[Verification and Validation Planning]
    L --> M[Traceability Matrix]
    M --> N[Change Control and Operational Monitoring]
    N -->|New hazards / threats| B
    N -->|New hazards / threats| C
```

### Safety Requirements

#### Hazard Identification and Risk Assessment

Common techniques:

- **HAZOP** (Hazard and Operability Study): applies guide words (NO, MORE, LESS, REVERSE, LATE) to process parameters.
- **FMEA/FMECA**: enumerates component failure modes and their effects.
- **FTA** (Fault Tree Analysis): top-down logical analysis from a hazardous event to root causes.
- **STPA** (System-Theoretic Process Analysis): models unsafe control actions in a control-structure view; well suited to software-intensive robots.
- **PHA** (Preliminary Hazard Analysis): early lifecycle hazard listing.

A frequently used semi-quantitative risk graph (as in ISO 13849-1) rates:

- **S**: severity of injury (S1 slight, S2 serious)
- **F**: frequency/duration of exposure (F1 rare, F2 frequent)
- **P**: possibility of avoiding the hazard (P1 possible, P2 scarcely possible)

The combination selects the required Performance Level (PLr) from a to e.

$$\text{Risk} = \text{Severity} \times \text{Probability of occurrence}$$

#### Categories of Safety Requirements

1. **Functional safety requirements**: what the safety function does.
2. **Safety integrity requirements**: how reliably it must do it (SIL/PL, PFH, diagnostic coverage).
3. **Performance requirements**: timing and accuracy (reaction time, stopping distance).
4. **Environmental and physical requirements**: ingress protection, EMC, temperature.
5. **Process and organizational requirements**: training, maintenance intervals, lockout/tagout.

#### Robotics-Specific Safety Functions

| Safety function | Description | Typical requirement style |
| --- | --- | --- |
| Emergency stop (E-stop) | Removes power to hazardous motion | Category 0 or 1 stop per IEC 60204-1 |
| Protective stop | Stops motion when a safeguard is triggered | Must halt within a defined stopping time/distance |
| Safe torque off (STO) | Prevents drive from producing torque | Independent of application software |
| Safely limited speed (SLS) | Caps speed in a monitored mode | Speed limit enforced by monitored channel |
| Safely limited position (SLP) / safe zones | Restricts workspace | Boundary enforced by safety controller |
| Speed and separation monitoring (SSM) | Speed scales with human distance | Protective separation distance computed |
| Power and force limiting (PFL) | Limits contact force/pressure | Body-region thresholds from ISO/TS 15066 |
| Hand guiding | Operator guides robot manually | Enabling device plus reduced speed |
| Safe brake control / test | Ensures holding brakes function | Periodic brake test |
| Safe operational stop | Robot holds position with monitoring | Standstill monitoring |

#### Protective Separation Distance

For speed and separation monitoring, a simplified form of the protective separation distance is:

$$S_p = S_h + S_r + S_s + C + Z_d + Z_r$$

where:

- $S_h$: distance the human travels during the system reaction and stopping time
- $S_r$: distance the robot travels during the reaction time
- $S_s$: robot stopping distance
- $C$: intrusion distance (distance a body part can protrude before detection)
- $Z_d$: position uncertainty of the human (sensor measurement)
- $Z_r$: position uncertainty of the robot

The precise formulation and parameters should be taken from the current edition of ISO/TS 15066 and the applicable robot standards.

#### Quantified Integrity Targets

For continuous or high-demand operation, IEC 61508 relates SIL to the average frequency of dangerous failure per hour (PFH):

| SIL | PFH (high demand / continuous) |
| --- | --- |
| SIL 1 | $\geq 10^{-6}$ to $< 10^{-5}$ per hour |
| SIL 2 | $\geq 10^{-7}$ to $< 10^{-6}$ per hour |
| SIL 3 | $\geq 10^{-8}$ to $< 10^{-7}$ per hour |
| SIL 4 | $\geq 10^{-9}$ to $< 10^{-8}$ per hour |

ISO 13849-1 maps PL to comparable PFH ranges (PL d is roughly $10^{-7}$ to $10^{-6}$ per hour; PL e is roughly $10^{-8}$ to $10^{-7}$ per hour), together with architecture category, MTTF$_d$, and diagnostic coverage (DC).

**Key Points**

- Safety requirements should be expressed against a hazard, not against a solution.
- Use fail-safe defaults: loss of power, signal, or communication should drive the system to a safe state.
- Separate safety functions from basic control (independence), especially the safety controller from the application PLC or ROS nodes.

### Security Requirements

#### Security Objectives: The CIA Triad and Extensions

- **Confidentiality**: protect proprietary recipes, maps, and credentials.
- **Integrity**: commands, firmware, and configuration are not altered without authorization.
- **Availability**: the system remains operable under attack (denial-of-service resilience).
- **Authenticity and non-repudiation**: actions can be attributed to an authenticated party.
- In CPS, **integrity and availability usually outrank confidentiality**, because unauthorized actuation is the dominant risk.

#### Threat Modeling

**STRIDE** categories mapped to robotics examples:

| Category | Threat | Robotics example |
| --- | --- | --- |
| **S**poofing | Impersonating an entity | Fake controller sending motion commands |
| **T**ampering | Modifying data or code | Altered PLC logic, modified waypoint data |
| **R**epudiation | Denying an action | Missing audit log of a parameter change |
| **I**nformation disclosure | Leaking data | Exfiltrated camera stream or facility map |
| **D**enial of service | Degrading availability | Flooding a fieldbus or DDS topic |
| **E**levation of privilege | Gaining unauthorized rights | Operator account gaining engineer rights |

Other techniques: attack trees, data flow diagrams with trust boundaries, and the threat-risk analysis method in ISO/SAE 21434 (adaptable to other domains).

#### IEC 62443 Foundational Requirements

IEC 62443-3-3 organizes system requirements under seven foundational requirements (FRs):

1. **FR 1**: Identification and authentication control (IAC)
2. **FR 2**: Use control (UC)
3. **FR 3**: System integrity (SI)
4. **FR 4**: Data confidentiality (DC)
5. **FR 5**: Restricted data flow (RDF)
6. **FR 6**: Timely response to events (TRE)
7. **FR 7**: Resource availability (RA)

Target security levels SL-T range from SL 1 (protection against casual or coincidental violation) to SL 4 (protection against sophisticated attackers with extended resources).

#### Categories of Security Requirements

- **Authentication and access control**: role-based access control (RBAC), multi-factor authentication for engineering access, no shared default credentials.
- **Secure communication**: authenticated and encrypted channels (TLS, DTLS, IPsec, OPC UA security modes, SROS2/DDS-Security).
- **Secure boot and firmware integrity**: signed firmware, measured boot, hardware root of trust.
- **Network segmentation**: zones and conduits, firewalls, unidirectional gateways where appropriate.
- **Logging and monitoring**: tamper-evident audit logs, anomaly detection.
- **Update and patch management**: authenticated over-the-air (OTA) updates with rollback protection.
- **Secure development lifecycle**: threat modeling, static analysis, dependency (SBOM) tracking (IEC 62443-4-1).
- **Physical security**: tamper detection, locked cabinets, disabled debug ports in production.
- **Data protection and privacy**: minimizing and protecting camera, audio, and location data.

**Key Points**

- Security requirements should specify the asset, the threat or attacker capability, and the required control or outcome.
- Default-deny network policies and least privilege are foundational.
- Every externally reachable interface (Wi-Fi, USB, teach pendant, cloud API) is part of the attack surface.

### Safety-Security Co-Engineering

Safety and security requirements can reinforce or conflict with one another.

| Interaction | Example | Resolution guidance |
| --- | --- | --- |
| **Security supports safety** | Authenticated command channel prevents spoofed motion commands | Treat as a safety-relevant security requirement |
| **Safety supports security** | Independent safety controller limits damage from a compromised application processor | Keep the safety layer isolated from the application layer |
| **Conflict: latency** | Encryption/authentication adds latency to an E-stop signal | Keep safety-critical signals on hardwired or dedicated safety-certified paths |
| **Conflict: access** | Strong lockout of accounts blocks emergency intervention | Provide a safe, documented break-glass procedure |
| **Conflict: updates** | Patching requires revalidating safety functions | Define a controlled change-and-regression-test process |
| **Conflict: logging vs. determinism** | Heavy logging perturbs real-time timing | Budget log overhead in timing analysis |

A widely used principle: **the safety function must remain effective even if the security controls are bypassed or fail, and security controls must not silently degrade a safety function.**

```mermaid
flowchart LR
    subgraph Zone_Enterprise[Zone: Enterprise / Cloud]
        CLOUD[Fleet Management / Cloud API]
    end
    subgraph Zone_Supervisory[Zone: Supervisory Control]
        HMI[HMI / SCADA]
        ENG[Engineering Workstation]
    end
    subgraph Zone_Control[Zone: Cell Control]
        PLC[Application PLC / Robot Controller]
    end
    subgraph Zone_Safety[Zone: Safety]
        SAFE[Safety Controller]
        DRIVE[Drives with STO]
        ESTOP[E-stop / Light Curtain / Scanner]
    end
    CLOUD -- Conduit 1: TLS + firewall --> HMI
    HMI -- Conduit 2: OPC UA Sign+Encrypt --> PLC
    ENG -- Conduit 3: authenticated + MFA --> PLC
    PLC -- Conduit 4: safety protocol, black channel --> SAFE
    ESTOP -- hardwired / safety fieldbus --> SAFE
    SAFE -- STO hardwired --> DRIVE
```

### Writing Good Requirements

#### Qualities of a Good Requirement

- **Atomic**: one verifiable statement.
- **Unambiguous**: avoids "fast", "safe", "adequate" without numbers.
- **Verifiable**: has a test, analysis, inspection, or demonstration method.
- **Traceable**: linked to a hazard or threat and to design and test artifacts.
- **Allocated**: assigned to a component or process.

#### Recommended Templates

- **Safety (EARS-style)**: "When *[trigger]*, the *[system]* shall *[response]* within *[time/limit]*."
- **Security**: "The *[system]* shall *[control]* to prevent *[threat]* against *[asset]*, to *[target SL]*."

#### Example Requirements

**Example**

| ID | Type | Requirement | Source | Verification |
| --- | --- | --- | --- | --- |
| SAF-001 | Safety | When any protective device on the cell perimeter is interrupted, the robot shall achieve a protective stop within 200 ms of interruption. | HAZ-003 (crushing during loading) | Test: stopping-time measurement |
| SAF-002 | Safety | The safety controller shall implement the safe torque off function to at least PL d, Category 3. | HAZ-003, risk graph | Analysis: PL calculation; test |
| SAF-003 | Safety | Upon loss of communication with the supervisory system for more than 500 ms, the AGV shall transition to a safe stop. | HAZ-007 (uncontrolled travel) | Fault injection test |
| SAF-004 | Safety | In collaborative mode, robot TCP speed shall not exceed 250 mm/s when a human is within 0.5 m. | HAZ-005 (impact) | Test + risk assessment per ISO/TS 15066 |
| SEC-001 | Security | The robot controller shall accept motion commands only from authenticated and authorized clients. | THR-002 (spoofed command) | Penetration test |
| SEC-002 | Security | Firmware images shall be cryptographically signed and verified before installation and at boot. | THR-005 (malicious firmware) | Test: attempt to load unsigned image |
| SEC-003 | Security | All remote engineering access shall require multi-factor authentication and be logged with user identity and timestamp. | THR-006 (credential theft) | Inspection + test |
| SEC-004 | Security | Safety-controller configuration shall be write-protected during operation and changeable only via an authenticated, physically confirmed procedure. | THR-008 (tampering with safety logic) | Test + inspection |
| SEC-005 | Security | The system shall discard malformed or replayed messages on the command interface and log the event. | THR-009 (replay/fuzzing) | Fuzz testing |
| SSC-001 | Safety-Security | A failure or compromise of the application network shall not prevent the safety controller from executing a protective stop. | HAZ-003 + THR-010 | Fault and attack injection test |

#### Poor vs. Good Phrasing

| Poor | Better |
| --- | --- |
| "The robot shall be safe around humans." | "In collaborative mode, contact force on the hand region shall not exceed the threshold defined in the risk assessment (per ISO/TS 15066)." |
| "The system shall be secure." | "The system shall authenticate all remote connections using certificate-based mutual TLS." |
| "Emergency stop should work quickly." | "Activation of the E-stop shall remove drive power within 100 ms (Category 0)." |

### Architecture Patterns

- **Safety controller separation**: a dedicated, certified safety PLC or safety-rated controller isolated from the application controller.
- **Redundancy and diversity**: dual-channel (1oo2) architectures with cross-monitoring; diverse implementations reduce common-cause failures.
- **Black channel principle**: safety communication protocols (e.g., PROFIsafe, CIP Safety, FSoE) add CRC, sequence counters, and timeouts so the transport is not trusted.
- **Watchdogs and heartbeat**: detect a stalled or lost process and trigger a safe state.
- **Defense in depth**: layered controls so that no single failure defeats protection.
- **Least privilege and sandboxing**: run ROS 2 nodes and application code with minimal permissions.
- **Secure by default**: services disabled, ports closed, default passwords forbidden.

### Example: Enforcing Safety and Security in a Robot Command Path

The following Python sketch illustrates the design intent of a command gateway that enforces a safety envelope and rejects unauthenticated or stale commands. It is a conceptual example, not a certified safety implementation; real safety functions must run on qualified safety hardware, and behavior may vary with your platform, timing, and libraries.

```python
import hmac
import hashlib
import time
from dataclasses import dataclass

# Conceptual limits derived from a hypothetical risk assessment
MAX_SPEED_MPS = 0.25          # SAF-004: collaborative-mode speed cap
MAX_MSG_AGE_S = 0.1           # SEC-005: reject stale / replayed commands
HEARTBEAT_TIMEOUT_S = 0.5     # SAF-003: comms-loss timeout

SHARED_KEY = b"replace-with-provisioned-key"   # in practice: HSM / secure element

@dataclass
class MotionCommand:
    timestamp: float
    sequence: int
    speed_mps: float
    mac: bytes

class CommandGateway:
    def __init__(self):
        self.last_sequence = -1
        self.last_heartbeat = time.monotonic()
        self.safe_stop_requested = False

    def _verify_mac(self, cmd: MotionCommand) -> bool:
        payload = f"{cmd.timestamp}|{cmd.sequence}|{cmd.speed_mps}".encode()
        expected = hmac.new(SHARED_KEY, payload, hashlib.sha256).digest()
        return hmac.compare_digest(expected, cmd.mac)   # constant-time compare

    def heartbeat(self):
        self.last_heartbeat = time.monotonic()

    def watchdog(self):
        if time.monotonic() - self.last_heartbeat > HEARTBEAT_TIMEOUT_S:
            self.safe_stop_requested = True   # fail-safe default

    def accept(self, cmd: MotionCommand, human_within_0p5m: bool) -> float:
        self.watchdog()
        if self.safe_stop_requested:
            return 0.0                                        # SAF-003
        if not self._verify_mac(cmd):
            return 0.0                                        # SEC-001
        if cmd.sequence <= self.last_sequence:
            return 0.0                                        # replay
        if abs(time.time() - cmd.timestamp) > MAX_MSG_AGE_S:
            return 0.0                                        # stale
        self.last_sequence = cmd.sequence
        limit = MAX_SPEED_MPS if human_within_0p5m else 1.0
        return min(max(cmd.speed_mps, 0.0), limit)            # SAF-004
```

**Output**

| Scenario | Returned speed |
| --- | --- |
| Valid command, no human nearby, request 0.8 m/s | 0.8 |
| Valid command, human within 0.5 m, request 0.8 m/s | 0.25 |
| Invalid MAC | 0.0 |
| Replayed sequence number | 0.0 |
| Heartbeat lost for over 0.5 s | 0.0 (safe stop latched) |

**Key Points**

- The gateway defaults to the safe value (0.0) on any doubt, embodying fail-safe design.
- This software layer complements, but never replaces, an independent certified safety controller.
- Comparison uses `hmac.compare_digest` to avoid timing side channels.

### Traceability and Verification

A traceability matrix links each requirement to its source hazard/threat, design element, and verification evidence.

```mermaid
flowchart LR
    H[Hazard HAZ-003] --> R1[Requirement SAF-001]
    T[Threat THR-002] --> R2[Requirement SEC-001]
    R1 --> D1[Design: Safety Controller + Light Curtain]
    R2 --> D2[Design: Authenticated Command Gateway]
    D1 --> V1[Test: Stopping Time Measurement]
    D2 --> V2[Test: Penetration and Fuzz Test]
    V1 --> E[Safety Case / Assurance Evidence]
    V2 --> E
```

Verification methods (commonly abbreviated **TAID**):

- **T**est: execute and measure.
- **A**nalysis: calculation, simulation, FTA, PL/SIL computation.
- **I**nspection: review of documents, code, or hardware.
- **D**emonstration: operational showing without detailed measurement.

Additional assurance activities:

- **Fault injection** and **hardware-in-the-loop (HIL)** testing for safety behavior.
- **Penetration testing**, **fuzzing**, and **static/dynamic analysis** for security.
- **Software-in-the-loop simulation** (e.g., Gazebo, Isaac Sim) for hazardous scenarios that are unsafe to reproduce physically.
- **Safety case** (e.g., using GSN, Goal Structuring Notation): a structured argument, supported by evidence, that the system is acceptably safe.
- **Assurance case** extended to include security claims.

### Operational Phase and Change Management

- **Change impact analysis**: any change to software, configuration, or environment triggers re-evaluation of affected safety and security requirements.
- **Patch strategy**: security patches must be assessed for safety impact and regression-tested before deployment.
- **Incident response**: defined procedures for security incidents affecting physical processes.
- **Periodic proof testing**: e.g., brake tests, E-stop function tests, light curtain checks at defined intervals.
- **Monitoring and metrics**: dangerous-failure diagnostics, intrusion detection alerts, near-miss reporting.
- **Decommissioning**: secure erasure of credentials and data.

### Common Pitfalls

1. Treating security as an afterthought added after safety certification.
2. Writing vague, non-verifiable requirements ("high reliability").
3. Routing safety signals over general-purpose networks without a safety protocol.
4. Assuming the network is trusted because it is "air-gapped".
5. Hard-coded or default credentials on teach pendants and controllers.
6. Ignoring maintenance and setup modes, where many accidents occur.
7. Failing to reassess after software updates, new payloads, or workspace changes.
8. Neglecting third-party and open-source dependency risks (unpatched libraries, missing SBOM).
9. Over-relying on software for a function that requires a certified hardware safety channel.
10. Not documenting the rationale, so later engineers cannot judge the impact of changes.

### Requirements Checklist

- Hazard and threat analyses completed and documented
- Each requirement traced to a hazard or threat
- SIL/PL and SL targets assigned with justification
- Safe states defined for every failure and loss-of-service condition
- Safety functions independent of application software
- Authentication, authorization, and integrity controls specified for all interfaces
- Network zones and conduits defined
- Update, patch, and recovery procedures specified
- Verification method defined for each requirement
- Change management process in place
- Safety and security conflicts explicitly reviewed

**Conclusion**

Safety and security requirements for robotic and automation systems must be derived from systematic hazard analysis and threat modeling, expressed as atomic and verifiable statements, and allocated across hardware, software, and operational processes. Because a cyber compromise can become a physical hazard, the two disciplines should be co-engineered: the safety layer should remain effective when security controls fail, and security controls should never silently weaken a safety function. Traceability, independent verification, and disciplined change management keep the requirements valid across the system's lifetime.

**Related Topics**

- Hazard analysis techniques in depth (HAZOP, FMEA, FTA, STPA)
- IEC 61508 and ISO 13849-1 Performance Level calculation
- ISO 10218 and ISO/TS 15066 collaborative robot requirements
- IEC 62443 zones, conduits, and security level determination
- Threat modeling for cyber-physical systems (STRIDE, attack trees)
- SROS2 and DDS-Security for ROS 2 systems
- Safety-rated communication protocols (PROFIsafe, CIP Safety, FSoE)
- Safety case and assurance case construction (GSN)
- Requirements traceability tooling and model-based requirements engineering
- Secure OTA update architectures and SBOM management