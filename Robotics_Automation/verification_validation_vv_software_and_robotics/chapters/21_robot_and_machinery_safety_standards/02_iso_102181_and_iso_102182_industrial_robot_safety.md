## ISO 10218-1 and ISO 10218-2 Industrial Robot Safety

### Definition and Purpose

ISO 10218 ("Robots and robotic devices — Safety requirements for industrial robots") is the type C safety standard specifying the design, construction, and integration safety requirements for industrial robots, published in two parts addressing distinct scopes: **ISO 10218-1** covers the robot itself as a stand-alone piece of equipment (the manipulator, its controller, and any associated safety-related control functions provided by the robot manufacturer), while **ISO 10218-2** covers the robot system and cell integration — the safety requirements applicable once the robot is combined with end-effectors, workpieces, fencing, and other equipment into a complete robot system by an integrator. Together, the two parts apply the general risk assessment methodology of ISO 12100 specifically to industrial robotics, translating its generic three-step risk reduction hierarchy into concrete, robot-specific design and integration requirements.

Within a broader V&V program, ISO 10218 requirements define the specific safety functions — protective stop, speed limiting, safety-rated monitored stop — that must subsequently be verified through Hardware-in-the-Loop (HIL) fault injection, validated via Robot-in-the-Loop (RIL) testing, and confirmed through the ethical/safety protocols governing physical testing described elsewhere in this curriculum.

### Position in the Machinery Safety Standards Hierarchy

$$\text{ISO 12100 (Type A: general principles)} \rightarrow \text{ISO 10218-1/-2 (Type C: industrial robots)} \rightarrow \text{ISO/TS 15066 (extends to collaborative applications)}$$

ISO 10218 is developed as an application of ISO 12100's risk assessment framework to the specific hazard profile of industrial robots (high-speed, high-force manipulator motion, often within a shared or semi-shared workspace with humans), while itself relying on ISO 13849 for the detailed performance-level specification of the safety-related control functions it mandates.

### Scope Division: ISO 10218-1 vs. ISO 10218-2

```mermaid
flowchart LR
    subgraph P1["ISO 10218-1: The Robot (svg_diagram)"]
        MANIP["Manipulator Mechanical Design"]
        CTRLSYS["Robot Controller &<br/>Safety-Related Control Functions"]
        TEACH["Teach Pendant Design"]
    end
    subgraph P2["ISO 10218-2: The Robot System (svg_diagram)"]
        INTEG["System Integration &<br/>Cell Layout"]
        ENDEFF["End-Effector Safety"]
        SAFEGUARD["Perimeter Safeguarding<br/>(fencing, interlocks, presence sensing)"]
        RISKASSESS["Application-Specific<br/>Risk Assessment"]
    end
    P1 -->|"provides safety-rated<br/>functions as building blocks"| P2
```

- **ISO 10218-1** addresses requirements the robot manufacturer must satisfy: mechanical design (e.g., limiting unintended motion, protection against unexpected energization), the safety-related parts of the robot's own control system (implementing functions such as emergency stop, protective stop, and reduced-speed operating modes to a specified performance level per ISO 13849), and the design of operator interfaces such as the teach pendant, including its own enabling device and emergency stop function.
- **ISO 10218-2** addresses requirements the system integrator must satisfy when incorporating the robot into a working cell: conducting an application-specific risk assessment (applying the ISO 12100 process to the actual task, end-effector, and workspace layout), selecting and installing appropriate perimeter safeguarding, and ensuring end-effector-specific hazards (e.g., a gripper's pinch points, a welding tool's thermal/radiation hazards) are addressed — none of which the robot manufacturer alone can fully anticipate, since these depend on the specific application.

[Inference] This division of responsibility is generally understood to reflect the practical reality that a robot manufacturer cannot fully assess the risk of every possible end-use application, while an integrator lacks the ability to modify the robot's own internal safety-rated control architecture — each part therefore addresses the safety requirements within the scope that party actually controls.

### Key Safety Functions Specified in ISO 10218-1

