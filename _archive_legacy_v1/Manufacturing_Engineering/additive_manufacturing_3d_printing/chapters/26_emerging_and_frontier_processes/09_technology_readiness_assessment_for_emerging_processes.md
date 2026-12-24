## Technology Readiness Assessment for Emerging Processes


### Overview and Scope

**Technology readiness assessment (TRA)** is a structured, evidence-based evaluation of how mature a technology is relative to its intended application and environment. For additive manufacturing (AM), it is used to decide whether an emerging process (for example volumetric printing, two-photon polymerization, multi-robot construction printing, or a new alloy-process combination) is ready to move from laboratory demonstration to qualified production, and what work remains to get there.

TRA answers three questions:

- **Where is the technology now?** Assigned by comparing demonstrated evidence against defined readiness criteria.
- **What is the gap to the target?** The difference between the demonstrated level and the level the program requires.
- **What does closing the gap cost and risk?** Used for planning, funding, and go/no-go decisions.

A TRA is not a prediction that the technology will succeed. It records what has been demonstrated, in what environment, with what fidelity, and with what evidence.

| Term | Meaning |
| --- | --- |
| **TRL (Technology Readiness Level)** | A 1–9 scale of technology maturity, originally developed at NASA and later adopted by the U.S. Department of Defense, the European Commission, ISO, and others |
| **MRL (Manufacturing Readiness Level)** | A 1–10 scale of maturity of manufacturing capability, developed by the U.S. Department of Defense |
| **IRL (Integration Readiness Level)** | A scale of maturity of the interface between two technologies or components |
| **SRL (System Readiness Level)** | A composite index of system maturity combining TRL and IRL values |
| **TRA** | The assessment process that assigns and documents readiness levels |
| **TMP (Technology Maturation Plan)** | The plan that defines activities to raise levels for immature elements |
| **CTE (Critical Technology Element)** | A technology element that is new or novel and essential to meet a performance requirement |

**Key Points**

- Readiness is always relative to a stated application, environment, and requirement set. A process can be TRL 7 for polymer prototypes and TRL 3 for flight-critical metal parts.
- TRL describes the technology, MRL describes the ability to produce it repeatably and affordably, and neither alone says whether a program should proceed.
- Assessments should be based on documented evidence, not on developer claims.
- Scale definitions vary slightly by organization, so state which definition set is used.

```mermaid
flowchart LR
    T["Readiness assessment family"] --> A["TRL: technology maturity"]
    T --> B["MRL: manufacturing maturity"]
    T --> C["IRL: integration maturity"]
    T --> D["SRL: system maturity"]
    T --> E["Other lenses"]
    A --> A1["TRA process: identify CTEs, assign levels, document evidence"]
    B --> B1["Manufacturing readiness assessment"]
    E --> E1["Commercial, business model, and societal readiness"]
    E --> E2["Qualification and certification readiness"]
    E --> E3["Supply chain and sustainability readiness"]
```

### The TRL Scale

The table below follows the widely used NASA and DoD style definitions, with AM-specific interpretation. Wording in the European Commission and ISO 16290 versions differs slightly, but the progression is the same.

| TRL | Generic definition | AM-specific interpretation |
| --- | --- | --- |
| 1 | Basic principles observed and reported | Physical phenomenon described, for example a photopolymerization or melting mechanism identified in the literature |
| 2 | Technology concept and application formulated | A process concept and target applications written down, with analysis but no experiments |
| 3 | Analytical and experimental proof of concept | Single-track or single-voxel experiments, bench-top rig, small coupons showing the effect |
| 4 | Component or breadboard validated in a laboratory | Laboratory printer produces simple parts with characterized properties under controlled conditions |
| 5 | Component or breadboard validated in a relevant environment | Process runs with realistic materials, build sizes, and representative conditions (for example industrial powder, representative geometry) |
| 6 | System or subsystem prototype demonstrated in a relevant environment | Prototype machine builds representative parts, with defined process parameters and in-situ monitoring |
| 7 | System prototype demonstrated in an operational environment | Machine builds parts in the intended factory, field, or flight-like setting, with parts tested in service-like conditions |
| 8 | System complete and qualified | Process and machine qualified to a specification, with a documented qualification basis |
| 9 | System proven in operational use | Parts in sustained production service with field data |

