## Case Studies in Industrial Humanoid Deployment


### Overview

Between 2024 and 2026, humanoid robots moved from laboratory demonstrations into a small number of named industrial sites: automotive body shops, contract-logistics warehouses, electronics and EV plants, and internal manufacturer test floors. This reference documents the most widely reported deployments, the tasks they automate, the integration and safety patterns they reveal, and the evidence quality behind each claim.

Case-study evidence in this field is unusually uneven. Most public performance figures come from the robot vendors themselves, deployments are frequently pilots rather than production, and definitions of terms like "deployed," "runtime," and "units" vary. A disciplined reading of each case is therefore part of the technical skill set.

**Key Points**

- Information here reflects public sources available as of late September 2026. The field changes quickly, so verify specifics against current primary sources.
- The best-documented industrial humanoid tasks are **structured, repetitive material-handling tasks** (tote moving, sheet-metal loading, parts sequencing) at interfaces between existing automation systems, not general-purpose assembly.
- Reported metrics almost always originate from vendors. Treat them as claims of known provenance, not independently audited benchmarks.
- Technical integration (fixtures, fleet software, safety zoning) and **labor governance** are now co-equal gates for scaling.

### Reading Case Studies Critically

#### Evidence Tiers

| Tier | Description | Example |
| --- | --- | --- |
| A: Independent or customer-confirmed operating data | Third-party audit, or customer publishes numbers | Rare in current public record |
| B: Vendor-reported operating data with a named customer site | Vendor publishes metrics from a named production site | Figure at BMW Spartanburg; Agility at GXO |
| C: Vendor-reported deliveries or orders | Units delivered or contracts signed, little task-level performance data | UBTech Walker S2 order and delivery reports |
| D: Announced plans and roadmaps | Future deployment dates, unit targets | Hyundai's 2028 Atlas plans; Schaeffler's 2030 potential |
| E: Unsourced or third-party unit-count estimates | Circulating figures not attributable to the companies | Cumulative unit or "deployed on production lines" estimates for some programs |

#### Questions to Ask of Any Deployment Claim

1. **What is the unit of measure?** "Runtime hours" may be per robot or fleet aggregate; "parts loaded" may count individual parts or cycles.
2. **Is the robot on the production critical path?** Or is it in a parallel, side-by-side, or data-collection role?
3. **What was the intervention rate?** How often did a human pause, reset, or teleoperate?
4. **What was the baseline?** Compared with a human, a fixed automation cell, or a different mobile platform?
5. **Was the deployment a pilot or a contracted commercial service?**
6. **Are safety configuration details disclosed?** Zones, fencing, monitoring, stop behavior.
7. **Were failures reported, or only successes?**

**Key Points**

- A robot "present on a factory floor" and a robot "replacing measurable labor" are different claims. Tesla's own executives have drawn that distinction publicly (see the Tesla Optimus case).
- Metrics that are defined in advance (as Figure did with cycle time, accuracy, and interventions) are more informative than post-hoc highlights.

### Landscape Snapshot (Late September 2026)

| Program | Platform | Primary Reported Task | Reported Status | Evidence Tier |
| --- | --- | --- | --- | --- |
| Figure AI at BMW Spartanburg | Figure 02, then Figure 03 | Sheet-metal loading into weld fixtures; later, logistics sequencing | 11-month deployment completed with published KPIs; Figure 03 in a follow-on role | B |
| Agility Robotics at GXO, Schaeffler, others | Digit | Tote handling between AMRs, conveyors, and floor locations | Commercial robots-as-a-service (RaaS) operation at multiple sites | B |
| Hyundai Motor Group and Boston Dynamics | Production Atlas | Parts sequencing planned first, component assembly later | Training and application center open; production deployment planned for 2028 | D (with training-site activity) |
| UBTech in Chinese auto and electronics plants | Walker S1, Walker S2 | Logistics, sorting, assembly-line assistance | Large order book and unit deliveries reported | C |
| Apptronik with Mercedes-Benz, Jabil, GXO | Apollo, Apollo 2 | Intralogistics, sorting, part transport; large-scale data collection | Pilots and data-collection programs | B/C |
| Tesla internal | Optimus | Internal learning; kitting, sorting, parts handling reported | Production ramp at Fremont announced; productive-use evidence limited | C/D/E |

### Case Study 1: Figure AI at BMW Group Plant Spartanburg

#### Context and Task

BMW announced in August 2024 that a Figure 02 humanoid had completed a several-week trial at Spartanburg, South Carolina, inserting sheet-metal parts into fixtures for chassis assembly, a task BMW described as ergonomically awkward for people. That trial led to a longer engagement, and in November 2025 Figure published results from an 11-month deployment.

The production task was **sheet-metal loading**: a robot picks sheet-metal parts from racks or bins and places them on a welding fixture. After loading, six-axis industrial robots weld the parts and feed them into the main line. The humanoid therefore acts as a flexible **loader at the interface** between a manual-style material supply and a fixed, high-precision automated weld cell.

