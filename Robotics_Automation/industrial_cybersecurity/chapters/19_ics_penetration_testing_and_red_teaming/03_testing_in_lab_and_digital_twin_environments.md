## Testing in Lab and Digital Twin Environments


### Overview

**Lab environments** and **digital twins** are non-production replicas of industrial systems used to develop, validate, and rehearse security testing, exploit research, detection engineering, and incident response without risking the physical process. They are the primary enabler of active exploitation in ICS penetration testing, since production controllers are generally excluded from destructive or uncertain testing.

A **lab environment**, in this context, is physical or virtualized hardware and software assembled to represent some portion of an ICS architecture: real PLCs, HMIs, engineering software, and network gear on a bench. A **digital twin** is a higher-fidelity, often software-based or hybrid, model that mirrors the behavior, configuration, and sometimes the real-time state of a specific production system, potentially synchronized with live process data. The two are complementary: labs are good for protocol- and device-level testing, while digital twins are stronger for process-behavior fidelity and larger-scale "what if" analysis.

**Key Points**

- Labs and twins exist to move risk off the production process while preserving realistic testing conditions.
- Fidelity is a spectrum from pure simulation to a true hardware-in-the-loop replica; the right point on that spectrum depends on what is being tested.
- A twin used for security testing has different priorities than one used for engineering design or operator training, though they can share components.
- Maintaining synchronization between the twin and the real production configuration (firmware, logic, network topology) is an ongoing effort, not a one-time build.

### Why Lab and Twin Environments Are Necessary

| Driver | Explanation |
| --- | --- |
| Safety | Exploitation, fuzzing, and destructive testing cannot be safely performed on live process equipment |
| Availability | Production systems typically cannot tolerate the downtime or instability that testing can introduce |
| Legal and contractual constraints | Vendor support agreements, warranties, and safety certifications may be voided by unauthorized changes to production devices |
| Repeatability | A twin allows the same test to be run repeatedly under controlled, comparable conditions |
| Detection engineering | Generating attack traffic safely to validate monitoring and alerting requires a non-production source |
| Training | Operators, engineers, and analysts can practice on a twin without production consequence |
| Vulnerability research | Reverse engineering firmware or protocol behavior requires sustained, exploratory access impractical on live devices |

### Fidelity Spectrum

```mermaid
flowchart LR
    A["Pure Simulation<br/>(software models,<br/>no real devices)"] --> B["Emulation<br/>(virtualized firmware<br/>or controller images)"]
    B --> C["Hardware-in-the-Loop<br/>(real controller +<br/>simulated I/O/process)"]
    C --> D["Full Physical Replica<br/>(real controllers, real field<br/>devices, scaled process)"]
    D --> E["Shadow / Live-Synced Twin<br/>(mirrors production<br/>configuration and data)"]
```

| Approach | Fidelity | Cost | Best Suited For |
| --- | --- | --- | --- |
| Pure simulation | Low to moderate | Low | Protocol logic, high-level architecture testing, training on concepts |
| Emulation (virtualized firmware) | Moderate | Low to moderate | Firmware analysis, scalable multi-device scenarios, CTF-style exercises |
| Hardware-in-the-loop (HIL) | High | Moderate to high | Realistic timing behavior, protocol quirks, exploit development against real controller firmware |
| Full physical replica | High | High | Comprehensive validation, vendor collaboration, safety-relevant testing |
| Shadow or live-synced twin | Highest (for the modeled system) | Highest | Testing specific to one production asset, "what if" analysis, pre-deployment validation of changes |

No single point on this spectrum is correct for every purpose. [Inference] Organizations commonly combine a lower-fidelity simulation for broad training and detection-rule development with a higher-fidelity hardware-in-the-loop setup reserved for exploit validation against specific production-equivalent devices.

### Core Components of an ICS Lab