The most difficult transitions in practice are:

- **TRL 3 to 4:** moving from isolated effects to repeatable part-level behavior.
- **TRL 6 to 7:** moving from a prototype in a representative environment to the actual operational environment, which is often called the "valley of death" because funding frequently ends before it.
- **TRL 7 to 8:** qualification, which in AM requires large statistical datasets and process control evidence, and which is usually specific to a machine, material, and part class.

### Manufacturing Readiness Level

MRL addresses the question "can we make it repeatedly, affordably, and at rate?" The DoD scale runs from 1 to 10.

| MRL | Summary | AM interpretation |
| --- | --- | --- |
| 1–2 | Basic manufacturing implications identified, concepts formulated | Process feasibility is discussed, with no production planning |
| 3 | Manufacturing proof of concept developed | Laboratory builds show the process can make the feature |
| 4 | Capability to produce the technology in a laboratory environment | Repeatable laboratory builds with known material and parameter set |
| 5 | Capability to produce prototype components in a production-relevant environment | Builds on production-grade equipment, preliminary quality plan |
| 6 | Capability to produce a prototype system or subsystem in a production-relevant environment | Process parameters locked, supply chain and operators identified |
| 7 | Capability to produce systems, subsystems, or components in a production-representative environment | Pilot line with statistical process control starting |
| 8 | Pilot line capability demonstrated, ready for low-rate initial production | Process controls and quality system proven at low rate |
| 9 | Low-rate production demonstrated, capability in place for full-rate production | Stable yields, validated supply chain |
| 10 | Full-rate production demonstrated, lean practices in place | Continuous improvement, cost at target |

Many AM assessments find a technology at TRL 6–7 and MRL 4–5, meaning the physics works but production-grade repeatability, feedstock supply, post-processing, and inspection are not yet established.

### Assessment Process

A typical TRA follows the stages below, consistent with U.S. Government Accountability Office (GAO) guidance (GAO-20-48G, *Technology Readiness Assessment Guide*) and DoD practice. Details vary by organization.

```mermaid
flowchart TD
    A["Define scope: application, requirements, operating environment"] --> B["Decompose system into elements, build work breakdown structure"]
    B --> C["Identify critical technology elements (CTEs)"]
    C --> D["Collect evidence: test data, reports, prototypes, process records"]
    D --> E["Assign TRL (and MRL) per CTE against defined criteria"]
    E --> F["Independent review: expert panel challenges evidence"]
    F --> G{"Gaps against target level?"}
    G -->|"Yes"| H["Technology maturation plan: tests, cost, schedule, risk"]
    G -->|"No"| I["Report and decision: proceed"]
    H --> J["Execute plan, collect new evidence"]
    J --> E
    I --> K["Re-assess at each program milestone"]
```

#### Step 1: Define Scope and Requirements

State the intended application in measurable terms: part geometry, material, mechanical and environmental requirements, production volume, cost target, and regulatory regime. Without this, a TRL number has no meaning. A process judged TRL 6 for a bracket may be TRL 3 for a pressure-bearing, fatigue-critical part.

#### Step 2: Decompose and Identify Critical Technology Elements

A technology is **critical** if the system depends on it to meet a requirement and it is new, modified, or used in a new environment. Questions to ask for each element:

- Is it new or being applied in a way that has not been demonstrated?
- Does the system fail to meet a key requirement if this element fails?
- Is there a mature alternative if it does not work?

For an AM process, typical CTEs are:

| Category | Candidate CTEs |
| --- | --- |
| Energy source and delivery | Laser or beam source, scanning system, light engine, extrusion head |
| Material | Feedstock chemistry, powder or resin or ink characteristics, lot-to-lot control |
| Process control | Melt-pool or cure monitoring, closed-loop control, parameter sets |
| Software | Slicing and path planning, simulation, digital thread |
| Post-processing | Support removal, thermal treatment, hot isostatic pressing, finishing |
| Inspection | CT, ultrasound, in-situ analytics, acceptance criteria |
| Qualification | Allowables database, statistical basis, certification pathway |

#### Step 3: Collect Evidence

