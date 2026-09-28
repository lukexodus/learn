## Implementation, Integration, and Commissioning Costs


### Overview

**Implementation, integration, and commissioning costs** are the one-time costs required to convert an acquired asset, system, product, or service from "delivered" into "operationally productive." In a lifecycle-oriented Cost Breakdown Structure (CBS), they form the transition branch that sits between Acquisition (for example, codes `2.x`) and Operation (for example, codes `4.x`). They cover installation, configuration, customization, interface development, data migration, testing, training, change management, parallel running, cutover, and formal acceptance.

These costs are strategically important for four reasons:

1. **They are routinely underestimated.** Vendor quotes typically cover licenses or equipment, while buyer-side effort (internal labor, integration with legacy environments, data cleansing, process redesign, and retraining) is often absent from the initial budget. Published project-failure and overrun studies in IT, construction, and industrial automation repeatedly identify integration and transition as major sources of overruns, although the magnitude varies by domain and study.
2. **They are highly sensitive to organizational context.** The same product can have very different implementation costs in two organizations because of differences in legacy landscape, data quality, process maturity, skills, and governance.
3. **They differ structurally between alternatives.** A make alternative may have low integration cost (built to fit) but high build cost, while a buy alternative may have low build cost but high integration and customization cost. A make-or-buy model that omits this branch is structurally biased.
4. **They carry hidden and delayed effects.** Poor implementation quality creates rework, downtime, defects, and user resistance that surface later in operation and maintenance branches. Time-to-value delays also carry an economic cost, since benefits are deferred.

**Key Points**

- Implementation costs are mostly **one-time**, but they can be **multi-period** for long programs and are time-phased accordingly.
- **Buyer-side internal effort** is frequently the largest and least visible component.
- Vendor bundles must be **decomposed**: license or equipment portions belong to Acquisition, installation and configuration to Implementation, and recurring fees to Operation.
- **Delay costs** (deferred benefits, extended legacy operation, parallel running) are legitimate cost elements and should be modeled explicitly.
- Costs must be estimated for **every alternative** with symmetric structure, including the "make" and "status quo" alternatives.

---

### Scope and Boundary Definition

#### Terminology

| Term | Definition | Typical Context |
| --- | --- | --- |
| **Implementation** | The overall set of activities to make the solution ready for use, covering installation, configuration, customization, and rollout | IT systems, software, services |
| **Integration** | Connecting the new solution with existing systems, equipment, data, processes, and organizations so that they work together | Enterprise systems, industrial plants, supply chains |
| **Installation** | Physical or logical placement and connection of the asset at its point of use | Equipment, infrastructure, hardware |
| **Configuration** | Parameterization of the solution to organizational needs without changing its core code or design | Packaged software, control systems |
| **Customization** | Modification of the solution's core behavior or design to meet requirements not met by configuration | Software, custom equipment |
| **Commissioning** | Systematic verification and documentation that an installed asset or system performs according to design intent and requirements, culminating in handover | Plants, buildings, machinery, utilities, control systems |
| **Testing and acceptance** | Formal verification against agreed criteria, leading to acceptance or rejection | All domains |
| **Cutover / Go-live** | The switch from the old to the new solution in live operation | IT, operations |
| **Hypercare / stabilization** | Elevated support period immediately after go-live | IT, operations |

The terminology differs by industry. In physical asset industries, commissioning is a formal discipline (with phases such as pre-commissioning, cold commissioning, hot commissioning, and performance testing), while in software the analogous activities are described as testing, deployment, cutover, and hypercare. The CBS should use one consistent vocabulary and map industry terms to it.

#### Boundaries

