## Network Commissioning and Acceptance Testing Procedures


### Overview

Network commissioning and acceptance testing procedures form the structured process by which a newly installed or modified industrial network is verified to meet its design specifications before being placed into production service. This phase bridges the gap between the as-designed network architecture and a validated, operationally trustworthy system, encompassing physical verification, protocol-level testing, performance validation, and formal documentation of results. Rigorous commissioning reduces the risk of latent defects surfacing later as unexplained production disruptions, when diagnosis is far more costly and disruptive than catching the same issue during a planned commissioning window.

### Commissioning Phases

**Key Points**

Network commissioning is typically organized into sequential phases, each building on verification completed in the prior phase:

- **Pre-commissioning/Factory Acceptance Testing (FAT)**: verification performed before equipment ships to site (or before a system is connected to the live production network), often conducted at a staging area or the integrator's facility using representative hardware.
- **Physical/Installation verification**: on-site confirmation that cabling, connectors, enclosures, and equipment are physically installed per the design documentation.
- **Network-layer commissioning**: verification of switch/router configuration, VLAN assignments, redundancy protocol operation, and basic connectivity across the installed infrastructure.
- **Protocol/application-layer commissioning**: verification that the actual industrial protocols and applications running over the network function correctly end-to-end (PLC-to-PLC communication, SCADA polling, historian data collection).
- **Site Acceptance Testing (SAT)**: formal, often customer-witnessed testing conducted on-site with the complete, final system to confirm it meets contractual and design requirements before handover.
- **Performance and load validation**: confirming the network performs correctly under representative or peak traffic conditions, not merely under light/idle testing conditions.

```mermaid
flowchart TD
    FAT[Factory Acceptance Testing] --> INSTALL[Physical Installation Verification]
    INSTALL --> NETLAYER[Network-Layer Commissioning]
    NETLAYER --> PROTOLAYER[Protocol/Application-Layer Commissioning]
    PROTOLAYER --> LOAD[Performance and Load Validation]
    LOAD --> SAT[Site Acceptance Testing]
    SAT --> HANDOVER[Formal Handover to Operations]
```

### Physical Verification Checklist Items

**Key Points**

- **Cable continuity and certification testing**: copper cabling verified against TIA-568/1005 category performance standards using a certified cable tester (checking wire map, length, attenuation, near-end crosstalk, and return loss as applicable to the cable category); fiber links verified with an optical power meter and, for critical or long-distance links, an OTDR (Optical Time-Domain Reflectometer) to confirm loss budget compliance.
- **Labeling verification**: physical cable and port labels checked against the cable schedule and as-built documentation for accuracy and consistency.
- **Enclosure and environmental verification**: confirming IP/NEMA-rated enclosures are properly sealed, grounding and bonding connections are correctly terminated, and equipment is installed within its specified environmental operating range.
- **Power verification**: confirming redundant power inputs (where specified) are each independently sourced and functioning, and that voltage levels at each device are within specified tolerances.

### Network-Layer Commissioning Activities

**Key Points**

- **Switch/router configuration verification**: confirming VLAN assignments, port configurations (speed/duplex, trunk vs. access), and management access settings match the design documentation.
- **Redundancy protocol verification**: confirming ring or mesh redundancy protocols (RSTP, MRP, DLR, PRP/HSR as applicable) are correctly configured, with a documented fault-injection test performed to verify actual failover behavior and measured recovery time against the design requirement, rather than relying solely on configuration review.
- **IP addressing verification**: confirming assigned IP addresses match the IP address schedule, with no duplicate addresses or subnet misconfigurations present on the network.
- **Time synchronization verification**: confirming NTP or PTP synchronization is functioning correctly across all time-dependent devices, with actual achieved time offset measured against the design's accuracy requirement.

### Protocol and Application-Layer Testing

**Key Points**