Evidence should be traceable and specific: test reports with conditions, build logs, specimen counts, and calibration records. Evidence that depends on environment, scale, and fidelity is mapped explicitly:

| Dimension | Question |
| --- | --- |
| Scale | Is the demonstrated build size and geometry representative? |
| Fidelity | Is the hardware and software the same as the intended system? |
| Environment | Was the test in the relevant or operational environment (temperature, humidity, vibration, powder reuse, operator)? |
| Duration | Were results sustained, or one-off? |
| Statistics | How many builds, machines, operators, and material lots? |

#### Step 4: Assign Levels

The level assigned to an element is the highest level for which all the criteria are satisfied with evidence. If a technology meets criteria for TRL 5 but not 6, it is TRL 5. A system's overall level is limited by its least mature critical element (the "weakest link" convention). [Inference: this convention is conservative, and some practitioners also report the distribution of levels rather than a single number.]

#### Step 5: Independent Review

An expert panel independent of the developer reviews the evidence, challenges assumptions, and agrees on the level. Typical panel traits are cross-disciplinary expertise (process physics, materials, quality, systems engineering) and no stake in the outcome.

#### Step 6: Technology Maturation Plan

For each element below the target level, the plan lists the tests and demonstrations required, the facilities, schedule, cost, and risk, and fallback options (alternative technologies or reduced requirements). The plan becomes the basis for program risk management.

#### Step 7: Reassessment

A TRA is a snapshot. Reassess at program milestones, when requirements change, when the environment changes, or when key evidence emerges. Readiness can also go down if a design change or new requirement reveals an unproven assumption.

**Key Points**

- Identify CTEs by what the system needs and what is new, not by what the developer finds most exciting.
- Assign levels from evidence, using the scale, environment, and fidelity of the demonstration.
- Independent review is the main protection against optimism bias.

### AM-Specific Readiness Dimensions

TRL and MRL alone do not capture several factors that dominate AM adoption. A practical assessment adds the following dimensions, each of which can be scored on a simple 1–5 or 1–9 scale defined by the assessor.

| Dimension | Description | Typical indicators of high readiness |
| --- | --- | --- |
| **Process repeatability** | Consistency of results across builds, machines, operators, sites | Capability index (for example $C_{pk}$) computed on critical properties, low build-to-build scatter |
| **Material readiness** | Feedstock specification, supply chain, lot control, reuse rules | Published specification, multiple qualified suppliers, defined powder or resin reuse limits |
| **Property database** | Mechanical and functional property data with statistical basis | Allowables generated to an accepted method, with defined sample counts |
| **Process monitoring and control** | In-situ sensing, anomaly detection, feedback | Sensors correlated with defects, validated thresholds |
| **Inspection and acceptance** | Ability to verify parts nondestructively | Defined acceptance criteria, inspection coverage of critical features |
| **Post-processing** | Required finishing, heat treatment, support removal | Established recipes, automation, known effect on properties |
| **Design and software** | Design rules, simulation accuracy, digital thread | Validated design guidelines and distortion compensation |
| **Standards and qualification** | Existence of standards, certification path | Applicable consensus standards, accepted qualification route |
| **Supply chain and infrastructure** | Machine vendors, service providers, spare parts, workforce | Multiple vendors, trained personnel |
| **Economics** | Cost per part, throughput, yield | Cost model validated against actual builds |
| **Environment, health, safety, sustainability** | Hazard control, waste, energy use | Documented risk assessment and controls |
| **Regulatory and security** | Compliance and data security | Compliance evidence, controlled digital files |

#### Process Capability

Process capability compares the spread of a property to its specification limits:

$$C_p = \frac{USL - LSL}{6\sigma} \qquad C_{pk} = \min\!\left(\frac{USL - \mu}{3\sigma},\ \frac{\mu - LSL}{3\sigma}\right)$$

where $USL$ and $LSL$ are the upper and lower specification limits, $\mu$ the process mean, and $\sigma$ the process standard deviation. A commonly used industrial target is $C_{pk} \ge 1.33$, and $C_{pk} \ge 1.67$ for critical characteristics [Inference: required values depend on the industry and customer]. The calculation assumes a stable, approximately normal process, so check stability with control charts first. Estimating $\sigma$ requires enough samples spanning builds, machines, and powder or resin lots, otherwise $C_{pk}$ overstates capability.