```mermaid
flowchart TD
    subgraph Lab["ICS Security Lab (svg_diagram)"]
        PLC["Target PLC/RTU<br/>(same model/firmware as production)"]
        HMI["HMI/SCADA software<br/>(same version as production)"]
        EWS["Engineering workstation<br/>(vendor programming software)"]
        SW["Managed switch<br/>(SPAN port enabled)"]
        SIM["I/O simulator or<br/>process simulation software"]
        HIST["Historian instance"]
        ATT["Attacker/researcher workstation"]
        MON["Monitoring sensor<br/>(passive DPI)"]
    end
    EWS --> PLC
    HMI --> PLC
    SIM --> PLC
    PLC --> SW
    HMI --> SW
    HIST --> SW
    SW --> MON
    ATT -.->|"isolated segment,<br/>controlled access"| SW
```

| Component | Purpose |
| --- | --- |
| Target controller (PLC, RTU, DCS controller) | The actual device or firmware being tested; ideally the same model and firmware version as production |
| Engineering workstation and vendor software | Used to program, configure, and interact with the controller as an engineer normally would |
| HMI/SCADA software | Reproduces the supervisory layer and its interaction with the controller |
| I/O simulator or process simulation | Provides realistic sensor and actuator behavior without physical equipment |
| Managed network switch with SPAN/mirror port | Enables passive traffic capture for analysis and detection testing |
| Historian | Supports testing of data integrity and process-aware detection techniques |
| Isolated attacker or researcher workstation | Physically or logically separated segment from which testing is conducted |
| Passive monitoring sensor | Validates detection engineering against generated traffic |

### Building a Lab: Step-by-Step Approach

1. **Define scope and objectives.** Decide whether the lab supports protocol research, exploit development, detection engineering, training, or a combination.
2. **Select representative hardware or firmware.** Match production device models and firmware versions as closely as possible; where hardware cannot be obtained, use vendor-provided simulators or emulated firmware images.
3. **Physically and logically isolate the lab.** No routable path to production networks or the internet beyond what is explicitly required and controlled (for example, a firmware download from a vendor site, performed deliberately rather than left open).
4. **Recreate relevant network architecture.** Reproduce the zones and conduits relevant to the objective (for example, Level 2 to Level 1 segmentation) rather than the entire site.
5. **Install and configure supervisory software.** Match versions of HMI, SCADA, and engineering software used in production.
6. **Add process simulation.** Even simple simulated I/O (analog and digital signal generation) substantially increases realism over a controller with no connected process.
7. **Instrument for observability.** Add passive capture and logging so that test activity and its effects can be reviewed afterward.
8. **Establish configuration control.** Track exactly what firmware, logic, and configuration versions the lab represents, and when they diverge from production.
9. **Document safety and access controls**, even though the lab is non-production, since compromised or poorly secured labs can become a foothold or a source of leaked exploit material.

### Digital Twin Architectures

#### Simulation-Based Twin

A software model of the process (mass and energy balances, control loop behavior) drives simulated sensor values, which are fed to real or emulated controllers, whose outputs feed back into the simulation.

$$\dot{x}(t) = f\big(x(t), u(t)\big)$$

where $x(t)$ is the vector of process states (levels, temperatures, flows) and $u(t)$ is the vector of control inputs from the controller under test. This closed loop allows the controller to be exercised exactly as it would be against the real process, including its response to manipulated inputs.

**Example: Simplified tank-level simulation feeding a controller**

```python
# Minimal simulated process: tank level responds to inflow/outflow
# In practice this would exchange values with a real PLC over Modbus/OPC UA

class TankSimulator:
    def __init__(self, area_m2=10.0, level_m=5.0):
        self.area = area_m2
        self.level = level_m

    def step(self, inflow_m3s, outflow_m3s, dt_s=1.0):
        dV = (inflow_m3s - outflow_m3s) * dt_s
        self.level += dV / self.area
        self.level = max(0.0, self.level)
        return self.level

tank = TankSimulator()
# Controller under test would read `tank.level` via Modbus and
# write `outflow_valve_position`, closing the loop each scan cycle
for t in range(5):
    level = tank.step(inflow_m3s=0.5, outflow_m3s=0.3)
    print(f"t={t}s  level={level:.3f} m")
```

