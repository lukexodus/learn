## Project Management and Cost Estimation for Tooling Projects


### Scope and Definitions

A **tooling project** in robotics and automation is a bounded effort to specify, design, procure, build, integrate, validate, and hand over one or more end-effectors (grippers, vacuum tools, process tools, tool changers, and supporting structures) for a robot application. The tool is mounted at the robot's mechanical interface, commonly standardized by ISO 9409-1.

**Project management** is the discipline of planning, organizing, executing, and controlling the work so that scope, schedule, cost, quality, and risk targets are met. **Cost estimation** is the quantitative prediction of the resources, mostly engineering hours, purchased components, fabrication, and testing, required to complete the work, together with the uncertainty of that prediction.

End-of-arm tooling (EOAT) projects have characteristics that shape how they are managed:

- **Short and iterative:** durations are often weeks to a few months, with prototype-test-revise loops.
- **On the critical path of cell commissioning:** the tool is usually needed before the robot cell can be validated with real parts.
- **Part-dependent:** performance depends on part geometry, surface, and variation, which are often not fully known at kickoff.
- **Mixed content:** bought catalog components, in-house or outsourced custom parts, software and I/O integration, and safety documentation.
- **Interface-heavy:** the tool touches the robot, the controller, the utilities, the part, and the fixtures, so interface changes ripple through the schedule.

**Key Points**

- A tooling project is defined by a **requirements baseline**, a **work breakdown structure (WBS)**, a **schedule**, a **budget with contingency**, and a **risk register**.
- Estimates should be expressed as **ranges with stated confidence**, and refined as the design matures.
- The largest cost and schedule drivers are typically **design iterations, lead times of bought and machined parts, and late changes to part or process data**.
- Estimating from **historical data** of comparable tools is more reliable than estimating from scratch.
- **Change control** and **configuration control** protect the baseline from scope creep.
- All numeric values, rates, durations, and percentages in this material are illustrative. Real values vary by organization, region, supplier, and project, and must be replaced with actual quotes, internal rates, and historical data.

### Project Lifecycle and Phases

```mermaid
flowchart LR
    A["Initiation: need, feasibility, business case"] --> B["Requirements and specification"]
    B --> C["Concept design and sourcing decisions"]
    C --> D["Detailed design, simulation, and procurement"]
    D --> E["Build, assemble, and bench test"]
    E --> F["Cell integration and commissioning"]
    F --> G["Validation and acceptance"]
    G --> H["Handover and training"]
    H --> I["Support, spares, and lessons learned"]
    G -- "Fails acceptance" --> D
    E -- "Fails bench test" --> C
```

| Phase | Main activities | Typical deliverables | Gate question |
| --- | --- | --- | --- |
| Initiation | Define the need, assess feasibility, estimate order of magnitude cost | Charter, preliminary budget range | Is the project worth pursuing? |
| Requirements | Capture part, process, robot, cell, environment, and safety data | Requirements specification, knock-out criteria | Are requirements complete and agreed? |
| Concept | Generate and compare concepts, decide make or buy, run first load and force checks | Concept report, weighted decision matrix, updated estimate | Is the concept feasible within cost and schedule? |
| Detailed design | CAD, FEA, kinematic and collision simulation, schematics, BOM, orders for long-lead items | Drawings, BOM, schematics, purchase orders | Is the design verified and releasable? |
| Build and bench test | Fabrication, assembly, wiring, pneumatic and electrical checks, force and function tests | Assembled tool, test records | Does the tool meet bench acceptance criteria? |
| Integration and commissioning | Mounting on the robot, TCP and payload setup, I/O mapping, program tuning | Commissioned tool, calibration records | Does the tool work in the cell with real parts? |
| Validation | Cycle runs, capability studies, safety function tests | Validation report | Does the tool pass acceptance criteria? |
| Handover | Documentation, training, spares | Manuals, spares list, maintenance plan | Is the customer or operations team ready to take over? |

Gate reviews decide whether to continue, revise, or stop. Each gate should have defined entry criteria, evidence required, and named decision makers.

### Requirements Baseline and Scope Control