#### Statistical Basis for Properties

In aerospace practice, design allowables (such as "A-basis" and "B-basis" values, which are statistical lower bounds on a property with specified probability and confidence) are generated from datasets of defined size and structure. A common normal-distribution form of a one-sided tolerance bound is:

$$x_{basis} = \bar{x} - k\,s$$

where $\bar{x}$ is the sample mean, $s$ the sample standard deviation, and $k$ a tolerance factor that depends on sample size, probability, and confidence. For B-basis (90% probability, 95% confidence) and A-basis (99% probability, 95% confidence), $k$ decreases as sample size increases. Applicable documents, such as the Metallic Materials Properties Development and Standardization (MMPDS) handbook and CMH-17 for composites, define the procedures, sample sizes, and treatment of non-normal data, and these should be followed rather than this simplified form. The practical consequence is that qualification requires many specimens across multiple builds, which explains why TRL 7 to 8 is slow for AM metals.

### Related Frameworks and Scales

| Framework | Focus | Notes |
| --- | --- | --- |
| **TRL** | Technology maturity | NASA, DoD, EU (Horizon programs), ISO 16290 (space systems) |
| **MRL** | Manufacturing maturity | DoD; assessed via manufacturing readiness assessments |
| **IRL** | Interface maturity | Sauser et al., commonly a 1–9 scale |
| **SRL** | System-level index | Sauser and co-workers; combines TRL and IRL matrices |
| **Commercial readiness index (CRI)** | Market and commercial maturity | Used in energy innovation programs |
| **Societal readiness level (SRL, EU)** | Societal acceptance and embedding | Not the same abbreviation use as the system index above |
| **Business model and customer readiness** | Market validation | Commonly used in startup assessment |
| **Qualification and certification readiness** | Regulatory pathway | Often aligned to specific regulators |
| **AM-specific maturity models** | Production maturity of AM | Published by standards bodies and industry groups, such as America Makes and ASTM International work on AM maturity [Unverified: exact current titles and versions] |

#### System Readiness Level Calculation

For a system with $n$ components, let $TRL$ be the vector of component levels, $IRL$ the symmetric matrix of integration levels between components (diagonal entries set to 1), and normalize levels to the range 0 to 1 by dividing by 9. The Sauser composite approach computes a vector

$$SRL_i = \sum_{j} IRL_{ij}\,TRL_j$$

for each component, normalizes by the number of integrations of component $i$, and averages across components to give a system index. This produces a number between 0 and 1. The method is a heuristic that rolls different quantities into one index, so use it for comparison between architectures and not as a pass/fail test, and be aware that published critiques note that it can hide a weak element by averaging.

### Assessment Methods and Scoring

#### Criteria-Based TRL Calculators

A **TRL calculator** (originated by the U.S. Air Force Research Laboratory) uses a checklist of yes/no questions per level covering technology, software, manufacturing, and program management. A level is awarded only when all required checklist items are satisfied. This reduces subjectivity compared with free-form judgment.

#### Weighted Scoring and Gap Analysis

For multi-dimensional assessments (the AM-specific dimensions above), each dimension $d$ is scored $s_d$ against a target $t_d$, with weight $w_d$ reflecting importance for the application:

$$G = \sum_{d} w_d\,\max(0,\ t_d - s_d) \qquad \sum_d w_d = 1$$

$G$ is a weighted gap, where larger values indicate more work to do. Using $\max(0, \cdot)$ prevents surplus maturity in one dimension from masking a deficit in another. Weights are judgment-based and should be agreed by the assessment panel and documented. The method is a prioritization aid and not a validated predictor.

#### Evidence Strength

Not all evidence supports a level equally. A simple evidence grading helps:

| Grade | Evidence type | Weight on level assignment |
| --- | --- | --- |
| A | Independent replication, multiple sites, statistical dataset | Strong support |
| B | Developer data, multiple builds, documented conditions | Moderate support |
| C | Single build or limited samples | Weak support, level should be provisional |
| D | Simulation only, or undocumented claims | Does not support a level above the analytic stage (TRL 3) |