#### Hardware-in-the-Loop (HIL) Twin

A real controller is wired (or connected via emulated I/O) to a real-time simulation platform that reproduces sensor and actuator signals with correct timing characteristics. This is important because exploit behavior and timing-sensitive vulnerabilities (race conditions, scan-cycle-dependent logic) may not manifest correctly in pure software simulation.

#### Shadow or Live-Synced Twin

Configuration, logic, and sometimes live data are mirrored from a specific production asset into the twin, so the twin reflects the actual deployed state rather than a generic representative configuration. This is the highest-fidelity option for testing a change or an exploit against a specific production system's exact configuration before touching production itself.

**Key Points**

- A shadow twin requires a defined, secured, and ideally one-directional synchronization mechanism (configuration export, periodic backup import) rather than a live bidirectional link that could itself become an attack path.
- Twin data may include proprietary process information and should be handled with the same confidentiality controls as production data.

### Common Lab and Twin Platforms and Approaches

| Category | Examples / Approaches (non-exhaustive) | Notes |
| --- | --- | --- |
| Open-source ICS testbeds and CTF platforms | Community-built virtual PLC and SCADA environments used for training and research | Useful for skills development; typically lower fidelity than vendor hardware |
| Vendor-provided simulators | PLC programming suites' built-in simulation modes, vendor SCADA demo environments | Highest fidelity for that vendor's software behavior; licensing and availability vary |
| Emulated firmware frameworks | Generic firmware emulation frameworks adapted for embedded/ICS targets | Useful for firmware analysis when physical hardware is unavailable; emulation fidelity for hardware-dependent behavior is a known limitation |
| Virtualization and network simulation | Virtual machines and network emulators to reproduce HMI, historian, and network topology | Effective for software-layer and network-layer testing |
| Process simulation software | Dynamic process simulation tools used in engineering design, repurposed for security testing | Requires integration work to connect to real or emulated controllers |
| Commercial cyber ranges | Purpose-built OT cyber range offerings from various vendors | Provide managed environments; capability and scope vary by provider and should be verified against current documentation |

Because tooling in this space evolves quickly and fidelity claims vary by vendor, current capabilities should be verified directly against vendor and project documentation before committing to a platform for a specific objective.

### Use Cases

| Use Case | Environment Type Best Suited |
| --- | --- |
| Exploit development and validation | Hardware-in-the-loop or full physical replica with same firmware as production |
| Fuzzing a protocol implementation | Emulation or isolated hardware; never production |
| Detection rule development and tuning | Simulation or lab generating representative traffic, replayed against monitoring sensors |
| Operator and incident response training | Simulation-based twin with realistic HMI and process behavior |
| Pre-deployment change validation | Shadow twin reflecting current production configuration |
| Vendor patch and firmware validation | Lab replica of the specific affected model and version |
| Malware and adversary technique analysis | Fully isolated lab, segmented from any network with external connectivity |
| Safety case "what if" analysis | High-fidelity simulation or HIL twin, developed jointly with process safety engineers |

### Example: Using a Twin to Validate a Finding Before Production Reporting

```mermaid
flowchart TD
    A["Passive capture on production network<br/>suggests unauthenticated write capability"] --> B["Identify exact controller model<br/>and firmware version in production"]
    B --> C["Provision identical model/firmware<br/>in lab or HIL twin"]
    C --> D["Attempt write command<br/>against lab unit only"]
    D --> E{"Write succeeds<br/>without authentication?"}
    E -->|Yes| F["Confirmed finding: report with<br/>lab evidence, no production exploitation needed"]
    E -->|No| G["Re-examine assumptions;<br/>production behavior may differ<br/>(patch level, configuration)"]
```

This pattern is central to responsible ICS testing methodology: the twin absorbs the risk of proving exploitability, and the production report can state a finding is confirmed without ever having sent an unauthorized command to a live device.

### Maintaining Fidelity Over Time

A lab or twin that drifts from production configuration produces misleading results, either false confidence (a vulnerability was fixed in the twin but not production) or wasted effort (testing against a configuration no longer in use).