A requirements baseline is the foundation for both estimate and schedule. Capture:

- **Part family:** CAD models, mass, material, tolerances, surface condition, variants, and expected variation.
- **Process:** operation sequence, forces, cycle time target, and throughput.
- **Robot and cell:** robot model, load diagram limits, flange standard, mounting orientation, reach and clearance envelope, and available utilities (pressure, voltage, fieldbus).
- **Environment:** temperature, dust, coolant, chips, washdown, cleanroom or explosive atmosphere requirements.
- **Safety and compliance:** applicable standards and fail-safe behavior requirements.
- **Lifecycle:** target cycle life, maintenance interval, and changeover frequency.
- **Acceptance criteria:** measurable pass or fail tests, such as a defined number of consecutive error-free cycles, TCP repeatability, and drop test under loss of pressure.

**Scope control practices**

- Separate **mandatory** requirements from **desired** features.
- Record **assumptions** explicitly (for example, "part mass will not exceed 1.2 kg").
- Use a **change request process**: each change is described, assessed for cost, schedule, and risk impact, and approved or rejected before work begins.
- Freeze part and process data at defined gates. Late part changes are among the most common causes of tooling rework.

### Work Breakdown Structure

A WBS decomposes the project into manageable work packages that can be estimated, assigned, and tracked. A WBS for a typical custom EOAT project:

| WBS | Work package | Example content |
| --- | --- | --- |
| 1.0 | Project management | Planning, reporting, meetings, change control |
| 2.0 | Requirements and specification | Part and process data collection, requirements review |
| 3.0 | Concept design | Concept sketches, weighted decision matrix, make-or-buy analysis |
| 4.0 | Detailed design | Mechanical CAD, FEA, pneumatic and electrical schematics, BOM, drawings |
| 5.0 | Simulation and analysis | Kinematic and collision checks, load diagram check, cycle-time estimate |
| 6.0 | Procurement | RFQs, vendor selection, purchase orders, expediting, incoming inspection |
| 7.0 | Fabrication | Machined parts, 3D-printed parts, sheet metal, outsourced work |
| 8.0 | Assembly and wiring | Mechanical assembly, tubing, wiring, connectors, labeling |
| 9.0 | Bench testing | Leak test, force test, function test, cycle test |
| 10.0 | Integration and commissioning | Mounting, TCP calibration, I/O mapping, robot program adaptation |
| 11.0 | Validation and acceptance | Cycle runs, capability study, safety function tests, acceptance report |
| 12.0 | Documentation and handover | Manuals, drawings, spares list, training |
| 13.0 | Contingency and risk reserve | Management reserve for identified and unidentified risks |

Estimate and assign each work package with a responsible owner, an effort estimate, a duration, and a defined output.

### Schedule Planning

#### Task dependencies and critical path

Tooling schedules are dominated by **dependency chains**: design release gates procurement and fabrication, which gate assembly, which gates bench test, which gates commissioning. The **critical path** is the longest chain of dependent tasks and determines the minimum project duration. For each task $i$ with duration $d_i$, the earliest start and finish times are:

$$ES_i = \max_{p \in \text{pred}(i)} EF_p, \qquad EF_i = ES_i + d_i$$

and the latest start and finish times, computed backward from the project end, give the **float** (slack):

$$\text{Float}_i = LS_i - ES_i = LF_i - EF_i$$

Tasks with zero float are on the critical path. Any delay on them delays the project.

**Example: Critical Path for a Pick-and-Place Gripper Project**

*Illustrative tasks (durations in working days):*

| Task | Description | Duration | Predecessors |
| --- | --- | --- | --- |
| A | Requirements and part data | 5 | none |
| B | Concept design and decision | 5 | A |
| C | Detailed mechanical design | 10 | B |
| D | Electrical and pneumatic design | 6 | B |
| E | Order catalog components (lead time) | 15 | C |
| F | Fabricate custom parts | 8 | C |
| G | Assemble and wire | 4 | D, E, F |
| H | Bench test | 3 | G |
| I | Integrate and commission | 5 | H |
| J | Validation and handover | 5 | I |

*Forward pass:*

