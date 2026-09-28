## Integration test planning


### Overview

Integration test planning is the systematic process of defining how individual subsystems, components, and modules of an automation or robotic system will be verified to work correctly together once combined, prior to full system commissioning. Unlike unit testing (which verifies individual components in isolation), integration testing focuses specifically on the interfaces, data exchanges, and interactions between subsystems, where a substantial class of real-world system failures originates.

### Integration Testing in the V-Model

**Key Points**

- [Confirmed] The V-Model is a widely used systems engineering framework that pairs each development/design stage on its left (descending) side with a corresponding verification/testing stage on its right (ascending) side, with integration testing corresponding to the system architecture/design stage.
- Integration testing occupies a middle position in the V-Model between unit testing (verifying individual components) and system/acceptance testing (verifying the complete system against overall requirements).

#### V-Model Structure

```mermaid
flowchart TD
    A[Requirements Definition] --> B[System Architecture Design]
    B --> C[Detailed Component Design]
    C --> D[Component Implementation]
    D --> E[Unit Testing]
    E --> F[Integration Testing]
    F --> G[System Testing]
    G --> H[Acceptance Testing]
    A -.corresponds to.-> H
    B -.corresponds to.-> G
    C -.corresponds to.-> F
```

[Inference] The V-Model's pairing structure is generally intended to emphasize that test planning for each level should begin early, alongside the corresponding design stage, rather than being developed only after implementation is complete—this is a stated principle of the V-Model methodology, though the degree to which any given project actually develops test plans concurrently with design (versus reactively after implementation) varies by organizational practice.

### Levels of Integration Testing

| Level | Scope | Example |
| --- | --- | --- |
| Component integration | Two or more directly interfacing modules/components | PLC program interfacing with a specific I/O module |
| Subsystem integration | A functional grouping of components forming a subsystem | Robot controller + vision system + gripper as a work cell |
| System integration | Multiple subsystems combined into the complete system | Full production line combining multiple work cells, conveyors, and MES connection |
| System-of-systems integration | Multiple independently developed systems interacting | Plant MES integrating with corporate ERP and multiple vendor-supplied equipment packages |

### Integration Testing Strategies

| Strategy | Approach | Trade-offs |
| --- | --- | --- |
| Big bang integration | All components integrated simultaneously, tested as a whole | Simple to plan, but failures are difficult to isolate to a specific interface |
| Top-down integration | Start with high-level/supervisory components, progressively integrate lower-level components (using stubs for not-yet-integrated lower components) | Validates overall control flow early; requires stub development for missing lower-level components |
| Bottom-up integration | Start with low-level components, progressively integrate upward (using drivers to simulate not-yet-integrated higher-level components) | Validates low-level functionality early; overall system behavior not visible until later stages |
| Incremental/sandwich integration | Combines top-down and bottom-up approaches, meeting in the middle | Balances early validation of both control logic and low-level functionality; more complex to plan and sequence |

[Confirmed] Big bang integration is generally considered the least favorable strategy for complex systems specifically because, when a failure occurs, the large number of simultaneously introduced interfaces makes root-cause isolation significantly more difficult compared to incremental approaches, where each integration step introduces a smaller, more isolable set of new interactions.

#### Incremental Integration Sequence Example

```mermaid
flowchart LR
    A[Integrate PLC + local I/O] --> B[Add robot controller<br/>+ PLC handshaking]
    B --> C[Add vision system<br/>+ robot controller]
    C --> D[Add conveyor control<br/>+ PLC sequencing]
    D --> E[Add MES connection<br/>+ full cell controller]
    E --> F[Full system integration test]
```

### Integration Test Plan Components

**Key Points**

- A test plan formally documents the scope, approach, resources, and schedule for integration testing activities, providing traceability from system requirements/interfaces to specific verification test cases.
- [Confirmed] A well-structured integration test plan commonly includes: the interfaces to be tested, entry/exit criteria for each testing phase, test case definitions with expected results, required test equipment/simulators, and defect tracking/resolution procedures.

#### Interface Test Matrix (Example Structure)

| Interface ID | System A | System B | Protocol | Test Case | Expected Result | Status |
| --- | --- | --- | --- | --- | --- | --- |
| INT-001 | Cell PLC | Robot Controller | EtherNet/IP | Send start command, verify robot cycle begins | Robot begins motion within 100ms of command | Not tested |
| INT-002 | Vision System | Robot Controller | TCP/IP (vendor protocol) | Send part pose to robot, verify pick accuracy | Robot picks part within ±0.5mm of vision-reported pose | Not tested |
| INT-003 | Line PLC | MES | Profinet | Report production count, verify MES receipt | MES production count matches PLC count within one cycle | Not tested |

