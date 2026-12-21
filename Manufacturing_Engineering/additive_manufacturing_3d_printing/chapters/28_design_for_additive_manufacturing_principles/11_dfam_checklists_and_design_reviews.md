## DfAM Checklists and Design Reviews


### Overview

A **DfAM (Design for Additive Manufacturing) checklist** is a structured, repeatable set of questions and criteria used to confirm that a part design is suitable for the chosen additive process, material, and post-processing chain. A **design review** is a formal, multi-disciplinary evaluation event in which a design is examined against requirements, risks, and manufacturability evidence, ending in a documented decision (approve, approve with actions, or reject).

Additive Manufacturing (AM) is a family of processes that build parts layer by layer from 3D model data. AM design decisions interact strongly with build orientation, support strategy, thermal history, post-processing, and inspection. A decision made in CAD can therefore create cost, quality, or qualification problems several steps downstream. Checklists capture accumulated lessons so these interactions are examined deliberately, and design reviews provide the decision gate where they are resolved.

**Key Points**

- A checklist **prompts and records** engineering judgment; it does not replace it.
- Reviews are most effective when **staged across the design lifecycle**, not held once at the end.
- Checklist items should be **process-specific** (laser powder bed fusion differs from material extrusion, vat photopolymerization, binder jetting, or directed energy deposition) and **material-specific**.
- Numeric limits quoted in checklists (minimum wall, hole size, overhang angle, clearance) are **machine-, material-, and parameter-dependent** and must be replaced with values qualified for the specific system.
- Every review must produce **traceable outputs**: findings, owners, due dates, and disposition.

### Purpose and Benefits

| Goal | How checklists and reviews contribute |
| --- | --- |
| Reduce build failures | Catch unsupported overhangs, thermal mass issues, and recoater collision risks before printing |
| Control cost | Expose support volume, machine time, post-processing, and inspection cost drivers while design is still cheap to change |
| Ensure quality and qualification | Link requirements to verification methods and process controls |
| Capture knowledge | Convert past failures into permanent check items |
| Align disciplines | Bring design, manufacturing, quality, materials, and supply chain to the same decision |
| Support compliance | Produce records needed for regulated sectors (aerospace, medical, energy) |

### Where Reviews Fit in the Product Lifecycle

Design reviews are gates. Each gate has an entry condition (inputs), a checklist scope, and an exit decision.

| Gate | Typical name | Primary question | Typical inputs | Typical outputs |
| --- | --- | --- | --- | --- |
| G0 | AM Suitability / Concept Screening | Should this part be additively manufactured at all? | Function, volume, lead time, cost target, alternatives | Go/no-go for AM, candidate process and material |
| G1 | Preliminary Design Review (PDR) | Is the concept feasible and are major risks known? | Requirements, concept geometry, topology optimization results, preliminary orientation | Risk register, feasibility decisions, test plan outline |
| G2 | Detailed / Critical Design Review (CDR) | Is the detailed design complete and manufacturable? | Final CAD, GD&T, build plan, support strategy, simulation results | Approved design baseline, action items |
| G3 | Build Readiness / Manufacturing Readiness Review | Is the build file and process ready to execute? | Sliced job, parameter set, powder lot, machine state, nesting layout | Release to build |
| G4 | First Article / Post-Build Review | Did the built part meet requirements? | Inspection data, coupon results, in-situ data | Acceptance, rework, or redesign |
| G5 | Production Release / Periodic Review | Is the process stable and the design baseline controlled? | Capability data, nonconformance trends, change requests | Release, continuous improvement actions |

```mermaid
flowchart TD
    G0["G0: AM Suitability Screening"] --> G1["G1: Preliminary Design Review"]
    G1 --> G2["G2: Critical Design Review"]
    G2 --> G3["G3: Build Readiness Review"]
    G3 --> B["Build and Post-Process"]
    B --> G4["G4: First Article Review"]
    G4 --> D{"Accepted?"}
    D -- "Yes" --> G5["G5: Production Release"]
    D -- "No" --> R["Root cause and design or process change"]
    R --> G2
    G5 --> P["Periodic review and change control"]
    P --> G2
```

### Anatomy of an Effective Checklist

A well-constructed checklist item has the following properties:

1. **Specific:** it names a verifiable condition, not a vague aspiration ("Minimum wall thickness meets the qualified value for the selected material and orientation," not "Walls are thick enough").
2. **Answerable:** it can be resolved with Yes, No, or Not Applicable, and justification is recorded.
3. **Evidence-linked:** each answer points to a document, simulation, test, or measurement.
4. **Owned:** a named role is responsible for the answer.
5. **Process-scoped:** it states which process and material it applies to.
6. **Versioned:** the checklist revision is recorded, so past reviews can be reproduced.