| Safety Function | Description |
| --- | --- |
| Emergency stop | A safety-rated function halting all hazardous motion, initiated by a dedicated, unambiguous actuator, independent of normal control logic |
| Protective stop | A stop function triggered by a safeguarding device (e.g., a safety gate interlock) that halts motion while retaining the ability to resume, distinct from emergency stop |
| Safety-rated monitored stop | A mode in which the robot is monitored to remain stationary while power remains available, allowing an operator to approach without a full power-down/restart cycle |
| Reduced speed control | A mode limiting the robot's maximum speed (e.g., during teaching or manual intervention) to a value permitting timely human reaction |
| Axis and space limiting | Mechanical or software-enforced limits restricting the robot's reachable workspace to reduce exposure in adjacent areas |
| Enabling device | A hand-held control (typically on the teach pendant) requiring deliberate, sustained actuation to permit robot motion during manual/teach modes, designed to release motion if the operator experiences an involuntary reaction |

Each of these functions is required to be implemented as a safety-related part of the control system achieving a specified performance level or safety integrity level per ISO 13849 or IEC 62061, providing the quantitative safety-function verification target that HIL fault injection campaigns are designed to confirm.

### Key Integration Requirements Specified in ISO 10218-2

- **Application-specific risk assessment:** The integrator must perform (or commission) a full ISO 12100-style risk assessment specific to the actual robot cell configuration, task, end-effector, and workpiece — the robot manufacturer's own risk assessment under Part 1 covers only the robot as shipped, not its eventual application context.
- **Perimeter safeguarding selection:** Based on the risk assessment, appropriate safeguards (fixed guarding, interlocked movable guards, presence-sensing devices such as light curtains or safety-rated scanners) are selected and specified to prevent access to the hazardous zone during automatic operation.
- **End-effector and tooling safety:** Hazards introduced by the specific end-effector (gripper pinch points, welding arc/fume hazards, cutting tool hazards) are assessed and mitigated as part of the integrated system, since these are outside the robot manufacturer's control.
- **Collaborative operation provisions:** Where the integrated application involves intentional human-robot collaboration (rather than full perimeter safeguarding excluding all human access), ISO 10218-2 requires the integrator to apply one of the collaborative operation methods it defines, in conjunction with the specific technical limits detailed in ISO/TS 15066.
- **Validation of the integrated system:** The integrator is responsible for validating that the complete, as-installed system — not merely the robot manufacturer's stand-alone safety functions — meets the required safety performance, since cell-specific factors (mounting, workspace geometry, tooling) can affect overall system safety behavior even when the underlying robot component is itself compliant.

### Collaborative Operation Methods Referenced by ISO 10218

ISO 10218 (as extended in detail by ISO/TS 15066) identifies four recognized collaborative operation methods, each imposing different technical requirements:

1. **Safety-rated monitored stop:** The robot stops and remains stationary whenever a human is present in the collaborative workspace, resuming only once the space is clear.
2. **Hand guiding:** An operator directly guides the robot's motion via a hand-operated device, with the robot otherwise incapable of autonomous hazardous motion during this mode.
3. **Speed and separation monitoring:** The robot's speed is dynamically adjusted based on the real-time measured or estimated separation distance between the robot and a human, maintaining a protective separation distance rather than stopping entirely.
4. **Power and force limiting:** The robot's inherent design (or control system) limits contact force/pressure to biomechanically acceptable thresholds, permitting intentional or incidental contact without requiring a stop or separation distance.

$$S_p(t_0) = S_h + S_r + S_s + C + Z_d + Z_r$$

This form (from the speed-and-separation-monitoring protective separation distance calculation elaborated in ISO/TS 15066) illustrates how ISO 10218's collaborative operation concept translates into a concrete, verifiable technical requirement — combining human and robot reachable distances, system response time, measurement uncertainty, and intrusion distance — that HIL and RIL testing must subsequently confirm the actual implemented system satisfies.

### Verification and Validation Implications