- **Version tracking:** Record firmware, software, and logic versions represented in the lab, and compare periodically against production inventory.
- **Configuration import process:** Establish a defined, auditable method for updating the twin from production backups or exports.
- **Change triggers:** Update the twin after significant production changes (firmware upgrades, logic changes, network redesign), not only on a fixed schedule.
- **Validation checks:** Periodically verify twin behavior against known production behavior (for example, comparable response times or output patterns) to catch silent divergence.

### Security of the Lab and Twin Itself

Because labs may contain real production firmware images, configuration exports, and sometimes live data feeds, they are themselves a security-relevant asset.

- **Network isolation:** No unmonitored path between the lab and either the production OT network or the general internet.
- **Access control:** Limit lab access to authorized researchers and testers; log usage.
- **Data handling:** Treat exported production configurations, logic, and recipes as sensitive; apply the same confidentiality controls as the source system.
- **Firmware and exploit storage:** Secure storage of extracted firmware images and any developed exploit code, since disclosure could aid an adversary against the real production system.
- **Decommissioning and disposal:** Sanitize or securely destroy storage media from decommissioned lab hardware.

### Limitations and Known Gaps

- **Physical process realism:** Even good simulations can miss nonlinearities, wear effects, or rare failure modes present in real physical equipment.
- **Timing and side channels:** Emulated environments may not reproduce exact timing, power consumption, or electromagnetic characteristics relevant to some low-level attacks.
- **Scale:** Reproducing an entire large facility at full fidelity is rarely feasible; labs typically model a representative subset.
- **Cost and availability of hardware:** Some legacy or specialized devices are difficult or impossible to obtain for lab use, forcing reliance on lower-fidelity emulation for those specific components.
- **False confidence:** A lab result does not guarantee identical production behavior if the twin has diverged in patch level, configuration, or physical wiring; findings should note the specific configuration validated. [Unverified] The degree of behavioral difference between a given lab replica and its production counterpart cannot be assumed without direct comparison.
- **Safety system exclusion:** Safety instrumented systems are frequently excluded even from twin-based active testing due to certification and liability considerations, and are instead assessed through architecture and documentation review.

### Best Practices

1. **Match production as closely as budget and availability allow**, prioritizing the specific model and firmware version over general similarity.
2. **Start lower fidelity and escalate only as needed.** Not every objective requires a full hardware-in-the-loop replica.
3. **Isolate the lab network completely** from both production OT and general enterprise networks, with deliberate, logged exceptions for necessary tasks such as vendor firmware downloads.
4. **Track configuration drift** between the twin and production explicitly, and state the tracked version in any report that relies on twin-based validation.
5. **Reuse labs for multiple purposes** (testing, training, detection engineering) to justify investment, while keeping access and data handling appropriately controlled for each purpose.
6. **Involve engineering and safety stakeholders** in twin design, especially for process-behavior fidelity and identification of safety-relevant exclusions.
7. **Document what a twin does not represent** as clearly as what it does, so consumers of test results understand the boundaries of validation.
8. **Plan for twin maintenance as an ongoing program**, not a one-time capital project.

**Conclusion**

Lab and digital twin environments are what make active, exploitation-based ICS security testing possible without risking the physical process they protect. Choosing the right fidelity, from pure simulation through hardware-in-the-loop to a live-synced shadow twin, depends on the specific objective, whether that is exploit validation, detection engineering, training, or pre-deployment change testing. Because these environments only provide valid assurance to the extent they match production, maintaining configuration fidelity, securing the lab itself, and clearly documenting the boundaries of what was validated are as important as building the environment in the first place.

**Related Topics**

- ICS specific penetration testing methodology
- Firmware extraction and analysis techniques
- Detection engineering and rule validation using generated traffic
- OT incident response tabletop exercises and drills
- ISA/IEC 62443 zones, conduits, and security levels
- Vendor collaboration in vulnerability research and disclosure
- Configuration and asset inventory management
- Process simulation for control system engineering
- Cyber range design for industrial environments
- Safety instrumented system architecture and exclusions from active testing