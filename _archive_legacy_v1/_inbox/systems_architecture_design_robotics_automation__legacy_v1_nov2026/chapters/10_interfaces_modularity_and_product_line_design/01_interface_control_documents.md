## Interface Control Documents


### Overview

An **Interface Control Document (ICD)** is a formally controlled specification that defines the physical, functional, electrical, data, and procedural characteristics of an interface between two or more system elements (subsystems, components, software modules, or external systems). In Systems Architecture & Design for Robotics & Automation, ICDs are the contractual boundary between teams: for example, between the manipulator's joint controller and the motion-planning software, between a LiDAR and the perception compute unit, or between an autonomous mobile robot (AMR) and a fleet management system.

An **interface** is a shared boundary across which two elements exchange energy, matter, or information. **Interface control** is the discipline of defining, documenting, baselining, and managing changes to those boundaries so that independently developed elements integrate without surprises.

**Key Points**

- The ICD is the single authoritative source of truth for an interface; both sides design and verify against it.
- ICDs decouple teams and suppliers: each side can develop, test, and substitute implementations as long as the ICD is honored.
- ICDs are placed under configuration control; changes go through a formal change process with impact assessment on both sides.
- Every interface requirement in an ICD should trace to a system or subsystem requirement and to a verification method.
- ICDs are foundational to modularity and product line design, since stable interfaces allow modules to be reused, swapped, and recombined across product variants.

### ICD Terminology and Related Documents

| Term | Meaning |
| --- | --- |
| **ICD** | Defines the interface between two or more elements; often owned jointly or by a designated interface authority |
| **IRD (Interface Requirements Document)** | States *what* the interface must accomplish (requirements); the ICD states *how* it is implemented |
| **IDD (Interface Design Document)** | Describes the detailed design of a specific interface implementation (commonly used for software) |
| **N-squared (N²) diagram** | Matrix identifying which elements exchange information, used to discover interfaces |
| **Interface Working Group (IWG)** | Cross-team body that negotiates, approves, and controls interface changes |
| **Interface Control Working Group (ICWG)** | Equivalent term, common in aerospace and defense |
| **Interface Management Plan** | Describes the process, roles, tooling, and baselines for interface control |
| **Interface Register / Matrix** | Index of all interfaces with owner, status, and ICD reference |

Terminology varies by organization and standard; some organizations merge IRD and ICD into one document, while others separate them strictly.

### Interface Categories in Robotics and Automation

```mermaid
flowchart TD
    I[Interface Types] --> M[Mechanical]
    I --> E[Electrical / Power]
    I --> D[Data / Communication]
    I --> S[Software / API]
    I --> H[Human-Machine]
    I --> Env[Environmental]
    I --> Sf[Safety]
    M --> M1[Mounting, flange, tool changer, tolerances]
    E --> E1[Connectors, voltage, current, grounding, EMC]
    D --> D1[Fieldbus, Ethernet, CAN, message formats, timing]
    S --> S1[Function signatures, topics, services, actions]
    H --> H1[Teach pendant, HMI, alarms]
    Env --> Env1[Thermal, IP rating, vibration, contamination]
    Sf --> Sf1[E-stop, safety I/O, protective stops, safe torque off]
```

#### Mechanical Interfaces

- **Mounting patterns and flanges**: e.g., robot-to-tool flange per ISO 9409-1 (verify the specific flange designation for the robot in use).
- **Envelope and clearance**: dimensions, keep-out zones, swept volumes.
- **Tolerances and datums**: geometric dimensioning and tolerancing (GD&T) references, coordinate frames, stack-up analysis.
- **Loads**: static and dynamic payload, center-of-gravity offset, moments of inertia, torque limits at the interface.
- **Quick-change interfaces**: tool changers, battery swap mechanisms, module docking.

#### Electrical and Power Interfaces

- Connector type, pin-out, keying, and mating cycles.
- Voltage range, nominal and peak current, inrush limits, ripple, and power-up/power-down sequencing.
- Grounding, shielding, isolation, and electromagnetic compatibility (EMC) requirements.
- Cable length, gauge, bend radius, and flex-life for moving axes.
- Fault behavior: overcurrent, brownout, and hot-plug handling.