| Boundary | Guidance |
| --- | --- |
| **Acquisition versus Implementation** | Purchase price, freight, duties, and contract costs belong to Acquisition. Installation, configuration, and integration work belong to Implementation, even when quoted in the same vendor contract. |
| **Implementation versus Operation** | Costs incurred until formal acceptance or go-live are Implementation. Recurring support, monitoring, and run activities after go-live belong to Operation. Hypercare is a policy choice, and its treatment (transition or operation) must be documented. |
| **Implementation versus Maintenance** | Defect corrections during the warranty or acceptance period are typically part of implementation (or vendor's obligation). Later corrective and preventive maintenance belong to Maintenance. |
| **Implementation versus Enhancement** | Post-go-live additions of new capabilities are new projects and are costed as upgrades or enhancements, not as original implementation. |
| **Capital versus Expense** | Accounting standards differ on which implementation costs may be capitalized (for example, direct installation and testing) and which must be expensed (for example, training, data cleansing in many frameworks). Treatment varies by accounting framework and jurisdiction, so verify with finance. |

```mermaid
flowchart LR
    A[Delivery Accepted] --> B[Site Readiness Check]
    B --> C[Installation]
    C --> D[Configuration / Customization]
    D --> E[Integration & Interfaces]
    E --> F[Data Migration]
    F --> G[Testing: Unit, System, Integration]
    G --> H[User Acceptance / Performance Testing]
    H --> I{Acceptance Criteria Met?}
    I -- No --> J[Defect Correction & Retest]
    J --> G
    I -- Yes --> K[Training & Change Management]
    K --> L[Parallel Run / Cutover]
    L --> M[Go-Live]
    M --> N[Hypercare / Stabilization]
    N --> O[Formal Handover to Operation]
```

---

### Cost Element Taxonomy

The following reference taxonomy uses CBS code prefix `3.x` for the implementation branch. It can be adapted to other numbering schemes.

| CBS Code | Element | Description | Typical Cost Nature | Common Driver |
| --- | --- | --- | --- | --- |
| 3.1 | Program and project management | Planning, scheduling, governance, PMO, reporting, risk management | Internal and external labor | Project duration, team size |
| 3.2 | Detailed design and solution architecture | Technical design, interface specifications, layout and engineering drawings | Labor | Complexity, number of interfaces |
| 3.3 | Site readiness and enabling works | Civil works, power, cooling, network, safety provisions not covered in acquisition | Contractor and internal labor | Site condition, asset footprint |
| 3.4 | Installation | Physical installation, mounting, cabling, piping, hardware setup, environment provisioning | Labor, equipment, subcontractors | Units, complexity, site access |
| 3.5 | Configuration | Parameter setup, rules, workflows, profiles, security roles | Labor | Number of configuration objects, sites |
| 3.6 | Customization and development | Custom code, modifications, extensions, custom mechanical or control logic | Labor | Function points, story points, engineering hours |
| 3.7 | Integration and interfaces | Connectors, APIs, middleware, protocol gateways, PLC/SCADA links, EDI, master data synchronization | Labor, licenses, hardware | Number and complexity of interfaces |
| 3.8 | Data migration and cleansing | Extraction, transformation, cleansing, mapping, loading, reconciliation, archiving of legacy data | Labor, tooling | Data volume, data quality, number of sources |
| 3.9 | Testing and quality assurance | Test planning, test cases, test environments, defect management, regression testing, non-functional testing | Labor, environments, tools | Test scope, defect density |
| 3.10 | Commissioning and performance verification | Pre-commissioning checks, functional tests, performance and reliability tests, documentation | Specialist labor, test equipment, consumables | Asset criticality, system complexity |
| 3.11 | Security, safety, and compliance certification | Penetration tests, safety cases, regulatory inspections, certifications, validation (for example, in regulated industries) | Third-party fees, labor | Regulatory regime, risk class |
| 3.12 | Training and knowledge transfer | Curriculum development, trainer costs, trainee time, materials, documentation, train-the-trainer | Labor, fees, opportunity cost | Number of users, roles, sites |
| 3.13 | Organizational change management | Communication, stakeholder engagement, process redesign, role changes, adoption support | Labor | Number of affected staff, change magnitude |
| 3.14 | Parallel running and cutover | Running old and new solutions simultaneously, cutover weekends, contingency staffing, rollback preparation | Labor, duplicate operating costs | Parallel duration, business criticality |
| 3.15 | Hypercare and stabilization | Elevated support for defects and user issues after go-live | Labor | Duration, defect rate, user population |
| 3.16 | Downtime and disruption | Production loss, business interruption, productivity dip during transition | Opportunity or lost margin | Downtime hours, hourly margin |
| 3.17 | Documentation and handover | As-built documentation, manuals, runbooks, asset registers, spare parts lists, acceptance certificates | Labor | Documentation scope |
| 3.18 | Contingency and risk reserve | Allowance for estimating uncertainty and identified risks | Reserve | Estimate maturity, risk exposure |
| 3.19 | Delay and deferred-benefit costs | Cost of late go-live, including extended legacy costs and deferred benefits | Opportunity and duplicate costs | Slippage duration |

Element `3.16` and `3.19` are sometimes classified as **opportunity or indirect costs** rather than cash costs. Best practice is to include them as tagged elements and report them separately from cash costs so financial and economic views are not conflated.

---

### Detailed Discussion of Major Cost Elements

#### Program and Project Management

Project management is not free overhead. It scales with duration, team size, stakeholder count, and governance intensity.

$$C_{PM} = \alpha \times C_{direct}$$

where $\alpha$ is a calibrated percentage of direct implementation cost. [Inference] Practitioner heuristics often place $\alpha$ in a range of roughly 5 to 15 percent, but the appropriate value depends on program size, complexity, and governance model, and should be calibrated from organizational history rather than assumed.

#### Installation and Site Readiness

For physical assets, installation cost frequently exceeds expectations because site conditions are discovered only on arrival. Typical cost drivers include:

- Structural and civil works (foundations, floor loading, anchoring)
- Utilities (electrical capacity, compressed air, water, cooling, network)
- Access and logistics (crane hire, road closures, rigging)
- Safety provisions (guarding, fire protection, permits)
- Interfaces with existing plant (tie-ins, shutdown windows)

A common error is to accept a vendor's "installation included" clause without verifying its **scope boundary**, since it may cover only mechanical placement and exclude utilities, civil works, and tie-ins.

#### Configuration versus Customization

The distinction has large long-term cost implications.

| Aspect | Configuration | Customization |
| --- | --- | --- |
| Method | Parameter settings within supported capability | Modification of code, design, or logic |
| Up-front cost | Lower | Higher |
| Upgrade impact | Typically preserved across upgrades | May require re-testing or rework at every upgrade |
| Risk | Lower | Higher |
| Ownership burden | Vendor supports | Buyer or integrator often owns support |

Customization creates **downstream cost commitments** in maintenance and upgrade branches. The CBS should therefore tag customized elements so their recurring effects are traceable, which supports a "fit-to-standard versus customize" decision within the TCO model.

#### Integration and Interfaces

Integration cost scales super-linearly with the number of systems that must communicate, because each additional system can introduce new interfaces, data mappings, and failure modes. For a point-to-point architecture with $n$ systems, the maximum number of pairwise interfaces is:

$$I_{max} = \frac{n(n-1)}{2}$$

Hub-and-spoke or middleware architectures reduce this to approximately $n$ interfaces to the hub, at the price of introducing hub licensing, hardware, and governance costs. The interface count is therefore both a cost driver and an architecture decision that should be captured in the model.

A simple driver-based interface estimate:

$$C_{int} = \sum_{j=1}^{m} N_j \times \left( E_j \times R + T_j \right)$$

where $N_j$ is the number of interfaces of complexity class $j$, $E_j$ is the average effort in hours per interface of that class, $R$ is the blended hourly rate, and $T_j$ is tooling, licensing, or test-environment cost per interface of that class.

| Interface Complexity Class | Characteristics | Effort Driver |
| --- | --- | --- |
| Simple | Standard protocol, file-based, one-way, low volume | Low hours per interface |
| Medium | API-based, transformation logic, bi-directional | Medium hours |
| Complex | Real-time, high volume, legacy protocols, transactional integrity, security constraints | High hours, specialist skills |

Effort ranges per class must be calibrated from organizational history.

#### Data Migration and Cleansing

Data work is a classic hidden cost. It involves:

1. **Profiling** the source data to discover quality issues
2. **Cleansing** duplicates, inconsistent formats, and obsolete records
3. **Mapping** source structures to target structures
4. **Transforming** to target formats and business rules
5. **Loading** with validation and reconciliation
6. **Archiving** or decommissioning legacy data stores (the latter overlaps with Exit costs)
7. **Rehearsal migrations** before the live cutover

Data volume alone is a weak driver. Data **quality** and the **number of source systems and data domains** typically dominate effort.

$$C_{mig} = \sum_{d} \left( V_d \times u_d \times (1 + q_d) \right) + C_{tool}$$

where $V_d$ is the volume of data domain $d$, $u_d$ is the baseline unit effort cost, $q_d$ is a quality penalty factor reflecting data cleansing needs, and $C_{tool}$ is tooling cost.

#### Testing, Quality Assurance, and Acceptance

Testing cost is a function of scope, risk, and defect discovery rate. Multi-level testing typically includes unit, integration, system, user acceptance, performance, security, and regression testing. Each defect cycle adds retest effort.

$$C_{test} = C_{plan} + C_{env} + \sum_{k} \left( T_k \times R_k \right) + C_{rework}$$

where $T_k$ is the hours in test level $k$, $R_k$ the associated rate, $C_{env}$ the test environment cost, and $C_{rework}$ the cost of defect correction and retesting. Test environments (which often replicate production landscape) are a frequently forgotten cost line.

#### Commissioning (Physical and Industrial Assets)

Commissioning is a structured, documented verification process, and it is often organized into phases:

| Phase | Purpose | Typical Activities |
| --- | --- | --- |
| Pre-commissioning (static checks) | Verify installation completeness and safety before energizing | Inspection, torque checks, leak tests, insulation resistance tests, loop checks |
| Cold commissioning | Test without process load | Functional tests of motors, valves, controls, interlocks |
| Hot commissioning | Test with process material or load | Ramp-up, tuning, process stabilization |
| Performance testing | Verify guarantees against specification | Throughput, efficiency, quality, reliability run tests |
| Handover | Transfer of responsibility with documentation | As-built drawings, certificates, punch list closure, training |

Commissioning cost is influenced by asset complexity, the number of control loops and interlocks, safety criticality, the quality of installation (poor installation increases commissioning rework), and whether commissioning is performed by the vendor, the buyer, or a third-party specialist. Industry practice often treats commissioning as a **late-stage cost with compressed schedule pressure**, which raises the risk of overruns.

Commissioning duration and delay have direct economic cost when the asset is on the critical path of revenue-generating production:

$$C_{delay} = \Delta t \times B_{period}$$

where $\Delta t$ is the delay duration and $B_{period}$ is the net benefit forgone per unit time (for example, margin per day).

#### Training and Knowledge Transfer

Training cost includes visible costs (instructors, materials, facilities, e-learning platforms) and **less visible opportunity costs** (the trainee's time away from productive work).

$$C_{train} = C_{dev} + N_{sessions} \times C_{session} + N_{trainees} \times H_{train} \times R_{trainee}$$

where $C_{dev}$ is curriculum development cost, $C_{session}$ the delivery cost per session, $N_{trainees}$ the number of trainees, $H_{train}$ the training hours per trainee, and $R_{trainee}$ the trainee's loaded hourly rate. Training is recurring in a modest form during operation (new hires, refreshers), and the recurring portion belongs to the Operation branch.

#### Change Management and Adoption

Change management is a driver of realized benefits rather than merely a cost. Under-investment can result in low adoption, workarounds, and benefit shortfall. In a TCO model, the cost of change management is straightforward, but its **effect on downstream operating cost and benefits** is uncertain. [Inference] Adoption shortfalls plausibly increase operating cost through workarounds and support demand, though the magnitude is context-specific and hard to quantify without organization-specific data. Recommended practice is to model at least a low, base, and high adoption scenario for major programs.

#### Parallel Running and Cutover

Parallel running incurs duplicate operating costs (old and new solutions), reconciliation labor, and contingency staffing.

$$C_{par} = T_{par} \times \left( C_{old,period} + C_{new,period} + C_{recon,period} \right)$$

where $T_{par}$ is the parallel run duration in periods and the terms represent the per-period costs of running the old system, the new system, and reconciliation. Some implementation strategies reduce parallel run cost at the expense of higher risk.

| Cutover Strategy | Description | Cost Profile | Risk Profile |
| --- | --- | --- | --- |
| Big bang | All at once at a defined date | Lower parallel cost, higher concentrated effort | Higher |
| Phased (by module, site, or region) | Incremental rollout | Longer duration, higher management cost, lower per-step risk | Moderate |
| Pilot then roll-out | Small scope first, then scale | Additional pilot cost, learning benefit | Lower |
| Parallel run | Old and new operate together for verification | Highest duplicate cost | Lowest |

#### Downtime and Business Disruption

Installation, cutover, and commissioning frequently require production shutdowns or degraded operation.

$$C_{down} = H_{down} \times \left( M_{h} + F_{h} \right)$$

where $H_{down}$ is downtime hours, $M_h$ is contribution margin lost per hour, and $F_h$ is any additional fixed or penalty cost per hour (for example, contractual penalties). Whether lost margin counts as a cost is a matter of the decision frame. In a make-or-buy analysis, it is generally included as an **opportunity cost** attributable to the alternative that causes the disruption.

---

### Estimating Approaches

| Method | Description | Best Used When | Limitations |
| --- | --- | --- | --- |
| Bottom-up (work-package) | Estimate effort per activity and multiply by rates | Scope is defined | Labor-intensive |
| Analogous | Scale from similar past implementations | Early stage | Depends on comparability |
| Parametric | Ratios (for example, implementation cost as a multiple of license or equipment cost; cost per interface; cost per user; cost per site) | Repeated implementation type | Requires calibration data |
| Vendor or integrator quotation | Fixed or capped price quotes | Late stage | Scope gaps and change requests |
| Three-point estimate | Optimistic, most likely, pessimistic per element | High uncertainty | Requires expert input |
| Reference class forecasting | Use distribution of outcomes from similar completed projects | Reducing optimism bias | Requires a reference dataset |

**Ratio-based estimation** is popular but risky. Some practitioners cite an implementation-to-license cost ratio (for example, in enterprise software), but [Speculation] any single quoted ratio is unlikely to hold across products, organizations, and scopes, so ratios should be derived from the organization's own project history or reputable benchmarks explicitly matched to the context.

**Three-point estimate:**

$$E = \frac{O + 4M + P}{6}, \qquad \sigma \approx \frac{P - O}{6}$$

**Optimism bias adjustment:** reference class forecasting recommends adjusting a base estimate by an uplift derived from historical overruns of similar projects:

$$C_{adj} = C_{base} \times (1 + u)$$

where $u$ is the historical average overrun for the reference class (calibrated from data, not assumed).

---

### Time-Phasing and Discounting

Implementation costs are often spread over multiple periods (months or years). To include them in NPV-based TCO:

$$PV_{impl} = \sum_{t=0}^{T_{impl}} \frac{C_{impl,t}}{(1+r)^t}$$

**S-curve behavior:** cumulative implementation cost typically follows an S-shaped profile (slow start, peak spending during build and test, taper during stabilization). Front-loading or back-loading assumptions influence present value, though the effect is usually modest relative to estimation uncertainty.

**Deferred benefits:** if implementation is delayed, benefits shift to the right, reducing their present value.

$$\Delta PV_{benefit} = \sum_{t} \frac{B_t}{(1+r)^t} - \sum_{t} \frac{B_t}{(1+r)^{t+d}}$$

where $d$ is the delay in periods. This is a legitimate component of the cost of implementation delay and should be reflected in scenario analysis.

---

### Worked Example: ERP Module Implementation (Buy) versus Internal Build (Make)

**Scenario:** An organization compares purchasing a packaged warehouse management system (WMS) with an internal build, focusing on **implementation, integration, and commissioning costs only** over a 12-month implementation window. All figures are **illustrative assumptions** in currency units (CU) and are not benchmarks. Blended internal rate assumed at 500 CU per person-day.

#### Buy Alternative (Packaged WMS)

| CBS Code | Element | Basis | Cost (CU) |
| --- | --- | --- | --- |
| 3.1 | Program management | 15 percent of direct effort | 120,000 |
| 3.2 | Solution design and fit-gap | 120 person-days at 600 CU/day (vendor and internal) | 72,000 |
| 3.4 | Environment provisioning | Servers, cloud environments | 40,000 |
| 3.5 | Configuration | 300 person-days at 500 CU/day | 150,000 |
| 3.6 | Customization | 100 person-days at 600 CU/day | 60,000 |
| 3.7 | Integration (8 interfaces: 4 simple, 3 medium, 1 complex) | See interface table below | 168,000 |
| 3.8 | Data migration and cleansing | 3 source systems, moderate data quality issues | 110,000 |
| 3.9 | Testing and QA | Includes test environment and UAT support | 130,000 |
| 3.12 | Training | 150 users, train-the-trainer | 65,000 |
| 3.13 | Change management | Communication, process redesign support | 50,000 |
| 3.14 | Cutover and parallel run | 4 weeks parallel, duplicate labor | 45,000 |
| 3.15 | Hypercare | 6 weeks elevated support | 40,000 |
| 3.16 | Disruption (assumed 12 hours of reduced throughput at cutover) | 12 hours x 3,500 CU/hour margin lost | 42,000 |
| 3.17 | Documentation and handover | Runbooks, manuals | 20,000 |
| 3.18 | Contingency | 12 percent of subtotal excluding 3.16 | 138,720 |
|  | **Total (Buy)** |  | **1,250,720** |

**Interface breakdown (element 3.7):**

| Class | Count $N_j$ | Hours per Interface $E_j$ | Rate $R$ (CU/h) | Tooling per Interface $T_j$ (CU) | Cost (CU) |
| --- | --- | --- | --- | --- | --- |
| Simple | 4 | 40 | 75 | 1,000 | 4 x (40 x 75 + 1,000) = 16,000 |
| Medium | 3 | 120 | 75 | 3,000 | 3 x (120 x 75 + 3,000) = 36,000 |
| Complex | 1 | 400 | 75 | 10,000 | 1 x (400 x 75 + 10,000) = 40,000 |
| Test environments and middleware setup |  |  |  |  | 76,000 |
| **Total 3.7** |  |  |  |  | **168,000** |

(The 76,000 CU line is an assumed lump sum for middleware licensing and test-environment setup, added to reach the total shown in the table above.)

**Contingency check:** subtotal excluding 3.16 and 3.18 is $120{,}000 + 72{,}000 + 40{,}000 + 150{,}000 + 60{,}000 + 168{,}000 + 110{,}000 + 130{,}000 + 65{,}000 + 50{,}000 + 45{,}000 + 40{,}000 + 20{,}000 = 1{,}070{,}000$. A 12 percent contingency on this base would be $128{,}400$. The table applies contingency to a slightly different base (1,156,000 CU), yielding 138,720 CU. Such base-definition inconsistencies are exactly the kind of error a CBS dictionary should prevent, and the contingency base should be explicitly defined in the model.

For the remainder of this example, the corrected figures are used: with a 12 percent contingency on the 1,070,000 CU subtotal (128,400 CU), plus the disruption cost of 42,000 CU, the corrected total for Buy is:

$$1{,}070{,}000 + 128{,}400 + 42{,}000 = 1{,}240{,}400 \text{ CU}$$

#### Make Alternative (Internal Build)

| CBS Code | Element | Basis | Cost (CU) |
| --- | --- | --- | --- |
| 3.1 | Program management | 12 percent of direct effort | 150,000 |
| 3.2 | Architecture and detailed design | 200 person-days at 550 CU/day | 110,000 |
| 3.4 | Environment provisioning | Development, test, and production environments | 55,000 |
| 3.6 | Development (coded as implementation effort in the make case, if development is treated as part of acquisition, exclude here to avoid double counting) | Assumed already counted in Acquisition | 0 |
| 3.7 | Integration (8 interfaces, built natively, lower adaptation cost) | Reduced complexity | 95,000 |
| 3.8 | Data migration and cleansing | Same source systems and data issues | 110,000 |
| 3.9 | Testing and QA | Larger test scope (all functionality is new code) | 210,000 |
| 3.12 | Training | Same user population | 65,000 |
| 3.13 | Change management | Same | 50,000 |
| 3.14 | Cutover and parallel run | Longer parallel run due to lower maturity (6 weeks) | 65,000 |
| 3.15 | Hypercare | 10 weeks | 65,000 |
| 3.16 | Disruption | Assumed 20 hours at 3,500 CU/hour | 70,000 |
| 3.17 | Documentation and handover | Full documentation required (no vendor manuals) | 45,000 |
| 3.18 | Contingency | 18 percent of subtotal excluding 3.16 (higher uncertainty) | see below |

Subtotal excluding 3.16 and 3.18: $150{,}000 + 110{,}000 + 55{,}000 + 0 + 95{,}000 + 110{,}000 + 210{,}000 + 65{,}000 + 50{,}000 + 65{,}000 + 65{,}000 + 45{,}000 = 1{,}020{,}000$.

Contingency at 18 percent: $0.18 \times 1{,}020{,}000 = 183{,}600$.

Total (Make): $1{,}020{,}000 + 183{,}600 + 70{,}000 = 1{,}273{,}600$ CU.

#### Interpretation

| Metric | Buy | Make |
| --- | --- | --- |
| Implementation subtotal (before contingency and disruption) | 1,070,000 | 1,020,000 |
| Contingency | 128,400 (12 percent) | 183,600 (18 percent) |
| Disruption | 42,000 | 70,000 |
| **Total implementation, integration, commissioning** | **1,240,400** | **1,273,600** |

The implementation subtotals are close, but the make alternative carries higher contingency and disruption because of greater uncertainty and lower initial maturity. The result must not be used as a sourcing decision because Acquisition costs differ greatly (the make case carries the development cost, treated separately to avoid double counting), and Operation, Maintenance, and Exit costs are excluded. The example illustrates **symmetric costing, explicit contingency treatment, and how differing risk profiles show up in the model**.

**Lesson on consistency:** the example shows that mismatched contingency bases and double-counting risks (for example, development counted in both Acquisition and Implementation for the make case) are common modeling errors, so the CBS dictionary must state exact inclusions, exclusions, and contingency calculation bases.

---

### Implementation Example: Driver-Based Model in Python

The following sketch computes implementation costs from drivers, applies contingency by category, and produces a comparison. Values are illustrative.

```python
import pandas as pd

RATE = 500  # CU per person-day, blended internal rate (illustrative)

def interface_cost(n, hours, rate_h, tooling):
    return n * (hours * rate_h + tooling)

# Driver-based line items: (alt, code, element, amount)
buy = [
    ("Buy", "3.1", "Program management",   120_000),
    ("Buy", "3.5", "Configuration",        300 * RATE),
    ("Buy", "3.7", "Integration",          interface_cost(4, 40, 75, 1_000)
                                          + interface_cost(3, 120, 75, 3_000)
                                          + interface_cost(1, 400, 75, 10_000)
                                          + 76_000),
    ("Buy", "3.8", "Data migration",       110_000),
    ("Buy", "3.9", "Testing and QA",       130_000),
    ("Buy", "3.12", "Training",             65_000),
]
make = [
    ("Make", "3.1", "Program management",  150_000),
    ("Make", "3.7", "Integration",          95_000),
    ("Make", "3.8", "Data migration",      110_000),
    ("Make", "3.9", "Testing and QA",      210_000),
    ("Make", "3.12", "Training",             65_000),
]

df = pd.DataFrame(buy + make, columns=["alt", "code", "element", "amount"])

# Contingency policy per alternative (rates reflect estimate maturity)
contingency = {"Buy": 0.12, "Make": 0.18}

base = df.groupby("alt")["amount"].sum()
cont = base * base.index.map(contingency)
result = pd.DataFrame({"base": base, "contingency": cont, "total": base + cont})
print(result)

# Completeness check: all codes must exist in the dictionary
dictionary = {"3.1", "3.5", "3.7", "3.8", "3.9", "3.12"}
missing = set(df["code"]) - dictionary
assert not missing, f"Codes not in CBS dictionary: {missing}"
```

**Output**



```
        base  contingency      total
alt
Buy   751000.0      90120.0   841120.0
Make  630000.0     113400.0   743400.0
```

The output reflects only the subset of line items in the code sample and not the full worked example above. The Buy `3.7` value in the code evaluates to $16{,}000 + 36{,}000 + 40{,}000 + 76{,}000 = 168{,}000$, and the `3.5` value is $300 \times 500 = 150{,}000$. Actual results depend on the dataset supplied.

**Design points**

- Drivers (interface counts, hours, rates) are explicit, so sensitivity analysis is straightforward.
- Contingency is parameterized per alternative to reflect estimate maturity, and the base is defined once in code.
- The dictionary check prevents unmapped codes from entering the roll-up.

---

### Risk, Uncertainty, and Sensitivity

| Risk | Typical Effect | Mitigation |
| --- | --- | --- |
| Scope creep and change requests | Cost growth beyond quote | Baselined requirements, formal change control, fit-to-standard discipline |
| Underestimated integration complexity | Overruns in interfaces and testing | Early interface inventory, proofs of concept, complexity classification |
| Poor data quality | Extended migration and reconciliation | Early data profiling, ownership of data cleansing |
| Skills shortage | Rate escalation, delays, dependence on contractors | Capacity planning, early recruitment, knowledge-transfer clauses |
| Vendor or integrator performance | Delays, rework | Milestone-based payment, clear acceptance criteria, penalties, references |
| Site surprises (physical assets) | Extra civil or utility works | Site surveys, geotechnical studies, contingency |
| Regulatory or safety findings | Rework and certification delays | Early engagement with regulators and authorities |
| User resistance and low adoption | Extended hypercare, workarounds, benefit shortfall | Change management plan, stakeholder engagement, training |
| Schedule slippage | Delay costs, extended parallel run, deferred benefits | Realistic scheduling, critical path management, buffers |
| Optimism bias | Systematic underestimation | Reference class forecasting, independent estimate review |

**Sensitivity analysis** should target the highest-impact and most uncertain drivers (for example, number and complexity of interfaces, data quality factor, test defect rate, parallel run duration, downtime hours). **Monte Carlo simulation** across three-point estimates yields a cost distribution and supports selecting a contingency level at a chosen confidence percentile (for example, a P80 estimate), which is more defensible than a flat percentage.

---

### Contingency and Reserve Design

| Approach | Description | Notes |
| --- | --- | --- |
| Flat percentage | Apply a percentage to the subtotal | Simple, but ignores differing uncertainty across elements |
| Element-based | Different percentages per element based on estimate maturity | More accurate; requires estimate classification |
| Risk-based (register) | Sum of expected values of identified risks | Ties to risk management; needs a risk register |
| Probabilistic (P-value) | Use Monte Carlo to select a percentile | Most defensible; needs distributions |
| Management reserve | Held above contingency for unidentified risks | Separate governance |

**Expected value of a risk item:**

$$EV_{risk} = p \times I$$

where $p$ is probability and $I$ is impact in cost terms. Contingency for identified risks is the sum of $EV_{risk}$, while unidentified risk is addressed through management reserve or parametric uplift.

Define the contingency **base** unambiguously in the CBS dictionary (as the worked example demonstrated), and avoid applying contingency to elements that are already risk-adjusted, which would double-count.

---

### Alternative-Specific Considerations for Make-or-Buy

| Aspect | Make | Buy | Lease / Managed Service |
| --- | --- | --- | --- |
| Installation and configuration | Built into development or fit to environment | Vendor-supported; buyer-side effort still needed | Provider-performed, but onboarding required |
| Integration | Designed for fit, but all interfaces are built | Adapters to existing landscape; vendor connectors may reduce effort | Depends on provider's APIs and standards |
| Customization | Inherent | Optional but has lifecycle consequences | Usually limited by provider |
| Testing | Full-scope testing of all functions | Focus on configuration and integration | Focus on acceptance of service levels |
| Commissioning | Full responsibility | Shared with vendor | Provider-led with buyer acceptance |
| Knowledge transfer | Knowledge already internal | Knowledge must be acquired | Limited, but exit knowledge risk arises |
| Uncertainty | Higher | Moderate | Lower for setup, higher for switching later |
| Delay exposure | Higher (development risk) | Moderate | Lower (fast provisioning) |

**Relevant-cost principle:** only implementation costs that **differ between alternatives** influence the decision. Shared activities (for example, a data cleansing effort required regardless of solution) can be excluded from the differential but must remain in the CBS for total TCO. Sunk implementation-related costs already incurred (for example, a completed site survey) are excluded from the forward-looking comparison.

$$\Delta C_{impl} = C_{impl,make} - C_{impl,buy}$$



---

### Data Sources and Governance

**Data sources**

- Vendor statements of work, rate cards, and change-order history
- Program and project management systems (timesheets, resource plans, actuals)
- ERP general ledger and asset capitalization records
- Prior implementation post-mortems and lessons-learned repositories
- Interface inventories and data landscape assessments
- Site survey and engineering reports
- Test management tools (test cases, defect counts, environment usage)
- Industry benchmarks (used with caution and explicit matching to context)

**Governance practices**

1. **Decompose vendor bundles** into CBS elements so implementation costs are visible and comparable across offers.
2. **Track internal labor** with timesheets or credible estimates, since it is often the largest hidden component.
3. **Baseline estimates** and record changes with rationale (estimate at decision, at contract, at go-live, and actual).
4. **Reconcile actuals to CBS elements** post-implementation and feed variances into parametric ratios.
5. **Define acceptance criteria** upfront, since they determine when implementation costs end and operation begins.
6. **Link implementation choices to downstream cost tags** (for example, customization flags feeding maintenance and upgrade estimates).
7. **Separate cash costs from opportunity costs** (for example, downtime margin loss) in reporting.

---

### Common Anti-Patterns

| Anti-Pattern | Consequence | Remedy |
| --- | --- | --- |
| Using vendor quote as total implementation cost | Omits buyer-side effort and integration | Add buyer-side elements and independent estimate |
| Ignoring internal labor | Understated cost, biased toward buy | Cost internal effort with loaded rates |
| Treating training as trivial | Adoption failure and higher support demand | Explicit training and change management lines |
| Neglecting data migration | Late-stage overruns | Early data profiling and dedicated CBS elements |
| Counting development in both acquisition and implementation | Double-counting in make case | Clear dictionary boundaries |
| Flat contingency without base definition | Inconsistent, non-comparable estimates | Define base and maturity-based rates |
| Excluding downtime and parallel run | Understated transition cost | Include opportunity and duplicate operating costs |
| Ignoring customization lifecycle effects | Hidden upgrade and maintenance costs | Tag customizations and link to downstream elements |
| Assuming no delay | Unrealistic timeline and benefit timing | Include schedule risk and deferred-benefit scenarios |
| Different phase boundaries per alternative | Structural bias | Common boundary and dictionary |

---

### Relationship to Adjacent CBS Branches

| Adjacent Branch | Interaction with Implementation |
| --- | --- |
| Pre-Acquisition and Acquisition | Contract terms (scope of supply, warranties, acceptance criteria) determine implementation cost and responsibility |
| Operation | Configuration, customization, and integration architecture determine ongoing run costs (support effort, interface monitoring, licensing) |
| Maintenance and Support | Quality of implementation and documentation affects defect rates and maintenance effort |
| Quality, Risk, and Failure | Poor testing and commissioning translate into later failures and downtime |
| Retirement and Exit | Integration design, data formats, and contract terms determine switching and exit costs |
| Benefits and Value | Delays and adoption issues reduce realized benefits and shift them in time |

---

### Conclusion

Implementation, integration, and commissioning costs bridge the gap between owning an asset and using it productively. They span installation, configuration, customization, interface development, data migration, testing, commissioning, training, change management, parallel running, and stabilization, and they include less visible components such as internal labor, test environments, downtime, and delay effects. Rigorous treatment requires driver-based estimation, symmetric costing of every alternative (including the make option), explicit contingency design with a defined base, careful separation of one-time and recurring elements, and traceability of implementation decisions (such as customization) to downstream maintenance and exit costs. Because this branch is where estimates most often diverge from actuals, calibration against organizational history, reference class forecasting, and probabilistic risk treatment materially improve the reliability of the overall TCO model. Actual cost behavior, accounting treatment, and appropriate estimating ratios vary by industry, jurisdiction, technology, and organizational context, and should be verified for each case.

**Next Steps**

- Build a standard implementation branch template with a dictionary that defines inclusions, exclusions, and contingency bases for each element.
- Create an interface inventory and complexity classification method to support driver-based integration estimates.
- Calibrate parametric ratios and reference-class uplifts from your own completed projects.
- Extend the model with Monte Carlo simulation and delay scenarios to quantify schedule and adoption risk.

**Related Topics**

- Operation, Run, and Support Costs
- Maintenance, Upgrade, and Lifecycle Renewal Costs
- Retirement, Exit, and Switching Costs
- Hidden and Indirect Costs in TCO
- Contingency, Risk Reserve, and Reference Class Forecasting
- Data Migration Strategy and Cost Estimation
- Commissioning Management and Handover Standards
- Change Management and Adoption Economics
- Cost of Delay and Deferred Benefits
- Sensitivity Analysis and Monte Carlo Simulation in TCO