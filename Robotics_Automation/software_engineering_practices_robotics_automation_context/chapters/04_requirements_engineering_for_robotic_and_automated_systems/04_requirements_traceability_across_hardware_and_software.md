## Requirements Traceability Across Hardware and Software

### Overview

Requirements traceability—the ability to link a requirement forward to its implementation and verification, and backward to its originating rationale—is complicated in robotics and automation by the fact that a single requirement is frequently satisfied by a *combination* of hardware and software elements, not one or the other in isolation. A torque limit requirement might be partially satisfied by a mechanical clutch (hardware) and partially by a software current-limiting control loop; tracing that requirement correctly means tracing across the hardware/software boundary, not treating each discipline's traceability as a separate, disconnected exercise.

### Why Cross-Domain Traceability Is Necessary

**Key Points**

- Many robotics requirements are satisfied by **hardware/software co-design**: a safety function might rely on a hardware-rated sensor combined with software-implemented decision logic, and both halves must be traced and verified together—verifying only the software logic against a simulated sensor input doesn't confirm the requirement is met on real hardware.
- Hardware changes (a sensor revision, an actuator swap) can silently invalidate software-side verification if traceability doesn't flag which software requirements/tests assumed the now-changed hardware characteristic.
- Conversely, software changes (a control gain update, a new filtering algorithm) can invalidate hardware-side margin assumptions (e.g., an assumed maximum current draw) if the two aren't traced together.

### Traceability Model Structure

A robust cross-domain traceability model typically links five artifact classes rather than the traditional software-only three (requirement → design → test):

```mermaid
graph TD
    A[Stakeholder Need / Hazard] --> B[System Requirement]
    B --> C[Hardware Requirement]
    B --> D[Software Requirement]
    C --> E[Hardware Design Element<br/>component, circuit, mechanism]
    D --> F[Software Design Element<br/>module, algorithm, config]
    E --> G[Hardware Verification<br/>bench test, HIL]
    F --> H[Software Verification<br/>unit test, sim, integration test]
    G --> I[System-Level Verification<br/>combined HW+SW acceptance test]
    H --> I
```

**Key Points**

- A system requirement decomposes into both hardware and software sub-requirements when the function is co-implemented—each sub-requirement needs its own verification, but the system requirement itself is only satisfied when *both* pass, and ideally when a combined system-level test also confirms the integration.
- Traceability tooling (requirements management systems like DOORS, Polarion, Jama, or lighter-weight approaches using tagged commits/issues) should support this branching structure rather than forcing every requirement into a single linear hardware-only or software-only trace.

### Example: Torque Limiting Requirement Traced Across the Boundary



```
REQ-SYS-027: The joint shall limit output torque to ≤40 Nm under all
             operating conditions to prevent structural hazard H-009.

REQ-HW-027a: The mechanical slip clutch shall mechanically limit
             maximum transmissible torque to ≤45 Nm (providing margin
             above the software limit as a hardware backstop).
    → Design: Clutch assembly, part #SC-4471, torque rating 45±2 Nm
    → Verification: Bench torque-to-slip test, 30 unit sample,
      per test procedure TP-HW-027a

REQ-SW-027b: The motor controller shall command current corresponding
             to ≤40 Nm based on the calibrated torque constant, with a
             control loop response time ≤10ms to a commanded torque
             change.
    → Design: current_limit_controller.c, torque_constant_calib.yaml
    → Verification: HIL closed-loop test against instrumented joint,
      per test procedure TP-SW-027b

REQ-SYS-027-VERIFY: Combined verification — apply worst-case stall
             condition on physical test rig; confirm torque never
             exceeds 40Nm during normal operation, and mechanical
             clutch engages as backstop only if software limit fails
             (fault injection test), per test procedure TP-SYS-027.
```

**Key Points**

- The hardware requirement here is deliberately set at a *higher* limit (45 Nm) than the software requirement (40 Nm), reflecting a common defense-in-depth pattern: software provides the primary, precise limit; hardware provides a coarser backstop in case software fails—traceability should capture this intentional margin relationship, not just two independently-stated numbers.
- The system-level combined verification, including fault injection (deliberately disabling the software limit to confirm the hardware backstop engages), is what actually confirms the *system* requirement—neither sub-verification alone does.

### Handling Requirement Changes Across the Boundary

When a requirement changes, cross-domain traceability determines the full **impact blast radius**—which hardware AND software elements need re-verification, not just the domain where the change originated.