- A: ES 0, EF 5
- B: ES 5, EF 10
- C: ES 10, EF 20
- D: ES 10, EF 16
- E: ES 20, EF 35
- F: ES 20, EF 28
- G: ES = max(16, 35, 28) = 35, EF 39
- H: ES 39, EF 42
- I: ES 42, EF 47
- J: ES 47, EF 52

*Result:* project duration is 52 working days. The critical path is A, B, C, E, G, H, I, J. Task F has 7 days of float (it could finish at day 35 without delaying G), and task D has 19 days of float.

**Output**

- The **component lead time** (task E) drives the schedule, not the fabrication of custom parts.
- Management attention should go to ordering long-lead items as soon as the design allows, and to splitting work so that orders can be placed early (for example, releasing the catalog component list before the full design is finished).
- Shortening task F would not shorten the project, while expediting task E or choosing a component with a shorter lead time would.

#### Schedule compression techniques

- **Fast-tracking:** perform tasks in parallel that were planned in sequence (for example, start electrical design before mechanical design is fully released), accepting rework risk.
- **Crashing:** add resources to critical tasks, at added cost and with diminishing returns.
- **Early procurement:** order long-lead items against a preliminary design, with an agreed risk of change.
- **Prototype with additive manufacturing:** shorten iteration loops for fingers, covers, and brackets.
- **Standard interfaces and libraries:** reuse proven finger interfaces, bracket patterns, and wiring layouts.

#### Estimating duration under uncertainty

For tasks with uncertain duration, the **three-point (PERT) estimate** uses optimistic $O$, most likely $M$, and pessimistic $P$ values:

$$E = \frac{O + 4M + P}{6}, \qquad \sigma = \frac{P - O}{6}$$

For a chain of independent tasks, the expected duration is the sum of $E_i$ and the variance is the sum of $\sigma_i^2$:

$$E_{path} = \sum_i E_i, \qquad \sigma_{path} = \sqrt{\sum_i \sigma_i^2}$$

[Inference: the independence assumption and the beta-distribution basis of PERT are simplifications. In tooling projects, tasks are often correlated (for example, a late part change affects several tasks), so the real spread is likely wider than the formula suggests.]

### Cost Estimation Methods

| Method | Description | Typical accuracy stage | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Analogous (top-down) | Scale the cost of a similar completed tool by size or complexity | Initiation, early concept | Fast; needs little detail | Accuracy depends on how similar the reference is |
| Parametric | Use a relationship between cost and a driver (for example, cost per kilogram of tool mass, per gripper station, per axis) | Concept | Fast; repeatable; calibrated by history | Needs calibrated data; weak for novel designs |
| Bottom-up (detailed) | Estimate each work package and BOM item, then sum | Detailed design | Highest accuracy; traceable | Requires design detail; takes effort |
| Three-point | Optimistic, likely, and pessimistic estimates per item | Any | Captures uncertainty | Estimates of ranges are still subjective |
| Vendor quotation | Firm or budgetary quotes for bought items and outsourced work | Concept onward | Real market prices | Quotes can expire or change |
| Expert judgment | Experienced staff estimate effort | Early stages | Fast | Subject to bias; document the basis |
| Monte Carlo simulation | Sample from distributions of each cost item to produce a total cost distribution | Concept onward | Gives a probability distribution of total cost | Needs distribution inputs; results depend on assumptions |

#### Estimate classes and accuracy ranges

Cost estimate maturity is commonly described in classes, such as those used in cost engineering practice. The accuracy ranges shown are indicative and vary by industry and organization:

| Estimate class | Project definition level | Typical purpose | Indicative accuracy range |
| --- | --- | --- | --- |
| Class 5 | Very low (concept screening) | Feasibility, budget approval | about −30% to +50% |
| Class 4 | Low | Concept study | about −20% to +30% |
| Class 3 | Moderate | Budget authorization | about −15% to +20% |
| Class 2 | High | Control estimate | about −10% to +15% |
| Class 1 | Very high | Final check estimate or bid | about −5% to +10% |

[Unverified: ranges are generalized from common cost engineering guidance (such as AACE International recommended practices) and differ by industry. Confirm the ranges applicable to your organization.]