#### Data and Communication Interfaces

- **Physical layer**: Ethernet, CAN/CAN FD, EtherCAT, PROFINET, RS-485, USB, MIPI, etc.
- **Protocol layer**: framing, addressing, handshake, error detection, retries.
- **Message layer**: message IDs, field definitions, units, scaling, endianness, valid ranges, and default or invalid values.
- **Timing**: update rates, latency budgets, jitter tolerance, timeouts, and synchronization (e.g., IEEE 1588 PTP).
- **Behavioral**: state machines, startup and shutdown sequences, mode transitions, and fault handling.

#### Software and API Interfaces

- Function or service signatures, parameter types, and return codes.
- Publish/subscribe topics with message schemas, Quality of Service (QoS) policies, and rates (e.g., ROS 2 topics, services, actions).
- Threading, blocking, and real-time expectations.
- Versioning and backward-compatibility rules.
- Error semantics and exception handling.

#### Safety Interfaces

- Emergency stop chains, safety-rated I/O, protective-stop signaling, and safe torque off (STO).
- Safety integrity targets (e.g., Performance Level or SIL) allocated to the interface, with reference to applicable standards such as ISO 13849-1, IEC 62061, and ISO 10218.
- Safe state definitions and response times.

### Anatomy of an ICD

#### Recommended Document Structure

1. **Document control**: title, ID, version, status, authors, approvers, change history.
2. **Purpose and scope**: what interface is covered and what is excluded.
3. **Applicable and reference documents**: parent requirements, standards, related ICDs.
4. **Interface overview**: context diagram, participating elements, ownership, and responsibilities.
5. **Interface requirements**: uniquely identified, testable statements ("shall" language).
6. **Detailed interface definition**: by category (mechanical, electrical, data, software).
7. **Timing and behavior**: sequence diagrams, state machines, and mode logic.
8. **Environmental and operating conditions**.
9. **Safety and fault management**.
10. **Verification and validation matrix**: method (test, analysis, inspection, demonstration) per requirement.
11. **Configuration and change management**: baselines, versioning, and change process.
12. **Appendices**: pin-out tables, message dictionaries, schema files, CAD references, and open issues (TBD/TBR list).

#### Interface Requirement Writing Rules

- Use a single "shall" per requirement, one testable idea each.
- Specify units, tolerances, and conditions explicitly.
- Avoid ambiguous terms ("fast," "adequate," "robust").
- Give each requirement a unique ID for traceability.
- Assign each requirement an owner side (provider or consumer).

**Example: Poorly Written vs. Well-Written**

- Poor: "The gripper shall communicate quickly with the controller."
- Better: "The gripper shall publish its status message at 100 Hz ± 2 Hz, with end-to-end latency not exceeding 5 ms measured at the controller input under nominal bus load."

### Worked Example: Manipulator-to-Gripper ICD (Excerpt)

**Interface ID**: ICD-EE-001 (illustrative)

**Elements**: Robot arm (provider of flange, power, and fieldbus) and parallel gripper (consumer)

#### Mechanical

| ID | Requirement | Verification |
| --- | --- | --- |
| EE-M-001 | The arm flange shall conform to the ISO 9409-1 pattern designated in the arm datasheet. | Inspection |
| EE-M-002 | The gripper mass including cabling shall not exceed 2.5 kg. | Test (weighing) |
| EE-M-003 | The gripper center of gravity shall lie within 40 mm of the flange axis and within 80 mm of the flange face. | Analysis / measurement |

#### Electrical

| ID | Requirement | Verification |
| --- | --- | --- |
| EE-E-001 | The arm shall supply 24 V DC (+10% / −15%) at up to 2 A continuous to the gripper. | Test |
| EE-E-002 | The gripper inrush current shall not exceed 6 A for longer than 10 ms. | Test |
| EE-E-003 | The gripper shall tolerate supply interruption of up to 5 ms without loss of state. | Test |

#### Data

| ID | Requirement | Verification |
| --- | --- | --- |
| EE-D-001 | The gripper shall communicate over the arm's tool I/O bus at 115200 baud, 8N1 (or as defined in the datasheet). | Test |
| EE-D-002 | The gripper shall respond to a command frame within 10 ms. | Test |
| EE-D-003 | Position values shall be transmitted as unsigned 16-bit integers in units of 0.01 mm, big-endian. | Test / inspection |