```mermaid
flowchart TD
    A[Software gain tuning change] --> B{Traced to REQ-SW-027b?}
    B -- Yes --> C[Re-verify REQ-SW-027b: HIL closed-loop test]
    C --> D{Does change affect torque response timing?}
    D -- Yes --> E[Re-verify REQ-SYS-027-VERIFY combined test]
    D -- No --> F[Software-only re-verification sufficient]
    E --> G{Does timing change invalidate clutch<br/>engagement assumption in REQ-HW-027a?}
    G -- Yes --> H[Flag hardware team: re-assess clutch margin]
    G -- No --> I[Change accepted, traceability updated]
```

**Key Points**

- A change impact analysis that only asks "what software tests need to re-run" misses cases where a software timing change alters the assumptions a hardware margin was based on (e.g., a slower software response time reducing the effective margin before the mechanical clutch would need to engage).
- Mature traceability tooling supports querying "what hardware requirements assume characteristics of this software element" and vice versa, not just one-directional software-centric queries.

### Tooling Approaches

- **Formal requirements management systems** (IBM DOORS, Polarion, Jama Connect): purpose-built for cross-domain traceability with bidirectional link types, commonly used in certified/regulated contexts (aerospace, automotive, medical) where audit trails are mandatory.
- **Lightweight tag-based traceability**: using consistent requirement ID tags (`REQ-SYS-027`, `REQ-HW-027a`, `REQ-SW-027b`) embedded in both hardware documentation (CAD annotations, test procedures) and software (code comments, test names), queryable via scripts that cross-reference IDs across repositories/document stores.
- **Model-based systems engineering (MBSE)**: tools like SysML-based modeling environments represent hardware and software requirements and their allocations within a unified system model, making cross-domain traceability a structural property of the model rather than a manually-maintained matrix.

[Inference] Formal RM tooling is more common where certification audit evidence is mandatory, while lightweight tag-based approaches are more common in smaller robotics organizations without formal certification requirements—though the appropriate choice depends on regulatory context and organizational scale rather than a single best practice.

### Verification Evidence Aggregation

A cross-domain requirement is not "verified" until evidence from all its constituent sub-requirements is aggregated and the combination is confirmed consistent:

| Requirement | HW Verification Status | SW Verification Status | Combined System Verification |
| --- | --- | --- | --- |
| REQ-SYS-027 | REQ-HW-027a: Passed (2024-04-10) | REQ-SW-027b: Passed (2024-04-15) | REQ-SYS-027-VERIFY: Passed (2024-04-22) |
| REQ-SYS-031 | REQ-HW-031a: Passed (2024-03-01) | REQ-SW-031b: **Failed** (2024-05-01, gain retune pending) | Blocked — cannot proceed until SW re-passes |

**Key Points**

- A dashboard or traceability report should surface the *system-level* verification status as gated by the weakest constituent sub-verification, preventing a false sense of completeness from, e.g., hardware passing while software verification is still pending or has regressed.

### Common Anti-Patterns

- **Separate, disconnected traceability databases for hardware and software teams**, with no shared identifier scheme, making it impossible to answer "what software elements are affected by this hardware change" without manual cross-referencing.
- **Verifying hardware and software sub-requirements independently and assuming the system requirement is therefore satisfied**, without a combined system-level test that confirms the integration actually behaves as intended (the torque-limiting example's fault-injection test is exactly the kind of check this catches).
- **Not updating traceability links when a component is substituted** (e.g., a sensor part number change) even though the underlying requirement and verification evidence may need re-validation against the new component's actual characteristics.
- **Treating traceability as a compliance-only paperwork exercise** completed after implementation, rather than as a live engineering tool used to scope change impact during active development.

**Conclusion**

Requirements traceability across hardware and software in robotics requires a model that explicitly represents both domains' sub-requirements as decompositions of a shared system requirement, links each to its own domain-appropriate verification evidence, and gates system-level requirement satisfaction on a combined verification step that confirms the hardware/software integration—not just each domain's isolated pass/fail status. Change impact analysis must be able to traverse this structure bidirectionally, since a change originating in either domain can invalidate assumptions the other domain's verification relied upon. [Inference] The specific tooling investment (formal RM system vs. lightweight tagging vs. MBSE) is typically justified by certification/audit requirements and organizational scale rather than being a universally mandated choice.

**Related Topics**

- Safety and Hazard-Derived Requirements
- Model-Based Systems Engineering (MBSE) for robotics
- Versioning Firmware, Software, and Configuration Together
- Change impact analysis for certified/frozen software baselines
- Code Review Practices for Safety-Relevant Code
- Defense-in-depth architecture patterns for safety-critical systems