### Cost Breakdown for Tooling Projects

A tooling project cost combines several categories:

$$C_{project} = C_{eng} + C_{mat} + C_{fab} + C_{asm} + C_{test} + C_{int} + C_{pm} + C_{doc} + C_{cont}$$

where:

- $C_{eng}$ = engineering (concept, design, simulation, drawings, schematics)
- $C_{mat}$ = purchased materials and components (grippers, valves, sensors, changers, raw stock)
- $C_{fab}$ = fabrication (machining, additive manufacturing, welding, outsourced work)
- $C_{asm}$ = assembly and wiring
- $C_{test}$ = bench testing and validation
- $C_{int}$ = integration and commissioning (robot programming, I/O mapping, on-site work, travel)
- $C_{pm}$ = project management and quality
- $C_{doc}$ = documentation, training, and handover
- $C_{cont}$ = contingency and risk reserve

#### Labor cost

$$C_{labor} = \sum_k h_k \, c_k$$

with $h_k$ the estimated hours for activity $k$ and $c_k$ the **fully loaded hourly rate** (wage plus overhead, benefits, and facility costs). Use the organization's actual loaded rates.

To include expected redesign effort:

$$C_{eng}^{expected} = C_{eng}^{first} \,(1 + \rho \, n_{iter})$$

where $\rho$ is the fraction of first-pass design effort repeated in each iteration and $n_{iter}$ is the expected number of iterations. Calibrate $\rho$ and $n_{iter}$ with past projects.

#### Material and component cost

$$C_{mat} = \sum_i q_i \, p_i \,(1 + s_i)$$

where $q_i$ is the quantity of item $i$, $p_i$ its unit price (from a quote or catalog), and $s_i$ an allowance for scrap, spares, freight, duties, and incoming inspection.

#### Fabrication cost

For machined parts, a first-pass estimate is:

$$C_{fab,part} = \frac{t_{setup}}{n}\,c_{mach} + t_{cycle}\,c_{mach} + C_{stock} + C_{finish}$$

where $t_{setup}$ is setup time, $n$ the batch size, $t_{cycle}$ the machining time per part, $c_{mach}$ the machine-hour rate, $C_{stock}$ the stock cost, and $C_{finish}$ the cost of finishing such as anodizing or heat treatment. For one-off tooling parts, setup time often dominates, so small batches carry a high unit cost. For outsourced work, use supplier quotes instead.

#### Learning curve for repeated tools

When several identical tools are built, labor hours per unit decline with repetition. A common model is Wright's learning curve, where the time for the $n$-th unit is:

$$T_n = T_1 \, n^{b}, \qquad b = \frac{\ln(\text{learning rate})}{\ln 2}$$

For an 85% learning rate, $b = \ln(0.85)/\ln(2) \approx -0.234$. The cumulative effort for $N$ units can then be summed over $T_n$. [Inference: learning rates for tooling assembly are highly dependent on design stability and team continuity; calibrate against your own history.]

#### Contingency and management reserve

**Contingency** covers identified and estimated uncertainty within the scope baseline. **Management reserve** covers unknown unknowns and is controlled at a higher authority level. A contingency can be set as a percentage of the base estimate according to the maturity class, or derived from a risk-based method:

$$C_{cont} = \sum_m p_m \, I_m$$

where $p_m$ is the probability of risk event $m$ and $I_m$ its cost impact. Alternatively, apply a confidence-based approach: run a Monte Carlo simulation and select the contingency as the difference between the base estimate and a chosen percentile (for example the 80th) of the total cost distribution.

**Example: Bottom-Up Estimate for a Custom Gripper Tool**

*Context (illustrative values only):* a hybrid tool with a purchased electric gripper and vacuum module, a purchased tool changer, and custom frame and fingers. Loaded labor rate for engineering: USD 85/h; technician: USD 60/h; machine shop outsourced.