#### Risk Linkage

For each gap, estimate likelihood and consequence of failing to close it, and rank by their product. A risk-weighted view helps decide which maturation activity comes first. A simple form is

$$R = L \times C$$

with $L$ and $C$ on ordinal scales (for example 1–5). Ordinal products are only a ranking aid, and they do not represent probabilities or costs.

### Illustrative Maturity Landscape

The SVG below shows an illustrative, assessor-style distribution of readiness for hypothetical processes. It demonstrates how TRL and MRL can diverge. The placements are **illustrative examples** for teaching, not authoritative ratings of any specific commercial or research system.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 470" width="920" height="470" role="img" aria-label="Illustrative TRL versus MRL positions for hypothetical emerging AM processes">
<title>Illustrative TRL versus MRL Positions of Hypothetical Processes (svg_diagram)</title>
<rect x="0" y="0" width="920" height="470" fill="#ffffff" />
<text x="460" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Illustrative TRL versus MRL Positions of Hypothetical Processes (svg_diagram)</text>
<text x="460" y="44" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Teaching example only; positions are hypothetical and not ratings of real systems</text>
<rect x="100" y="60" width="760" height="340" fill="#fafafa" stroke="#cccccc" />
<line x1="100" y1="400" x2="860" y2="400" stroke="#333333" stroke-width="1.5" />
<line x1="100" y1="60" x2="100" y2="400" stroke="#333333" stroke-width="1.5" />
<line x1="184" y1="60" x2="184" y2="400" stroke="#e2e2e2" />
<line x1="269" y1="60" x2="269" y2="400" stroke="#e2e2e2" />
<line x1="353" y1="60" x2="353" y2="400" stroke="#e2e2e2" />
<line x1="438" y1="60" x2="438" y2="400" stroke="#e2e2e2" />
<line x1="522" y1="60" x2="522" y2="400" stroke="#e2e2e2" />
<line x1="607" y1="60" x2="607" y2="400" stroke="#e2e2e2" />
<line x1="691" y1="60" x2="691" y2="400" stroke="#e2e2e2" />
<line x1="776" y1="60" x2="776" y2="400" stroke="#e2e2e2" />
<line x1="100" y1="362" x2="860" y2="362" stroke="#e2e2e2" />
<line x1="100" y1="324" x2="860" y2="324" stroke="#e2e2e2" />
<line x1="100" y1="286" x2="860" y2="286" stroke="#e2e2e2" />
<line x1="100" y1="248" x2="860" y2="248" stroke="#e2e2e2" />
<line x1="100" y1="211" x2="860" y2="211" stroke="#e2e2e2" />
<line x1="100" y1="173" x2="860" y2="173" stroke="#e2e2e2" />
<line x1="100" y1="135" x2="860" y2="135" stroke="#e2e2e2" />
<line x1="100" y1="97" x2="860" y2="97" stroke="#e2e2e2" />
<line x1="100" y1="400" x2="860" y2="60" stroke="#9aa5ab" stroke-dasharray="6,4" />
<text x="780" y="104" font-family="Arial, sans-serif" font-size="10" fill="#6b777d">TRL = MRL line (scaled)</text>
<text x="100" y="418" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">1</text>
<text x="184" y="418" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">2</text>
<text x="269" y="418" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">3</text>
<text x="353" y="418" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">4</text>
<text x="438" y="418" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">5</text>
<text x="522" y="418" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">6</text>
<text x="607" y="418" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">7</text>
<text x="691" y="418" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">8</text>
<text x="776" y="418" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">9</text>
<text x="860" y="418" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">10</text>
<text x="92" y="404" text-anchor="end" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">1</text>
<text x="92" y="366" text-anchor="end" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">2</text>
<text x="92" y="328" text-anchor="end" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">3</text>
<text x="92" y="290" text-anchor="end" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">4</text>
<text x="92" y="252" text-anchor="end" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">5</text>
<text x="92" y="215" text-anchor="end" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">6</text>
<text x="92" y="177" text-anchor="end" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">7</text>
<text x="92" y="139" text-anchor="end" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">8</text>
<text x="92" y="101" text-anchor="end" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">9</text>
<text x="480" y="440" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Technology readiness level (TRL)</text>
<text x="28" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a" transform="rotate(-90 28 230)">Manufacturing readiness level (MRL)</text>
<circle cx="269" cy="324" r="9" fill="#8e6bbf" />
<text x="284" y="318" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">A: lab-scale nanoscale process</text>
<circle cx="522" cy="286" r="9" fill="#2a7fb8" />
<text x="537" y="280" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">B: new process, prototype machine</text>
<circle cx="607" cy="248" r="9" fill="#2a9d8f" />
<text x="622" y="242" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">C: pilot construction fleet</text>
<circle cx="691" cy="173" r="9" fill="#c27c0e" />
<text x="624" y="160" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">D: established polymer process</text>
<circle cx="438" cy="362" r="9" fill="#d1604d" />
<text x="453" y="356" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">E: novel alloy, no supply chain</text>
</svg>

