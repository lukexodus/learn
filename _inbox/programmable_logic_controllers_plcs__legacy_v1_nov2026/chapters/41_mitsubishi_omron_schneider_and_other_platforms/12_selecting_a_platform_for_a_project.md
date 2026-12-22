## Selecting a Platform for a Project


### Overview

**Platform selection** is the structured process of choosing a PLC hardware and software ecosystem (controller family, I/O, networks, engineering tools, libraries, and support arrangements) that best fits the technical, commercial, and organizational needs of a specific project. The decision commits the owner to a toolchain, a spares inventory, a skills profile, and a lifecycle path that often lasts 15 to 25 years.

A platform is more than a CPU. It consists of:

| Platform Component | Examples of What It Includes |
| --- | --- |
| Controller hardware | CPU, memory, onboard I/O, communication ports, power supply |
| I/O system | Local modules, remote and distributed I/O, specialty modules (analog, high-speed counter, temperature, weighing) |
| Networks | Fieldbus, controller-to-controller links, enterprise and cloud connectivity |
| Engineering software | Programming environment, simulator, diagnostics, version control support |
| Libraries and function blocks | PID, motion, communications, safety, framework or template code |
| HMI and SCADA integration | Panels, runtime software, tag binding, alarm systems |
| Safety and motion | Safety controllers or safety CPU functions, drives, servo systems |
| Commercial and support | Licensing, distribution, training, technical support, lifecycle policy |

**Refresher: scan cycle.** A PLC repeatedly reads inputs, executes the program, writes outputs, and services communications. The achievable scan time and I/O update behavior of a platform directly influence whether it can meet a project's response-time requirements.

**Refresher: IEC 61131-3.** This international standard defines PLC programming languages (Ladder Diagram, Function Block Diagram, Structured Text, Sequential Function Chart, and the deprecated Instruction List), program organization units, and elementary data types. It is the common denominator across vendors, although conformance is partial and vendor-declared.

**Refresher: vendor lock-in.** Vendor lock-in is the condition in which the cost or risk of moving to another vendor is high enough that the owner effectively stays with the incumbent. Platform selection is the moment at which lock-in is either chosen deliberately or acquired by accident.

**Key Points**

- Platform selection is a multi-criteria decision, not a brand preference. Technical fit is only one of several factors.
- The best platform for a project is usually the one that satisfies the mandatory requirements and has the lowest total cost of ownership across the lifecycle, not the lowest purchase price.
- Existing installed base, local support, and available skills frequently outweigh small technical differences between platforms.
- Capability claims in this reference are generalizations. Product families, firmware, and software versions change, so verify every candidate against current vendor documentation and datasheets.

### The Selection Process

```mermaid
flowchart TD
    A["Define project scope and context"] --> B["Collect requirements: functional, performance, environmental, regulatory"]
    B --> C["Classify requirements as mandatory or desirable"]
    C --> D["Long-list candidate platforms"]
    D --> E["Screen against mandatory requirements"]
    E --> F{"At least two candidates remain?"}
    F -- "No" --> G["Relax constraints or widen long list"]
    G --> D
    F -- "Yes" --> H["Score candidates with weighted criteria"]
    H --> I["Estimate total cost of ownership"]
    I --> J["Assess risk: lifecycle, supply, support, lock-in"]
    J --> K["Proof of concept or benchmark if risk is high"]
    K --> L["Decision review with stakeholders"]
    L --> M["Document rationale and approve standard"]
```

**Stepwise Method**

1. **Define scope and context:** new machine, line expansion, retrofit, migration, or greenfield plant.
2. **Gather requirements:** functional, performance, environmental, regulatory, and organizational.
3. **Separate mandatory from desirable:** a mandatory requirement eliminates candidates, while a desirable requirement only influences scores.
4. **Long-list candidates:** typically 3 to 6 platforms, including the incumbent if one exists.
5. **Screen:** remove any candidate that fails a mandatory requirement.
6. **Score:** apply a weighted decision matrix to the remainder.
7. **Estimate cost:** compute total cost of ownership across the planned lifecycle.
8. **Assess risk:** lifecycle status, supply chain, support, and lock-in exposure.
9. **Validate:** run a proof of concept where uncertainty is high.
10. **Decide and document:** record the rationale so that later teams understand the choice.