#### Message Dictionary Excerpt

| Message | ID | Rate | Payload |
| --- | --- | --- | --- |
| `GripperCommand` | 0x101 | On demand | `target_position` (uint16, 0.01 mm), `force_limit` (uint8, %), `speed` (uint8, %) |
| `GripperStatus` | 0x201 | 100 Hz | `position` (uint16), `force` (uint16), `state` (uint8 enum), `fault_code` (uint8) |

#### State Machine

```mermaid
stateDiagram-v2
    [*] --> Init
    Init --> Idle: self-test pass
    Init --> Fault: self-test fail
    Idle --> Moving: GripperCommand
    Moving --> Holding: target reached, force within limit
    Moving --> Fault: timeout or overcurrent
    Holding --> Moving: new GripperCommand
    Holding --> Idle: release complete
    Fault --> Init: reset command
```

### Machine-Readable Interface Definitions

Modern practice favors **schema-driven ICDs**, where the authoritative interface definition is a machine-readable file from which documentation, code stubs, and validators are generated. This reduces drift between the document and implementation.

```yaml
# interface: gripper_status (illustrative schema)
interface:
  id: ICD-EE-001
  version: 1.2.0
  message: GripperStatus
  message_id: 0x201
  rate_hz: 100
  tolerance_hz: 2
  fields:
    - name: position
      type: uint16
      unit: 0.01 mm
      range: [0, 10000]
      endianness: big
    - name: force
      type: uint16
      unit: 0.1 N
      range: [0, 2000]
    - name: state
      type: uint8
      enum: {0: INIT, 1: IDLE, 2: MOVING, 3: HOLDING, 4: FAULT}
    - name: fault_code
      type: uint8
      invalid_value: 0xFF
```

Common tooling options include ROS 2 `.msg`/`.srv`/`.action` files, Protocol Buffers, JSON Schema, OpenAPI (for REST-style services), DBC files for CAN, AUTOSAR ARXML, and SysML interface blocks. Selection depends on the ecosystem and real-time requirements.

#### Automated Conformance Checking

```python
import struct

def parse_gripper_status(frame: bytes) -> dict:
    """Parse a GripperStatus payload per ICD-EE-001 v1.2.0 (big-endian)."""
    if len(frame) != 6:
        raise ValueError(f"Expected 6 bytes, got {len(frame)}")
    position, force, state, fault = struct.unpack(">HHBB", frame)
    if not (0 <= position <= 10000):
        raise ValueError("position out of ICD range")
    if state not in (0, 1, 2, 3, 4):
        raise ValueError("invalid state enum")
    return {
        "position_mm": position * 0.01,
        "force_n": force * 0.1,
        "state": state,
        "fault_code": None if fault == 0xFF else fault,
    }
```

Running such validators in continuous integration against recorded traces or hardware-in-the-loop (HIL) benches helps detect ICD violations early.

### Interface Definition with SysML

In Model-Based Systems Engineering (MBSE), interfaces are modeled explicitly rather than only described in prose.

- **Internal Block Diagram (IBD)**: shows parts, ports, and connectors between elements.
- **Ports and Interface Blocks**: define the items flowing across a port (e.g., `~PowerFlow`, `GripperStatus`).
- **Item flows**: typed data or physical items traveling across connectors.
- **ICD generation**: many MBSE tools can generate ICD tables and documents from the model, keeping a single source of truth.

```mermaid
flowchart LR
    subgraph Arm[Robot Arm]
        P1[Power Port 24V]
        P2[Tool Bus Port]
        P3[Mech Flange Port]
    end
    subgraph Gripper[Parallel Gripper]
        G1[Power In]
        G2[Bus In]
        G3[Mech Mount]
    end
    P1 -- 24V DC, 2A --> G1
    P2 -- GripperCommand / GripperStatus --> G2
    P3 -- ISO 9409-1 mount --> G3
```

### Interface Discovery: The N-Squared Diagram

An N² diagram places system elements on the diagonal; off-diagonal cells describe what flows from the row element to the column element.