#### Recommended Item Template

| Field | Description |
| --- | --- |
| ID | Unique identifier, e.g., `GEO-012` |
| Category | Geometry, Orientation, Supports, Thermal, Material, Post-Processing, Inspection, Cost, Compliance |
| Check statement | The verifiable condition |
| Applicability | Process and material scope |
| Criterion | Pass threshold or reference to a qualified design rule |
| Evidence | Document, model, test report, or data reference |
| Result | Pass, Fail, N/A, Waived |
| Reviewer and date | Accountability |
| Finding and action | If failed or waived, the corrective action or risk acceptance |

### Core Checklist Categories

The following sections provide a comprehensive reference checklist. Numeric values are **illustrative defaults for laser powder bed fusion (PBF-LB) of metals unless otherwise noted** and must be replaced with machine-qualified values.

#### 1. Requirements and AM Suitability

- Are functional, environmental, regulatory, and lifecycle requirements documented and traceable to the design?
- Is there a justified reason for AM (part consolidation, internal features, lightweighting, customization, lead time, supply chain)?
- Have conventional alternatives been compared on cost, performance, and risk?
- Are production volume and the cost model (per-part and per-batch) compatible with AM economics?
- Are the process, material, and machine class selected and recorded?
- Are there any requirements (surface finish, tolerance, fatigue life, certification) that exceed current process capability, and how will they be met?

#### 2. Geometry and Feature Design

| Check | Typical consideration (process dependent) |
| --- | --- |
| Minimum wall thickness | Metal PBF commonly on the order of 0.3–0.5 mm; polymers and other processes differ |
| Minimum feature size and resolution | Constrained by laser spot, layer thickness, or nozzle diameter |
| Minimum hole and channel diameter | Small channels may fill with powder or sinter shut; consider cleanability |
| Maximum aspect ratio of thin features | Tall slender features can distort or collide with the recoater |
| Overhang angle | Metal PBF commonly self-supports above roughly 45° from the horizontal; varies with material and parameters |
| Bridge span | Long unsupported spans sag; limit or support |
| Corner and edge treatment | Use fillets or chamfers to reduce stress concentration and curling |
| Internal channel cross-section | Teardrop or diamond shapes reduce the need for internal supports |
| Clearance for moving or captive parts | Gaps must be large enough to avoid fusing and to allow powder or support removal |
| Text, marking, and fine detail | Must be large and deep enough to survive finishing |

#### 3. Build Orientation and Layout

- Is the build orientation selected with documented rationale?
- Does the orientation place critical surfaces away from supported down-skin regions where possible?
- Is anisotropy considered, so principal load directions align with the strongest build orientation?
- Is the cross-sectional area per layer controlled to limit thermal stress and recoater load?
- Are stair-stepping effects acceptable on curved or inclined surfaces?
- Is the part orientation compatible with the powder removal path?
- Does the nesting layout respect gas flow direction, plate edge exclusion zones, spacing, and maximum build height?
- Are witness coupons and test artifacts included in the layout?

The layer stair-step error on an inclined surface can be estimated as:

$$\varepsilon_{step} \approx t \cos\theta$$

where $t$ is the layer thickness and $\theta$ is the angle between the surface and the build direction. For $t = 0.04$ mm and $\theta = 60°$:

$$\varepsilon_{step} \approx 0.04 \times \cos 60° = 0.02\ \text{mm}$$

This is a geometric approximation; actual roughness also depends on particle adhesion and process parameters.

#### 4. Support Strategy

- Are supports minimized through self-supporting geometry and orientation?
- Are support types (block, lattice, cone, tree) chosen for the function (anchoring, heat conduction, overhang support)?
- Are support contact points on non-critical surfaces or on surfaces that will be machined?
- Is there physical tool access to remove every support?
- Are supports designed to resist thermal distortion (anchoring) and to conduct heat from overhangs?
- Is support removal damage to the part considered, and are break-off features or witness marks acceptable?
- Is the support volume and removal time included in the cost estimate?

#### 5. Thermal Behavior and Distortion

- Has residual stress and distortion been assessed by experience or simulation?
- Are large flat cross-sections, sudden section changes, and sharp corners avoided or mitigated?
- Is distortion compensation (pre-deformed geometry) planned where required?
- Is the stress relief step defined, and is it performed before the part is removed from the build plate when required?
- Is the thermal mass distribution balanced to avoid local overheating or warping?