### Project Context Classification

The type of project strongly changes the weight of each criterion.

| Project Context | Typical Dominant Concerns |
| --- | --- |
| OEM machine (series production) | Unit cost, size, ease of replication, remote support, protecting intellectual property, global spares |
| One-off special machine | Engineering speed, motion and I/O flexibility, available expertise |
| Process plant (continuous or batch) | Redundancy, availability, process libraries, alarm management, long lifecycle, distributed architecture |
| Building or infrastructure | Open protocols, long life, simple maintenance, integration with other systems |
| Retrofit or expansion of existing line | Compatibility with installed base, minimizing downtime, reuse of existing I/O and wiring |
| Migration from obsolete platform | Conversion effort, phased cutover, preserving behavior, validation burden |
| Regulated industry (pharma, food, medical) | Audit trails, change control, validation support, electronic records |
| Hazardous area or marine or rail | Certifications, environmental ratings, approved hardware |
| Small standalone application | Low cost, simple programming, compact hardware |

### Requirements Gathering

#### Functional Requirements

| Category | Questions |
| --- | --- |
| Control type | Discrete logic, continuous process control, motion, batch, or a combination? |
| I/O count and mix | How many digital inputs and outputs, analog inputs and outputs, temperature channels, high-speed counters, and special modules? |
| Control loops | How many PID loops, and what advanced control is needed (cascade, feedforward, model-based)? |
| Motion | Number of axes, synchronization (electronic gearing, camming), interpolation, robotics, CNC? |
| Sequencing | Complexity of state machines, recipes, and batch procedures? |
| Data handling | Recipes, data logging, string processing, file handling, databases? |
| Operator interface | Panels, SCADA, mobile access, alarm handling? |

#### Performance Requirements

| Item | Consideration |
| --- | --- |
| Scan time | Required execution period of the fastest logic, and the number of instructions or function blocks it contains |
| Response time | End-to-end delay from input change to output change |
| Jitter | Variation in task execution period, which matters for motion and synchronized control |
| Network update time | Cycle time of the fieldbus and the number of devices |
| Memory | Program, data, and retentive memory requirements |
| Determinism | Whether hard real-time guarantees are needed |

A first-order estimate of the end-to-end response time is:

$$T_{resp,max} \approx T_{filter} + 2\,T_{scan} + T_{out}$$

where $T_{filter}$ is the input filter time, $T_{scan}$ is the scan or task period, and $T_{out}$ is the output delay. On networked I/O, add the network update time at both the input and output side [Inference: exact values depend on the network configuration and vendor implementation].

**Example:** A reject gate must respond within 20 ms of a sensor trigger. With $T_{filter} = 3$ ms and $T_{out} = 1$ ms, the requirement is:

$$3 + 2\,T_{scan} + 1 \le 20 \quad \Rightarrow \quad T_{scan} \le 8\ \text{ms}$$

If a candidate's task cannot guarantee an 8 ms period with the planned program, it fails a mandatory requirement. Alternatively, a hardware-based mechanism such as high-speed counter outputs, interrupt tasks, or fast onboard I/O can be considered.

#### Environmental and Physical Requirements

| Item | Consideration |
| --- | --- |
| Temperature range | Ambient operating and storage limits, conformal coating options |
| Vibration and shock | Rated levels, especially for mobile equipment and rail |
| Ingress protection | Cabinet versus in-field mounting (for example IP20 versus IP67 modules) |
| Hazardous areas | ATEX, IECEx, or Class/Division approvals for the I/O and controller |
| Space | Panel size, DIN rail space, and cabinet cooling |
| Power | Supply voltage, power consumption, and ride-through behavior |
| Altitude and humidity | Derating factors |

#### Regulatory and Standards Requirements

| Area | Examples |
| --- | --- |
| Regional approvals | CE, UL/cULus, UKCA, and others as required by the installation region |
| Functional safety | IEC 61508, ISO 13849-1, IEC 62061 |
| Cybersecurity | IEC 62443 practices and secure development lifecycle claims |
| Industry rules | Electronic records and signatures, traceability, marine or railway type approvals |
| Customer standards | Large end users often specify approved platforms and coding standards |

#### Organizational Requirements

