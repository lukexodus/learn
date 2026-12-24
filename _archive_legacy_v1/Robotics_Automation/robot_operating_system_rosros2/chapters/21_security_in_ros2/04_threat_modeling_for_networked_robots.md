## Threat Modeling for Networked Robots


### Overview

Threat modeling for networked robots is the systematic process of identifying, categorizing, and prioritizing security risks specific to robotic systems — which differ meaningfully from typical IT security contexts because compromises can produce physical consequences (unsafe motion, collision, unauthorized actuation) rather than purely data-confidentiality or availability harms. It applies established security analysis frameworks (e.g. STRIDE) to the specific architecture of ROS 2/DDS-based robots.

### Key Points

- Robotic systems introduce a **physical harm dimension** absent from most IT threat models: a successful attack can directly cause unsafe actuator behavior, not just data breach or service disruption.
- The **STRIDE framework** (Spoofing, Tampering, Repudiation, Information Disclosure, Denial of Service, Elevation of Privilege) is commonly adapted for robotics threat analysis, mapped against the robot's specific communication and control architecture.
- Attack surfaces span multiple layers: network/DDS communication, onboard compute, sensor/actuator interfaces, cloud/fleet connectivity, and physical/hardware access.
- Threat modeling should inform which SROS2 protection kinds, access control rules, and network segmentation choices are actually justified for a given deployment, rather than applying uniform maximum security indiscriminately.

### STRIDE Applied to Robotic Systems

| STRIDE Category | Robotics-Specific Manifestation |
| --- | --- |
| **Spoofing** | A malicious participant impersonating a trusted node (e.g. fake `cmd_vel` publisher, spoofed sensor data source) |
| **Tampering** | Modification of in-transit messages (altered sensor readings, modified trajectory commands) |
| **Repudiation** | Inability to prove which actor issued a given command after an incident (relevant for safety investigations/liability) |
| **Information Disclosure** | Eavesdropping on sensitive topics — camera feeds, location data, proprietary map data |
| **Denial of Service** | Flooding the DDS network, exhausting compute resources, or jamming wireless links to disrupt robot operation |
| **Elevation of Privilege** | Gaining unauthorized publish access to safety-critical or actuator-control topics beyond an attacker's legitimate access level |

### Robot Attack Surface

```mermaid
flowchart TD
    A[Robot Attack Surface] --> B[DDS/Network Layer]
    A --> C[Onboard Compute]
    A --> D[Sensor Interfaces]
    A --> E[Actuator/Control Interfaces]
    A --> F[Cloud/Fleet Connectivity]
    A --> G[Physical/Hardware Access]
    A --> H[Supply Chain / Software Dependencies]

    B --> B1[Unauthenticated DDS participants, unencrypted topics]
    C --> C1[OS-level vulnerabilities, unpatched software, exposed debug ports]
    D --> D1[Spoofed/tampered sensor data - GPS spoofing, camera feed injection]
    E --> E1[Unauthorized cmd_vel/joint commands, e-stop bypass]
    F --> F1[Compromised cloud credentials, insecure bridge configuration]
    G --> G1[Physical access to onboard computer, USB/debug ports, wiring]
    H --> H1[Compromised third-party packages, malicious dependencies]
```

### DDS/Network Layer Threats

Without SROS2 (or with misconfigured SROS2), the DDS layer itself presents several specific risks:

- **Unauthenticated topic injection**: any participant on the same domain can publish to any topic by default, potentially issuing unauthorized commands (e.g. a rogue `cmd_vel` publisher).
- **Eavesdropping**: unencrypted RTPS traffic is readable by anyone with network access, exposing sensor data, location, or proprietary information.
- **Discovery-based reconnaissance**: even without intercepting data traffic, observing discovery announcements reveals the robot's full topic/node graph, aiding a targeted attack.
- **Replay attacks**: captured legitimate messages replayed later to trigger unintended repeated actions, if the system lacks message freshness/sequencing validation.

```mermaid
sequenceDiagram
    participant Att as Attacker (network access)
    participant Robot as Robot DDS Domain
    Att->>Robot: Join domain (no authentication required)
    Robot-->>Att: Discovery reveals full topic graph
    Att->>Robot: Publish malicious /cmd_vel
    Robot->>Robot: Executes unauthorized motion command
```

### Sensor Spoofing and Tampering

Sensor inputs feeding autonomy decisions (localization, obstacle detection) are a distinct threat category where compromise doesn't require network access to the robot's internal DDS domain at all — it can occur at the physical sensing layer:

| Sensor | Example Attack |
| --- | --- |
| GPS/GNSS | Spoofed satellite signals feeding false position data |
| LiDAR/Camera | Adversarial patterns, laser interference, or replayed sensor streams causing misperception |
| Wheel encoders/IMU | Physical tampering or electromagnetic interference inducing erroneous odometry |