| From \ To | Perception | Planner | Controller | Gripper |
| --- | --- | --- | --- | --- |
| **Perception** | — | Object poses | — | — |
| **Planner** | — | — | Joint trajectories | Grasp command |
| **Controller** | — | Joint state | — | Power and bus |
| **Gripper** | — | — | Status, faults | — |

Empty cells suggest no direct interface (good for modularity); dense cells suggest tight coupling worth revisiting.

### Interface Control Process

```mermaid
flowchart TD
    A[Identify interfaces via N2 and architecture] --> B[Draft IRD and ICD]
    B --> C[Interface Working Group review]
    C --> D{Approved?}
    D -->|No| B
    D -->|Yes| E[Baseline ICD under configuration control]
    E --> F[Both sides design and implement]
    F --> G[Interface verification and integration test]
    G --> H{Change requested?}
    H -->|Yes| I[Change request and impact analysis]
    I --> J[IWG / CCB decision]
    J -->|Approved| K[Update ICD and version]
    K --> F
    J -->|Rejected| G
    H -->|No| L[Maintain baseline through lifecycle]
```

#### Roles

| Role | Responsibility |
| --- | --- |
| **Interface owner / authority** | Maintains the ICD and arbitrates disputes |
| **Provider and consumer leads** | Ensure their side conforms; propose changes |
| **Configuration Control Board (CCB)** | Approves baseline changes |
| **Systems engineer / integrator** | Ensures traceability and cross-interface consistency |
| **Verification lead** | Owns the interface test plan and evidence |

#### Change Impact Analysis Questions

- Which requirements, other ICDs, and elements are affected?
- Is the change backward-compatible (additive) or breaking?
- What are the cost, schedule, safety, and re-verification implications?
- Do existing fielded units need migration or dual-version support?

### Versioning and Compatibility

Semantic versioning is widely adopted for interface definitions:

$$\text{MAJOR}.\text{MINOR}.\text{PATCH}$$

- **MAJOR**: incompatible change (field removed, meaning altered).
- **MINOR**: backward-compatible addition (new optional field, new message).
- **PATCH**: clarification or correction without behavioral change.

Design guidelines for evolvable interfaces:

- Reserve fields and use extensible encodings where appropriate.
- Define explicit unknown-field and unknown-enum handling.
- Include a protocol version or capability negotiation in the handshake.
- Define deprecation periods and support windows.

### Interface Margins and Budgets

ICDs frequently allocate quantitative budgets across an interface. A generic budget check is:

$$M = \frac{L_{\text{allowed}} - L_{\text{predicted}}}{L_{\text{allowed}}} \times 100\%$$

where $M$ is the margin, $L_{\text{allowed}}$ is the ICD limit, and $L_{\text{predicted}}$ is the current best estimate (or measured value).

**Example: End-to-End Latency Budget**

$$T_{\text{total}} = T_{\text{sense}} + T_{\text{transport}} + T_{\text{compute}} + T_{\text{actuate}} \le T_{\text{allowed}}$$

| Stage | Budget (ms) | Measured (ms) |
| --- | --- | --- |
| Sensor exposure and readout | 8 | 7.2 |
| Bus transport | 2 | 1.4 |
| Compute (perception) | 20 | 18.5 |
| Actuation command path | 5 | 4.1 |
| **Total** | **35** | **31.2** |

$$M = \frac{35 - 31.2}{35} \times 100\% \approx 10.9\%$$

Margin policies (e.g., required margin at each design phase) are program-specific.

### Verification of Interfaces

| Method | Application |
| --- | --- |
| **Inspection** | Connector type, flange pattern, labeling |
| **Analysis** | Tolerance stack-up, thermal, EMC estimates, timing analysis |
| **Test** | Electrical characterization, message conformance, latency measurement |
| **Demonstration** | Tool change sequence, safe-stop behavior |
| **Simulation / HIL** | Early integration using simulated counterparts |

Practices that strengthen interface verification:

- **Mock or stub implementations** of each side, built from the ICD, so teams can test independently before hardware exists.
- **Contract testing**: each side is tested against the ICD rather than against the other side's implementation.
- **Interface simulators and bus analyzers** for traffic capture and replay.
- **Integration rehearsals** using engineering models before delivery of flight- or production-grade hardware.
- **Fault injection**: malformed frames, dropped messages, timing violations, and out-of-range values.