**Reading the figure.** Points below the diagonal (such as B, C, and E) have a technology that is ahead of the ability to manufacture it repeatably. Points near the diagonal are balanced. A point above the diagonal indicates manufacturing infrastructure that outpaces the technology, which is unusual for emerging processes.

### Practical Examples

#### Example 1: TRL Evidence Matrix for a Hypothetical Process

A team proposes a new vat-based ceramic AM process for turbine-component cores. The assessment records each CTE, the evidence, and the level.

| CTE | Required evidence for target level (TRL 6) | Evidence available | Assigned TRL | Notes |
| --- | --- | --- | --- | --- |
| Ceramic resin formulation | Property data from multiple resin lots, representative geometry | Single-lot data on coupons | 4 | Lot-to-lot variation unknown |
| Light engine and exposure control | Prototype at target build area with uniformity maps | Laboratory unit at 25% of target area | 4 | Uniformity at full area not demonstrated |
| Debinding and sintering | Validated cycle on representative parts, measured shrinkage and cracking rate | Cycle validated on small parts | 5 | Large-part cracking rate unknown |
| Dimensional compensation software | Validated against measured shrinkage on representative parts | Simulation only | 3 | No experimental validation |
| Inspection | Defined acceptance method for internal features | CT used informally | 4 | No acceptance criteria |

**Result.** The overall TRL is 3, set by the weakest critical element (software compensation), with most elements at 4–5. The target is 6, so the maturation plan prioritizes validating the compensation software, scaling the light engine, and defining inspection criteria. The assessment should say explicitly that the levels are specific to this application.

#### Example 2: Computing the Weighted Gap and Capability Index

This script scores a process against a target profile for the AM-specific dimensions, then computes a weighted gap, a ranked list of priorities, a process capability index, and a one-sided tolerance bound using the simplified normal form. All scores, weights, and data are illustrative inputs. The $k$ factor is the one-sided tolerance factor for a stated sample size, and the script uses the exact noncentral-t formulation. Qualification work should follow the applicable handbook procedure.

```python
import numpy as np
from scipy import stats

# ---- Weighted gap analysis (illustrative scores 1-9) ----
dims = ["Repeatability", "Material", "Property database",
        "Monitoring", "Inspection", "Post-processing", "Standards"]
score  = np.array([4, 5, 3, 4, 3, 5, 2], dtype=float)
target = np.array([7, 7, 7, 6, 7, 7, 6], dtype=float)
w      = np.array([0.20, 0.15, 0.20, 0.10, 0.15, 0.10, 0.10])
assert abs(w.sum() - 1.0) < 1e-9

gap = np.maximum(0.0, target - score)
G = float((w * gap).sum())
print(f"weighted gap G = {G:.2f}")
for i in np.argsort(-(w * gap)):
    print(f"  {dims[i]:<18} gap={gap[i]:.0f}  weighted={w[i]*gap[i]:.2f}")

# ---- Process capability on a measured property ----
rng = np.random.default_rng(7)
x = rng.normal(loc=1050.0, scale=18.0, size=45)   # e.g. UTS in MPa, 45 specimens
LSL, USL = 980.0, 1120.0
mu, s = x.mean(), x.std(ddof=1)
Cp  = (USL - LSL) / (6 * s)
Cpk = min((USL - mu) / (3 * s), (mu - LSL) / (3 * s))
print(f"\nmean={mu:.1f}, s={s:.1f}, Cp={Cp:.2f}, Cpk={Cpk:.2f}")

# ---- One-sided tolerance bound (normal assumption) ----
def k_factor(n, p, conf):
    zp = stats.norm.ppf(p)
    nc = zp * np.sqrt(n)
    return stats.nct.ppf(conf, df=n - 1, nc=nc) / np.sqrt(n)

n = len(x)
kB = k_factor(n, 0.90, 0.95)    # B-basis style
kA = k_factor(n, 0.99, 0.95)    # A-basis style
print(f"k_B={kB:.3f}, k_A={kA:.3f}")
print(f"B-style lower bound = {mu - kB*s:.1f}")
print(f"A-style lower bound = {mu - kA*s:.1f}")
```