| Item | Basis | Cost (USD) |
| --- | --- | --- |
| Concept and requirements | 24 h × 85 | 2,040 |
| Detailed design (CAD, drawings) | 60 h × 85 | 5,100 |
| FEA and simulation | 16 h × 85 | 1,360 |
| Electrical and pneumatic design | 20 h × 85 | 1,700 |
| Purchased gripper | Quote | 2,400 |
| Purchased vacuum module and valves | Quote | 1,100 |
| Purchased tool changer (tool plate) | Quote | 1,250 |
| Sensors, cables, connectors, fittings | Quotes and catalog | 900 |
| Machined frame and fingers (outsourced) | Quote | 2,800 |
| 3D-printed prototype fingers | 3 iterations, material and time | 450 |
| Assembly and wiring | 24 h × 60 | 1,440 |
| Bench testing | 16 h × 60 | 960 |
| Integration and commissioning | 32 h × 85 | 2,720 |
| Documentation and handover | 14 h × 85 | 1,190 |
| Project management | 12 h × 85 | 1,020 |
| **Base estimate** |  | **25,430** |

*Material allowance (scrap, freight, spares):* apply 8% to purchased items and outsourced parts. The relevant base is $2{,}400 + 1{,}100 + 1{,}250 + 900 + 2{,}800 = 8{,}450$, so the allowance is $0.08 \times 8{,}450 = 676$ USD.

*Risk-based contingency (expected values):*

| Risk | Probability | Impact (USD) | Expected value (USD) |
| --- | --- | --- | --- |
| Fingers need one redesign after real-part testing | 0.40 | 2,500 | 1,000 |
| Gripper force insufficient at actual finger length, requires larger model | 0.15 | 1,800 | 270 |
| Part design change after freeze | 0.25 | 3,000 | 750 |
| Late delivery of changer causes expedite fee | 0.20 | 600 | 120 |
| **Total expected contingency** |  |  | **2,140** |

*Total estimate:*

$$C_{project} = 25{,}430 + 676 + 2{,}140 = 28{,}246 \text{ USD}$$

**Output**

- Base estimate: USD 25,430; with material allowance and risk-based contingency: about USD 28,250.
- Contingency is about 8.4% of the base estimate (2,140 / 25,430), which is within the range often used for a concept-to-design stage estimate but should be tied to the maturity class of the estimate.
- The estimate should be presented as a range (for example, USD 24,000 to USD 33,000 at a moderate maturity class) rather than a single figure. Replace all inputs with actual data.

### Monte Carlo Cost Simulation

Monte Carlo simulation samples each uncertain cost item from a distribution and sums the samples over many trials to produce a distribution of total project cost. The percentile of that distribution chosen as the budget reflects the confidence level desired.

**Example: Python Sketch of Three-Point Cost Simulation**

This illustrative script samples triangular distributions for each cost item. It is a decision-support sketch and not a validated costing tool. Real projects should model correlations between items and calibrate inputs from history.

```python
import numpy as np

rng = np.random.default_rng(42)

# (low, most likely, high) in USD for each cost item (illustrative values)
items = {
    "engineering":        (8_500, 10_200, 14_500),
    "purchased_parts":    (5_400,  6_650,  8_000),
    "fabrication":        (2_300,  3_250,  4_800),
    "assembly_test":      (2_000,  2_400,  3_200),
    "integration":        (2_200,  2_720,  4_000),
    "pm_documentation":   (1_800,  2_210,  2_900),
}

n_trials = 20_000
total = np.zeros(n_trials)
for low, mode, high in items.values():
    total += rng.triangular(low, mode, high, size=n_trials)

base_likely = sum(mode for _, mode, _ in items.values())
p50, p80, p90 = np.percentile(total, [50, 80, 90])

print(f"Sum of most-likely values: {base_likely:,.0f}")
print(f"P50: {p50:,.0f}   P80: {p80:,.0f}   P90: {p90:,.0f}")
print(f"Contingency to reach P80 over the most-likely sum: {p80 - base_likely:,.0f}")
```

The triangular distribution is skewed to the right when the high value is farther from the mode than the low value, so the P50 and P80 values typically exceed the sum of most-likely values. The script treats items as independent; if risks are correlated (for example, a part change affecting engineering, fabrication, and integration together), independent sampling understates the spread.

### Risk Management

