## User Requirement Specifications


### Purpose and Scope

A **User Requirement Specification (URS)** is the controlled document in which the owner, operator, or customer states what a system must do, how well it must do it, and under what constraints, in terms the stakeholders can verify. For a PLC-based system, the URS is the starting point for every later engineering activity. It is the reference against which the functional specification, detailed design, software, Factory Acceptance Test (FAT), and Site Acceptance Test (SAT) are written and judged.

A URS serves several purposes:

- **Shared understanding.** Operators, maintenance, quality, safety, IT, and suppliers read the same statement of need.
- **Basis for price and scope.** Suppliers quote against it, and scope disputes are resolved by pointing to it.
- **Basis for acceptance.** Each requirement carries a verification method, so acceptance tests are derived from the URS.
- **Basis for change control.** Once approved, changes are made through a formal process rather than informally.
- **Compliance evidence.** In regulated industries and quality systems, the URS shows that requirements were defined before design and that the delivered system was verified against them.

This reference covers the principles, structure, writing rules, content categories, quantification techniques, review and change processes, supplier interaction, and tooling for URS development in automation projects.

### URS and Related Documents

Several documents describe a system at different levels. Confusing them is a common cause of scope and acceptance problems.

| Document | Typically Written By | Answers the Question | Level of Detail |
| --- | --- | --- | --- |
| User Requirement Specification (URS) | Customer or owner (or supplier on the customer's behalf) | What is needed, and why? | Needs, outcomes, constraints, acceptance criteria |
| Functional Specification (FS) | Supplier or engineering contractor | How will the system behave to meet the URS? | Modes, sequences, interlocks, interfaces, screens, alarms |
| Design Specifications (hardware, software) | Supplier or engineering contractor | How will it be built? | Architecture, I/O, program structure, data types, network |
| Safety Requirements Specification (SRS) | Safety engineer, derived from risk assessment | Which safety functions are required, with what integrity? | Safety functions, safe states, response times, SIL or PL targets |
| Control narrative / cause-and-effect | Control engineer | What exactly happens in each operating situation? | Step-level behavior |
| Tender or enquiry package | Customer procurement | What do suppliers bid against? | URS plus commercial terms, schedule, evaluation criteria |
| Test specifications (FAT, SAT, qualification) | Supplier and customer | How will conformity be demonstrated? | Test cases traced to requirements |

In German-speaking engineering practice, the customer's requirements document is called the *Lastenheft* and the supplier's detailed response the *Pflichtenheft*. VDI/VDE 3694 provides guidance for both in the context of automation systems. [Unverified] Confirm the current edition and its applicability to your project.

**Key Points**

- A URS states *what* and *how well*. It avoids prescribing *how* unless there is a genuine constraint (for example a mandated site-standard PLC platform, protocol, or enclosure rating).
- The FS and design documents answer the URS. They do not replace it.
- Safety requirements originate in the risk assessment and are specified in the SRS. The URS should reference those obligations and must stay consistent with them.

### Standards and Guidance

| Source | Relevance to a URS |
| --- | --- |
| ISO/IEC/IEEE 29148 (requirements engineering) | Defines processes and characteristics of good requirements; covers stakeholder, system, and software requirements. It superseded IEEE 830. |
| ISO 9001 (clauses on determining and reviewing requirements, design inputs) | Requires that requirements for products and services are determined, reviewed, and retained as documented information |
| GAMP 5 (regulated life sciences) | Treats the URS as a core specification for computerized systems, with risk-based verification |
| IEC 61511 / IEC 61508 | Safety requirements specification content for safety instrumented systems and safety-related systems |
| ISO 13849-1 / IEC 62061 | Safety-related control functions in machinery |
| IEC 60204-1 | Electrical equipment of machines; includes an enquiry-form annex for agreement between user and supplier. [Unverified] Check the edition. |
| ISA-88 / IEC 61512 | Batch control concepts used to describe recipes, phases, and equipment |
| ISA-95 / IEC 62264 | Models for the enterprise-to-control interface |
| ISA-18.2 | Alarm management lifecycle; basis for alarm requirements |
| ISA-101 | HMI design principles |
| IEC 62443 | Industrial cybersecurity requirements |
| 21 CFR Part 11 and EU GMP Annex 11 | Electronic records and signatures in pharmaceutical settings. [Unverified] Applicability depends on predicate rules. |

Edition numbers and applicability change. Confirm the current editions required by the contract, industry, and jurisdiction.

### URS in the Project Lifecycle

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 440" width="800" height="440" role="img">
<title>URS Content Map for PLC Projects (svg_diagram)</title>
<rect width="800" height="440" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">URS Content Map for PLC Projects (svg_diagram)</text>
<line x1="340" y1="185" x2="140" y2="110" stroke="#555555" stroke-width="2" />
<line x1="400" y1="185" x2="400" y2="110" stroke="#555555" stroke-width="2" />
<line x1="460" y1="185" x2="660" y2="110" stroke="#555555" stroke-width="2" />
<line x1="320" y1="210" x2="220" y2="210" stroke="#555555" stroke-width="2" />
<line x1="480" y1="210" x2="580" y2="210" stroke="#555555" stroke-width="2" />
<line x1="340" y1="235" x2="140" y2="330" stroke="#555555" stroke-width="2" />
<line x1="400" y1="235" x2="400" y2="330" stroke="#555555" stroke-width="2" />
<line x1="460" y1="235" x2="660" y2="330" stroke="#555555" stroke-width="2" />
<rect x="320" y="185" width="160" height="50" rx="8" fill="#fff3cd" stroke="#8a6d3b" stroke-width="3" />
<text x="400" y="207" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">URS</text>
<text x="400" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Approved baseline</text>
<rect x="40" y="60" width="200" height="50" rx="6" fill="#d1ecf1" stroke="#31708f" stroke-width="2" />
<text x="140" y="81" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Functional</text>
<text x="140" y="99" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Modes, sequences, interlocks</text>
<rect x="300" y="60" width="200" height="50" rx="6" fill="#d1ecf1" stroke="#31708f" stroke-width="2" />
<text x="400" y="81" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Performance</text>
<text x="400" y="99" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Rates, times, accuracy</text>
<rect x="560" y="60" width="200" height="50" rx="6" fill="#d1ecf1" stroke="#31708f" stroke-width="2" />
<text x="660" y="81" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Interfaces</text>
<text x="660" y="99" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">HMI, SCADA, MES, devices</text>
<rect x="20" y="185" width="200" height="50" rx="6" fill="#f8d7da" stroke="#a94442" stroke-width="2" />
<text x="120" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Safety and Regulatory</text>
<text x="120" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Hazards, standards, validation</text>
<rect x="580" y="185" width="200" height="50" rx="6" fill="#f8d7da" stroke="#a94442" stroke-width="2" />
<text x="680" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Security and Data</text>
<text x="680" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Access, audit trail, retention</text>
<rect x="40" y="330" width="200" height="50" rx="6" fill="#d4edda" stroke="#3c763d" stroke-width="2" />
<text x="140" y="351" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Alarms, HMI, Reporting</text>
<text x="140" y="369" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Priorities, screens, reports</text>
<rect x="300" y="330" width="200" height="50" rx="6" fill="#d4edda" stroke="#3c763d" stroke-width="2" />
<text x="400" y="351" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Hardware, Environment</text>
<text x="400" y="369" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">I/O, power, ingress, spares</text>
<rect x="560" y="330" width="200" height="50" rx="6" fill="#d4edda" stroke="#3c763d" stroke-width="2" />
<text x="660" y="351" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Lifecycle, Documentation</text>
<text x="660" y="369" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">FAT, SAT, training, support</text>

<text x="400" y="415" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Every requirement carries an ID, priority, source, and verification method.</text>

</svg>

In the V-model, the URS sits at the top of the left side, and its counterpart on the right side is the final acceptance activity (SAT, performance qualification, or equivalent). Each decomposition level has a matching verification level:

| Specification Level | Verified By |
| --- | --- |
| URS | SAT, performance qualification, or user acceptance |
| Functional Specification | FAT, operational qualification |
| Design Specifications | Integration and module tests, installation qualification |
| Code and hardware | Unit tests, inspection, and electrical tests |

```mermaid
flowchart TD
    A["Define scope, system boundary, stakeholders"] --> B["Elicit needs: interviews, walkthroughs, document review"]
    B --> C["Draft requirements with ID, rationale, priority, verification method"]
    C --> D["Internal review: quality attributes, conflicts, gaps"]
    D --> E["Stakeholder review: operations, maintenance, quality, safety, IT"]
    E --> F{"Issues found?"}
    F -->|"Yes"| C
    F -->|"No"| G["Approve and baseline the URS"]
    G --> H["Issue to suppliers or design team"]
    H --> I["Supplier compliance matrix and clarifications"]
    I --> J{"Clarification changes a requirement?"}
    J -->|"Yes"| K["Formal change request: impact, approval, new revision"]
    K --> G
    J -->|"No"| L["URS is the contractual baseline for FS, FAT, and SAT"]
```

### Stakeholders and Requirement Sources

| Stakeholder | Typical Contribution |
| --- | --- |
| Operators | Daily tasks, usability, alarm handling, manual interventions, recovery after faults |
| Production or process engineering | Process sequence, throughput, recipes, product changeovers, quality parameters |
| Maintenance and reliability | Diagnostics, spare parts, access, calibration, remote support, mean time to repair |
| Quality and regulatory | Records, audit trail, validation, traceability, compliance obligations |
| Environment, health, and safety | Hazards, safe states, restart behavior, emergency stop philosophy |
| IT and OT security | Network zones, accounts, patching, remote access, data export |
| Management and finance | Budget, schedule, strategic constraints, expected benefits |
| Procurement | Approved vendors, standardization, lifecycle and spares policy |
| Supplier or integrator | Feasibility feedback, risk identification, clarification of ambiguities |

#### Elicitation Techniques

- **Interviews and workshops** with representatives of each stakeholder group.
- **Site walkthroughs and observation** of current operation, including shift handovers, cleaning, changeovers, and abnormal situations.
- **Document analysis** of P&IDs, existing functional descriptions, SOPs, regulations, incident reports, and maintenance history.
- **Review of existing control code and HMI** on brownfield projects, to capture behavior that the operators rely on but nobody documented.
- **Prototypes and screen mockups** to validate HMI and workflow expectations early.
- **Questionnaires and checklists** for standard topics such as environment, power, and standards compliance.
- **Lessons learned** from previous projects and site standards.

**Key Points**

- Requirements discovered only at commissioning are the most expensive to implement. Include maintenance, quality, safety, and IT early, because their needs are most often missed.
- Abnormal conditions (power loss, sensor failure, communication loss, emergency stop recovery) deserve the same attention as normal operation.
- On retrofit projects, a hidden source of requirements is the behavior of the existing system. Operators may depend on features that were never documented.

### Characteristics of Good Requirements

ISO/IEC/IEEE 29148 describes quality characteristics for individual requirements and for the requirement set. The table gives practical tests for each.

| Characteristic | Test | Poor Example | Improved Example |
| --- | --- | --- | --- |
| Necessary | Removing it would leave a real need unmet | "The panel shall be gray." (no stated reason) | "The panel finish shall match the site standard color listed in the site engineering standard." |
| Implementation-free | States the need, not an unneeded solution | "The system shall use a ladder diagram timer for the delay." | "The system shall delay the trip by 2 s." |
| Unambiguous | Only one reasonable interpretation | "The pump shall start quickly." | "The pump shall reach rated speed within 5 s of the start command." |
| Complete | Contains the conditions, values, and units needed | "The tank shall alarm on high level." | "The system shall raise a High-priority alarm when level of T-101 exceeds 85 %." |
| Singular | One requirement per statement | "The system shall log alarms and shall archive reports and e-mail them." | Split into three separate requirements |
| Feasible | Achievable within technology, budget, and schedule | "Zero downtime." | "Availability shall be at least 99.9 % over a 30-day run." |
| Verifiable | A pass/fail test, inspection, analysis, or demonstration can be defined | "The HMI shall be user-friendly." | "A trained operator shall complete the product change procedure in no more than 5 screen navigations." |
| Correct | Accurately reflects the stakeholder need | Misstates an operating limit | Confirmed with the source and cross-checked against the P&ID |
| Conforming | Follows the document template and style rules | Mixed wording and format | Uses the agreed requirement pattern and attributes |

#### Characteristics of the Requirement Set

| Characteristic | Meaning |
| --- | --- |
| Complete | Covers all stakeholder needs, modes, interfaces, constraints, and abnormal situations |
| Consistent | No requirements conflict (for example one demands fast response while another demands heavy filtering) |
| Feasible | The full set can be satisfied together within constraints |
| Comprehensible | Organized and written so every reader can understand it |
| Able to be validated | Evidence can confirm the set meets stakeholder intent |

### Writing Rules

#### Modal Verbs

| Word | Meaning |
| --- | --- |
| **shall** | A mandatory requirement |
| **should** | A recommended or desirable requirement; deviation needs justification |
| **may** | Permission or an optional capability |
| **will** | A statement of fact or a commitment by another party (for example, "The customer will provide a 24 V DC supply.") |

Use the chosen convention consistently and define it in the document.

#### Structured Requirement Patterns (EARS)

The Easy Approach to Requirements Syntax (EARS) offers simple templates that reduce ambiguity.

| Pattern | Template | PLC Example |
| --- | --- | --- |
| Ubiquitous | The <system> shall <response>. | The PLC shall execute the process control logic in a cyclic task with a 20 ms period. |
| Event-driven | When <trigger>, the <system> shall <response>. | When the operator selects Stop, the line shall complete the current cycle and then stop. |
| State-driven | While <state>, the <system> shall <response>. | While the line is in Manual mode, the system shall inhibit automatic sequence starts. |
| Unwanted behavior | If <condition>, then the <system> shall <response>. | If the level transmitter signal is out of range, then the system shall treat the level as high-high and trip the inlet valve. |
| Optional feature | Where <feature is included>, the <system> shall <response>. | Where redundant controllers are fitted, the system shall continue operation without interruption after the failure of either controller. |
| Complex | Combines the above. | While the line is in Auto mode, when the reject bin is full, the system shall stop the line and raise a High-priority alarm. |

#### Replacing Vague Language

| Vague Term | Problem | Quantified Alternative |
| --- | --- | --- |
| fast, quickly | No measure | "within 200 ms" or "no more than 3 s" |
| user-friendly, intuitive | Subjective | "conforms to the site HMI style guide" plus a task-based usability criterion |
| reliable, robust | Not measurable | "availability of at least 99.5 % over a 30-day acceptance run" |
| sufficient, adequate | Undefined | "at least 20 % spare I/O of each type" |
| secure | Unspecified | "individual accounts, role-based access, and logged setpoint changes" |
| as required, as needed | Undefined condition | List the conditions explicitly |
| etc., and so on | Open-ended list | Enumerate every item |
| normally, typically | Unclear state | Define the operating state |
| and/or | Ambiguous logic | State "and" or "or" separately |
| supports redundancy | Undefined behavior | "continues operation without loss of control on single CPU failure, with changeover in no more than 500 ms" |

### Requirement Attributes

Each requirement is a record with attributes, not just a sentence. Attributes allow filtering, review, traceability, and acceptance reporting.

| Attribute | Purpose | Example |
| --- | --- | --- |
| ID | Unique, stable identifier | URS-FUN-021 |
| Text | The requirement statement | "When level of T-101 reaches or exceeds 95 % for 2 s, the system shall close XV-101 and stop P-101." |
| Rationale | Why it exists | "Prevents tank overflow" |
| Source | Origin (stakeholder, standard, risk assessment) | "Risk assessment RA-014" |
| Priority | Importance | Must, Should, Could, Won't (MoSCoW) |
| Verification method | How it will be proven | Inspection, Demonstration, Test, Analysis |
| Criticality or risk class | Depth of verification, regulated impact | "Direct impact on product quality" |
| Status | Lifecycle state | Draft, Approved, Implemented, Verified |
| Owner | Person accountable | Process engineer |
| Version | Change history link | Rev C |
| Linked items | FS section, design item, test cases | FS-4.2, FAT-021, SAT-014 |

#### Verification Methods

| Method | Description | Typical Use |
| --- | --- | --- |
| Inspection | Examine documents, drawings, markings, or hardware | Enclosure rating, labeling, drawings delivered |
| Demonstration | Show the function operating, usually qualitatively | Mode selection, screen navigation |
| Test | Execute with controlled inputs and measure results against criteria | Response times, interlocks, accuracy |
| Analysis | Use calculation, modeling, or evidence from similar systems | Availability prediction, electrical load, safety integrity calculation |

#### Prioritization

MoSCoW is a common scheme:

| Level | Meaning |
| --- | --- |
| Must | Required for acceptance; failure blocks acceptance |
| Should | Important; omission needs agreement and workaround |
| Could | Desirable if time and cost allow |
| Won't (this time) | Agreed out of scope, recorded to avoid later confusion |

In regulated environments, a criticality classification (for example direct, indirect, or no impact on product quality or patient safety) determines how rigorous verification and documentation must be. [Inference] A risk-based approach applies stricter verification to requirements with higher potential impact.

#### ID Schemes

Choose stable, meaningful IDs that never change even when requirements are reordered or deleted.

| Prefix | Category |
| --- | --- |
| URS-GEN | General and scope |
| URS-OPS | Operational modes and procedures |
| URS-FUN | Functional behavior |
| URS-PER | Performance |
| URS-INT | Interfaces |
| URS-ALM | Alarms and events |
| URS-HMI | Operator interface |
| URS-DAT | Data, records, reporting |
| URS-SAF | Safety |
| URS-SEC | Cybersecurity |
| URS-REG | Regulatory |
| URS-HW | Hardware and environment |
| URS-REL | Reliability and maintainability |
| URS-DOC | Documentation and lifecycle |

### Requirement Categories for PLC-Based Systems

| Category | Topics to Cover | Example Requirements |
| --- | --- | --- |
| General and scope | Purpose, system boundary, assumptions, definitions, reference documents, site standards | "The system boundary shall be the PLC panel, field instruments, and the HMI listed in Appendix A." |
| Process or machine description | Equipment list, process flow, P&ID references, product range | Overview, not requirements themselves |
| Operating modes | Auto, Manual, Maintenance, Off; transitions; permissions | "Only users in the Maintenance role shall be able to select Maintenance mode." |
| Functional | Sequences, interlocks, control loops, recipes, batching, motion, startup and shutdown, fault recovery | "The system shall alternate the lead pump so the pump with the lowest accumulated run hours starts first." |
| Performance | Throughput, cycle time, response time, accuracy, scan time, capacity | "The system shall process 1,500 units per hour at the specified OEE." |
| Interfaces | HMI, SCADA, historian, MES/ERP, other PLCs, drives, field devices, third-party systems, protocols, data items, rates | "The system shall provide pump status and alarms to the site SCADA over Modbus/TCP with an update interval of 1 s or less." |
| Alarms and events | Classification, priority, acknowledgment, shelving, annunciation, response expectations | "Alarm priorities shall follow the site alarm philosophy." |
| HMI | Screen hierarchy, navigation, style, languages, roles, trends | "The HMI shall conform to the site HMI style guide." |
| Data and reporting | Logging, trends, batch records, audit trail, retention, export format | "Setpoint changes shall be logged with user, time, old value, and new value, and retained for at least 24 months." |
| Safety | Hazards, safety functions, stopping behavior, restart, guards, standards | "Safety functions shall be as defined in the Safety Requirements Specification." |
| Cybersecurity | Accounts, roles, network zones, remote access, patching, backups, logging | "Remote access shall use the approved secure gateway with multi-factor authentication." |
| Regulatory and compliance | Standards, validation, electronic records, hygiene, hazardous area | "The system shall comply with the standards listed in Appendix B." |
| Hardware and environment | Ambient conditions, enclosure rating, power supply, grounding, spare capacity, hazardous area, mounting | "The panel shall provide at least 20 % spare I/O capacity of each type and 20 % spare panel space." |
| Reliability, availability, maintainability | Redundancy, availability target, diagnostics, spares, mean time to repair | "The system shall achieve at least 99.9 % availability during a 30-day acceptance run." |
| Software and standards | Language, naming conventions, libraries, code ownership, documentation, version control | "The supplier shall deliver complete, commented, unlocked source code." |
| Lifecycle | FAT, SAT, training, documentation deliverables, warranty, support, spare parts | "The supplier shall provide as-built drawings and a backup of the final software at handover." |
| Constraints | Budget, schedule, shutdown windows, site access, existing platform, mandated vendors | "Installation shall be completed within the planned 5-day shutdown." |
| Acceptance | Criteria and procedure for acceptance | "All Must requirements shall be verified before final acceptance." |

### Quantifying Requirements with Engineering Analysis

Requirements must be feasible, and numbers must be justified. Simple calculations help set realistic values and later serve as the "Analysis" verification method.

#### Input-to-Output Response Time

For a PLC with cyclic scan, an input change can occur just after the input image is read, so the worst-case response from an input change to a resulting output includes input delay, up to two scan times, and output delay:

$$T_{resp,max} \approx T_{in} + 2\,T_{scan} + T_{out}$$

where $T_{in}$ is the input module and filter delay, $T_{scan}$ is the program scan time, and $T_{out}$ is the output module delay. Distributed I/O and fieldbus add network update times, and some platforms update I/O asynchronously or with technology functions, so the formula is a first approximation. [Inference] Verify the response-time model with the PLC vendor's documentation.

**Example**

With $T_{in} = 3$ ms, $T_{scan} = 8$ ms, and $T_{out} = 2$ ms:

$$T_{resp,max} \approx 3 + 2(8) + 2 = 21\ \text{ms}$$

A requirement of "no more than 50 ms from sensor change to output" is feasible. A requirement of 10 ms would not be achievable with this configuration, and the URS owner would need to revisit the requirement or the architecture.

#### Process Safety Margin Check

A trip requirement should be checked against the process dynamics. Consider a tank with inside diameter 2.0 m, overflow at 3.0 m, a high-high trip at 95 % level (2.85 m), and a maximum inflow $Q_{in} = 40\ \text{m}^3/\text{h}$.

The volume between the trip level and the overflow is:

$$V_{margin} = A\,(h_{over} - h_{HH}) = \pi (1.0)^2 (3.0 - 2.85) \approx 0.471\ \text{m}^3$$

The time to overflow after the trip level is reached is:

$$t_{overflow} = \frac{V_{margin}}{Q_{in}} = \frac{0.471}{40/3600} \approx 42.4\ \text{s}$$

The URS might specify a 2 s trip delay and a valve closing time of no more than 10 s, giving about 12 s before inflow stops, which is about 3.5 times shorter than the time to overflow. The factors involved (flow variation, level sensor accuracy, and mixing or foaming) should be reviewed by a qualified process engineer. This example is illustrative. If the trip protects people or the environment from a significant hazard, the risk assessment and applicable safety standards (for example IEC 61511) determine the required integrity and independence.

#### Availability

$$A = \frac{MTBF}{MTBF + MTTR}$$

**Example**

With $MTBF = 4000$ h and $MTTR = 4$ h:

$$A = \frac{4000}{4004} \approx 0.999$$

Expected annual downtime is $(1 - A) \times 8760 \approx 8.75$ h. A requirement for "at least 99.9 % availability" is consistent with these values. For redundant architectures, simple series-parallel models overestimate availability if common-cause failures and switchover failures are ignored.

#### Capacity and Spare Margin

If $N_{used}$ points are needed and a spare fraction $s$ is required:

$$N_{installed} \ge N_{used}\,(1 + s)$$

**Example**

For 480 used I/O points and $s = 0.20$, at least $480 \times 1.20 = 576$ points must be installed. In practice, the margin is applied per I/O type and rounded up to full module sizes. Spare margins such as 10 to 20 percent are common in practice but project-specific. [Inference] Use the site standard or customer policy where one exists.

#### Required Nominal Rate

A line that must deliver $R_{req}$ good units per hour at an overall equipment effectiveness of $OEE$ needs a nominal (ideal) rate of:

$$R_{nom} = \frac{R_{req}}{OEE}$$

**Example**

To deliver 1,500 good units per hour at an expected $OEE = 0.80$, the machine must be designed for a nominal rate of $1500 / 0.80 = 1875$ units per hour. The URS should state which basis is meant (nominal rate versus delivered rate) and how OEE is calculated.

### Sample URS Excerpt: Booster Pump Station

The table shows how to combine IDs, text, priority, verification, and source. Numerical values are illustrative.

| ID | Requirement | Priority | Verification | Source |
| --- | --- | --- | --- | --- |
| URS-OPS-001 | The system shall provide Auto, Manual, and Off modes for each booster pump, selectable from the HMI by users with the Operator role. | Must | Demonstration | Operations |
| URS-FUN-002 | In Auto mode, the system shall maintain discharge pressure at a setpoint adjustable between 3.0 and 6.0 bar. | Must | Test | Process engineering |
| URS-PER-003 | Steady-state discharge pressure shall remain within ±0.2 bar of setpoint during demand changes of up to 20 % of rated flow. | Must | Test | Process engineering |
| URS-FUN-004 | The system shall select as lead pump the available pump with the lowest accumulated run hours. | Should | Test | Maintenance |
| URS-ALM-005 | The system shall raise a High-priority alarm within 2 s when suction pressure falls below 1.0 bar for 5 s. | Must | Test | Operations |
| URS-INT-006 | The system shall provide pump status, pressure, flow, and alarm data to the site SCADA over Modbus/TCP with an update interval of 1 s or less. | Must | Test | IT/OT |
| URS-SEC-007 | The system shall require individual authentication for HMI users and shall restrict setpoint changes to the Engineer role. | Must | Test | IT/OT |
| URS-DAT-008 | The system shall log all setpoint changes with user ID, time, old value, and new value, and shall retain the log for at least 24 months. | Must | Test | Quality |
| URS-REL-009 | After restoration of power, the system shall restore the previous mode selections and resume operation within 60 s without operator action. | Must | Test | Operations |
| URS-HW-010 | The control panel shall provide at least 20 % spare I/O capacity of each type and 20 % spare panel space. | Must | Inspection | Engineering |
| URS-DOC-011 | The supplier shall deliver as-built drawings, unlocked source code, and a backup of the final software at handover. | Must | Inspection | Maintenance |

### From Requirement to Code: Traceability in Practice

Requirements reach the PLC program through the functional specification and design. A well-managed project can trace each requirement to its design item, code module, and tests.

| URS ID | FS Ref | Code Module | Test Cases | Status |
| --- | --- | --- | --- | --- |
| URS-FUN-021 | FS-4.2 | FB_TankHHTrip | FAT-021, SAT-014 | Verified |
| URS-FUN-022 | FS-4.3 | FB_TankHHTrip (signal fault) | FAT-022 | Verified |
| URS-PER-023 | FS-4.4 | Valve close timing supervision | FAT-023, SAT-015 | In test |

#### Example: Tank High-High Trip

The requirements for this block:

- **URS-FUN-021:** When the level of Tank T-101 reaches or exceeds 95 % for 2 s, the system shall close inlet valve XV-101 and stop feed pump P-101.
- **URS-FUN-022:** If the level signal of T-101 is out of range, then the system shall treat the level as high-high and trip.
- **URS-PER-023:** XV-101 shall reach the closed position within 10 s of the close command.

```iecst
// Implements URS-FUN-021 and URS-FUN-022. Verified by FAT-021, FAT-022.
FUNCTION_BLOCK FB_TankHHTrip
VAR_INPUT
    rLevel_pct   : REAL;   // Scaled level, 0 to 100 %
    xLevelBad    : BOOL;   // Out-of-range or wire-break diagnostic from the analog input
    xReset       : BOOL;   // Operator reset request
END_VAR
VAR_OUTPUT
    xTrip        : BOOL;   // TRUE = trip active: close XV-101, stop P-101
END_VAR
VAR CONSTANT
    rHH_pct          : REAL := 95.0;   // High-high limit (URS-FUN-021)
    tDelay           : TIME := T#2S;   // Trip delay (URS-FUN-021)
    rResetBand_pct   : REAL := 3.0;    // Reset hysteresis (design decision, not in URS)
END_VAR
VAR
    tonHH        : TON;
END_VAR

tonHH(IN := (NOT xLevelBad) AND (rLevel_pct >= rHH_pct), PT := tDelay);

IF tonHH.Q OR xLevelBad THEN
    xTrip := TRUE;                     // Signal fault trips immediately (URS-FUN-022)
ELSIF xReset
      AND (NOT xLevelBad)
      AND (rLevel_pct <= rHH_pct - rResetBand_pct) THEN
    xTrip := FALSE;                    // Manual reset only after the level has recovered
END_IF;
END_FUNCTION_BLOCK
```

**Key Points**

- Writing the code exposes gaps in the requirements. Here, the reset hysteresis and the retention of the trip state through a power cycle are not defined by the URS and must be clarified with the stakeholders, then added as requirements or as agreed design decisions.
- The trip latches and requires a deliberate reset. Whether `xTrip` is retentive across power loss is a platform and design decision that the URS should settle.
- The outputs that act on `xTrip` should be de-energized-to-trip, and the field devices should have a defined fail position. Whether a standard PLC may implement a given protective function depends on the risk assessment and standards such as IEC 61511 or ISO 13849-1. [Inference] A function that protects people from serious harm normally requires a safety-rated implementation.

### Document Structure

A typical URS follows a standard outline. Adapt it to project size and industry.

1. **Document control:** title, ID, revision history, authors, reviewers, approvers, signatures, distribution
2. **Introduction:** purpose, scope, intended audience, how to use the document
3. **Definitions, abbreviations, and conventions:** glossary, meaning of *shall*, *should*, *may*, *will*
4. **Reference documents:** P&IDs, site standards, regulations, risk assessments, other specifications, with revisions
5. **System overview and boundary:** process or machine description, context, interfaces to other systems, what is in and out of scope
6. **Assumptions and constraints:** site conditions, existing equipment, schedule, budget, mandated platforms
7. **Operational requirements:** modes, procedures, user roles
8. **Functional requirements:** sequences, interlocks, control loops, recipes, startup, shutdown, fault handling
9. **Performance requirements:** throughput, timing, accuracy, capacity
10. **Interface requirements:** operator interface, SCADA, MES, field devices, other controllers
11. **Alarm, event, and reporting requirements**
12. **Data integrity and records requirements**
13. **Safety and regulatory requirements**
14. **Cybersecurity requirements**
15. **Hardware, environmental, and electrical requirements**
16. **Reliability, availability, and maintainability requirements**
17. **Software and documentation requirements**
18. **Lifecycle requirements:** FAT, SAT, training, handover, warranty, support
19. **Acceptance criteria**
20. **Appendices:** preliminary I/O list, equipment list, P&ID list, traceability matrix, open items and TBD log, compliance matrix template

### Interface Requirements Table

Interfaces cause many integration problems. A table forces each interface to be defined completely.

| Interface | Counterpart | Direction | Protocol or Medium | Data Items | Update Rate | Owner |
| --- | --- | --- | --- | --- | --- | --- |
| IF-01 | Site SCADA | PLC to SCADA, SCADA to PLC | Modbus/TCP | Status, alarms, setpoints, commands | 1 s | IT/OT |
| IF-02 | MES | PLC to MES | OPC UA or agreed alternative | Production counts, recipe confirmation | On event | Production IT |
| IF-03 | Pump VFDs | PLC to drive, drive to PLC | Industrial Ethernet fieldbus | Speed reference, status, faults | 20 ms | Control engineering |
| IF-04 | Safety controller | Hard-wired and safety bus | Per safety design | Safety status | Per SRS | Safety engineer |
| IF-05 | Remote support gateway | Bidirectional | Secure VPN via approved gateway | Diagnostics, supervised sessions | Session | IT/OT |

The protocols listed are illustrative. Select protocols according to the site standard and the capabilities of the devices.

### Requirement Review and Validation

Review catches defects when they are cheapest to fix. Use several lenses:

| Review Lens | Questions |
| --- | --- |
| Completeness | Are all modes, interfaces, abnormal conditions, and lifecycle needs covered? |
| Consistency | Do any requirements conflict with each other, the P&IDs, or site standards? |
| Clarity | Could two engineers interpret the same requirement differently? |
| Verifiability | Can a test, inspection, analysis, or demonstration be written for each requirement? |
| Feasibility | Has a technical person confirmed that it is achievable within budget and schedule? |
| Traceability | Does each requirement have a source, and can it be traced to a stakeholder need? |
| Safety and compliance | Are obligations from the risk assessment, standards, and regulations all reflected? |

Review types range from informal peer review to structured walkthroughs and formal inspections with defined roles and recorded defects. [Inference] The depth of review should match the risk and size of the project.

#### Automated Quality Checks

A script can enforce style rules and detect common defects before human review. The Python tool below checks a requirements export (CSV) for ID format, duplicate IDs, missing attributes, ambiguous words, compound statements, and unresolved placeholders. The word list and ID pattern are illustrative and should be adapted.

```python
import csv
import re
import sys
from collections import Counter

ID_RE = re.compile(r"^URS-[A-Z]{3}-\d{3}$")
AMBIGUOUS = [
    "fast", "quick", "quickly", "user-friendly", "easy", "robust", "flexible",
    "adequate", "sufficient", "appropriate", "as required", "as needed", "etc",
    "and/or", "normally", "typically", "approximately", "minimal", "maximize",
    "optimal", "state-of-the-art", "reasonable", "efficient", "seamless",
]
PLACEHOLDER_RE = re.compile(r"\b(TBD|TBC|TBA)\b", re.IGNORECASE)
VALID_PRIORITY = {"Must", "Should", "Could", "Wont"}
VALID_VERIFICATION = {"Inspection", "Demonstration", "Test", "Analysis"}


def check(path):
    with open(path, newline="", encoding="utf-8") as f:
        rows = list(csv.DictReader(f))

    findings = []  # (severity, id, message)

    for r in rows:
        rid = r["id"].strip()
        text = r["text"].strip()

        if not ID_RE.match(rid):
            findings.append(("ERROR", rid, "invalid ID format"))

        shall_count = len(re.findall(r"\bshall\b", text, re.IGNORECASE))
        if r["priority"] == "Must" and shall_count == 0:
            findings.append(("ERROR", rid, "mandatory requirement without 'shall'"))
        if shall_count > 1:
            findings.append(
                ("WARN", rid, "multiple 'shall' statements (possible compound requirement)")
            )

        vague = [
            t for t in AMBIGUOUS
            if re.search(r"\b" + re.escape(t) + r"\b", text, re.IGNORECASE)
        ]
        if vague:
            findings.append(("ERROR", rid, "ambiguous term(s): " + ", ".join(vague)))

        if PLACEHOLDER_RE.search(text):
            findings.append(("WARN", rid, "unresolved placeholder (TBD/TBC/TBA)"))

        if r["priority"] not in VALID_PRIORITY:
            findings.append(("ERROR", rid, f"invalid priority '{r['priority']}'"))

        verification = r["verification"].strip()
        if not verification:
            findings.append(("ERROR", rid, "missing verification method"))
        elif verification not in VALID_VERIFICATION:
            findings.append(("ERROR", rid, f"invalid verification method '{verification}'"))

        if not r["source"].strip():
            findings.append(("WARN", rid, "missing source"))

        if "-PER-" in rid and not re.search(r"\d", text):
            findings.append(("WARN", rid, "performance requirement has no numeric value"))

    for rid, n in Counter(r["id"].strip() for r in rows).items():
        if n > 1:
            findings.append(("ERROR", rid, f"duplicate ID (x{n})"))

    return len(rows), findings


if __name__ == "__main__":
    total, findings = check(sys.argv[1])
    for sev, rid, msg in findings:
        print(f"{sev:<5} {rid}: {msg}")
    errors = sum(1 for f in findings if f[0] == "ERROR")
    warnings = sum(1 for f in findings if f[0] == "WARN")
    print(f"Requirements read: {total}")
    print(f"Errors: {errors}")
    print(f"Warnings: {warnings}")
    sys.exit(1 if errors else 0)
```

Sample input `urs.csv`:



```
id,text,priority,verification,source
URS-FUN-001,The system shall start the booster pumps in sequence when discharge pressure falls below the start setpoint.,Must,Test,Ops
URS-PER-002,The system shall respond quickly to a pressure drop.,Must,,Ops
URS-FUN-003,The system shall log alarms and shall archive reports and/or trends etc.,Must,Demonstration,
URS-FUN-003,The operator interface should be user-friendly.,Should,Inspection,Ops
URS-SEC-004,The system shall limit setpoint changes to the Engineer role. Limit TBD.,Must,Test,IT
URS-X-5,The system shall record all setpoint changes with user and time stamp.,Must,Test,QA
```

**Output**



```
ERROR URS-PER-002: ambiguous term(s): quickly
ERROR URS-PER-002: missing verification method
WARN  URS-PER-002: performance requirement has no numeric value
WARN  URS-FUN-003: multiple 'shall' statements (possible compound requirement)
ERROR URS-FUN-003: ambiguous term(s): etc, and/or
WARN  URS-FUN-003: missing source
ERROR URS-FUN-003: ambiguous term(s): user-friendly
WARN  URS-SEC-004: unresolved placeholder (TBD/TBC/TBA)
ERROR URS-X-5: invalid ID format
ERROR URS-FUN-003: duplicate ID (x2)
Requirements read: 6
Errors: 6
Warnings: 4
```

Such a linter finds mechanical defects only. It cannot decide whether a requirement is correct, necessary, or complete, so human review remains essential.

### Handling TBDs, Assumptions, and Open Issues

- Record each unresolved item in an **open issues log** with owner, due date, and the decision needed.
- Record **assumptions** explicitly (for example "Existing 24 V DC supply has sufficient capacity"). Assumptions are risks until verified.
- Avoid baselining the URS with open items that affect cost, safety, or architecture. If this is unavoidable, state the allowed range and how changes will be priced.
- Number placeholders so they can be tracked and closed (for example TBD-007).

### Approval, Baseline, and Change Control

A URS is **approved** by the owners of the requirements (typically operations, engineering, quality, and safety) and **baselined** so that later versions are controlled.

```mermaid
flowchart LR
    A["Draft"] --> B["In review"]
    B --> C["Approved and baselined"]
    C --> D["Designed: FS and design reference added"]
    D --> E["Implemented"]
    E --> F["Verified: test or inspection passed"]
    F --> G["Accepted"]
    C -.->|"Change request"| H["Modified or withdrawn"]
    H -.-> B
```

#### Change Request Content

| Item | Purpose |
| --- | --- |
| Change ID and date | Identification |
| Requestor and reason | Who needs it and why |
| Affected requirement IDs | Scope of the change |
| Impact on scope, cost, schedule, safety, validation, and tests | Decision basis |
| Approval record | Authorizing signatures |
| Resulting revision | Link to the updated URS version |

#### Requirements Volatility

Requirements volatility measures instability:

$$RV = \frac{N_{added} + N_{modified} + N_{deleted}}{N_{baseline}} \times 100\%$$

**Example**

A baseline of 150 requirements with 12 added, 9 modified, and 4 deleted gives $RV = 25/150 \approx 16.7\%$. High volatility late in a project signals poor initial elicitation or changing business needs and is a leading indicator of cost and schedule risk.

### Traceability and Coverage

Maintain two-way traceability:

- **Forward:** URS to FS to design to code to tests.
- **Backward:** tests, code, and design items back to the URS requirement they satisfy. Items with no parent requirement may indicate unneeded features or missing requirements.

Test coverage is simple to calculate:

$$C_{test} = \frac{N_{req\ with\ at\ least\ one\ test}}{N_{req}} \times 100\%$$

For example, 138 of 150 requirements with an assigned test gives 92 %. Coverage by itself does not prove test quality, but a requirement without a verification method or test is a gap that acceptance reviews should flag.

### URS and the Supplier Response

When a URS is issued as part of a tender, suppliers respond requirement by requirement. A **compliance matrix** records the response.

| Requirement ID | Compliance | Supplier Comment | Impact on Price or Schedule |
| --- | --- | --- | --- |
| URS-FUN-002 | Comply | Pressure control via PID loop | None |
| URS-PER-003 | Partially comply | Achievable ±0.3 bar with the quoted VFDs; ±0.2 bar requires higher-resolution transducer | Option priced separately |
| URS-INT-006 | Comply | Modbus/TCP server provided | None |
| URS-SEC-007 | Clarification needed | Defined roles required from the customer's identity system | None |
| URS-REL-009 | Comply | Retentive memory and restart logic | None |

Typical response categories are *comply*, *partially comply*, *do not comply*, and *clarification needed*. Agreed clarifications and deviations become part of the contract through the formal change process.

**Key Points**

- Compare the supplier's response to the requirement text, not to a verbal explanation. The written agreement is what is tested at FAT and SAT.
- Unclear or conflicting requirements discovered in the bidding stage should be resolved through a controlled clarification, not through private interpretations.

### Special Situations

#### Brownfield and Retrofit Projects

- Capture **as-found** behavior of the existing system, including undocumented interlocks, manual workarounds, and operator expectations.
- Specify **cutover** requirements: downtime allowed, parallel running, rollback plan, and data migration.
- Identify **constraints** such as existing wiring, space, legacy protocols, and device obsolescence.
- Decide which existing behaviors must be preserved and which may change, and record the decision.

#### Machine Builders (OEM)

Machine builders frequently receive incomplete customer specifications. Capture the customer's requirements in a controlled document, even if the builder writes it. Define the interface to the customer's plant systems (protocols, data, safety, utilities) and the applicable standards for the destination market.

#### Regulated Environments

- Identify requirements related to **product quality, patient safety, and data integrity** and mark their criticality.
- Include requirements for **electronic records, audit trail, access control, and electronic signatures** where applicable.
- Align verification depth with a documented risk assessment.
- Expect auditors to ask for the URS, the traceability to tests, and evidence of review and approval.

#### Agile and Hybrid Delivery

Software iterations (for example HMI and reporting) can run in short cycles, but contractual scope, safety, procurement, and acceptance usually still need a baselined URS. A practical approach is to keep a baselined URS for scope and acceptance, and to refine details through backlog items with acceptance criteria that trace back to URS IDs. [Inference] Whether this approach suits a given project depends on contract terms and regulatory constraints.

### Tools for Managing Requirements

| Tool Type | Examples | Considerations |
| --- | --- | --- |
| Word processor | Word documents | Simple to start; weak at traceability, filtering, and versioning of individual requirements |
| Spreadsheet | Excel or similar | Good for attributes and matrices; version control and concurrent editing are limited |
| Dedicated requirements tools | IBM DOORS family, Polarion, Jama Connect, Codebeamer | Strong traceability, baselines, review workflows, and reports; cost and training |
| Issue trackers with add-ons | Jira, Azure DevOps | Flexible and common in software teams; traceability and baselining need configuration |
| Plain text under version control | Markdown or CSV in Git | Diff-able and scriptable; pair with automated checks |
| Interchange format | ReqIF | Exchanging requirements between tools and organizations |

Choose a tool by project size, regulatory needs, supplier collaboration, and the ability to export a clean, approved document for contractual use.

### Quality Metrics for the URS

| Metric | Definition | Use |
| --- | --- | --- |
| Requirements with verification method | Requirements that list a verification method divided by total | Verifiability |
| Unresolved TBD count | Open placeholders at baseline | Maturity |
| Ambiguity findings per 100 requirements | Review or tool findings normalized | Writing quality |
| Review defect density | Defects found in review per requirement | Review effectiveness |
| Requirements volatility | See above | Stability |
| Test coverage | See above | Verification completeness |
| Late-found requirements | New requirements raised after design freeze | Elicitation effectiveness |

### Common Pitfalls

- Writing a design document disguised as a URS, specifying solutions where needs would be better.
- Untestable language such as "user-friendly," "fast," or "robust," which cannot be accepted or rejected.
- Combining several requirements in one sentence, so partial compliance cannot be recorded.
- Omitting abnormal conditions: power loss, sensor failure, communication loss, emergency stop recovery, and manual operation.
- Ignoring interfaces to other systems until commissioning.
- Missing non-functional requirements such as availability, diagnostics, spares, documentation, and training.
- Copying a previous URS without checking each requirement against the new project.
- No priorities, so every requirement is treated as equally critical or equally negotiable.
- Allowing the supplier to write the only requirement document and never validating it with operations and maintenance.
- Baselining with unresolved TBDs that affect cost or architecture.
- Treating the URS as complete once signed and then accepting changes informally.
- Requirements conflicting with the risk assessment, site standards, or regulations.
- Numeric values chosen without analysis, resulting in infeasible or unnecessarily expensive requirements.
- No traceability to tests, so acceptance becomes a negotiation rather than a verification.

### URS Readiness Checklist

- [ ] Scope, system boundary, and stakeholders are identified and documented
- [ ] Reference documents (P&IDs, standards, regulations, risk assessments) are listed with revisions
- [ ] Every requirement has a unique ID, a clear statement, a priority, a source, and a verification method
- [ ] Modal verbs (*shall*, *should*, *may*, *will*) are used consistently and defined
- [ ] Vague terms are replaced with quantified criteria
- [ ] Each requirement is singular and testable
- [ ] Operating modes, abnormal conditions, and recovery behavior are covered
- [ ] Performance values have been checked with simple engineering analysis
- [ ] Interfaces are fully defined: counterpart, protocol, data, rate, and ownership
- [ ] Safety, security, regulatory, and data-integrity requirements are consistent with the risk assessment and applicable standards
- [ ] Hardware, environment, spare capacity, and lifecycle requirements are included
- [ ] Open items and assumptions are logged with owners and due dates
- [ ] The URS has been reviewed by operations, maintenance, quality, safety, IT/OT, and a technical authority
- [ ] The document is approved, baselined, and under change control
- [ ] A traceability matrix template links requirements to tests and is ready for use

**Conclusion**

A User Requirement Specification converts stakeholder needs into a precise, testable, and controlled definition of what an automation system must achieve. For PLC projects, it prevents costly rework by fixing scope and acceptance criteria before design and programming begin. A good URS is written in measurable language, separates needs from solutions, covers normal and abnormal operation, includes interfaces and non-functional requirements, assigns priorities and verification methods, and is reviewed, baselined, and traced through to FAT and SAT. Industry practice, contracts, and standards differ, so adapt the structure and rigor to the risk, regulatory context, and project size, and confirm the applicable standard editions with the relevant authorities.

**Related Topics**

- Functional specification and control narrative writing
- Requirements traceability matrices and coverage analysis
- Factory Acceptance Test and Site Acceptance Test protocol design
- Safety Requirements Specification development (IEC 61511, ISO 13849-1)
- Risk assessment and hazard analysis for control systems
- Cybersecurity requirements for industrial control systems (IEC 62443)
- Alarm philosophy and rationalization (ISA-18.2)
- HMI style guides and design principles (ISA-101)
- I/O list development and control system architecture selection
- Change management and configuration management for control systems
- Computerized system validation and risk-based verification (GAMP 5)
- Requirements engineering standards (ISO/IEC/IEEE 29148) and the EARS syntax
- Tender documentation, supplier evaluation, and compliance matrices