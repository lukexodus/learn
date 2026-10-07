## Cost estimation and system specification


### Purpose and Scope

A **system specification** defines what a PLC-based control system must do and what it must be built from. A **cost estimate** predicts what building, installing, commissioning and operating that system will cost. The two are tightly coupled: a vague specification produces an unreliable estimate, and an estimate that is rejected forces the specification to change.

- **System specification**: the set of documents describing requirements, functions, hardware, software, interfaces, standards and acceptance criteria.
- **Cost estimation**: the process of predicting cost from the scope in the specification, using quantities (I/O points, panels, hours), unit rates, historical data and risk allowances.
- **Purpose in a PLC project**: they support bid or budget decisions, vendor and platform selection, schedule planning, contract terms, and control of change during the project.

Terms used throughout this reference:

- **I/O list**: a table of every input and output signal, with tag, description, signal type and (later) PLC address.
- **P&ID**: a process and instrumentation diagram showing equipment, piping, instruments and control loops.
- **FAT / SAT**: the factory acceptance test (performed at the builder's facility) and the site acceptance test (performed at the installation).
- **WBS**: a work breakdown structure, which decomposes project scope into estimable work packages.

**Key Points**

- Cost numbers, hour productivities, percentages and prices in this reference are illustrative. Real values depend on region, vendor, year, project size and organization, and must come from quotes and historical project data.
- Standards, code editions and contract practice vary by country, industry and client. The project's governing documents take precedence over any general convention described here.
- Estimates are never single "correct" numbers. They are ranges whose width depends on how well the scope is defined.

### Where Specification and Estimation Fit in the Project Lifecycle

```mermaid
flowchart TD
    A["Business need and feasibility"] --> B["User requirements specification (URS)"]
    B --> C["Functional and technical specification"]
    C --> D["Cost estimate and bid"]
    D --> E{"Approved and awarded?"}
    E -- "No" --> B2["Revise scope or close project"]
    B2 --> B
    E -- "Yes" --> F["Detailed design"]
    F --> G["Build, program, FAT"]
    G --> H["Install, SAT, handover"]
    H --> I["Operation and lifecycle cost tracking"]
    F -. "refine estimate" .-> D
    G -. "track cost against budget" .-> D
```

The estimate is refined at each stage. An early estimate made from a one-page description is a rough order of magnitude, while an estimate made after detailed design and vendor quotes is much tighter.

### Part 1: System Specification

#### Specification Document Hierarchy

Documents differ by company, industry and contract. A common hierarchy looks like this:

| Document | Answers the question | Typical author | Typical content |
| --- | --- | --- | --- |
| User requirements specification (URS) | What does the owner need? | Owner or end user | Process goals, capacities, operating modes, constraints, regulatory needs |
| Functional specification (FS or FDS) | What will the system do? | Systems or controls engineer | Control functions, modes, interlocks, alarms, HMI functions, reports |
| Hardware design specification (HDS) | What is it built from? | Controls or electrical engineer | PLC platform, I/O, panels, network, power, environment, drawings list |
| Software design specification (SDS) | How is the program organized? | PLC programmer | Program structure, naming, state machines, data blocks, libraries |
| Interface specification | How does it talk to other systems? | Systems engineer | Protocols, data points, addressing, timing, cybersecurity zones |
| Test specifications (FAT, SAT) | How will it be proven? | Test or commissioning engineer | Test cases, expected results, acceptance criteria |

In small projects, several of these are merged into one document. The information still has to exist somewhere, or estimation and acceptance become arguments.

#### Writing Good Requirements

A good requirement is:

- **Unambiguous**: one reasonable interpretation only.
- **Verifiable**: a test, inspection or measurement can show it is met.
- **Traceable**: it has a unique ID linking it to its source and to its test.
- **Necessary and feasible**: it serves a real need and is achievable within cost and technology limits.
- **Atomic**: it states one requirement, not several bundled together.

Common conventions use "shall" for mandatory requirements, "should" for recommendations, and "may" for options. Vague words such as "fast", "user-friendly", "adequate" and "etc." should be replaced with numbers and conditions.

**Example**

An illustrative excerpt from a functional specification for a booster pump station:

```text
REQ-FUN-012  The PLC shall start the lead pump when tank level LT-201
             falls below 1.2 m and shall stop it when level exceeds 2.0 m.
             Both setpoints shall be operator-adjustable within 0.5-2.5 m.
             Verification: SAT test case TC-012 (simulate level with a loop calibrator).

REQ-FUN-013  The PLC shall raise a low-low level alarm within 2 s of
             LSLL-202 opening and shall inhibit all pump starts while the alarm is active.
             Verification: SAT test case TC-013.

REQ-HW-004   The control panel shall provide at least 20 % spare capacity
             per I/O type at delivery.
             Verification: FAT inspection against the I/O list.

REQ-PERF-002 The HMI shall display any process value change within 1 s
             of the change occurring in the PLC.
             Verification: FAT test case TC-P02.
```

**Output**

Each requirement has an ID, a numeric criterion and a named verification step. That makes it possible to estimate the effort to implement it and to test it.

#### Functional Requirements Content

A functional specification for a PLC system usually addresses:

1. **Process description and operating modes**: automatic, manual, maintenance, start-up, shutdown, emergency.
2. **Control functions**: sequences, loops (PID), interlocks, permissives, trips. A **cause-and-effect matrix** lists initiating conditions against resulting actions and ties P&ID interlocks to PLC logic.
3. **Alarm philosophy**: priorities, limits, deadbands, suppression, acknowledgement. ISA-18.2 (and IEC 62682) is a common reference.
4. **HMI requirements**: screens, navigation, security roles, trends. ISA-101 is a common reference.
5. **Data handling**: logging, historian, reports, recipes.
6. **Failure behavior**: fail-safe states, restart behavior after power loss, communication loss handling.
7. **Batch or sequential control structure** where relevant: ISA-88 provides a common vocabulary for phases and procedures.

#### Hardware Specification Checklist

| Area | Items to define |
| --- | --- |
| Platform | PLC family, CPU class, redundancy needs, safety controller if required |
| I/O | Counts by type (DI, DO, AI, AO, RTD or TC, high-speed), voltages, isolation, spare percentage |
| Communications | Fieldbus and Ethernet protocols, topology, switch type, remote I/O locations, bandwidth |
| Power | Supply voltage and frequency, control voltage, PSU sizing, UPS, ride-through requirement |
| Panel | Enclosure rating (IP or NEMA), material, size, cooling or heating, cable entries, door devices |
| Environment | Temperature, humidity, dust, vibration, corrosive atmosphere, altitude, hazardous area classification |
| Field devices | Instrument accuracy and range, signal type, certifications, materials |
| Safety | Emergency stop and guard circuits, safety integrity requirement, safety controller or relays |
| Documentation | Drawing set, manuals, spares list, as-built requirements |
| Lifecycle | Expected service life, spare parts policy, vendor support horizon |

#### Software Specification Checklist

- **Programming standard**: IEC 61131-3 languages (ladder diagram, function block diagram, structured text, sequential function chart) and which ones the project allows.
- **Naming and tagging convention**, consistent with the P&ID and I/O list tag names.
- **Program structure**: use of libraries, reusable function blocks, one block per equipment item, state machine pattern for sequences.
- **Scan and task configuration**: cyclic task periods, interrupt or event tasks, watchdog settings.
- **Diagnostics and alarms**: how faults are detected, latched and reported.
- **Version control and change management**: how program versions are stored, compared and released.
- **Simulation and test approach**: how logic is tested before site work.
- **Cybersecurity**: user accounts, role separation, network segmentation, patching. IEC 62443 is a common reference for industrial control systems.

#### Standards Commonly Referenced

| Standard | Typical relevance |
| --- | --- |
| IEC 61131-2 | Equipment requirements and tests for programmable controllers |
| IEC 61131-3 | PLC programming languages |
| IEC 60204-1 / NFPA 79 | Electrical equipment of machines |
| UL 508A | Industrial control panels (North America) |
| IEC 61508 / IEC 61511 | Functional safety (general and process industry) |
| ISO 13849-1 / IEC 62061 | Safety of machinery control systems |
| ISA-88 | Batch and modular control terminology |
| ISA-18.2 | Alarm management |
| ISA-101 | HMI design |
| IEC 62443 | Industrial cybersecurity |

Which standards apply depends on the industry, country and contract. The owner's specification usually names them.

#### Sizing Calculations

**I/O count and spare capacity.** For each I/O type, the installed channel count is the used count plus spare, rounded up to whole modules:

$$N_{spare} = \lceil N_{used}(1+s) \rceil$$



$$M = \left\lceil \frac{N_{spare}}{n_{ch}} \right\rceil$$

Here $s$ is the spare fraction (commonly 0.10 to 0.25, set by the client specification), $n_{ch}$ is channels per module, and $M$ is the number of modules.

**Example**

A booster pump station with three pumps, two motorized valves and one tank. The counts below are illustrative.

| Type | Signals counted | Used | Spare 20 % (rounded up) | Module size | Modules |
| --- | --- | --- | --- | --- | --- |
| DI | 3 pumps × 3 (run, fault, auto) = 9; 2 valves × 2 (open, closed) = 4; 2 level switches; 1 E-stop status; 2 power or door status | 18 | 22 | 16 | 2 |
| DO | 3 pump starts; 2 valves × 2 commands = 4; beacon and horn = 2 | 9 | 11 | 16 | 1 |
| AI | 1 level; 2 pressure; 1 flow; 3 motor current | 7 | 9 | 8 | 2 |
| AO | 3 drive speed references | 3 | 4 | 4 | 1 |
| **Total** |  | **37** | **46** |  | **6** |

**Output**

The design needs 6 I/O modules for 37 used points. The 9 spare channels are provided by rounding up and by unused channels on partially filled modules. Rounding up to full modules often gives more spare than the requested percentage.

**24 V DC power supply sizing.** The supply must cover the sum of all loads with margin:

$$I_{PSU} \geq k \sum I_{loads}$$

with $k$ commonly 1.25 or higher, depending on temperature derating and the vendor's data sheet.

**Example**

Illustrative loads on the 24 V DC supply:

- PLC rack (CPU and modules): 1.2 A
- HMI: 0.8 A
- Ethernet switch: 0.3 A
- Field sensors and DI supply: 0.5 A
- Interposing relay coils and valve solenoids: 0.8 A

$$\sum I_{loads} = 1.2 + 0.8 + 0.3 + 0.5 + 0.8 = 3.6\ A$$



$$I_{PSU} \geq 1.25 \times 3.6 = 4.5\ A$$

**Output**

The next standard supply size, 5 A or larger, is selected. Larger sizes are often chosen for future expansion.

**Worst-case I/O response time.** For a simple cyclic PLC, the worst-case delay from an input change to an output change is often estimated as:

$$T_{resp,max} \approx T_{in} + 2\,T_{scan} + T_{out}$$

where $T_{in}$ is the input filter or delay, $T_{scan}$ is the program scan time, and $T_{out}$ is the output delay. With $T_{in}=10\ ms$, $T_{scan}=20\ ms$ and $T_{out}=10\ ms$, the estimate is 60 ms. The actual value depends on the vendor's I/O update method, task configuration and network latency, so the vendor documentation governs.

**Memory and scan-time headroom.** Many specifications require memory and CPU load headroom (for example a stated percentage free at delivery) to allow future changes. [Unverified] The exact figure varies by client and vendor, so state it in the specification as a number.

#### Platform Selection with a Weighted Decision Matrix

Platform selection compares candidate PLC platforms against weighted criteria. The weighted score is:

$$S_j = \sum_{i} w_i\, s_{ij}$$

where $w_i$ is the weight of criterion $i$ (weights sum to 1) and $s_{ij}$ is the score (1 to 5) of platform $j$ on that criterion.

**Example**

| Criterion | Weight | Platform A | Platform B | Platform C |
| --- | --- | --- | --- | --- |
| Lifecycle and obsolescence support | 0.25 | 4 | 3 | 5 |
| Integration with existing systems | 0.20 | 3 | 5 | 2 |
| Purchase cost | 0.20 | 3 | 4 | 5 |
| Local support and skills availability | 0.20 | 5 | 3 | 2 |
| Features and performance | 0.15 | 4 | 4 | 3 |
| **Weighted score** | 1.00 | **3.80** | **3.75** | **3.50** |

**Output**

Platforms A and B are close, so a small change in weights could change the ranking. In such cases, a sensitivity check (varying the weights) and a quote comparison are needed before deciding. The weights themselves are a judgment and should be agreed with the owner.

#### Traceability

A traceability matrix links each requirement to its design element and its test:

| Requirement | Design element | Test |
| --- | --- | --- |
| REQ-FUN-012 | PLC block `FB_LeadPump`, tag `LT-201` | SAT TC-012 |
| REQ-FUN-013 | Alarm `LSLL-202`, interlock in `FB_PumpGroup` | SAT TC-013 |
| REQ-HW-004 | I/O list rev C, panel drawing sheet 5 | FAT inspection |

Traceability supports change control: when a requirement changes, the affected design, test and cost items are identified quickly.

### Part 2: Cost Estimation

#### Cost Breakdown Structure

A PLC project's cost is usually grouped as follows:

| Category | Typical items |
| --- | --- |
| Hardware and materials | PLC, I/O, HMI, network devices, enclosure, terminals, wiring accessories, protection devices, relays, power supplies, field instruments |
| Software | Programming and HMI development licenses, runtime licenses, historian or SCADA licenses, library licenses |
| Engineering labor | Requirements, design, electrical drawings, programming, HMI development, documentation |
| Fabrication | Panel building, wiring, inspection, internal testing |
| Testing and commissioning | FAT, shipping, site installation support, SAT, loop checks, tuning, punch list |
| Training and handover | Operator and maintenance training, manuals, as-built documents |
| Project management | Planning, meetings, reporting, procurement, change control |
| Travel and expenses | Site visits, accommodation, freight, customs |
| Contingency | Allowance for risk and uncertainty |
| Lifecycle costs | Support contracts, spare parts, license renewals, upgrades, obsolescence replacement |

Field installation (cable trays, conduit, cable pulling and instrument mounting) is often a separate electrical contract, and scope boundaries must be stated clearly.

#### Estimation Methods

| Method | Description | When used | Strength | Weakness |
| --- | --- | --- | --- | --- |
| Analogous | Scale from a similar past project | Early stage | Fast | Depends on how similar the project really is |
| Parametric | Use a unit rate (cost per I/O, per loop, per drive) | Early and mid stage | Quick, repeatable | Unit rates must come from local historical data |
| Bottom-up | Estimate each WBS package, then sum | Detailed stage | Most accurate when scope is defined | Time-consuming |
| Three-point (PERT) | Use optimistic, most likely and pessimistic values | Uncertain tasks | Captures uncertainty | Inputs are still judgments |
| Vendor quotation | Obtain prices for major items | Any stage with defined items | Real prices | Validity periods, currency exposure |
| Expert judgment | Ask experienced engineers | Any | Uses experience | Bias, hard to audit |

In practice, combined use is common: bottom-up for well-known items, parametric as a cross-check, and three-point for uncertain software tasks.

**Parametric scaling.** A cost-capacity relation can scale a known cost to a different size:

$$C_2 = C_1 \left(\frac{S_2}{S_1}\right)^n$$

Here $S$ is a size measure such as I/O count and $n$ is a scaling exponent. Exponents below 1 reflect economies of scale, because fixed items (a CPU, an enclosure, project management) do not scale linearly. [Inference] For control-system projects the exponent must be calibrated from the organization's own data, and values near 0.6 to 0.9 are plausible starting points.

**Example**

If the pump station below costs about $44,495 for 37 used I/O, an estimate for a similar 60-I/O station with $n=0.6$ is:

$$C_2 = 44{,}495 \times \left(\frac{60}{37}\right)^{0.6} \approx 59{,}500$$

**Output**

About $59,500 as a rough analogous estimate. This is a screening number only. It says nothing about a different process, different site conditions or different scope, and a bottom-up estimate should replace it as soon as scope is defined.

#### Estimate Classes and Accuracy

Estimate accuracy depends on project definition. The AACE International classification (Class 5 to Class 1) is widely used. The ranges below are typical values and vary by industry.

| Class | Project definition | Typical use | Typical accuracy range (low / high) |
| --- | --- | --- | --- |
| Class 5 | About 0 to 2 % defined | Concept screening | -20 to -50 % / +30 to +100 % |
| Class 4 | About 1 to 15 % defined | Feasibility | -15 to -30 % / +20 to +50 % |
| Class 3 | About 10 to 40 % defined | Budget authorization | -10 to -20 % / +10 to +30 % |
| Class 2 | About 30 to 75 % defined | Control or bid | -5 to -15 % / +5 to +20 % |
| Class 1 | About 65 to 100 % defined | Final bid check | -3 to -10 % / +3 to +15 % |

[Unverified] Exact percentages differ between industries and publication editions, so check the current recommended practice used by the client or organization.

#### Three-Point (PERT) Estimation

For a task with optimistic ($O$), most likely ($M$) and pessimistic ($P$) durations, the PERT expected value and standard deviation are:

$$E = \frac{O + 4M + P}{6}$$



$$\sigma = \frac{P - O}{6}$$

**Example**

Integration of the new PLC with an existing plant SCADA system: $O=8\ h$, $M=12\ h$, $P=32\ h$.

$$E = \frac{8 + 48 + 32}{6} \approx 14.7\ h$$



$$\sigma = \frac{32 - 8}{6} = 4\ h$$

**Output**

The expected effort is about 14.7 h, above the most likely value because the pessimistic case is far larger than the optimistic one. This skew is typical of tasks with interface uncertainty. For a sum of independent tasks, expected values add, and the variances (not the standard deviations) add. The independence assumption is often optimistic for real projects.

#### Worked Estimate

**Example**

A bottom-up estimate for the 37-I/O booster pump station control system, in illustrative USD.

*Hardware and materials*

| Item | Cost |
| --- | --- |
| PLC CPU, rack and power supply | $2,400 |
| I/O modules (6) | $2,100 |
| 10-inch HMI | $1,800 |
| Ethernet switch and network accessories | $450 |
| Enclosure, backplane, terminals, wiring accessories | $1,900 |
| Protection devices, relays, safety relay, 24 V DC supply | $1,650 |
| **Hardware subtotal** | **$10,300** |

*Software licenses*

| Item | Cost |
| --- | --- |
| PLC programming software (one seat) | $900 |
| HMI development license | $600 |
| **Software subtotal** | **$1,500** |

*Labor*

| Activity | Hours | Rate | Cost |
| --- | --- | --- | --- |
| Requirements and specification, electrical design, programming, HMI (24 + 40 + 60 + 32 h) | 156 | $70/h | $10,920 |
| Panel build and wiring (shop) | 48 | $45/h | $2,160 |
| Documentation and project management | 20 | $70/h | $1,400 |
| FAT | 16 | $70/h | $1,120 |
| Site commissioning (SAT) | 40 | $80/h | $3,200 |
| Training | 8 | $70/h | $560 |
| **Labor subtotal** | **288** |  | **$19,360** |

*Other*

| Item | Cost |
| --- | --- |
| Travel and expenses | $1,200 |

*Roll-up*

$$C_{direct} = 10{,}300 + 1{,}500 + 19{,}360 + 1{,}200 = 32{,}360$$



$$C_{total} = C_{direct}(1 + c) = 32{,}360 \times 1.10 = 35{,}596$$



$$P = \frac{C_{total}}{1 - m} = \frac{35{,}596}{1 - 0.20} = 44{,}495$$

Here $c=0.10$ is the contingency fraction, $m=0.20$ is the margin expressed as a fraction of the selling price, and $P$ is the selling price. Margin on price and markup on cost are different: a 20 % margin on price equals a 25 % markup on cost.

**Output**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260" width="720" height="260" font-family="sans-serif" font-size="12" stroke="currentColor" fill="none" stroke-width="1.2">
<title>Illustrative Direct Cost Breakdown (svg_diagram)</title>
<g fill="currentColor" stroke="none">
<text x="60" y="24" font-size="14" font-weight="bold">Illustrative Direct Cost Breakdown (svg_diagram)</text>
<text x="155" y="46" text-anchor="middle" font-size="11">31.8%</text>
<text x="458" y="46" text-anchor="middle" font-size="11">59.8%</text>
</g>
<rect x="60" y="52" width="191" height="40" fill="currentColor" fill-opacity="0.35" />
<rect x="251" y="52" width="28" height="40" fill="currentColor" fill-opacity="0.15" />
<rect x="279" y="52" width="359" height="40" fill="currentColor" fill-opacity="0.65" />
<rect x="638" y="52" width="22" height="40" fill="currentColor" fill-opacity="0.9" />
<rect x="60" y="120" width="14" height="14" fill="currentColor" fill-opacity="0.35" />
<rect x="60" y="145" width="14" height="14" fill="currentColor" fill-opacity="0.15" />
<rect x="60" y="170" width="14" height="14" fill="currentColor" fill-opacity="0.65" />
<rect x="60" y="195" width="14" height="14" fill="currentColor" fill-opacity="0.9" />
<g fill="currentColor" stroke="none">
<text x="84" y="132">Hardware and materials: USD 10,300 (31.8%)</text>
<text x="84" y="157">Software licenses: USD 1,500 (4.6%)</text>
<text x="84" y="182">Labor: USD 19,360 (59.8%)</text>
<text x="84" y="207">Travel and expenses: USD 1,200 (3.7%)</text>
<text x="60" y="242" font-size="11">Total direct cost: USD 32,360 (illustrative, percentages rounded)</text>
</g>
</svg>

Labor is about 60 % of the direct cost in this example, which is a common pattern for small PLC projects: the hardware is a minority of the cost, and engineering, testing and commissioning dominate. Estimates that only price the hardware are usually badly low. The derived price is about $1,203 per used I/O point, which is valid only for this scope and must not be used as a general benchmark.

#### Contingency, Overhead and Margin

- **Contingency** covers uncertainty within the defined scope (unknown site conditions, requirement clarifications, rework). It is not a fee for scope additions. A common approach ties the percentage to the estimate class, so earlier and less-defined estimates carry more.
- **Management reserve** covers unforeseen events outside the defined scope and is often held by the organization, not the project team.
- **Overhead** allocates indirect costs (office, tools, insurance, non-billable time). It is usually added as a rate on labor or on total cost.
- **Margin or profit** is added to reach a selling price.
- **Escalation and currency** allowances matter for long projects and imported equipment. Quotes have validity periods, and price and lead-time changes should be captured in the assumptions.
- **Risk-based contingency**: a register of risks with probability and impact gives an expected monetary value per risk:

$$EMV = p \times I$$

Summing EMV over the register gives a defensible contingency figure, although correlated risks make a simple sum imperfect.

#### Total Cost of Ownership and Payback

The purchase price is only part of the cost. Total cost of ownership discounts future operating costs to present value:

$$TCO = C_{capex} + \sum_{t=1}^{T} \frac{C_{opex,t}}{(1+r)^t}$$

For constant annual costs, this simplifies to:

$$TCO = C_{capex} + C_{opex}\,\frac{1-(1+r)^{-T}}{r}$$

**Example**

Assume the station's selling price is $44,495. Annual costs: support contract $1,800, spare parts $300, license renewals $400, giving $2,500 per year over 10 years at a discount rate of $r=0.08$.

$$\frac{1-(1.08)^{-10}}{0.08} \approx 6.710$$



$$PV_{opex} \approx 2{,}500 \times 6.710 \approx 16{,}775$$



$$TCO \approx 44{,}495 + 16{,}775 = 61{,}270$$

**Output**

The 10-year cost of ownership is about $61,270, roughly 38 % above the purchase price. A mid-life HMI or PLC refresh due to obsolescence is not included and would add to this figure.

**Simple payback.** If automation saves $14,000 per year (operator time, energy through drive control, fewer trips) and running costs are $2,500 per year, the net benefit is $11,500 per year:

$$T_{payback} = \frac{44{,}495}{11{,}500} \approx 3.9\ \text{years}$$

Simple payback ignores the time value of money. Net present value and internal rate of return are used where the owner's investment rules require them.

#### Contract Types and Commercial Terms

| Contract type | Price basis | Risk mostly carried by | Suits |
| --- | --- | --- | --- |
| Fixed price (lump sum) | Agreed total | Contractor | Well-defined scope |
| Time and materials | Hours and materials at agreed rates | Owner | Poorly defined or changing scope |
| Cost-plus | Actual cost plus fee | Owner | Research or highly uncertain work |
| Unit rate | Rate per unit (for example per I/O or per loop) | Shared | Repetitive or scalable work |

Terms that directly affect the estimate include the payment milestone schedule, warranty period and scope, liquidated damages for delay, acceptance criteria, change-order procedure, and intellectual property ownership of the PLC source code.

#### Assumptions, Exclusions and Risks

Every estimate should list:

- **Assumptions**: for example "owner supplies field instruments", "existing network available at site", "one SAT visit of five days".
- **Exclusions**: for example "field cabling and instrument installation", "civil work", "third-party system changes", "safety validation by an external body".
- **Risks**: for example "late requirement changes", "vendor lead time longer than quoted", "site access limits", "unknown legacy protocol".
- **Validity**: the date until which the estimate and quoted prices hold.

**Key Points**

- The assumptions and exclusions list is a contractual protection as much as an estimating tool. A missing exclusion often becomes an unpaid scope item.
- A change to any assumption should trigger a review of the estimate and the specification together.

### Common Pitfalls and Quality Checklist

**Key Points**

- Pricing hardware carefully while under-estimating software, testing and commissioning effort.
- Omitting documentation, training, project management and travel.
- Estimating from a vague specification without recording the assumptions made.
- Not including spare capacity, so the first change request needs new hardware.
- Ignoring long lead times, license costs or currency exposure.
- Carrying no contingency, or hiding contingency inside individual items so nobody can manage it.
- Scope creep with no change-order procedure.
- Ignoring lifecycle costs, leading to platform choices that are cheap to buy but expensive to keep.
- Copying a previous estimate without checking that the process, standards and site conditions match.

A quick checklist before issuing a specification and estimate:

1. Every requirement has a unique ID, a numeric criterion and a verification method.
2. The I/O list, P&ID tags and specification agree.
3. Spare capacity, power sizing and response-time checks are recorded.
4. Applicable standards and their editions are named.
5. Estimate method, estimate class and accuracy range are stated.
6. Assumptions, exclusions, risks, validity date and contingency basis are documented.
7. Lifecycle costs (support, spares, licenses, obsolescence) are shown separately from the purchase price.
8. The estimate has been reviewed by a second engineer.

### Career and Certification Relevance

Specification writing and estimating are core skills for controls engineers, project engineers, system integrators and technical sales engineers. Interviews and practical assessments commonly ask candidates to size I/O and a power supply from a process description, to identify gaps in a requirement, or to explain how they would estimate a PLC project. Project-management and cost-engineering credentials (for example PMI's PMP and AACE International's cost-engineering certifications) and ISA's Certified Automation Professional (CAP) involve specification, estimating or project-definition topics. [Unverified] Exact exam content, eligibility rules and body-of-knowledge versions change, so check the certifying body's current outline.

For a portfolio, a short specification (with numbered, testable requirements), a matching I/O list, a bottom-up estimate with stated assumptions, and a traceability matrix demonstrate the full path from need to price.

**Conclusion**

A system specification turns a process need into verifiable requirements, hardware definitions and software structure, and it provides the quantities from which cost is estimated. A cost estimate is a range whose width reflects how well the scope is defined, and it includes engineering, testing, commissioning, contingency and lifecycle costs, not only equipment prices. Sizing calculations (I/O with spare capacity, power supply, response time), a weighted platform comparison, PERT for uncertain tasks and a documented list of assumptions and exclusions make both documents defensible. Practices, standards, rates and percentages vary by region, industry, vendor and client, so the project's governing documents and current quotes always take precedence.

**Related Topics**

- Requirements engineering, traceability tools and change control
- I/O list development and tag database management
- Factory and site acceptance test planning
- Risk registers and contingency analysis
- Vendor selection, RFQ preparation and bid evaluation
- Total cost of ownership, NPV and lifecycle obsolescence planning
- Functional safety specification (safety requirement specification)
- Cybersecurity requirements for industrial control systems
- Project scheduling, resource loading and earned value tracking
- Contract types, warranty terms and acceptance criteria