[Inference] Distortion simulation can reduce build iterations, but its accuracy depends on calibration with material- and machine-specific data, so results are best treated as a screening tool until validated.

#### 6. Material and Metallurgy

- Is the selected material and its AM-specific specification (powder chemistry, particle size distribution, reuse limits) defined?
- Are allowable properties based on AM-relevant data for the intended orientation and heat treatment, and not on wrought or cast datasheets?
- Is the powder lot, reuse count, and storage control defined?
- Is the heat treatment (stress relief, solution, aging, HIP) specified and compatible with the geometry and tolerances?
- Are corrosion, wear, and environmental effects accounted for?

#### 7. Post-Processing Chain

| Step | Review question |
| --- | --- |
| Depowdering | Can all powder be removed and verified? Are drain and access holes provided? |
| Stress relief | Is it done before plate removal? Is fixturing needed? |
| Plate removal | Is the method (wire EDM, band saw) compatible with the geometry and base thickness? |
| Support removal | Is access available, and are datum surfaces protected? |
| HIP | Do surface-connected pores remain open? Is shrinkage or distortion accounted for? |
| Machining | Is stock allowance provided, and are fixture and datum features designed in? |
| Surface finishing | Is the method (blasting, abrasive flow, chemical, electropolishing) able to reach the surfaces? |
| Coating and plating | Are tolerances adjusted for coating thickness? |
| Cleaning | Is the cleaning process compatible with internal channels and lattices? |

#### 8. Dimensional Accuracy and Tolerancing

- Are tolerances assigned by function, not copied from conventional drawings?
- Are tight-tolerance features designated for post-machining, with sufficient stock?
- Is a consistent datum scheme defined across build, machining, and inspection?
- Is scaling or shrinkage compensation applied where the process requires it?
- Does measurement capability support the specified tolerance (test uncertainty ratio, commonly targeted at 4:1 or better)?

The test uncertainty ratio is:

$$\text{TUR} = \frac{T}{U}$$

where $T$ is the ± tolerance and $U$ is the expanded measurement uncertainty.

#### 9. Inspection, Testing, and Qualification

- Is every critical requirement paired with a verification method?
- Do all critical internal features have an inspection or functional-test route (CT, borescope, flow, pressure)?
- Are witness coupons planned for density, tensile, fatigue, and microstructure, with representative orientations and locations?
- Is the in-situ monitoring and build-log data retained and traceable to the part?
- Is the acceptance criterion defined for each inspection method?
- Is the qualification path (first article, lot acceptance, statistical sampling) defined?

#### 10. Cost, Schedule, and Supply Chain

- Is a cost model built from machine time, material, supports, labor, post-processing, inspection, and scrap risk?
- Are cost drivers identified (build height, support volume, nesting efficiency)?
- Are lead times for post-processing and testing vendors known?
- Is the supplier qualified for the process, material, and quality standard?
- Is the design intellectual property and data security handled in digital transfer?

A simple build-time and cost framework for nested builds is:

$$C_{part} = \frac{C_{machine}\,T_{build} + C_{material} + C_{setup}}{N} + C_{post} + C_{inspect} + C_{scrap}$$

where $T_{build}$ is the build time, $N$ is the number of parts per build, and the $C$ terms are the respective cost components. Increasing $N$ through better nesting reduces the shared terms per part.

#### 11. Safety, Regulatory, and Environmental

- Is powder handling (reactive metals, fine particles) addressed in the process safety plan?
- Are applicable regulatory and industry standards identified (aerospace, medical device, pressure equipment)?
- Is biocompatibility, sterilization, or cleanliness addressed where relevant?
- Is end-of-life, recycling, and powder reuse policy defined?

#### 12. Data and Digital Thread

- Is the CAD model the controlled master, with a documented file-conversion path (e.g., to STL, 3MF, or build-processor format)?
- Is the tessellation resolution (chordal tolerance) sufficient to represent curved features?
- Are model-based definition annotations (PMI) included where used?
- Are build parameters, machine ID, powder lot, and software versions captured in the part record?
- Is configuration management defined for design, process, and parameter changes?

### Conducting a Design Review

#### Roles and Responsibilities