### ICDs in Modularity and Product Line Design

- **Module boundaries** should align with stable, well-defined interfaces; ICDs make those boundaries explicit.
- **Standardized interfaces** (e.g., a common tool-changer, a standard sensor mount, a unified message set) enable interchangeable variants across a product family.
- **Platform ICDs** define the "socket" that all product line variants honor, while variant-specific ICDs cover optional modules.
- **Interface stability tiers**: classify interfaces as *stable* (platform core), *evolving* (variant features), or *experimental*, and apply change control rigor accordingly.
- **Variability management**: document which interface features are mandatory, optional, or alternative per variant, typically through a feature model.
- **Third-party ecosystems**: published ICDs (often called public APIs or integration guides) let external suppliers build compatible modules.

### Common Pitfalls and Mitigations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Ambiguous units or frames | Integration failures (e.g., mm vs. m, frame convention mismatch) | Mandate units, coordinate frames, and sign conventions for every field |
| Undefined behavior on faults | Unpredictable system response | Specify fault detection, reporting, and safe-state behavior |
| Timing left unspecified | Latency and jitter surprises late in integration | Specify rates, latency, jitter, and timeouts with test conditions |
| Document drift | ICD no longer matches implementation | Use machine-readable schemas, automated conformance checks, and CI |
| Unresolved TBD/TBR items | Blocked or divergent designs | Track TBDs with owners and closure dates |
| Overly rigid ICDs | Slow innovation and costly changes | Use versioning, extensibility, and tiered stability |
| Overly loose ICDs | Integration ambiguity and rework | Write testable requirements with explicit tolerances |
| Missing ownership | Disputes and orphaned interfaces | Assign an interface authority and record ownership |
| Ignoring non-functional interfaces | Thermal, EMC, and vibration issues discovered late | Include environmental and cross-coupling interfaces |
| Implicit interfaces | Undocumented dependencies (shared resources, grounding paths, thermal coupling) | Use N² analysis and integration reviews to surface hidden coupling |

### Relevant Standards and References

The following are commonly referenced in interface definition and control; applicability and current revisions should be verified for a given program.

- **ISO/IEC/IEEE 15288**: system life cycle processes (includes interface-related activities).
- **ISO/IEC/IEEE 29148**: requirements engineering.
- **INCOSE Systems Engineering Handbook**: interface definition and management guidance.
- **NASA Systems Engineering Handbook**: interface management practices and ICD content guidance.
- **MIL-STD-31000 (Technical Data Packages)** and legacy MIL-STD practices for interface documentation in defense programs.
- **ISO 9409-1**: manipulating industrial robots, mechanical interface (flange).
- **ISO 10218 series** and **ISO/TS 15066**: robot and collaborative robot safety.
- **IEC 61131-9 / IO-Link**, **OPC UA**, **IEC 61158/61784**: industrial communication and information-modeling interfaces.
- **VDA 5050**: interface between AMR fleets and master control systems.

Behavior, applicability, and revision status of these standards may vary by industry and region.

### Conclusion

Interface Control Documents formalize the agreements that make complex robotic systems integrable. A high-quality ICD is precise, testable, traceable, and under configuration control; it covers mechanical, electrical, data, software, environmental, and safety dimensions; and it is increasingly machine-readable so that documentation, code, and verification stay synchronized. Effective interface management combines clear ownership, a disciplined change process, versioning for evolution, and early contract-based verification. In modular and product line architectures, well-governed ICDs are the mechanism that allows modules to be reused, substituted, and recombined without repeated redesign.

**Next Steps**

- Interface Requirements Documents (IRDs) and requirement decomposition
- Interface Management Plans and Interface Working Group operation
- Model-Based Systems Engineering interface modeling with SysML
- Contract testing and interface simulators for hardware/software integration
- Semantic versioning and backward-compatibility strategies for APIs and message schemas
- Configuration management and change control boards (CCBs)
- Feature modeling and variability management in product lines
- Fieldbus and middleware interface design (EtherCAT, CAN FD, DDS/ROS 2)
- Safety interface design and functional safety allocation
- Tolerance stack-up and mechanical interface analysis