| Item | Consideration |
| --- | --- |
| Installed base | Which platforms are already used on site or at the customer |
| Skills | Staff competence, training availability, and hiring market |
| Local support | Distributors, field service, and response times |
| Standards | Corporate programming guidelines and approved vendor lists |
| Budget and schedule | Capital limits and delivery time |
| Spares philosophy | Number of spare parts and cross-site commonality |

### Platform Family Landscape

The following table summarizes typical positioning. It is a generalization and varies by product line, region, and version [Inference: summarized from general market positioning, so verify against current catalogs].

| Platform Family | Typical Strengths | Typical Considerations |
| --- | --- | --- |
| Siemens S7-1200 / S7-1500 (TIA Portal) | Strong symbolic programming, integrated safety and motion options, PROFINET ecosystem, broad process and discrete use, large installed base in many regions | Engineering software footprint and licensing, version compatibility discipline needed |
| Rockwell ControlLogix / CompactLogix (Studio 5000) | Tag-based model, strong EtherNet/IP integration, extensive libraries and integrated motion and safety, strong presence in North America | Cost positioning, tight integration with the vendor's ecosystem |
| Mitsubishi MELSEC iQ-R / iQ-F (GX Works3) | Fast instruction execution, compact controllers, strong in machine building, CC-Link IE ecosystem, strong in Asia | Device-based legacy code, regional support variability |
| Omron NJ/NX (Sysmac Studio) | Machine automation focus, EtherCAT-centric motion and I/O, integrated safety and vision options, unified variable model | Process-oriented features may be less extensive than dedicated DCS-oriented platforms |
| Schneider Modicon M241/M251/M262 (Machine Expert) | CODESYS-based IEC environment, OEM machine focus | Libraries and device descriptions remain vendor-specific |
| Schneider Modicon M340/M580 (Control Expert) | Process and infrastructure applications, Ethernet-native architecture, redundancy options | Different engineering tool for the machine and process lines |
| Beckhoff TwinCAT 3 | PC-based control, EtherCAT, high performance, IEC 61131-3 plus C/C++ | Requires comfort with the PC-based and Visual Studio-style environment |
| CODESYS-based controllers from various manufacturers | Common IEC engineering base, wide hardware choice | Project portability across manufacturers is limited by device descriptions and libraries |
| B&R (ABB) Automation Studio | Strong in motion and machine control, deterministic networking | Smaller installed base in some regions |
| Emerson and Honeywell and ABB and Yokogawa DCS/PAC systems | Process-oriented, redundancy, alarm management, batch | Higher cost, often chosen for large process plants |
| Entry-level and micro PLCs (many vendors) | Low cost, simple programming | Limited expansion, memory, and networking |

**Note:** Vendor positioning shifts over time with product launches and acquisitions. Confirm that a product family is currently active and not nearing end of life before shortlisting it.

### Technical Evaluation Criteria

#### Controller Capability

| Criterion | What to Evaluate |
| --- | --- |
| Instruction execution speed | Typical figures published by vendors are measured under vendor-defined conditions, so use them only for coarse comparison, and benchmark with representative code where timing is critical |
| Memory | Program and data memory, retentive memory, and expansion options |
| Task model | Number of tasks, priorities, interrupt capabilities, and event handling |
| Language support | LD, FBD, ST, SFC, and availability of object-oriented extensions |
| Data types | 64-bit types, structures, arrays, strings, and pointer or reference support |
| Onboard I/O and ports | Built-in digital and analog I/O, Ethernet ports, serial, and fieldbus interfaces |
| Redundancy | Hot standby, ring redundancy, and bumpless switchover |
| Online change | Ability to modify logic while running, and state preservation behavior |
| Diagnostics | Fault logging, web server, and module-level diagnostics |
| Cybersecurity features | User roles, access protection, secure communication, and certificate management |

#### I/O and Field Layer

| Criterion | What to Evaluate |
| --- | --- |
| Module density | Channels per module and per rack |
| Specialty modules | Temperature (thermocouple, RTD), weighing, high-speed counter, positioning, IO-Link masters |
| Remote and distributed I/O | Availability, protocol, and cost per channel |
| Ruggedness | Field-mounted modules, hazardous-area modules |
| Hot-swap | Replacement without powering down the system |
| Wiring | Pre-wired connectors, terminal block systems, and wire size |
| IO-Link support | Smart sensor connectivity and parameter management |

#### Networking and Integration