[Inference] Maintaining an interface test matrix that explicitly enumerates every cross-system interface, rather than relying on ad hoc or undocumented testing coverage, is generally considered good practice for complex multi-vendor integration projects, since it provides traceability that helps ensure no interface is inadvertently left unverified—though the specific level of formality and documentation detail applied varies by project scale, industry, and organizational quality requirements.

### Entry and Exit Criteria

| Criteria Type | Purpose | Example |
| --- | --- | --- |
| Entry criteria | Conditions that must be satisfied before integration testing begins | All component-level unit tests passed; required hardware/simulators available |
| Exit criteria | Conditions that must be satisfied to consider integration testing complete | All planned interface test cases passed; no open critical/high-severity defects |

### Test Environment and Simulation Considerations

- **Hardware-in-the-loop (HIL) testing**: Combines real control hardware (e.g., an actual PLC) with a simulated plant/process model, allowing control logic to be tested against realistic dynamic behavior without requiring the complete physical system to be built.
- **Software-in-the-loop (SIL) testing**: Tests control software/logic entirely in simulation, before physical hardware is available, useful for early-stage validation of control sequencing logic.
- [Confirmed] HIL and SIL testing approaches allow integration issues to be identified and resolved earlier in a project timeline—before full physical system availability—which is generally less costly to correct than discovering the same issue during on-site physical commissioning, since on-site commissioning delays typically carry higher cost due to installed capital, personnel travel, and production schedule impact.

#### HIL Testing Architecture

```mermaid
flowchart LR
    RealPLC[Real PLC/Control Hardware] <-->|I/O signals| HILSim[HIL Simulator<br/>simulates physical plant dynamics]
    HILSim --> Monitor[Test Monitoring/<br/>Data Logging]
    RealPLC --> Monitor
```

### Defect Tracking and Resolution Workflow

```mermaid
flowchart TD
    A[Execute test case] --> B{Result matches<br/>expected outcome?}
    B -->|Yes| C[Mark test case passed]
    B -->|No| D[Log defect with<br/>severity classification]
    D --> E[Assign to responsible team<br/>PLC, robot, vision, etc.]
    E --> F[Investigate root cause]
    F --> G[Implement fix]
    G --> H[Re-execute test case]
    H --> B
```

### Common Integration Testing Challenges

| Challenge | Description | Mitigation |
| --- | --- | --- |
| Multi-vendor equipment | Different vendors' documentation, terminology, and support responsiveness vary | Establish clear interface specifications and responsibility boundaries early, ideally in contractual documentation |
| Timing/synchronization issues | Interfaces that work correctly in isolated testing may exhibit race conditions or timing mismatches only under combined system load | Include timing/load stress test cases specifically targeting interaction under realistic operating tempo, not just functional correctness |
| Incomplete/evolving requirements | Interface specifications may be refined or changed during the project, requiring test plan updates | Maintain test plan traceability to current requirements/interface control documents, with a formal change management process |
| Environmental/site-specific factors | Behavior verified in a factory acceptance test (FAT) environment may differ once installed on-site (site acceptance test, SAT) | Include site-specific environmental factors (network topology, electrical noise, physical layout) in SAT planning, not only repeating FAT test cases unchanged |

[Confirmed] Factory Acceptance Testing (FAT), conducted at the equipment builder's facility before shipment, and Site Acceptance Testing (SAT), conducted after installation at the final production location, are generally treated as distinct testing milestones, since certain integration issues (network infrastructure differences, facility-specific electrical/environmental conditions, integration with other site systems not present at the builder's facility) may only become apparent during SAT despite successful FAT completion.

### Regression Testing Considerations

[Inference] When a defect fix or a late-stage design change is introduced during integration testing, previously passed test cases affected by the changed component are typically re-executed (regression testing) to confirm the fix did not introduce new issues elsewhere in the system, since a change made to resolve one interface issue can sometimes affect the behavior of other, previously verified interfaces sharing the same component—the extent of regression testing performed for any given change is typically scoped based on an assessment of which other test cases could plausibly be affected, rather than always re-running the entire test suite for every change, though practice varies by project risk tolerance and available testing time.

**Related Topics**

- Robotic work cell design and cell-level safety integration (a common object of integration test planning)
- Industrial network protocols (Profinet, Modbus, EtherNet/IP) as the interfaces most commonly under test
- Manufacturing Execution Systems (MES) integration test scenarios
- Commissioning and factory/site acceptance testing procedures
- Functional safety validation (ISO 13849, IEC 61508) as a distinct but related verification activity