| Role | Contribution |
| --- | --- |
| Design engineer (owner) | Presents the design, rationale, and evidence |
| AM process engineer | Assesses orientation, supports, build parameters, and machine capability |
| Materials engineer | Assesses properties, heat treatment, and powder controls |
| Stress / simulation analyst | Presents structural, thermal, and distortion results |
| Quality / NDT engineer | Assesses verification plan, inspection access, and acceptance criteria |
| Post-processing / machining lead | Assesses stock, fixturing, support removal, and finishing |
| Supply chain / cost analyst | Assesses cost, lead time, and vendor capability |
| Review chair (independent) | Ensures structure, resolves conflicts, records decisions |
| Safety / regulatory representative | Confirms compliance and process safety as required |

#### Review Process

1. **Preparation:** Distribute the design package and checklist ahead of time so reviewers assess independently.
2. **Presentation:** The owner presents requirements, design decisions, trade studies, and risk status.
3. **Systematic walk-through:** The chair steps through checklist categories; reviewers raise findings.
4. **Findings classification:** Each finding is recorded and categorized by severity.
5. **Disposition:** The review decides approve, approve with conditions, or reject.
6. **Action tracking:** Each action has an owner and due date, and closure is verified.
7. **Record:** Minutes, evidence, and decisions are archived under configuration control.

#### Finding Severity Scale

| Severity | Definition | Typical response |
| --- | --- | --- |
| Critical | Violates a safety or core requirement, or is not manufacturable as designed | Redesign; gate cannot pass |
| Major | Significant risk to quality, cost, or schedule | Corrective action before gate exit |
| Minor | Low-risk deviation or improvement opportunity | Action tracked; may close after gate |
| Observation | Advisory comment | Noted, no action required |

### Risk Assessment Integration

DfAM reviews pair naturally with **Failure Modes and Effects Analysis (FMEA)**, which scores each failure mode on severity (S), occurrence (O), and detection (D) to compute a risk priority number:

$$\text{RPN} = S \times O \times D$$

Each score is commonly on a 1–10 scale, so the RPN ranges from 1 to 1000. Some organizations prefer action-priority methods because RPN can rank very different risk profiles equally.

**Example AM-specific FMEA rows**

| Failure mode | Cause | Effect | S | O | D | RPN | Mitigation |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Internal channel blocked by trapped powder | Blind pocket, no drain path | Loss of flow function | 8 | 5 | 6 | 240 | Add drain holes; flow test and CT sampling |
| Recoater collision | Upward-warping thin wall | Build failure | 6 | 4 | 3 | 72 | Reorient; add anchoring supports; reduce layer area |
| Surface-breaking crack after machining | Residual stress, thin section | Fatigue failure | 9 | 3 | 5 | 135 | Stress relief before removal; penetrant inspection |
| Out-of-tolerance sealing face | As-built roughness and distortion | Leak | 7 | 5 | 2 | 70 | Machining stock; CMM check; leak test |

Here the highest RPN (240) identifies the powder-blockage mode as the first priority. These scores are illustrative and must be calibrated by the review team.

### Worked Example: Checklist Applied to a Heat Exchanger Bracket

**Scenario:** A titanium alloy bracket, produced by PBF-LB, features a topology-optimized body, an internal coolant channel, two mounting bosses with threaded holes, and a sealing flange.

| Category | Finding | Disposition |
| --- | --- | --- |
| Geometry | Wall at one rib is below the qualified minimum for the chosen layer thickness | Fail; thicken rib to the qualified value |
| Orientation | Sealing flange faces downward onto supports | Fail; reorient so flange is vertical or add machining stock and supports on a non-functional face |
| Supports | Internal channel has a flat roof requiring internal supports | Fail; change to a teardrop cross-section |
| Thermal | Large flat flange cross-section risks distortion | Action; add anchoring and stress relief before plate removal |
| Post-processing | Threaded holes are specified as-built | Fail; build undersized holes and tap or thread-mill after machining |
| Inspection | Channel has two openings; flow test and borescope are feasible | Pass |
| Powder removal | Single drain path at one end | Action; add a second port for flushing |
| Tolerances | Flange flatness 0.05 mm specified; as-built accuracy insufficient | Action; add 0.5 mm stock and machine after stress relief |
| Traceability | Serial number marked on sealing face | Fail; move to a low-stress, non-sealing pad |

The review outcome is **approve with conditions**: the design returns to the owner for redesign of four failed items, and the checklist is re-run before the build-readiness gate.

### Quantifying Review Effectiveness

Metrics let organizations improve their checklists over time:

| Metric | Definition | Use |
| --- | --- | --- |
| First-pass build success rate | Builds completed without failure / total builds | Indicates upstream DfAM quality |
| First-pass yield | Parts accepted without rework / parts built | Measures process and design robustness |
| Escape rate | Defects found after a gate that a checklist item should have caught | Identifies missing or weak items |
| Action closure time | Mean days from finding to verified closure | Tracks review follow-through |
| Design iterations per part | Redesign loops before release | Reflects early-stage review effectiveness |
| Review cycle time | Days from package submission to disposition | Detects review bottlenecks |

For first-pass build success rate:

$$\text{FPBS} = \frac{N_{success}}{N_{total}} \times 100\%$$

If 45 of 50 builds succeed, $\text{FPBS} = 90\%$. Track this by machine, material, and part family to find where DfAM guidance needs strengthening.

### Building and Maintaining Organization-Specific Checklists

1. **Start from standards and vendor guidelines** for the process and material, and treat them as a baseline.
2. **Add lessons learned** from failed builds, nonconformances, and customer feedback as new check items, each traceable to its source event.
3. **Qualify numeric thresholds** with design-of-experiment builds on the actual machine, using test artifacts and coupons.
4. **Tier the checklist** into a short screening list for early concept work and a detailed list for later gates.
5. **Separate by process** (PBF-LB, PBF-EB, DED, binder jetting, material extrusion, vat photopolymerization) to avoid irrelevant items that cause checklist fatigue.
6. **Control revisions:** record changes and the reason, and retire obsolete items.
7. **Integrate with tools:** where possible, automate objective checks (wall thickness, overhang, volume, tessellation quality) using CAD or build-preparation software, and reserve human review for judgment items.

**Automation candidates versus human judgment**

| Automatable | Requires human judgment |
| --- | --- |
| Minimum wall and feature size analysis | Is AM the right manufacturing choice? |
| Overhang and support-need detection | Trade-off between orientation options |
| Mesh integrity (watertight, normals, self-intersections) | Acceptable risk for a waived item |
| Build volume and nesting fit | Interpretation of simulation uncertainty |
| Support volume and build-time estimation | Qualification strategy for a new application |

### Common Pitfalls

- **Treating the checklist as paperwork:** items ticked without evidence give false assurance.
- **Single end-of-design review:** late reviews find problems when changes are costly.
- **Generic thresholds:** values copied from a different machine or material can be unsafe or needlessly conservative.
- **Missing downstream voices:** omitting post-processing, inspection, or supply chain misses the most common sources of rework.
- **No ownership of actions:** findings without owners or dates do not close.
- **Uncontrolled checklist versions:** past reviews cannot be reproduced or audited.
- **Checklist fatigue:** overlong or irrelevant lists reduce attention to critical items.
- **Waivers without risk acceptance:** a waived item must record who accepted the residual risk and why.

### Relevant Standards and Documents

Verify scope and current editions before relying on any of these:

- ISO/ASTM 52900: AM general principles and terminology
- ISO/ASTM 52910: requirements, guidelines, and recommendations for design for additive manufacturing
- ISO/ASTM 52920 and 52930: qualification principles and quality requirements for AM processes and equipment
- ISO/ASTM 52941 and related aerospace-oriented documents for acceptance and qualification of machines and parts
- ISO 9001 and AS9100: quality management systems, which define design review and configuration control expectations
- ISO 31000 and IEC 60812: risk management and FMEA methods
- Sector standards such as FDA guidance for 3D-printed medical devices, and industry-specific AM specifications

### Conclusion

DfAM checklists and design reviews convert distributed AM knowledge into a disciplined, auditable decision process. Checklists ensure that geometry, orientation, supports, thermal behavior, material, post-processing, inspection, and cost are all examined against evidence rather than assumption. Staged design reviews place decisions at the points where change is cheapest and where the right disciplines are present. Checklists that are process-specific, quantitatively calibrated to the actual machine, linked to risk analysis, and continuously improved from real failures give the greatest benefit. Reviews that end with owned, tracked actions and a controlled record turn individual design lessons into organizational capability.

**Next Steps**

- Draft a tiered checklist (screening and detailed) for a single process and material pair.
- Calibrate numeric thresholds using test artifacts built on the target machine.
- Define gate criteria, review roles, and a finding severity scale for the organization.
- Run a pilot review on an existing part and measure escape rate and action closure time.

**Related Topics**

- AM suitability screening and part selection
- Build orientation optimization and nesting
- Support structure design and removal strategies
- Distortion simulation and compensation
- Design for Inspection and Testability
- FMEA and risk management for additive manufacturing
- Process qualification and first article inspection
- Configuration management and digital thread for AM
- Cost modeling for additive manufacturing
- Automated DfAM analysis tools in CAD and build-preparation software