| Requirement | Considerations |
| --- | --- |
| Fieldbus | PROFINET, EtherNet/IP, EtherCAT, CC-Link IE, Modbus TCP, PROFIBUS, and other fieldbus options |
| Peer controllers | Native controller-to-controller exchange, or reliance on OPC UA or gateways |
| Third-party devices | Availability of device description files (GSDML, EDS, ESI) and certified interoperability |
| Enterprise integration | OPC UA, MQTT, REST, SQL, and cloud connectors |
| Cybersecurity architecture | Segmentation, firewalls, and secure remote access support |

**Refresher: OPC UA.** OPC Unified Architecture is a platform-independent industrial communication standard that provides an information model, security, and browsing of server data. It is available on many PLCs natively or through add-ons.

#### Motion and Safety

| Domain | What to Evaluate |
| --- | --- |
| Motion | Axis count per controller, supported motion types, PLCopen motion block support, synchronization accuracy, and drive ecosystem |
| Safety | Integrated safety controller versus separate safety PLC, safety protocol over the fieldbus (for example PROFIsafe, CIP Safety, FSoE), achievable Safety Integrity Level or Performance Level |
| Safety engineering | Dedicated safety library, certified function blocks, and validation tooling |

Safety logic is validated per product and version, so platform changes after approval typically trigger re-verification.

#### Engineering Software and Developer Experience

| Criterion | What to Evaluate |
| --- | --- |
| Programming environment | Usability, cross-reference tools, search, and debugging |
| Simulation | Offline simulation of logic and, where available, of I/O and network behavior |
| Version control | Text export formats, diff support, and integration with source control |
| Libraries and templates | Availability of standard libraries and company or vendor frameworks |
| Licensing model | Perpetual, subscription, per-seat or floating licenses |
| System requirements | Operating system support, virtualization compatibility, and installation footprint |
| Multi-user engineering | Support for concurrent editing by several engineers |
| Documentation generation | Automated I/O lists and cross-reference reports |
| Automation API | Scripting or programmatic access for large projects |

### Weighted Decision Matrix

A **weighted decision matrix** quantifies a multi-criteria decision. Each criterion $i$ receives a weight $w_i$ reflecting its importance, and each candidate $j$ receives a score $s_{ij}$ for that criterion. The overall score for candidate $j$ is:

$$S_j = \sum_{i=1}^{n} w_i\,s_{ij} \qquad \text{with} \qquad \sum_{i=1}^{n} w_i = 1$$

**Example:** An OEM is selecting a platform for a packaging machine with 6 servo axes, moderate I/O, and a requirement for EtherCAT-based drives. Scores run from 1 (poor) to 5 (excellent). The weights and scores below are illustrative only and are not a ranking of real products.

| Criterion | Weight $w_i$ | Candidate A | Candidate B | Candidate C |
| --- | --- | --- | --- | --- |
| Motion capability | 0.25 | 5 | 4 | 3 |
| I/O and network fit | 0.15 | 4 | 4 | 5 |
| Engineering productivity | 0.15 | 4 | 3 | 4 |
| Local support and skills | 0.15 | 3 | 5 | 4 |
| Total cost of ownership | 0.15 | 3 | 4 | 5 |
| Libraries and templates | 0.10 | 4 | 3 | 3 |
| Lifecycle and risk | 0.05 | 4 | 4 | 3 |

Compute each total:

$$S_A = 0.25(5) + 0.15(4) + 0.15(4) + 0.15(3) + 0.15(3) + 0.10(4) + 0.05(4) = 1.25 + 0.60 + 0.60 + 0.45 + 0.45 + 0.40 + 0.20 = 3.95$$



$$S_B = 0.25(4) + 0.15(4) + 0.15(3) + 0.15(5) + 0.15(4) + 0.10(3) + 0.05(4) = 1.00 + 0.60 + 0.45 + 0.75 + 0.60 + 0.30 + 0.20 = 3.90$$



$$S_C = 0.25(3) + 0.15(5) + 0.15(4) + 0.15(4) + 0.15(5) + 0.10(3) + 0.05(3) = 0.75 + 0.75 + 0.60 + 0.60 + 0.75 + 0.30 + 0.15 = 3.90$$

**Output**