A **risk register** lists identified risks with probability, impact, owner, mitigation, and trigger. Review it at each gate.

| Risk | Likely cause | Mitigation |
| --- | --- | --- |
| Incomplete or changing part data | Late design changes by the product team | Freeze at defined gates; change control; design tool with adjustable fingers |
| Performance shortfall (grip force, cycle time) | Optimistic catalog values, long fingers, real part variation | Size with margin and vendor derating; prototype and test with real parts early |
| Long lead times | Supply constraints, custom parts | Order long-lead items early; alternate vendors; stock common items |
| Interface mismatch | Wrong flange, thread standard, sensor type, or protocol | Interface checklist; review of device description files and connector pinouts before ordering |
| Robot payload or moment overload | Mass growth during design | Mass and COG budget tracked from concept; check the robot's load diagram at each gate |
| Integration delays | Cell not ready, program changes, I/O issues | Early joint review with cell team; offline simulation; bench test with a controller |
| Resource conflicts | Shared engineers and shop capacity | Resource-loaded schedule; reserve capacity; outsourcing options |
| Safety and compliance gaps | Late recognition of requirements | Early risk assessment; involve a safety professional; test fail-safe behavior |
| Supplier failure or quality issues | Single-source dependency | Qualify second sources; incoming inspection |
| Knowledge loss | Staff turnover, poor documentation | Controlled documentation; design reviews; handover plan |

**Risk scoring**

A simple risk score is $R = p \times I$ with probability and impact on defined scales. Rank risks and focus mitigation on the highest scores. Risk responses include **avoid** (change the plan), **mitigate** (reduce probability or impact), **transfer** (contract or insurance), and **accept** (with contingency).

### Resource and Team Planning

A tooling project team commonly includes:

- **Project lead or engineer:** owns scope, schedule, cost, and communication.
- **Mechanical designer:** concept and detailed design, simulation, drawings.
- **Controls or electrical engineer:** schematics, I/O, communication, safety circuits.
- **Robot programmer or integrator:** tool frames, payload settings, program adaptation, commissioning.
- **Manufacturing or procurement specialist:** quotes, orders, expediting, quality of incoming parts.
- **Technician:** assembly, wiring, bench tests.
- **Safety professional:** risk assessment and conformity input.
- **Customer or process owner:** requirements, part data, acceptance.

A **responsibility assignment matrix (RACI)** clarifies who is Responsible, Accountable, Consulted, and Informed for each work package. Resource loading shows whether the plan overloads individuals, and levels the schedule accordingly.

### Procurement Planning

Procurement is on the critical path in many tooling projects:

- Prepare an early **long-lead item list**, such as tool changers, electric grippers, force-torque sensors, and special cups or pads.
- Use **blanket orders or framework agreements** for commonly used components to shorten lead times.
- Evaluate vendors on technical fit, support, lead time, and TCO, with a second source for critical items.
- Define **incoming inspection** for critical dimensions and function.
- Track **order status and expected delivery** in the schedule, and use expediting where justified.

### Tracking and Control

#### Earned Value Management

Earned value management (EVM) integrates scope, schedule, and cost. With planned value $PV$, earned value $EV$ (budgeted cost of work performed), and actual cost $AC$:

$$SV = EV - PV, \qquad CV = EV - AC$$



$$SPI = \frac{EV}{PV}, \qquad CPI = \frac{EV}{AC}$$

A $CPI$ below 1 indicates cost overrun; an $SPI$ below 1 indicates schedule delay. A common forecast of cost at completion with budget at completion $BAC$, assuming current cost performance continues, is:

$$EAC = \frac{BAC}{CPI}$$

and the estimate to complete is $ETC = EAC - AC$.

**Example: EVM Status Check**

*Illustrative:* $BAC = 28{,}000$ USD. At the status date, the planned value is $PV = 14{,}000$, the earned value is $EV = 11{,}200$ (work completed measured against budget), and the actual cost is $AC = 13{,}300$.

$$SPI = \frac{11{,}200}{14{,}000} = 0.80, \qquad CPI = \frac{11{,}200}{13{,}300} \approx 0.84$$