#### Pre-Defined KPIs (as published by Figure)

| KPI | Requirement or Target |
| --- | --- |
| Cycle time | 84 seconds total, including a 37-second load phase after the weld-fixture door opens |
| Placement accuracy | Above 99% of cycles with all three sheet-metal parts correctly loaded, per shift |
| Interventions | Goal of zero human pauses or resets per shift |
| Placement tolerance | About 5 mm, achieved in a load window of roughly 2 seconds for the placement step |

#### Reported Results

- The robots ran 10-hour shifts, Monday through Friday, once full deployment on an active line began (about 10 months into the program).
- Reported totals: more than 90,000 parts loaded, more than 1,250 hours of runtime, contribution to more than 30,000 BMW X3 vehicles, and an estimated 1.2 million steps (over 200 miles).
- Figure reported above 99% placement accuracy per shift and the 84-second cycle time.

#### Technical Capabilities Highlighted

- **Precise, adaptive locomotion** for rapid foot placement near fixtures.
- **Hand-eye coordination algorithms** for placement under tight tolerance.
- **Field-calibration tools** built to keep performance consistent across robots.

#### Hardware Reliability Findings

Figure reported minimal hardware failures over the deployment and identified the **forearm** as its top hardware failure point, citing tight packaging, three degrees of freedom of wrist dexterity, and thermal constraints. Figure 02's forearm contained a microcontroller-based board that distributed communications between the main computer and the wrist actuators. For Figure 03, the wrist electronics were re-architected so that each wrist motor controller communicates directly with the main computer, removing the distribution board and dynamic cabling.

#### Follow-On Activity (Reported Secondhand)

A July 2026 review (summarized by Humanoid.guide from Technology.org) reports that Figure retired the 02 units, moved Figure 03 into a logistics sequencing task at the same BMW plant, and that BMW established a Center of Competence for Physical AI in Production and planned to extend humanoid deployment to its Leipzig plant from summer 2026. [Unverified] These follow-on details come from secondary reporting.

#### Assessment

**Strengths**

- KPIs were defined before the task and published afterward, which is unusually transparent.
- The task sits at a natural automation interface with clear pass/fail geometry (a fixture with a tolerance).
- Hardware failure analysis was published and fed back into the next design.

**Caveats**

- The data are vendor-reported. Press coverage noted that a business publication had previously accused Figure of overstating the robots' role at the plant, and Figure's founder did not give contractual specifics when asked publicly.
- The reported number of robots was small (press accounts mention two), so fleet-scale reliability is not established.
- **Metric ambiguity** is illustrated in the KPI example later in this reference: aggregate hours and parts imply an average utilization below the nominal 84-second cycle, which could reflect line waiting, changeovers, or definitions of "runtime." [Inference]
- Public material does not detail the safety configuration (zoning, monitoring, stop behavior). [Inference] Comparable humanoid pilots generally use separated or monitored zones.

### Case Study 2: Agility Robotics Digit at GXO, Schaeffler, and Others

#### Context and Task

Agility Robotics' **Digit** is a bipedal mobile manipulation robot designed around **tote handling**. The best-known site is a GXO Logistics operation at a SPANX facility in Georgia, which followed a late-2023 proof-of-concept pilot. In June 2024, GXO and Agility announced what both described as the first formal commercial humanoid deployment and the first **Robots-as-a-Service (RaaS)** humanoid deployment.

Representative tasks:

- Picking totes from autonomous mobile robots (AMRs) or cobots and placing them onto conveyors
- Stacking containers at floor locations
- Loading items onto conveyors within a live fulfillment workflow

The robot is orchestrated by Agility's cloud-based fleet software, **Arc**, and deployment was supported by a systems integrator. Digit's tote handling was also tested in collaboration with Amazon.

#### Commercial Structure

- **RaaS** shifts capital risk from the customer to the vendor and ties payment to service delivery.
- GXO's Chief Automation Officer described two evaluation criteria: first, technology maturity (learning the site's processes and moving product as the business needs), and second, economics, while noting the financial case need not be large on its own because safety benefits also matter.
- In November 2024, Schaeffler made a minority investment in Agility and signed an agreement to purchase Digit robots, describing potential deployment of a significant number of humanoids across its network of about 100 plants by 2030. [Unverified] as a realized outcome; this is a stated potential.

#### Reported Results

- Agility reported that Digit moved more than 100,000 totes in commercial operation at GXO's Flowery Branch, Georgia facility.
- A July 2026 review (via Humanoid.guide and Technology.org) reports Agility's claim of more than 65,000 operating hours across nine customer facilities, with GXO, Schaeffler, Toyota Motor Manufacturing Canada, and Mercado Libre named as commercial customers, and a Salem, Oregon factory sized for up to 10,000 Digit units per year at full output. [Unverified] Figures are company-reported and secondhand.