| Candidate | Weighted Score |
| --- | --- |
| A | 3.95 |
| B | 3.90 |
| C | 3.90 |

The spread is only 0.05 points, which is within the uncertainty of the subjective scores. A result this close signals that the decision should be settled by a sensitivity analysis, a proof of concept, or by the criteria that carry the most risk, and not by the totals alone.

#### Sensitivity Analysis

Vary the weights and check whether the ranking changes. For example, increase the weight of "Total cost of ownership" from 0.15 to 0.25 and reduce "Motion capability" from 0.25 to 0.15:

$$S_A' = 0.15(5) + 0.15(4) + 0.15(4) + 0.15(3) + 0.25(3) + 0.10(4) + 0.05(4) = 0.75 + 0.60 + 0.60 + 0.45 + 0.75 + 0.40 + 0.20 = 3.75$$



$$S_C' = 0.15(3) + 0.15(5) + 0.15(4) + 0.15(4) + 0.25(5) + 0.10(3) + 0.05(3) = 0.45 + 0.75 + 0.60 + 0.60 + 1.25 + 0.30 + 0.15 = 4.10$$

Candidate C overtakes Candidate A, so the outcome depends on how much the project values cost relative to motion capability. This tells the team exactly which assumption needs stakeholder agreement.

**Common matrix pitfalls**

1. Scoring criteria that are mandatory. Mandatory requirements should eliminate candidates, not be traded off against other criteria.
2. Double-counting related criteria, for example scoring both "ease of programming" and "engineering productivity" as separate items.
3. Anchoring weights to the preferred candidate after the fact.
4. Using false precision. Scores based on opinion should not be treated as measurements.

### Total Cost of Ownership

Purchase price is usually a small part of lifecycle cost. A general model is:

$$TCO = C_{acq} + C_{eng} + C_{inst} + C_{op} + C_{maint} + C_{train} + C_{down} + C_{exit} - V_{resid}$$

where $C_{acq}$ is acquisition cost (hardware and software), $C_{eng}$ is engineering effort, $C_{inst}$ is installation and commissioning, $C_{op}$ is operating cost (licenses, energy, subscriptions), $C_{maint}$ is maintenance and spares, $C_{train}$ is training, $C_{down}$ is the cost of downtime, $C_{exit}$ is the eventual migration or decommissioning cost, and $V_{resid}$ is any residual value.

For a multi-year comparison with discounting at annual rate $r$ over $N$ years:

$$TCO_{PV} = C_0 + \sum_{t=1}^{N} \frac{C_t}{(1+r)^t}$$

where $C_0$ is the initial investment and $C_t$ is the cost in year $t$.

**Example:** Two options are compared over 10 years at a 6% discount rate, using illustrative figures in currency units.

| Item | Option X | Option Y |
| --- | --- | --- |
| Initial hardware and software ($C_0$ part) | 60000 | 45000 |
| Engineering effort | 50000 | 65000 |
| Annual license and support | 4000 | 2500 |
| Annual maintenance and spares | 3000 | 4000 |
| Annual downtime risk estimate | 2000 | 5000 |

Initial cost: $C_0^X = 60000 + 50000 = 110000$ and $C_0^Y = 45000 + 65000 = 110000$.

Annual cost: $C_t^X = 4000 + 3000 + 2000 = 9000$ and $C_t^Y = 2500 + 4000 + 5000 = 11500$.

The present value of a constant annual cost over 10 years at 6% uses the annuity factor:

$$A = \frac{1 - (1+r)^{-N}}{r} = \frac{1 - 1.06^{-10}}{0.06} \approx 7.360$$



$$TCO_{PV}^X \approx 110000 + 9000 \times 7.360 = 110000 + 66240 = 176240$$



$$TCO_{PV}^Y \approx 110000 + 11500 \times 7.360 = 110000 + 84640 = 194640$$

**Output:** Despite identical initial cost, Option X has the lower lifecycle cost by about 18400 currency units in present value. The result depends entirely on the accuracy of the annual cost estimates, particularly the downtime estimate, which is typically the most uncertain.

#### Often-Missed Cost Items