$$EAC = \frac{28{,}000}{0.842} \approx 33{,}250 \text{ USD}$$



$$ETC = 33{,}250 - 13{,}300 = 19{,}950 \text{ USD}$$

**Output**

- The project is behind schedule (SPI 0.80) and over cost (CPI about 0.84).
- If current efficiency continues, the final cost forecast is about USD 33,250, roughly 19% above the budget. The corrective action options are to recover efficiency, reduce scope, or draw on reserve with approval.
- EAC based on $BAC/CPI$ is one of several forecasting formulas. The method that fits depends on whether past variances are expected to continue or were one-time events.

#### Practical tracking in small tooling projects

Full EVM can be heavy for a small tooling project. A lighter approach is often sufficient:

- Weekly progress review of work package completion percentages against the schedule.
- Hours booked versus estimate per work package.
- Committed cost (purchase orders) versus budget.
- A visible risk register and change log.
- A milestone chart with gate decisions.

#### Change control

```mermaid
flowchart TD
    A["Change request raised: part, process, or scope change"] --> B["Describe change and affected work packages"]
    B --> C["Assess impact on cost, schedule, risk, and performance"]
    C --> D{"Within delegated authority and contingency?"}
    D -- "Yes" --> E["Approve by project lead"]
    D -- "No" --> F["Escalate to sponsor or change board"]
    F --> G{"Approved?"}
    G -- "Yes" --> H["Update baseline: scope, schedule, budget, requirements"]
    G -- "No" --> I["Reject and record rationale"]
    E --> H
    H --> J["Communicate and implement change"]
```

### Quality Management and Verification

Quality planning integrates verification and validation into the schedule and cost:

- **Design reviews:** concept, detailed, and pre-release reviews with defined checklists (load diagram, grip force, interface compatibility, safety).
- **Verification:** FEA, simulation, calculations, and bench tests checking that the design meets the specification.
- **Validation:** testing in the actual cell with real parts, confirming that the tool meets the user need.
- **Acceptance testing:** defined, measurable criteria agreed in advance, such as consecutive error-free cycles, TCP repeatability, and fail-safe behavior on loss of power or air.
- **Configuration control:** a controlled BOM and revision history so that the delivered tool matches the documentation.
- **Cost of quality:** include rework and testing time explicitly in the estimate rather than hoping they will not be needed.

### Commissioning, Handover, and Lifecycle Cost

**Handover package:** assembly drawings, BOM, schematics, I/O list, configuration files, calibration records (TCP, mass, and center of gravity), test reports, manuals, maintenance plan, and spare parts list.

**Training:** operators and maintenance staff require training on changeover, inspection, wear part replacement, and fault recovery.

**Lifecycle cost.** The project cost is only part of the total cost of ownership for the tool. Over a planning horizon of $N$ years with discount rate $r$:

$$TCO = C_{project} + \sum_{t=1}^{N} \frac{C_{mnt,t} + C_{con,t} + C_{dt,t}}{(1+r)^t} + C_{risk} - V_{res}$$

where $C_{mnt}$ is maintenance, $C_{con}$ consumables and spares, $C_{dt}$ the cost of tool-related downtime, $C_{risk}$ risk-adjusted cost, and $V_{res}$ residual value. A lower project cost achieved by cutting documentation, testing, or spares planning can raise lifecycle cost.

**Lessons learned.** At project close, record actual hours and costs per work package against the estimate, the realized duration, the number of design iterations, causes of overruns, and risks that occurred. Feed these data into the organization's parametric models and learning-curve assumptions. Historical data improves future estimates more than any other single practice.

### Economic Justification

Tooling projects are often justified by throughput, quality, or labor savings. Common metrics:

**Simple payback period:**

$$t_{pb} = \frac{C_{project}}{\Delta B_{annual}}$$

where $\Delta B_{annual}$ is the annual net benefit (savings or added margin).

**Net present value:**

$$NPV = -C_{project} + \sum_{t=1}^{N} \frac{\Delta B_t}{(1+r)^t}$$

**Example: Payback of a Double-Gripper Tooling Project**