#### Why This Task Works

| Attribute | Why It Suits Current Humanoids |
| --- | --- |
| Standardized containers | Totes have consistent geometry and grasp points |
| Moderate payload | Within the carry range of current bipedal platforms |
| Defined handoff points | AMR-to-conveyor and conveyor-to-floor transfers have repeatable poses |
| Low precision requirement | Millimeter-scale placement is not required |
| Software integration | Fleet software plus warehouse systems can dispatch tasks |
| Tolerance for pacing | Buffers on conveyors absorb variability in robot cycle time |

#### Assessment

**Strengths**

- A multi-site, contracted commercial footprint with a clear service model.
- A task that matches humanoid strengths (moving standard containers in human-built spaces) and does not depend on high precision.

**Caveats**

- Public material does not disclose fleet size per site, intervention rates, or per-task productivity relative to human workers.
- [Inference] The task could be done by simpler wheeled or conveyor-based automation in a greenfield facility. The humanoid's advantage is **retrofit compatibility** with an existing layout, and the business case depends on how expensive layout change would otherwise be.
- Public sources reviewed do not detail Digit's safety architecture for working near people.

### Case Study 3: Hyundai Motor Group and Boston Dynamics Atlas

#### Context

Hyundai Motor Group owns Boston Dynamics and, at CES 2026, presented a production-oriented electric Atlas and a plan to deploy humanoids across its global manufacturing network, beginning at Hyundai Motor Group Metaplant America (HMGMA) near Savannah, Georgia.

#### Plan as Reported

- **Task progression**: parts sequencing (moving and positioning parts in the order needed for assembly) first, with component assembly expected by about 2030 and heavier, repetitive tasks added over time.
- **Timeline**: reports state deployment at the Georgia plant beginning in 2028. Reports on unit counts cite plans for tens of thousands of Atlas units across Hyundai and Kia plants; the timing and totals vary by source. [Unverified]
- **Supply chain**: Hyundai Mobis is reported to supply actuators.
- **AI partnerships**: reports cite a partnership with Google DeepMind for Atlas AI. Earlier, in August 2025, Boston Dynamics and Toyota Research Institute demonstrated a **Large Behavior Model** (a single learned model controlling manipulation and locomotion) on Atlas performing continuous whole-body tasks.
- **Training facility**: in September 2026, Boston Dynamics announced the Robotics Metaplant Application Center inside the HMGMA campus, a testbed where Atlas trains in real conditions, starting with logistics and parts sequencing, using teleoperation, reinforcement learning, and other methods.

#### Labor Relations as a Deployment Gate

A distinctive feature of this case is that **labor governance became an explicit part of the deployment path before deployment began**:

- Hyundai's union, representing roughly 40,000 workers in South Korea, authorized strike action in June 2026 by a large majority (reports cite 86% to 92%), adding an explicit demand that humanoid robots not enter production lines without a labor-management agreement.
- Partial strikes followed in July 2026 at the Ulsan complex, and reports cited disruption of roughly 5,000 vehicles in an early round. [Unverified] Figures come from press reports of industry estimates.
- Reporting states that Atlas had not been assigned to any Korean plant; the confirmed initial deployment is in Georgia. The union's demands also include job-security and retirement-age provisions, so the dispute is broader than robots alone.
- Hyundai's position is that workers can move into roles such as training, supervising, and maintaining robots. The union has not accepted that as sufficient protection.

#### Assessment

**Strengths**

- Vertical integration (robot maker, actuator supplier, and factory operator under one corporate group) shortens feedback loops between deployment needs and robot design.
- An on-site application center supports iterative training and testing before production entry.

**Caveats**

- Production performance data do not yet exist for the planned 2028 deployment; most claims are plans (Tier D).
- Scale plans depend on manufacturing capacity, actuator supply, and resolution of workforce agreements.
- **Comparator**: purpose-built mobile manipulators have reached much larger scale. Boston Dynamics' non-humanoid **Stretch** truck-unloading robot was reported at CES 2026 to have unloaded more than 20 million boxes globally. This illustrates that form-factor choice should follow the task (see the selection guidance below).

### Case Study 4: UBTech Walker Series in Chinese Automotive and Electronics Plants

#### Context

UBTech Robotics of Shenzhen has emphasized industrial humanoids for automotive and electronics customers. Early 2025 demonstration footage showed a fleet of Walker S1 robots at a Zeekr smart factory operating as a coordinated "swarm" using UBTech's BrainNet AI system. The Walker S2, introduced in mid-2025, added **autonomous battery swapping**: a dual-battery design lets the robot walk to a station, exchange a battery pack in roughly three minutes, and resume work.

#### Reported Commercial Traction