| Cost Item | Why It Is Missed |
| --- | --- |
| Software licensing for every engineer and every maintenance laptop | Only the first seat is quoted |
| Runtime or feature licenses (motion axes, OPC UA, tag counts) | Hidden in option lists |
| Training and certification | Treated as a one-time cost, though staff turnover makes it recurring |
| Spare parts inventory across the lifecycle | Not budgeted at design time |
| Simulation and test equipment | Assumed to be available |
| Network infrastructure (managed switches, firewalls) | Treated as a separate project |
| Cybersecurity maintenance | Patching, certificates, and monitoring effort |
| Validation and documentation | Dominant in regulated industries |
| Migration at end of life | Ignored in the initial business case |
| Freight, duty, and lead time for imported parts | Not included in unit cost |

### Lifecycle, Supply, and Vendor Risk

| Risk Area | Questions |
| --- | --- |
| Product lifecycle | Is the controller and I/O family in active production, mature, or announced for phase-out? What is the committed spare-part availability period after discontinuation? |
| Software lifecycle | Will the engineering software continue to support the target operating systems and the installed firmware? |
| Supply chain | What are typical lead times, and is there regional or second-source availability? |
| Vendor viability | Vendor financial stability, commitment to the product line, and acquisition risk |
| Support | Local technical support, response time, and escalation process |
| Regional presence | Distributor network and authorized training centers |
| Obsolescence handling | Vendor migration tools and guidance when a family is replaced |
| Geopolitical and trade factors | Export controls, tariffs, and component availability [Inference: varies by region and over time] |

**Key Points**

- Lifecycle information is published by vendors and changes over time. Check the current status at the time of selection and review it periodically.
- Prefer a platform that is early in its lifecycle for a long-lived installation, and plan an explicit refresh or migration horizon.
- Buy and store critical spares at project handover if lead times are long.

### Lock-In, Portability, and Openness

Platform selection decides how much of the system is bound to one vendor.

| Layer | Openness Question | Mitigation |
| --- | --- | --- |
| Application logic | Can the code be written in an IEC-conforming subset? | Define a portable subset, isolate vendor-specific calls in wrapper blocks |
| Libraries | Are proprietary function blocks essential? | Wrap them behind a stable interface and document the algorithm |
| Network | Is the fieldbus an open standard with multiple vendors? | Prefer open networks, and use OPC UA at system boundaries |
| Engineering files | Is there a text or neutral export? | Export to text formats on a schedule and store in version control |
| Licensing | Are licenses perpetual, and is there escrow of source and keys? | Negotiate terms and archive installers |
| Safety | Is safety logic tied to the controller? | Keep the safety requirement specification independent of the implementation |

A system composed entirely of one vendor's products can be cheaper to engineer and support, while a multi-vendor system can improve negotiating leverage and best-of-breed selection. Choose deliberately based on the project's lifecycle and organizational context.

### Decision Patterns by Application Type

The patterns below describe common reasoning, not mandatory choices. Each has to be validated against actual requirements and current products.

| Application | Typical Selection Logic |
| --- | --- |
| Compact standalone machine with few I/O | Choose a compact or micro controller with onboard I/O and a simple tool. Cost and engineering speed dominate. |
| Mid-size packaging or assembly machine with several servo axes | Choose a platform with strong motion, a deterministic motion fieldbus, PLCopen motion support, and an integrated drive family. |
| High-speed machine with tight synchronization | Evaluate task jitter, network cycle time, and distributed clock support. A PC-based or motion-centric controller may suit. |
| Large process plant | Evaluate redundancy, alarm management, batch and recipe libraries, and distributed I/O in hazardous areas. A PAC or DCS-class system may be more appropriate than a machine-oriented PLC. |
| Water and wastewater, remote sites | Prioritize low-power controllers, cellular or radio telemetry, protocol support (for example DNP3 or Modbus), and remote diagnostics. |
| Building automation and infrastructure | Prefer open protocols, long lifecycle commitments, and simple maintenance. |
| Safety-critical systems | Prefer a certified safety controller and platform with matching safety I/O, and maintain safety validation documentation. |
| Retrofit on an existing platform | Prefer the incumbent or its direct successor to preserve code, I/O, and wiring. |
| Multi-site standardization | Prioritize commonality, global support, templates, and corporate standards. |
| Education and training | Prioritize cost, availability of simulators, and relevance to the local job market. |

### Special Situations

#### Brownfield Extension

When extending an existing plant, the incumbent platform is usually the default because:

- Reuse of code, libraries, and HMI bindings reduces engineering cost.
- Staff skills and spares already exist.
- Interface complexity with the existing system stays minimal.

A different platform can still be justified if the incumbent is obsolete, if the new section has very different requirements, or if the new platform integrates through an open interface such as OPC UA. In such cases, treat the boundary between platforms as a defined interface with clear data contracts.

#### Migration from an Obsolete Platform

Platform selection for migration includes extra criteria:

| Criterion | Consideration |
| --- | --- |
| Vendor migration path | Official conversion tools, compatible I/O, and re-use of wiring |
| Conversion versus re-engineering | Quality of existing documentation and code |
| Phased cutover | Ability to replace the controller while keeping the old I/O or the reverse |
| Validation | Behavior equivalence testing and revalidation of safety and regulated functions |
| Downtime window | Length of allowed shutdown and the feasibility of parallel operation |

#### OEM Platform Standardization

OEMs shipping many machines usually standardize on one or two platforms. Considerations include:

- A standard code framework with reusable modules for motors, valves, axes, and alarms.
- Customer-specific platform requests, which may require supporting a second platform through a portable architecture.
- Remote support capability, licensing for global deployment, and spares logistics.
- Protecting intellectual property through program protection features.

#### Customer-Mandated Platform

Many end users mandate approved platforms. In this case:

- Confirm exactly which product families, firmware, and software versions are approved.
- Obtain the end user's coding and documentation standards early.
- Clarify who owns and maintains the source code after handover.
- Estimate any extra cost compared with the vendor's own preferred platform.

#### Mixed-Vendor Architectures

Some projects intentionally use more than one platform, for example a machine controller from one vendor inside a plant using another vendor's supervisory system.

| Concern | Approach |
| --- | --- |
| Data exchange | Use OPC UA, Modbus TCP, or a standard protocol, with a documented signal interface |
| Time synchronization | Use a common time source (for example NTP or PTP where supported) |
| Alarms and diagnostics | Define a common alarm structure and naming convention |
| Engineering effort | Budget for multiple toolchains, licenses, and training |
| Ownership | Define who is responsible for the interface |

### Proof of Concept and Benchmarking

When a mandatory requirement is uncertain, test before committing.

| Test | Purpose |
| --- | --- |
| Timing benchmark | Run representative code (for example a PID loop set or a motion sequence) on the target hardware to measure task execution time and jitter |
| Network test | Verify cycle time, device count, and failover behavior |
| Interoperability test | Verify third-party devices with the actual device description files |
| Engineering trial | Have the team build a small representative module to evaluate productivity and tool usability |
| Failure test | Check behavior on power loss, communication loss, and module replacement |
| Vendor support test | Raise a realistic technical question to gauge response quality and time |

**Example: Timing benchmark procedure**

1. Write a representative program containing the heaviest logic, such as interpolation, filters, or large array operations.
2. Run it in the intended task with the intended period.
3. Record the minimum, average, and maximum execution time over a long period.
4. Compute the utilization of the task:

$$U = \frac{T_{exec,max}}{T_{period}}$$

5. Define an acceptance margin. For example, accept a platform only if $U \le 0.6$ for the fastest task, to leave room for future additions, communications load, and tolerance [Inference: the margin is a design practice, and the appropriate value depends on the project].

**Output:** If the maximum execution time is 2.4 ms in a 5 ms task, then $U = 0.48$, which passes the example margin.

### Decision Documentation

A selection decision should be traceable. A short decision record contains:

| Section | Content |
| --- | --- |
| Context | Project description, constraints, and stakeholders |
| Requirements | Mandatory and desirable requirements |
| Options considered | Candidate platforms and why others were excluded |
| Evaluation | Decision matrix, sensitivity analysis, and TCO |
| Risks | Identified risks and mitigations |
| Decision | Chosen platform and approved versions |
| Consequences | Expected effects on cost, skills, and lifecycle |
| Review date | When the decision should be revisited |

**Example: Decision record excerpt**



```
Decision ID:     PLAT-2026-004
Project:         Packaging line 3 control system
Decision:        Adopt Candidate B controller family with EtherCAT I/O and drives
Mandatory met:   6-axis synchronization, 4 ms minimum task period, PLCopen motion,
                 local 24x7 support, IEC 62443 secure user management
Key tradeoffs:   Higher initial engineering cost, lower lifecycle risk
Constraints:     Firmware and engineering software versions fixed per release baseline
Review date:     Next major expansion or 36 months, whichever is earlier
```