*Illustrative:* the project costs USD 28,250 (from the estimate above). A double gripper shortens the cycle by 4.0 s on a 50 s cycle in a cell that runs 6,000 hours per year, and each part generates a contribution margin of USD 2.00 (assumed).

Parts per hour before: $3600/50 = 72$. After: $3600/46 \approx 78.26$. Gain: $\approx 6.26$ parts/h.

$$\Delta B_{annual} = 6.26 \times 6{,}000 \times 2.00 \approx 75{,}100 \text{ USD}$$



$$t_{pb} = \frac{28{,}250}{75{,}100} \approx 0.38 \text{ years} \approx 4.5 \text{ months}$$

**Output**

- Under these assumed values, the payback is under half a year.
- The result depends on whether the cell is actually constrained by cycle time (demand must absorb the added parts). If extra output cannot be sold, the benefit is lower or zero.
- Always test the sensitivity of payback to utilization, margin, and cycle-time gain.

### Common Pitfalls

| Pitfall | Consequence | Countermeasure |
| --- | --- | --- |
| Estimating from a single point value | False precision; overrun | Use ranges, three-point estimates, and a stated estimate class |
| Omitting rework iterations | Engineering cost underestimated | Include $\rho \, n_{iter}$ based on history; plan prototype loops explicitly |
| Late freeze of part and process data | Redesign and schedule slip | Define freeze gates and change control |
| Ordering long-lead items too late | Critical path delays | Release a long-lead list as soon as the concept is approved |
| Ignoring integration and commissioning effort | Budget shortfall at the end | Estimate on-site and robot programming time explicitly |
| Underestimating documentation and testing | Poor handover; failed acceptance | Include them as work packages with owners and hours |
| No contingency, or contingency hidden in individual items | Loss of transparency and control | Hold contingency as a visible, separately managed line |
| Estimating only project cost, not lifecycle cost | Cheap tool, expensive operation | Compute TCO with maintenance, spares, and downtime |
| Weak change control | Scope creep | Written change requests with impact assessment and approval |
| Not recording actuals | No data to improve estimates | Collect hours and costs per work package; run lessons-learned reviews |

### Project Management Checklist

1. Requirements baseline, acceptance criteria, and assumptions documented and agreed.
2. WBS with owners, effort, and deliverables for each work package.
3. Schedule with dependencies, critical path, and lead times of purchased and fabricated parts.
4. Estimate method and class stated, with a range and the basis of estimate.
5. Contingency and management reserve defined and separately controlled.
6. Risk register with probabilities, impacts, owners, and mitigations, reviewed at each gate.
7. Make-or-buy and vendor decisions documented with TCO and criteria.
8. Mass, center of gravity, and moment checked against the robot's load diagram at each gate.
9. Change control and configuration control processes in place.
10. Progress and cost tracked at a regular cadence, with forecast and corrective actions.
11. Verification and validation planned, with measurable acceptance tests and fail-safe checks.
12. Handover package, training, spares, and maintenance plan delivered.
13. Actuals recorded and lessons learned fed back into estimating data.

**Conclusion**

Managing a tooling project well depends on a firm requirements baseline, a work breakdown structure that exposes the real effort, and a schedule that recognizes procurement lead times and design iteration as the dominant risks. Cost estimates are most useful when expressed as ranges tied to the project's maturity, built bottom-up from labor, purchased items, fabrication, integration, and testing, and backed by an explicit contingency derived from identified risks. Tracking with simple earned value or progress metrics, enforcing change control, verifying against measurable acceptance criteria, and recording actuals for future estimating turn each project into data that improves the next one. Lifecycle cost, not just project cost, should guide decisions about what to build, buy, test, and document.

**Related Topics**

- Make versus buy decisions for end-effectors
- Vendor selection and catalog component integration
- Total cost of ownership and life-cycle costing for robotic cells
- Risk assessment and safety conformity for custom end-effectors
- Specification writing and acceptance testing for custom tooling
- Earned value management and schedule performance metrics
- Monte Carlo and probabilistic cost estimation
- Configuration management and change control for engineered systems
- Spare parts planning and maintenance strategy for EOAT
- Rapid prototyping and additive manufacturing for tooling development