**Output**

Exact numbers vary with the random seed and library version. The gap analysis is deterministic and yields:

```text
weighted gap G = 2.80
  Property database  gap=4  weighted=0.80
  Inspection         gap=4  weighted=0.60
  Repeatability      gap=3  weighted=0.60
  Standards          gap=4  weighted=0.40
  Material           gap=2  weighted=0.30
  Post-processing    gap=2  weighted=0.20
  Monitoring         gap=2  weighted=0.20
```

The capability section prints values of the mean, standard deviation, $C_p$, and $C_{pk}$ near what the chosen distribution implies (here about $C_p \approx 1.3$), and the tolerance bounds fall below the mean by roughly 1.3 to 2.7 standard deviations at this sample size. If $C_{pk}$ is below the program's target, either the process spread must shrink or the specification must widen. The results assume that all 45 specimens come from a stable process, which is rarely true across machines and lots, so repeat on data from multiple builds before drawing conclusions.

#### Example 3: Setting Up an Independent Review

**Procedure**

1. Appoint a panel of 4–6 members covering process physics, materials, quality and inspection, systems engineering, and operations, none of whom developed the process.
2. Circulate the scope, CTE list, evidence package, and level definitions in advance.
3. For each CTE, ask the developer to show the evidence and answer three questions: what is the scale, what is the fidelity, and what is the environment of the demonstration?
4. Have panel members score independently, then discuss differences. Record dissent.
5. Assign each CTE a level with a written rationale and list unresolved evidence gaps.
6. Produce the maturation plan with tests, owners, schedule, and risks, and agree on the date for reassessment.

#### Example 4: Maturation Plan Excerpt

| Gap | Activity | Success criterion | Facility | Risk if not closed |
| --- | --- | --- | --- | --- |
| Lot-to-lot resin variation | Print and test coupons from at least five resin lots | Property scatter within a defined limit | In-house lab plus supplier data | High: property variability blocks qualification |
| Full-area exposure uniformity | Map irradiance across full build area, correct, rebuild test parts | Uniformity within specification across the plate | Prototype machine | Medium: dimensional errors at plate edges |
| Compensation software validation | Print instrumented parts, compare measured and predicted shrinkage | Dimensional error within tolerance on representative parts | Pilot lab and metrology room | High: scrap rate unknown |
| Inspection criteria | Correlate CT findings with destructive tests | Defined acceptance threshold with demonstrated detection | CT lab | High: no basis to accept or reject parts |

### Common Pitfalls and Troubleshooting

| Pitfall | Why it happens | Mitigation |
| --- | --- | --- |
| **Optimism bias** | Developers assess their own work | Independent panel, evidence grading |
| **Ignoring environment and scale** | Laboratory result treated as operational | State relevant and operational environments in advance, map evidence to them |
| **Single TRL for a whole system** | Overall number hides weak elements | Assess each CTE and report the distribution |
| **Missing CTEs** | Mature technologies assumed to be unaffected in new use | Check each element in the new environment, loads, or scale |
| **Equating TRL with risk or value** | Misreading the purpose of the scale | Combine with MRL, cost, schedule, and risk analysis |
| **Treating levels as linear** | Level steps are not equal in effort | Estimate effort per transition from experience, expect TRL 6 to 8 to cost much more than TRL 1 to 3 |
| **Skipping manufacturing** | Focus on technology performance only | Assess MRL in parallel from the start |
| **Qualification neglected** | Assumption that a working part is a qualified part | Include certification pathway and data requirements as CTEs |
| **Stale assessments** | Evidence ages as designs change | Define reassessment triggers |
| **Marketing claims as evidence** | Source of data not traceable | Require traceable data with conditions |
| **Software and data overlooked** | Focus on hardware | Include slicing, simulation, monitoring analytics, and cyber-security |
| **Single-machine evidence** | One machine looks better than a fleet | Require multi-machine, multi-lot evidence for levels above 6 |