[Inference] Sensor-layer threats generally fall outside what DDS-level security (SROS2) can address directly, since SROS2 secures communication *after* sensor data enters the ROS graph — mitigating sensor spoofing typically requires sensor fusion redundancy, plausibility/consistency checking, and physical sensor hardening rather than communication security measures alone.

### Actuator/Safety-Critical Command Threats

Commands directly affecting physical motion represent the highest-consequence attack target, warranting the strongest access control and, where applicable, independent hardware safety layers:

- Unauthorized `cmd_vel` or joint trajectory commands causing unintended motion.
- Tampering with emergency-stop signals or safety interlocks.
- Exploiting a race condition or missing bounds-checking in a controller to command out-of-range actuator values.

A layered mitigation approach typically combines SROS2 access control (limiting *who* can publish to these topics) with independent hardware-level safety systems (e-stop circuits, hardware velocity/torque limiters) that do not rely solely on software/network security to prevent physically dangerous outcomes — a defense-in-depth principle particularly important given that no single software security layer should be the sole safeguard against physical harm.

### Denial of Service Considerations

| DoS Vector | Impact |
| --- | --- |
| DDS discovery flooding | Excessive discovery traffic degrading legitimate communication |
| Topic flooding | Overwhelming a subscriber's processing capacity or network bandwidth |
| Wireless jamming | Physical-layer denial, severing robot connectivity entirely |
| Resource exhaustion | CPU/memory exhaustion on onboard compute from malicious or malformed input processing |

Robots operating with intermittent or degraded connectivity should have well-defined **fail-safe behavior** (e.g. controlled stop, return to safe zone) rather than assuming continuous network availability — a DoS-resilience requirement distinct from confidentiality/integrity protections.

### Cloud/Fleet Connectivity Threats

Bridges and cloud connections (see Distributed Discovery Across Networks and Bridging Heterogeneous Robot Systems) introduce their own attack surface:

- Compromised cloud credentials granting an attacker fleet-wide command capability.
- Insecure bridge configuration exposing internal robot topics beyond the intended boundary.
- Man-in-the-middle interception on WAN links lacking transport-layer security independent of DDS Security.

### Supply Chain Considerations

Third-party ROS packages, dependencies, and pre-built binaries introduce risk if compromised or maliciously modified upstream — a concern amplified in robotics by the common practice of integrating numerous community-maintained packages (drivers, perception libraries) with varying levels of security scrutiny.

### Threat Modeling Process

A structured approach applied to a specific robot deployment:

```mermaid
flowchart TD
    A[1. Enumerate Assets] --> B[2. Map Attack Surface]
    B --> C[3. Identify Threats per STRIDE Category]
    C --> D[4. Assess Likelihood and Physical/Data Impact]
    D --> E[5. Prioritize Mitigations]
    E --> F[6. Implement: SROS2, Network Segmentation, Hardware Safety]
    F --> G[7. Re-assess Periodically / After Changes]
```

| Step | Robotics-Specific Consideration |
| --- | --- |
| Enumerate assets | Include physical assets (the robot itself, cargo, environment) alongside data assets |
| Assess impact | Explicitly separate data-impact severity from physical-harm severity — a data leak and an unsafe motion command warrant different response priority |
| Prioritize mitigations | Balance security posture against real-time performance constraints (see Encrypting DDS Communication) rather than defaulting to maximum protection everywhere |

### Defense-in-Depth Principle

No single layer should be solely responsible for preventing physically dangerous outcomes:

```mermaid
flowchart TD
    A[Network Security: SROS2 auth/access control/encryption] --> D[Overall Safety Posture]
    B[Software Safety Checks: bounds checking, watchdogs] --> D
    C[Hardware Safety: e-stop circuits, torque/velocity limiters] --> D
```

[Inference] For safety-critical actuation, hardware-level safety mechanisms independent of the software/network security stack are generally considered a necessary complement rather than a redundant afterthought, since software and network defenses can in principle be bypassed or fail in ways a properly designed independent hardware safety layer would not.

### Common Issues

- **Threat model treats all topics as equally sensitive**: leads to either under-protecting genuinely critical topics or over-engineering protection for low-consequence telemetry; prioritize by actual physical/data impact per topic.
- **Security analysis stops at the network layer**: overlooking sensor-spoofing and physical-access threats that DDS-level security cannot address, leaving a significant gap in the overall threat coverage.
- **No fail-safe behavior defined for connectivity loss**: a DoS or network partition event leaves the robot in an undefined or unsafe state rather than a deliberately engineered safe-stop behavior.
- **Threat model not revisited after architecture changes**: adding new bridges, cloud connections, or fleet members without re-evaluating the attack surface those additions introduce.

**Related Topics**

- SROS2 Security Concepts and Access Control and Permissions as primary network-layer mitigations
- Encrypting DDS Communication for confidentiality/integrity protection
- Bridging Heterogeneous Robot Systems and the additional attack surface bridges introduce
- Sensor fusion and plausibility checking as a mitigation for sensor-spoofing threats
- Hardware safety systems (e-stops, torque limiters) as an independent defense layer