- **Safety function verification (HIL):** Each safety function specified under ISO 10218-1 (emergency stop, protective stop, speed limiting) is a natural candidate for systematic fault injection testing at the HIL stage, verifying correct detection and response timing under simulated fault conditions.
- **Cell-level integration validation:** ISO 10218-2's integration requirements are typically validated through a combination of design review, functional testing of installed safeguarding, and — for collaborative applications — physical measurement of actual separation distances, contact forces, or stopping behavior against the specific technical thresholds established.
- **Robot-in-the-Loop confirmation:** Collaborative operation methods, particularly speed-and-separation monitoring and power-and-force limiting, are well suited to RIL validation using virtual human trajectories before exposing real human participants to the physical system, per the ethical and safety protocols discussed elsewhere in this curriculum.

### Example: Safety Function Traceability Table (Conceptual)

| ISO 10218 Requirement | Implementing Function | Verification Method |
| --- | --- | --- |
| Protective stop (Part 1) | Safety-rated monitored input from perimeter gate interlock | HIL fault injection: gate signal loss/short |
| Reduced speed control (Part 1) | Teach-mode speed cap enforced in motion controller | SIL/PIL back-to-back numerical verification |
| Speed and separation monitoring (Part 2, collaborative) | Real-time separation distance estimation and speed scaling | RIL testing with virtual human trajectory |
| Perimeter safeguarding (Part 2) | Light curtain interlocked to safety-rated stop | HIL fault injection: light curtain signal fault |

### Advantages

- Provides a clear, standardized division of safety responsibility between robot manufacturer (Part 1) and system integrator (Part 2), avoiding ambiguity about which party is accountable for which safety requirement.
- Directly builds on the ISO 12100 risk assessment framework, ensuring consistency with the broader machinery safety hierarchy rather than introducing a parallel, disconnected methodology.
- Explicitly defines collaborative operation methods with associated technical criteria, providing concrete, testable targets for HIL and RIL validation rather than leaving "safe human-robot interaction" as an unspecified aspiration.
- Establishes safety-related control function performance requirements (via reference to ISO 13849) that translate directly into quantitative fault injection and diagnostic coverage verification targets.

### Limitations

- ISO 10218-1's robot-level safety functions alone do not guarantee overall system safety; a fully compliant robot integrated without adequate application-specific risk assessment under Part 2 can still result in an unsafe system, since cell-specific hazards (end-effector, workspace layout) are outside the manufacturer's scope.
- Detailed technical thresholds for collaborative operation (force/pressure limits, separation distance calculations) are specified in the companion ISO/TS 15066 document rather than exhaustively within ISO 10218 itself, requiring both standards to be applied together for collaborative applications.
- As with ISO 12100 generally, the standard's risk assessment components retain some interpretive latitude, meaning consistent, rigorous application depends on organizational risk-assessment competence rather than being fully prescribed by the standard's text alone.
- [Unverified] The specific edition and any recent amendments of ISO 10218-1/-2 in force for a given jurisdiction or certification scheme should be confirmed directly, as standards of this kind are periodically revised.

### Related Standards and Practices

- **ISO 12100:** Provides the underlying general risk assessment and risk reduction methodology that ISO 10218 applies specifically to industrial robots.
- **ISO/TS 15066:** Provides the detailed technical limits (force, pressure, speed, separation distance) required to implement the collaborative operation methods ISO 10218 identifies but does not itself fully quantify.
- **ISO 13849 / IEC 62061:** Provide the performance level / safety integrity level methodology used to specify and verify the safety-related control functions mandated under ISO 10218-1.
- **Fault Injection in HIL Environments and Robot-in-the-Loop Testing:** Provide the practical V&V methods by which compliance with ISO 10218's safety function requirements is demonstrated with objective test evidence.

**Next Steps**

- ISO/TS 15066 Collaborative Robot Safety Limits
- ISO 12100 Risk Assessment for Machinery
- ISO 13849 Safety-Related Parts of Control Systems (Performance Level)
- Fault Injection in HIL Environments
- Vehicle-in-the-Loop and Robot-in-the-Loop Testing
- Ethical and Safety Protocols for Physical Testing
- Failure Mode, Effects, and Diagnostic Coverage Analysis (FMEDA)