- **End-to-end communication verification**: confirming that each defined communication path (PLC-to-PLC, PLC-to-SCADA, SCADA-to-historian) is functioning correctly, typically verified by observing actual live data exchange rather than only confirming network-layer connectivity (e.g., a successful ping does not confirm that Modbus TCP or OPC UA application-layer communication is actually functioning correctly).
- **I/O point-to-point verification**: for control systems, confirming that each individual I/O point (a specific sensor, actuator, or signal) reads or controls correctly through the entire chain from field device through the network to the controller and HMI—commonly a substantial and detail-intensive portion of overall commissioning effort on new installations.
- **Alarm and event verification**: confirming that alarms configured in the system actually trigger correctly and are correctly logged/displayed, often tested by deliberately forcing fault conditions in a controlled manner.
- **Failover and redundancy behavior at the application layer**: verifying that redundant controllers, redundant SCADA servers, or other application-level redundancy mechanisms actually perform bumpless or acceptable transfer during a planned failover test, complementing the network-layer redundancy testing described above.

### Performance and Load Validation

**Key Points**

- **Bandwidth utilization measurement**: confirming actual network utilization under representative operating conditions remains within acceptable margins of link capacity, identifying potential future congestion points before they manifest as production issues.
- **Latency and jitter measurement**: for time-sensitive control traffic, measuring actual end-to-end latency and jitter against the application's tolerance requirements, particularly relevant for motion control, safety, or other deterministic communication needs.
- **Stress/peak load testing**: where feasible, testing network behavior under peak anticipated conditions (e.g., simultaneous alarm floods, maximum simultaneous device communication) rather than only under typical or light load, since production issues often emerge specifically under peak conditions that light-load testing does not reveal. [Inference] The feasibility and extent of stress testing depends on the specific system and whether representative peak conditions can be safely simulated without disrupting other systems.

### Documentation and Sign-Off

**Key Points**

- **Test procedure documents**: formal, pre-approved test procedures specifying exactly what will be tested, the expected results, and the acceptance criteria, ideally reviewed and agreed upon by all stakeholders (asset owner, integrator, and where applicable, the equipment vendor) before testing begins.
- **Test result records**: documented results for each test item, including actual measured values (not merely pass/fail), completed by the person performing the test and typically witnessed/countersigned by a representative of the asset owner for formal acceptance testing.
- **Punch list / deficiency tracking**: any identified deficiencies during commissioning are logged in a tracked punch list with assigned responsibility and target resolution, rather than informally noted and potentially forgotten.
- **As-built documentation update**: any deviations discovered or corrected during commissioning (an actual cable route different from design, a configuration change made to resolve an issue) must be reflected in updated as-built documentation, closing the loop with the network documentation practices established earlier in the project lifecycle.
- **Formal sign-off**: a documented acceptance record, typically signed by representatives of both the asset owner and the system integrator/contractor, marking the formal transition of the system into operational status and typically triggering contractual milestones (payment, warranty period commencement).

```mermaid
flowchart LR
    TESTPLAN[Approved Test Procedures] --> EXECUTE[Test Execution]
    EXECUTE --> RESULTS[Documented Results]
    RESULTS -->|Deficiencies Found| PUNCH[Punch List Tracking]
    PUNCH --> RESOLVE[Resolution and Retest]
    RESOLVE --> RESULTS
    RESULTS -->|All Criteria Met| SIGNOFF[Formal Sign-Off / Acceptance]
    SIGNOFF --> ASBUILT[As-Built Documentation Update]
```

### Common Pitfalls

- Relying solely on network-layer connectivity tests (ping, link status) without verifying actual application/protocol-layer functionality, missing issues that only manifest at the application level.
- Skipping fault-injection testing for redundancy mechanisms and instead only reviewing configuration, leaving actual failover behavior and recovery time unverified until a real fault occurs in production.
- Conducting all testing under light/idle load conditions only, missing performance issues that emerge specifically under peak or stress conditions.
- Failing to update as-built documentation with deviations and corrections discovered during commissioning, allowing documentation drift to begin from the very start of the system's operational life.
- Proceeding to formal acceptance testing without resolving punch-list items from earlier commissioning phases, compounding unresolved issues into the final acceptance process.

**Related Topics**

- Network Documentation and As-Built Standards
- Structured Cabling Standards for Industrial Facilities
- Media Redundancy Protocol and Other Ring Redundancy Mechanisms
- Network Time Protocol and IEEE 1588 Precision Time Protocol Fundamentals
- Network Troubleshooting Methodologies for Industrial Environments
- Change Management Processes for Industrial Control Networks