- Reported orders exceeding 800 million yuan (about $112 million) by mid-to-late 2025, and delivery of several hundred Walker S2 units beginning around November 2025.
- Named or reported customers include BYD, Geely and Zeekr, FAW-Volkswagen, Dongfeng, Foxconn, and Texas Instruments (for semiconductor plants, per a MERICS analysis). The MERICS commentary also reports production scaling from about 500 units the prior year toward 10,000 annually, and a target of reaching 80% of human productivity by 2027.

#### Technical Notes

- **Swarm coordination** is a multi-agent task-allocation problem: robots self-organize task assignment and can recharge one another, per UBTech's description.
- **Battery swapping** is a system-level answer to the runtime constraint of bipedal platforms, whose reported per-pack endurance is in the range of hours. It requires accurate docking, mechanical interfaces on both robot and station, and station throughput planning.
- Public specifications for Walker S2 (payload, degrees of freedom) differ between sources, so consult vendor datasheets for specifics. [Unverified]

#### Assessment

**Strengths**

- The largest reported delivery volumes and a strong customer list in high-volume manufacturing.
- Continuous-operation design through battery exchange.

**Caveats**

- Public task-level data (cycle times, accuracy, interventions, uptime) are limited, and the stated productivity target of 80% of human productivity by 2027 implies current productivity is lower than that target. [Inference]
- Orders and deliveries (Tier C) do not by themselves show that robots are performing productive work at contracted rates, and government or strategic procurement may be part of the order mix. [Inference]

### Case Study 5: Apptronik Apollo with Mercedes-Benz, Jabil, and GXO

#### Context

Apptronik's **Apollo** humanoid has been piloted in several industrial settings:

- **Mercedes-Benz**: a March 2024 partnership placed Apollo in automotive manufacturing. In early 2025 coverage, the company said the partnership was ongoing but had not moved beyond pilot stage.
- **Jabil**: a pilot in which Apollo units perform simple, repetitive intralogistics and manufacturing tasks such as sorting and transporting parts, paired with a manufacturing agreement under which Jabil could later produce Apollo units.
- **GXO**: reported as a logistics pilot.

Apptronik closed a Series A totaling over $935 million in February 2026, with backers including Google, Mercedes-Benz, and John Deere.

#### Data-Collection Strategy

In June 2026, Apptronik announced "Robot Park," where fleets of **Apollo 2** robots continuously collect real-world data across multiple company locations and customer sites to develop AI models for future humanoids in partnership with Google DeepMind.

#### Assessment

This case shows a distinct pattern: deployments are partly **data-generation infrastructure**. A robot working a pilot task also produces the training data (manipulation, failure recovery, human interaction) that improves the next model. The performance metrics reported to date are limited, and productivity claims should be treated as unproven. [Inference]

### Case Study 6: Tesla Optimus Internal Deployment

#### What Is Documented

- On Tesla's Q4 2025 earnings call (28 January 2026), Elon Musk said Optimus was not in material use in Tesla's factories and that existing units were mainly for learning rather than productive work.
- In April 2026, Tesla said Fremont Optimus production would begin in late July or August 2026, warned the initial output would be slow, and cited roughly 10,000 unique parts in the new line. Tesla ended Model S and X production at Fremont in May 2026 to convert that space.
- As of mid-July 2026, per a review summarized by Humanoid.guide, Fremont Optimus production had not started, and Tesla has not published an Optimus production count. Musk has indicated public sales were likely by the end of 2027.
- Tasks described publicly include battery cell sorting, parts handling, kitting, quality inspection, and pick-and-place, but no throughput or error-rate data have been published.

#### Unit-Count Claims

Third-party articles cite figures such as 1,000 to 1,200 units deployed, and other circulating claims cite far larger cumulative counts. The Humanoid.guide review notes that such counts do not come from the companies involved. [Unverified] All third-party unit counts should be treated as unconfirmed.

#### Lessons

- This is a clear example of an **internal learning deployment**: a manufacturer using its own plants as a proving ground.
- Supply-chain constraints (for example, rare-earth magnet supply for actuators) and dexterous-hand design maturity were cited as ramp risks in press coverage. [Unverified] as to their relative weight.