### Selection Checklist

| Area | Check |
| --- | --- |
| Scope | Project type, lifecycle length, and context are defined |
| Requirements | Mandatory and desirable requirements are separated and agreed |
| Performance | Scan time, response time, jitter, and memory needs are quantified |
| I/O | Channel counts, specialty modules, and spares margin are defined |
| Networks | Fieldbus, peer data exchange, and enterprise integration are decided |
| Motion and safety | Axis count, safety level, and certification needs are confirmed |
| Environment | Temperature, ingress, hazardous area, and approvals are verified |
| Software | Licensing, version control, simulation, and team productivity are evaluated |
| Skills and support | Local support, training, and staff competence are checked |
| Cost | TCO is computed across the lifecycle, including licenses and spares |
| Risk | Lifecycle status, lead times, and lock-in exposure are assessed |
| Validation | Proof of concept is completed for uncertain mandatory requirements |
| Documentation | Decision record, approved versions, and review date are stored |

### Common Pitfalls and Gotchas

1. **Choosing on purchase price alone.** Engineering, licensing, spares, and downtime frequently exceed hardware cost.
2. **Brand preference replacing requirements.** Familiarity is a legitimate factor, but it should be weighed explicitly and not drive the whole decision.
3. **Trusting datasheet speed figures.** Published instruction times are measured under vendor-specific conditions. Benchmark representative code when timing matters.
4. **Ignoring the engineering team.** A technically ideal platform that the team cannot support increases risk and cost.
5. **Under-specifying I/O growth.** Always plan spare channels and expansion capacity. A typical practice is to reserve a percentage of spare I/O and memory [Inference: the appropriate margin varies by project and organization].
6. **Forgetting licenses.** Missing runtime options, motion axes, or OPC UA licenses can block commissioning.
7. **Overlooking network device descriptions.** Third-party devices need compatible description files, and compatibility should be verified before purchase.
8. **Neglecting safety implications.** Safety hardware and logic are validated per product, so a late change of platform can force re-validation.
9. **Selecting a product nearing end of life.** Check the current lifecycle status of every shortlisted family.
10. **Scoring mandatory requirements.** A failed mandatory requirement should disqualify a candidate regardless of its total score.
11. **False precision in matrices.** Close scores need sensitivity analysis or proof of concept, not a declared winner.
12. **Ignoring the exit.** The cost and effort of eventually leaving the platform should be part of the business case.
13. **Assuming CODESYS-based or IEC-compliant means project portability.** Device descriptions, libraries, and hardware configuration remain platform-specific.

All behavior and positioning described in this reference are generalized. Product capabilities, licensing terms, lifecycle status, and certifications change over time and across regions, so validate each claim against current vendor documentation, datasheets, and applicable standards before making a binding decision.

**Conclusion**

Selecting a PLC platform is a structured, multi-criteria engineering and business decision. A reliable process classifies the project context, separates mandatory from desirable requirements, screens candidates against the mandatory set, scores the remainder with a transparent weighted matrix, and tests the result with sensitivity analysis and total cost of ownership. Risk factors such as lifecycle status, supply, support, skills, safety validation, and lock-in then adjust the ranking, and proof-of-concept testing resolves the remaining technical uncertainty. Documenting the decision with its assumptions and review date allows the organization to revisit the choice deliberately instead of inheriting it by accident.

**Related Topics**

- Cross-platform concept mapping between vendor ecosystems
- Vendor lock-in assessment and portability architecture
- Total cost of ownership modeling for industrial control systems
- Lifecycle management and obsolescence planning for PLC hardware
- PLC performance benchmarking methods (task jitter and utilization)
- Industrial network selection (PROFINET, EtherNet/IP, EtherCAT, CC-Link IE, Modbus TCP, OPC UA)
- Functional safety platform selection (IEC 61508, ISO 13849-1, IEC 62061)
- PLC to PAC to DCS selection boundaries for process applications
- PC-based and software-defined control evaluation
- Standardized coding frameworks and corporate PLC programming standards
- Migration planning, factory acceptance testing, and phased cutover strategies
- Cybersecurity requirements for control systems (IEC 62443)