#### Current Limitations of TRL-Based Assessment

- **Subjectivity:** even with checklists, assessors can disagree by one or more levels [Inference: based on general reports of assessor variability].
- **Hardware heritage:** the TRL scale originated for hardware systems and fits software, data pipelines, and materials less naturally.
- **Single-axis view:** it does not capture cost, regulatory difficulty, or market demand.
- **Non-linearity:** levels do not predict time or cost to the next level.
- **Process variability in AM:** results can depend strongly on machine, feedstock lot, and operator, which TRL definitions do not explicitly address.

### Decision Guidance

The following flowchart summarizes how readiness results feed program decisions.

```mermaid
flowchart TD
    S["TRA result per CTE"] --> Q1{"All CTEs at or above target TRL?"}
    Q1 -->|"Yes"| Q2{"MRL at or above target?"}
    Q1 -->|"No"| Q3{"Gap closable within schedule and budget?"}
    Q2 -->|"Yes"| P1["Proceed to next phase"]
    Q2 -->|"No"| P2["Proceed with manufacturing maturation plan"]
    Q3 -->|"Yes"| P3["Approve technology maturation plan, set reassessment date"]
    Q3 -->|"No"| Q4{"Mature alternative or relaxed requirement available?"}
    Q4 -->|"Yes"| P4["Switch to alternative or re-baseline requirements"]
    Q4 -->|"No"| P5["Defer, redirect to research, or stop"]
```

**Key Points**

- Use TRL to decide when to invest in qualification and tooling, and when it is premature.
- Use MRL, cost, and supply chain readiness to decide when to commit to production.
- Use risk-ranked maturation plans to focus limited funding on the largest gaps first.

### Frontier Directions

- **AM-specific maturity frameworks:** models that add repeatability, materials, qualification, and digital thread dimensions explicitly to TRL and MRL.
- **Data-driven readiness metrics:** quantitative indicators from build logs, monitoring data, and statistical capability, replacing some subjective judgment.
- **Digital thread and automated evidence collection:** linking requirements, process data, and test results so evidence for each level is traceable.
- **Machine-specific and process-family qualification:** approaches that qualify a process family or use model-based evidence to reduce specimen counts. [Speculation: acceptance by regulators will vary by sector and may take years.]
- **Technology forecasting:** combining readiness data with learning-curve and diffusion models for planning, which depends on assumptions that are hard to validate.
- **Sustainability and supply-chain readiness:** assessing energy use, feedstock circularity, and supply resilience alongside technical maturity.

**Conclusion**

Technology readiness assessment gives emerging AM processes a common language for maturity, based on evidence gathered against defined criteria for a specific application and environment. Used well, it identifies critical technology elements, separates technology maturity from manufacturing maturity, and turns gaps into costed, risk-ranked maturation plans. Its main weaknesses are subjectivity, a single-axis view, and the fact that AM adoption depends on repeatability, qualification data, inspection, and supply chain readiness that the standard scale does not describe directly. Practitioners therefore pair TRL and MRL with AM-specific readiness dimensions, independent review, and periodic reassessment.

**Related Topics**

- Manufacturing readiness levels and manufacturing readiness assessments
- Qualification and certification of additively manufactured parts
- Statistical process control and process capability analysis
- Design allowables and material property databases for AM
- In-situ monitoring and closed-loop control
- Digital thread and model-based systems engineering for AM
- Technology maturation planning and risk management
- Systems engineering reviews and stage-gate processes
- Cost modelling and business-case analysis for AM adoption
- Standards for AM (ISO/ASTM 52900 family and qualification standards)
- Supply chain and feedstock readiness for AM materials
- Technology forecasting and innovation diffusion