### Deployment Maturity Ladder

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 470" width="800" height="470" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Humanoid Deployment Maturity Ladder (svg_diagram)</title>
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold">Humanoid Deployment Maturity Ladder (svg_diagram)</text>
<rect x="30" y="340" width="140" height="60" fill="#f1f3f4" stroke="#5f6368" stroke-width="1.5" />
<text x="100" y="365" text-anchor="middle" font-weight="bold">1 Lab / Demo</text>
<text x="100" y="384" text-anchor="middle" font-size="11">Scripted or staged</text>
<rect x="180" y="290" width="140" height="110" fill="#e8f0fe" stroke="#1a56db" stroke-width="1.5" />
<text x="250" y="325" text-anchor="middle" font-weight="bold">2 Pilot</text>
<text x="250" y="345" text-anchor="middle" font-size="11">Single station or</text>
<text x="250" y="360" text-anchor="middle" font-size="11">data collection</text>
<rect x="330" y="240" width="140" height="160" fill="#e6f4ea" stroke="#188038" stroke-width="1.5" />
<text x="400" y="290" text-anchor="middle" font-weight="bold">3 Supervised</text>
<text x="400" y="306" text-anchor="middle" font-weight="bold">Production</text>
<text x="400" y="328" text-anchor="middle" font-size="11">Shifts on an active</text>
<text x="400" y="343" text-anchor="middle" font-size="11">line, KPIs tracked</text>
<rect x="480" y="190" width="140" height="210" fill="#fef7e0" stroke="#b06000" stroke-width="1.5" />
<text x="550" y="255" text-anchor="middle" font-weight="bold">4 Multi-Site</text>
<text x="550" y="271" text-anchor="middle" font-weight="bold">Commercial</text>
<text x="550" y="293" text-anchor="middle" font-size="11">Contracted service,</text>
<text x="550" y="308" text-anchor="middle" font-size="11">several facilities</text>
<rect x="630" y="140" width="140" height="260" fill="#fce8e6" stroke="#c5221f" stroke-width="1.5" />
<text x="700" y="225" text-anchor="middle" font-weight="bold">5 Scaled Fleet</text>
<text x="700" y="245" text-anchor="middle" font-size="11">Cost parity, audited</text>
<text x="700" y="260" text-anchor="middle" font-size="11">uptime, fleet-wide</text>
<text x="250" y="230" text-anchor="middle" font-size="11" fill="#1a56db">Optimus (internal)</text>
<text x="250" y="246" text-anchor="middle" font-size="11" fill="#1a56db">Apollo (pilots)</text>
<text x="250" y="262" text-anchor="middle" font-size="11" fill="#1a56db">Atlas (pre-2028)</text>
<text x="400" y="180" text-anchor="middle" font-size="11" fill="#188038">Figure at BMW</text>
<text x="400" y="196" text-anchor="middle" font-size="11" fill="#188038">UBTech Walker S2*</text>
<text x="550" y="130" text-anchor="middle" font-size="11" fill="#b06000">Agility Digit</text>
<text x="700" y="120" text-anchor="middle" font-size="11" fill="#c5221f">None demonstrated</text>
<text x="400" y="430" text-anchor="middle" font-size="11">Placement is an [Inference] from public, mostly vendor-reported sources (September 2026).</text>
<text x="400" y="448" text-anchor="middle" font-size="11">*UBTech evidence is primarily orders and deliveries (Tier C).</text>
</svg>

### Cross-Case Analysis

#### Task Archetypes That Are Working

| Archetype | Example Cases | Why Humanoids Fit |
| --- | --- | --- |
| **Loader at an automation interface** | Figure sheet-metal loading into weld fixtures | Bridges variable material supply to fixed automation; dexterity and reach in a human-scale workspace |
| **Container transfer between systems** | Agility tote moves between AMRs, conveyors, floor stacks | Human-designed geometry; retrofit without new conveyors |
| **Sequencing and kitting** | Atlas parts sequencing; Figure 03 logistics sequencing | Orders parts for the line; moderate precision |
| **Sorting and transport** | Apollo at Jabil; Optimus battery cell sorting (reported) | Repetitive, low-risk, forgiving of errors |
| **Data-generating pilots** | Apptronik Robot Park; Atlas application center; Optimus internal use | The deployment itself produces the training data |

**Observation**: no public case reports humanoids performing high-precision, high-force final assembly at production scale. [Inference] Planned assembly roles (such as Atlas component assembly around 2030) remain forward-looking.

#### Integration Architecture Pattern

Successful deployments treat the humanoid as a **cell or fleet asset integrated with existing systems**, not as a standalone device.

```mermaid
flowchart TD
    A[WMS / MES: Orders and Work Instructions] --> B[Fleet Management Software]
    B --> C[Humanoid Agents]
    B --> D[AMRs and Conveyors]
    C --> E[Task Execution: Pick, Carry, Place]
    E --> F[Perception and Verification]
    F --> G{Success within Tolerance?}
    G -- Yes --> H[Report Completion to WMS / MES]
    G -- No --> I[Retry Policy]
    I --> J{Retries Exhausted?}
    J -- Yes --> K[Escalate: Remote Assist or On-Site Operator]
    J -- No --> E
    K --> H
    L[Independent Safety Layer: Zones, Monitors, E-Stop] --> C
    L --> D
    C --> M[Telemetry: Interventions, Faults, Cycle Times]
    M --> N[Model and Process Improvement]
    N --> C
```

Typical integration points:

- **Task dispatch** from warehouse or manufacturing execution systems through fleet software (Agility's Arc is one example).
- **Handshake signals** with fixtures and conveyors (for example, the weld-fixture door-open event that starts the loading window in the BMW task).
- **Interoperability** with AMRs and cobots already in the facility.
- **Escalation paths** to remote or on-site human assistance.

#### Reliability Lessons

| Finding | Source Case | Implication |
| --- | --- | --- |
| Forearm and wrist assembly was the top hardware failure point | Figure at BMW | Distal joints with tight packaging, cabling, and thermal loads are the reliability-critical zone; simplify electronics and cabling |
| Field calibration tools were needed for consistent cross-robot performance | Figure at BMW | Fleet consistency requires calibration procedures, not just good individual robots |
| Runtime limits shape operating model | UBTech battery swap; Agility shift operation | Endurance drives station design, duty cycles, and fleet sizing |
| Deployments generate data that feeds next-generation design | Figure 02 to 03; Apptronik Robot Park | Treat pilots as engineering feedback loops |

#### Safety and Standards Context

Public case material seldom describes safety architecture in detail. Relevant standards and concepts include:

- **ISO 10218-1/-2** (industrial robots) and **ISO/TS 15066** (collaborative operation), which define collaborative modes including **speed and separation monitoring (SSM)**, where robot speed reduces as the separation distance to a person shrinks.
- **ISO 13482** (personal care robots) and **ANSI/A3 R15.08** (industrial mobile robots) for mobile platforms.
- **ISO 13849-1** for safety-related control performance levels and **ISO 12100** for the risk assessment process.
- Standards specifically for dynamically stable, legged humanoids are still being developed, so deployments typically rely on a per-site risk assessment. [Unverified] on the current status of specific working-group outputs.

Humanoid-specific hazards include **fall risk** (toppling onto people or equipment), dynamic limb motion, payload drops, and battery hazards. [Inference] Public pilots generally mitigate these with restricted or monitored zones, conservative payload and speed limits, and independent safety monitoring rather than unrestricted close-contact collaboration.

#### Workforce and Governance

- **Consent and bargaining**: the Hyundai dispute shows that unions may demand approval rights and job protections before deployment, converting a technical rollout into a negotiated one.
- **Role change**: manufacturers point to new roles in supervision, training, maintenance, and data collection. The union response shows that stated role transitions do not automatically satisfy workers' concerns.
- **Ergonomics as a positive case**: BMW and GXO both cited relief from awkward or repetitive tasks and safety benefits as motivations, which can align worker and management interests when introduced transparently.
- **Data governance**: training on video and operational data from workers' environments raises privacy and consent questions.

### Metrics and Economics

#### Key Performance Indicators

| KPI | Definition | Why It Matters |
| --- | --- | --- |
| Cycle time | Time to complete one task cycle | Throughput and takt fit |
| Success rate per shift | Fraction of cycles completed correctly | Quality and rework |
| Intervention rate | Human pauses, resets, or takeovers per hour or shift | Direct measure of autonomy |
| Availability | Fraction of scheduled time the robot is ready | Fleet sizing |
| Mean time between failures (MTBF) and mean time to repair (MTTR) | Reliability and maintainability | Support cost |
| Human-equivalent productivity | Robot output divided by human output on the same task | Economic comparison |
| Cost per task | All-in cost divided by completed tasks | Business case |

#### Intervention-Adjusted Availability

If interventions occur at rate $\lambda$ per hour and each takes on average $\tau$ hours to resolve, the intervention-limited availability is approximately:

$$A_{int} = \frac{1}{1 + \lambda\,\tau}$$

For $\lambda = 0.5$ interventions per hour and $\tau = 0.05$ hours (3 minutes), $A_{int} = 1/1.025 \approx 0.976$. At $\lambda = 2$ and the same $\tau$, $A_{int} \approx 0.909$, and if each intervention requires a technician arriving in 15 minutes ($\tau = 0.25$), availability falls to $1/(1+0.5) \approx 0.667$.

Combined with hardware reliability:

$$A = \frac{MTBF}{MTBF + MTTR}, \qquad A_{total} \approx A \cdot A_{int}$$

#### Labor-Equivalent Cost

With robot all-in hourly cost $C_r$ and productivity fraction $p$ relative to a human, the cost per human-equivalent hour is:

$$C_{eff} = \frac{C_r}{p}$$

A robot is economically favorable on labor cost alone when $C_{eff} < C_h$, where $C_h$ is the fully loaded human hourly cost. Simple payback on an upfront integration cost $C_{int}$, with annual net savings $S$, is:

$$T_{payback} = \frac{C_{int}}{S}$$

**Example**

The following script applies these ideas. The first block re-derives implications from Figure's published BMW numbers. The second block is a purely **hypothetical** payback calculation with made-up inputs.

```python
# Block 1: sanity-check of published deployment numbers (Figure at BMW)
cycle_s = 84            # required total cycle time (s)
parts_per_cycle = 3     # KPI: all three sheet-metal parts loaded per cycle
parts_loaded = 90_000
runtime_h = 1_250
vehicles = 30_000

nominal_cycles_per_h = 3600 / cycle_s
nominal_parts_per_h = nominal_cycles_per_h * parts_per_cycle
reported_parts_per_h = parts_loaded / runtime_h
implied_cycles = parts_loaded / parts_per_cycle
implied_runtime_s_per_cycle = runtime_h * 3600 / implied_cycles

print(f"Nominal cycles/hour: {nominal_cycles_per_h:.2f}")
print(f"Nominal parts/hour: {nominal_parts_per_h:.2f}")
print(f"Reported parts/runtime-hour: {reported_parts_per_h:.2f}")
print(f"Implied utilization vs nominal: {reported_parts_per_h / nominal_parts_per_h:.2f}")
print(f"Implied cycles: {implied_cycles:.0f}")
print(f"Implied runtime seconds per cycle: {implied_runtime_s_per_cycle:.1f}")

# Block 2: hypothetical payback (all inputs are illustrative, not sourced)
human_cost_h = 32.0        # loaded human cost per hour
robot_cost_h = 18.0        # all-in robot cost per hour (service fee + support)
productivity = 0.70        # robot output relative to a human
hours_per_year = 4000
integration_cost = 60_000

eff_cost = robot_cost_h / productivity
human_equiv_hours = hours_per_year * productivity
avoided_labor = human_equiv_hours * human_cost_h
robot_cost_year = hours_per_year * robot_cost_h
net_saving = avoided_labor - robot_cost_year
payback_years = integration_cost / net_saving

print(f"Cost per human-equivalent hour: {eff_cost:.2f}")
print(f"Annual net saving per robot: {net_saving:.2f}")
print(f"Simple payback (years): {payback_years:.2f}")
```

**Output**



```
Nominal cycles/hour: 42.86
Nominal parts/hour: 128.57
Reported parts/runtime-hour: 72.00
Implied utilization vs nominal: 0.56
Implied cycles: 30000
Implied runtime seconds per cycle: 150.0
Cost per human-equivalent hour: 25.71
Annual net saving per robot: 17600.00
Simple payback (years): 3.41
```

**Key Points**

- The implied cycle count (30,000) matches the reported vehicle count, consistent with one three-part load per vehicle. [Inference]
- The gap between an 84-second nominal cycle and roughly 150 runtime-seconds per cycle could reflect line pacing (the robot waiting for the fixture), the aggregation of hours across robots, interventions, or how "runtime" is defined. [Inference] The published data do not resolve which. This is why metric definitions must be requested alongside metric values.
- The payback example is illustrative only. Real inputs such as productivity fraction, all-in robot cost, maintenance, and supervision overhead are largely undisclosed in public cases.

### Form Factor and Task Selection Lessons

| Situation | Better Fit | Rationale |
| --- | --- | --- |
| Truck or container unloading at scale | Purpose-built mobile manipulator (for example, Stretch-class) | Optimized geometry and payload; large reported volumes |
| Fixed-station, high-precision assembly | Fixed-base cobot or industrial robot | Stiffness, repeatability, mature safety certification |
| Flat-floor tote transport in a new facility | AMR with lift or conveyor integration | Wheels are more energy-efficient than legs on flat floors |
| Retrofit into a human-built layout with mixed tasks, stairs, or varied fixtures | Humanoid (potentially) | Environmental compatibility; avoids layout change |
| Loading a fixed automation cell from bins with variable presentation | Humanoid or mobile manipulator | Bridges variable supply and fixed cell |

**Key Points**

- Humanoids compete against **cheaper specialized automation** wherever the environment can be redesigned. Their case is strongest where layout change is costly or task variety is high. [Inference]
- Wheeled, upper-body humanoids and dual-arm mobile manipulators are practical intermediate designs when stairs and rough terrain are not required. [Inference]

### AI Stack Behind Deployments

Most current programs pair a large pretrained model with fast learned control. A **vision-language-action (VLA) model** maps camera images and language instructions to robot actions, and "dual-system" designs split a slow vision-language reasoner from a fast visuomotor action policy. Figure's Helix family, NVIDIA's open GR00T models, Google DeepMind's Gemini Robotics models (reported partners of Boston Dynamics and Apptronik), and Boston Dynamics and Toyota Research Institute's Large Behavior Model all follow variants of this idea, and UBTech describes its own BrainNet and Co-Agent coordination software.

Deployment implications:

- **Data flywheels**: each site's teleoperation, interventions, and failures become training data (Robot Park and the Atlas application center are explicit examples).
- **Update management**: model updates change robot behavior, so production sites need versioning, regression testing, and rollback procedures. [Inference]
- **Safety separation**: learned components should sit above an independent, deterministic safety layer with limits on speed, force, and workspace. [Inference]

### Deployment Playbook Derived from the Cases

```mermaid
flowchart TD
    A[Screen Tasks: Structured, Repetitive, Interface-Type] --> B[Define KPIs and Metric Definitions in Advance]
    B --> C[Risk Assessment and Safety Zoning]
    C --> D[Site Survey: Floors, Fixtures, Network, Charging or Battery Swap]
    D --> E[Integrate: Fleet Software, WMS or MES Handshakes]
    E --> F[Pilot on One Station with Human Supervision]
    F --> G{KPIs Met over Multiple Shifts?}
    G -- No --> H[Diagnose: Interventions, Failures, Calibration]
    H --> F
    G -- Yes --> I[Extended Shifts on Active Line]
    I --> J[Reliability Review: Failure Points and Spares]
    J --> K[Workforce Agreement and Training]
    K --> L[Scale to Additional Stations or Sites]
    L --> M[Continuous Monitoring and Model or Hardware Updates]
```

1. **Screen for the right task**: repeatable geometry, defined handoff points, tolerance for modest cycle times.
2. **Define KPIs and their definitions before starting** (cycle time, success rate, intervention count, what counts as runtime).
3. **Perform a risk assessment** covering fall, contact, payload, and battery hazards, and design zones accordingly.
4. **Survey the site**: floor flatness, doorways, fixtures, wireless coverage, and energy strategy (charging or battery swapping).
5. **Integrate with existing systems** through standard interfaces and handshake signals, not manual triggers.
6. **Pilot with supervision**, logging every intervention and failure.
7. **Extend gradually** from short trials to full shifts on an active line.
8. **Run a reliability review** and feed findings into maintenance plans and design changes.
9. **Engage the workforce early**: training, role definitions, and where applicable, agreements with worker representatives.
10. **Scale with monitoring**: telemetry, spares, update procedures, and periodic re-validation.

### Common Failure Modes and Risks in Deployments

| Risk | Description | Mitigation |
| --- | --- | --- |
| Metric inflation or ambiguity | Loose definitions of runtime, deployment, or units | Predefine and document metric definitions; request raw logs |
| Pilot-to-production gap | Success in a controlled cell does not translate to a shift-long, line-critical role | Stage extended-duration trials on active lines |
| Distal hardware failures | Wrist, forearm, and hand failures dominate downtime | Simplify electronics and cabling; stock spares; design for swap |
| Calibration drift across a fleet | Robots behave differently | Field-calibration tools and routine verification |
| Endurance and charging bottlenecks | Downtime from charging queues | Battery swapping, opportunity charging, fleet scheduling |
| Integration brittleness | Handshake or fixture changes break the task | Version-controlled interfaces; simulation of changes before rollout |
| Safety-case gaps | Standards for legged humanoids still developing | Per-site risk assessment; conservative zoning; independent safety layer |
| Labor conflict | Approval demands and job-security disputes | Early engagement; explicit agreements; transparent role planning |
| Supply-chain constraints | Actuators, magnets, hands | Diversify suppliers; plan capacity before promising volume |
| Overreliance on teleoperation | Hidden human labor behind "autonomous" claims | Report autonomy fraction and intervention rate |

### Conclusion

The 2024 to 2026 record shows humanoid robots doing real, if narrow, industrial work: loading sheet metal into weld fixtures at BMW, moving totes commercially for logistics customers, and being delivered in volume to Chinese automotive and electronics customers, alongside pilots that mainly generate training data and large programs still in the planning stage. The strongest evidence comes from tasks at **interfaces between existing automation systems**, where the humanoid's human-scale reach and retrofit compatibility outweigh its cost and reliability disadvantages, and where success criteria are unambiguous.

Across cases, the recurring engineering lessons are to define KPIs and metric semantics up front, design for distal-joint reliability, integrate through fleet and factory software rather than one-off scripts, keep safety functions independent of learned components, and treat workforce agreement as part of the deployment critical path. Public numbers are mostly vendor-reported, unit-count claims circulate without company confirmation, and no case yet demonstrates fleet-scale operation at audited cost parity with human labor or specialized automation. Behavior and economics will vary by site, task, and vendor, so each prospective deployment should be validated with its own measured pilot.

### Related Topics

- Humanoid versus Traditional Cobot Form Factors and Task Suitability
- Robots-as-a-Service Business Models and Total Cost of Ownership Analysis
- Fleet Management Software and Warehouse or MES Integration for Mobile Robots
- Dual-System Vision-Language-Action Architectures and Deployment Update Management
- Safety Standards for Legged and Dynamically Stable Robots (ISO 10218, ISO 13482, ANSI/A3 R15.08)
- Risk Assessment under ISO 12100 for Novel Robot Morphologies
- Reliability Engineering for Humanoid Distal Joints, Wrists, and Hands
- Battery Swapping, Charging Strategy, and Duty-Cycle Planning for Bipedal Robots
- Teleoperation, Remote Assist, and Intervention-Rate Measurement
- Digital Twins and Virtual Commissioning for Humanoid Workcells
- Workforce Transition, Labor Agreements, and Change Management for Robot Deployment
- Benchmarks and Audit Methods for Industrial Robot Performance Claims
- Supply Chain Risk for Actuators, Rare-Earth Magnets, and Dexterous Hands