## Concept Generation and Trade-Off Evaluation for Tooling


### Overview and Scope

Concept generation and trade-off evaluation is the structured process of turning an application's requirements into a set of candidate end-effector (tooling) architectures. It then ranks them with explicit, defensible criteria and commits to one design (or a hybrid) before detailed engineering begins. It matters because tooling decisions made at this stage typically fix most of the downstream cost, cycle time, flexibility, and reliability of a robotic cell. Changing a gripper principle after the cell is built is expensive.

The scope covers:

- Grippers (mechanical, vacuum, magnetic, soft, adhesive)
- Process tools (welding torches, dispensers, deburring spindles, screwdrivers, sanders)
- Compliance and collision-protection devices
- Tool changers and multi-tool strategies
- Integrated sensing, utilities, and mounting interfaces

### Workflow Overview

```mermaid
flowchart LR
    R["Requirements and constraints"] --> F["Function decomposition"]
    F --> G["Concept generation"]
    G --> S["Screening (go / no-go)"]
    S --> W["Weighted evaluation"]
    W --> N["Sensitivity analysis"]
    N --> P["Prototype / simulation validation"]
    P --> D["Decision record"]
    N -.->|"ranking unstable"| G
    P -.->|"requirement gap found"| R
```

The loop-back arrows reflect that evaluation is iterative: unstable rankings or failed validation tests send the team back to generate better concepts or to sharpen the requirements.

### Requirements Definition

Concepts can only be judged against requirements that are measurable. Convert each stakeholder wish into a metric, a target value, and a priority (for example MoSCoW: Must, Should, Could, Won't).

| Category | Example Requirement | Metric | Priority |
| --- | --- | --- | --- |
| Functional | Pick housings from conveyor, place in fixture | Success rate ≥ 99.9 % | Must |
| Part | 3 variants, 90–140 mm OD, 1.8 kg max | Variant count, mass range | Must |
| Performance | Total cycle time | ≤ 8 s | Must |
| Accuracy | Placement repeatability into locating pins | ≤ ±0.05 mm | Must |
| Interface | Robot flange and payload | ISO 9409-1 pattern; tool + part ≤ robot rated payload | Must |
| Environment | Oily, coolant-wet surfaces; chips | IP rating, contamination tolerance | Must |
| Safety | Hold part on air/power loss | Fail-safe grip behavior | Must |
| Lifecycle | Service interval, spares | Cycles between maintenance | Should |
| Cost | Acquisition and operating cost | Relative cost index | Should |
| Flexibility | Changeover between variants | Changeover time | Should |

**Key Points**

- Separate hard constraints (pass/fail) from preferences (scored). Constraints are used in screening, preferences in weighted evaluation.
- Capture the part data first: geometry, mass, center of gravity, material, surface condition, tolerances, fragility, and lot-to-lot variation.
- Capture the robot data as well: rated payload, allowable wrist moment and inertia, reach, and repeatability.

### Function Decomposition

Break the tooling task into sub-functions, then generate solutions per sub-function. A typical gripper function structure:

1. **Acquire**: approach and make contact with the part
2. **Locate**: center or reference the part against the tool
3. **Hold**: generate and maintain a retention force or form-fit
4. **Compensate**: absorb misalignment, tolerances, and collisions
5. **Sense**: confirm presence, grip state, and part variant
6. **Release**: let go reliably without disturbing placement
7. **Interface**: mechanical, pneumatic/electrical, and control connection to the robot

### Concept Generation Methods

| Method | How It Works | Best Used For |
| --- | --- | --- |
| Morphological chart | List options per sub-function, then combine one from each row | Systematic coverage of the design space |
| Brainstorming / brainwriting | Divergent idea generation, individually then pooled | Early, unconstrained ideas |
| SCAMPER | Substitute, Combine, Adapt, Modify, Put to other use, Eliminate, Reverse | Improving a baseline concept |
| TRIZ contradiction matrix | Resolve conflicts such as "stiff but light" using inventive principles | Technical contradictions in finger and structure design |
| Biomimicry | Draw on biological grasping (gecko adhesion, octopus suction, fin-ray effect) | Compliant and adaptive grippers |
| Benchmarking / COTS survey | Review catalog grippers, changers, and process tools | Fast, low-risk baselines |
| Design catalogs and patterns | Reuse proven solution principles | Mature application classes |
| Analogy and lateral thinking | Borrow from other industries (packaging, CNC workholding) | Escaping fixation on familiar solutions |

Guidelines for good concept generation:

- Generate concepts before evaluating them, to avoid anchoring on the first idea.
- Include at least one "radical" concept (for example eliminating the gripper by using a fixture-integrated handoff) and at least one commercial off-the-shelf (COTS) baseline.
- Aim for a diverse set of principles, not variations of one principle.
- Combine the best sub-solutions into hybrid concepts after the first scoring pass.

### Solution Space for End-Effectors

**Example: Morphological Chart**

| Sub-function | Option 1 | Option 2 | Option 3 | Option 4 |
| --- | --- | --- | --- | --- |
| Grip principle | Friction jaws | Form-fit shaped jaws | Vacuum | Internal expanding mandrel |
| Actuation | Pneumatic piston | Servo-electric | Vacuum ejector / pump | Passive spring-adaptive |
| Centering | Parallel 2-jaw | Concentric 3-jaw | Fixed reference + clamp | Underactuated adaptive |
| Compensation | Rigid | Floating plate | Remote-center compliance | Soft finger pads |
| Sensing | Position switches | Analog position / force | Vacuum pressure switch | Vision / tactile |
| Interface | Fixed flange | Manual quick-change | Automatic tool changer | Multi-tool turret or dual gripper |

A concept is one path through the chart. For example, "friction jaws + pneumatic piston + parallel 2-jaw + floating plate + position switches + fixed flange" is a complete, low-complexity concept.

**Technology Comparison**

| Principle | Strengths | Limitations | Typical Fit |
| --- | --- | --- | --- |
| Pneumatic parallel / angular / 3-jaw | Fast, compact, high force-to-weight, low cost | Limited force/position control, requires compressed air | Rigid parts in high-volume work |
| Servo-electric gripper | Programmable stroke, force, speed; feedback | Higher cost, heavier at equal force, controller integration | Mixed-variant, force-sensitive handling |
| Hydraulic | Very high force | Leak risk, infrastructure, maintenance | Heavy payloads, forging/casting |
| Vacuum (cups, foam, ejector) | Single-sided access, gentle, flexible | Needs sealable surface; porous or oily parts are hard; air consumption | Sheets, boxes, panels, packaging |
| Magnetic (permanent, electro-permanent, electromagnet) | No moving parts, simple | Ferromagnetic parts only; residual magnetism, single-sheet separation issues | Steel sheet and bar |
| Soft / compliant fingers | Shape adaptation, fragile items | Lower force and positional accuracy, wear | Food, produce, irregular objects |
| Adhesive (electroadhesion, gecko-type) | Gentle on smooth/delicate surfaces | Contamination sensitivity, limited force | Wafers, films, glass |

The ratings above are generalizations. Specific products and configurations vary, so verify against current vendor data sheets.

```mermaid
flowchart TD
    S["Start: part and process data"] --> Q1{"Ferromagnetic part and magnet-safe process?"}
    Q1 -->|"Yes"| M["Candidate: magnetic gripper"]
    Q1 -->|"No"| Q2{"Smooth, non-porous, accessible surface?"}
    Q2 -->|"Yes"| V["Candidate: vacuum cups or foam pad"]
    Q2 -->|"No"| Q3{"Fragile or highly variable shape?"}
    Q3 -->|"Yes"| SF["Candidate: soft or adaptive fingers"]
    Q3 -->|"No"| Q4{"Features available for form-fit or internal grip?"}
    Q4 -->|"Yes"| FF["Candidate: shaped jaws or expanding mandrel"]
    Q4 -->|"No"| FR["Candidate: friction jaws with force control"]
    M --> E["Carry candidates into screening and scoring"]
    V --> E
    SF --> E
    FF --> E
    FR --> E
```

This decision logic is a prompt for generating candidates, not a final selector. Several branches can be valid at once, and each surviving candidate still goes through evaluation.

### Concept Screening

Screening removes concepts that fail a hard requirement before any scoring effort is spent.

- **Feasibility filters:** physical impossibility (vacuum on a porous casting with heavy leakage), payload exceedance, reach or collision infeasibility, missing utilities.
- **Go/no-go criteria:** each Must-priority requirement becomes a binary check.
- **Pugh matrix:** compare each concept to a datum (usually a COTS baseline) per criterion using +, 0, or −. It is fast and good for early pruning, but it ignores criterion importance.

### Quantitative Engineering Models

Evaluation quality depends on estimating each concept's performance with real calculations instead of intuition.

#### Friction Grip Force

For a parallel-jaw friction grip with $n_f$ friction contact faces, coefficient of friction $\mu$, safety factor $SF$, part mass $m$, gravity $g$, and the largest acceleration $a$ acting along the loaded direction:

$$F_g = \frac{SF \cdot m\,(g + a)}{n_f \cdot \mu}$$

For two opposed jaws, $n_f = 2$. Practical notes:

- Measure $\mu$ for the real finger-pad and part surface under actual contamination. Oil or coolant can reduce it substantially.
- Catalog gripping force is typically specified at a reference finger length or offset. Longer fingers reduce the effective force at the part.
- Shaped (form-fit) jaws reduce the required clamping force because geometry carries part of the load.
- Choose $SF$ according to application risk and applicable company or standards guidance. A value of 2 is a common starting point.

#### Vacuum Holding Force

For $n$ cups of effective diameter $d$ at vacuum level $\Delta P$ (differential pressure):

$$F_{vac} = n \cdot \Delta P \cdot \frac{\pi d^2}{4}$$

Vertical lift requires $F_{vac} \ge SF \cdot m\,(g + a)$. Side-loaded or shear-loaded parts additionally require $\mu F_{vac} \ge SF \cdot m \cdot a_h$, where $a_h$ is the horizontal acceleration. Leakage on rough or porous surfaces lowers the achievable $\Delta P$ below the pump's nominal rating, so derate accordingly.

#### Payload, Inertia, and Moment Budget

The robot must carry the tool plus the part:

$$m_{tool} + m_{part} \le m_{rated}$$

The load's center of gravity offset from the flange creates a wrist moment, and the tool's rotational inertia about the wrist axes loads the last joints:

$$I_{total} = \sum_i \left(I_{cg,i} + m_i d_i^2\right)$$

Compare the result with the robot manufacturer's permitted wrist inertia and moment charts. Heavy or long tooling reduces usable acceleration and increases cycle time even when it technically fits within the rated payload.

#### Finger Stiffness and Dynamics

Modeling a finger as a cantilever with end load $F$, length $L$, elastic modulus $E$, and rectangular cross-section ($I = \frac{bh^3}{12}$):

$$\delta = \frac{F L^3}{3 E I}$$

Deflection affects centering accuracy. Finger mass counts against the payload budget, which creates a stiffness-versus-mass trade-off. The first natural frequency of the finger,

$$f_n = \frac{1}{2\pi}\sqrt{\frac{k}{m_{eff}}}$$

should be well above the motion excitation frequencies to avoid ringing at placement.

#### Accuracy Stack-Up

Combine independent error contributors in two ways:

$$\epsilon_{wc} = \sum_i |\epsilon_i| \qquad\qquad \epsilon_{rss} = \sqrt{\sum_i \epsilon_i^2}$$

Worst-case ($\epsilon_{wc}$) is conservative. Root-sum-square ($\epsilon_{rss}$) assumes independent, roughly random errors and is more optimistic. State which method is used.

#### Cycle Time

$$t_{cycle} = t_{move} + t_{approach} + t_{grip} + t_{release} + t_{sensing} + t_{change}$$

Actuation and tool-change times often differ greatly between concepts. A tool changer adds $t_{change}$ per swap but can remove a separate station or cell.

#### Total Cost of Ownership

$$TCO = C_0 + \sum_{t=1}^{T} \frac{C_t}{(1+r)^t}$$

Here $C_0$ is initial cost (hardware, engineering, integration, commissioning) and $C_t$ is the year-$t$ operating cost (energy, consumables, maintenance, downtime). The discount rate is $r$ over horizon $T$. Compressed-air consumption, vacuum generation, and wear parts such as suction cups and finger pads belong in $C_t$.

#### Reliability and Availability

$$A = \frac{MTBF}{MTBF + MTTR}$$

Concepts with fewer moving parts and easy-to-swap wear items improve availability through lower MTTR (mean time to repair), even when MTBF (mean time between failures) is similar.

### Multi-Criteria Evaluation Methods

#### Weighted Decision Matrix

Each criterion $i$ gets a weight $w_i$ with $\sum_i w_i = 1$. Each concept $j$ gets a score $s_{ij}$ per criterion on a consistent scale (for example 1–5). The overall score is:

$$S_j = \sum_i w_i \, s_{ij}$$

Scoring should be anchored to defined levels (for example, "5 = repeatability ≤ 0.02 mm, 3 = ≤ 0.05 mm, 1 = > 0.1 mm") instead of impressions. Where measurable quantities exist, map them through a utility function rather than assigning scores by feel.

#### Deriving Weights with Pairwise Comparison (AHP)

Pairwise comparison of criteria on a 1–9 scale yields weights from the principal eigenvector (often approximated with row geometric means). Consistency is checked with:

$$CI = \frac{\lambda_{max} - n}{n - 1} \qquad\qquad CR = \frac{CI}{RI}$$

A consistency ratio $CR < 0.10$ is the conventional acceptance threshold.

**Example**

Compare Accuracy (A), Cycle time (C), Cost (K) with pairwise matrix rows $[1, 3, 5]$, $[1/3, 1, 2]$, $[1/5, 1/2, 1]$.

**Output**

- Row geometric means: 2.466, 0.874, 0.464 (sum 3.804)
- Normalized weights: Accuracy ≈ 0.648, Cycle time ≈ 0.230, Cost ≈ 0.122
- $\lambda_{max} \approx 3.004$, $CI \approx 0.002$, with $RI = 0.58$ for $n = 3$, giving $CR \approx 0.003$ (consistent)

#### TOPSIS

TOPSIS ranks concepts by closeness to an ideal solution. Normalize ($r_{ij} = x_{ij} / \sqrt{\sum_i x_{ij}^2}$), weight ($v_{ij} = w_j r_{ij}$), compute distances to the ideal best $d_i^+$ and worst $d_i^-$, then rank by:

$$C_i = \frac{d_i^-}{d_i^+ + d_i^-}$$

It works directly on measured quantities and avoids subjective 1–5 scoring.

#### Quality Function Deployment (House of Quality)

QFD maps customer needs to engineering characteristics (such as grip force, stroke, mass, and response time), weighted by importance and relationship strength. It clarifies which technical parameters matter most before concepts are scored.

#### Risk Screening with FMEA

For each concept, list failure modes (part slip, vacuum loss, finger wear, tool-changer misalignment, air loss) and rate severity $S$, occurrence $O$, and detection $D$:

$$RPN = S \cdot O \cdot D$$

RPN has known limitations, notably that different combinations can produce the same product, so review high-severity items individually regardless of RPN.

### Worked Example

**Scenario:** A six-axis robot with a 10 kg rated payload picks die-cast aluminum housings (1.8 kg maximum, three variants from 90 to 140 mm OD, machined central bore) from a conveyor and places them onto fixture locating pins. The target cycle time is 8 s with ±0.05 mm placement repeatability. Surfaces are oily and slightly porous.

#### Concept Set

- **A:** Pneumatic parallel 2-jaw with custom shaped fingers
- **B:** Servo-electric parallel 2-jaw with programmable stroke and force
- **C:** Pneumatic internal expanding mandrel gripping the bore
- **D:** Pneumatic concentric 3-jaw with tailored jaws
- **E:** Multi-cup vacuum gripper (screened out)

#### Screening

Concept E fails the contamination constraint. Oil film and surface porosity make a reliable vacuum seal doubtful, so E is rejected at go/no-go. A, B, C, and D pass all hard constraints.

#### Grip Force Check

Friction jaws on an oily aluminum part, assuming $\mu = 0.2$ (to be confirmed by measurement), $m = 1.8$ kg, $a = 5$ m/s², $SF = 2$, and $n_f = 2$:

$$F_g = \frac{2 \times 1.8 \times (9.81 + 5)}{2 \times 0.2} \approx 133\ \text{N}$$

This is the required force at the part contact, so the gripper must provide it at the actual finger offset. Shaped jaws that partially form-fit the housing can reduce this figure.

#### Accuracy Budget

Contributors: robot repeatability 0.02 mm, gripper centering repeatability 0.03 mm, datum feature variation 0.02 mm.

- Worst case: $0.02 + 0.03 + 0.02 = 0.07$ mm (exceeds ±0.05)
- RSS: $\sqrt{0.02^2 + 0.03^2 + 0.02^2} \approx 0.041$ mm (within ±0.05)

The result depends on the stack-up method, so the team must decide which one the requirement implies. Alternatively, add a lead-in chamfer or compliance element to relax the placement requirement.

#### Weighted Evaluation

Weights: Accuracy 0.25, Flexibility 0.15, Cycle time 0.15, Contamination robustness 0.15, TCO 0.15, Integration complexity 0.10, Maintainability 0.05. Scores use a 1–5 scale.

| Criterion (weight) | A | B | C | D |
| --- | --- | --- | --- | --- |
| Accuracy (0.25) | 3 | 4 | 5 | 4 |
| Flexibility (0.15) | 2 | 5 | 2 | 3 |
| Cycle time (0.15) | 5 | 4 | 4 | 4 |
| Contamination (0.15) | 4 | 3 | 3 | 4 |
| TCO (0.15) | 5 | 3 | 4 | 4 |
| Integration (0.10) | 4 | 3 | 3 | 4 |
| Maintainability (0.05) | 4 | 4 | 3 | 4 |
| **Weighted total** | **3.75** | **3.75** | **3.65** | **3.85** |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" role="img" aria-label="Weighted score by concept (svg_diagram)">
<title>Weighted Score by Concept (svg_diagram)</title>
<rect x="0" y="0" width="640" height="340" fill="#ffffff" />
<text x="320" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Weighted Score by Concept (svg_diagram)</text>
<line x1="80" y1="260" x2="600" y2="260" stroke="#444444" stroke-width="1.5" />
<line x1="80" y1="60" x2="80" y2="260" stroke="#444444" stroke-width="1.5" />
<line x1="80" y1="220" x2="600" y2="220" stroke="#dddddd" stroke-width="1" />
<line x1="80" y1="180" x2="600" y2="180" stroke="#dddddd" stroke-width="1" />
<line x1="80" y1="140" x2="600" y2="140" stroke="#dddddd" stroke-width="1" />
<line x1="80" y1="100" x2="600" y2="100" stroke="#dddddd" stroke-width="1" />
<line x1="80" y1="60" x2="600" y2="60" stroke="#dddddd" stroke-width="1" />
<text x="72" y="264" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#444444">0</text>
<text x="72" y="224" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#444444">1</text>
<text x="72" y="184" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#444444">2</text>
<text x="72" y="144" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#444444">3</text>
<text x="72" y="104" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#444444">4</text>
<text x="72" y="64" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#444444">5</text>
<rect x="110" y="110" width="80" height="150" fill="#4a7ebb" />
<rect x="225" y="110" width="80" height="150" fill="#4a7ebb" />
<rect x="340" y="114" width="80" height="146" fill="#4a7ebb" />
<rect x="455" y="106" width="80" height="154" fill="#2e9e6b" />
<text x="150" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">3.75</text>
<text x="265" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">3.75</text>
<text x="380" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">3.65</text>
<text x="495" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">3.85</text>
<text x="150" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">A: Pneumatic 2-jaw</text>
<text x="265" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">B: Servo-electric</text>
<text x="380" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">C: Expanding mandrel</text>
<text x="495" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">D: Pneumatic 3-jaw</text>
<text x="320" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#666666">Scores out of 5; differences are small relative to scoring uncertainty</text>
</svg>

#### Sensitivity Analysis

The scores are close, so the ranking must be tested. Raise the flexibility weight to $w_f$ and rescale all other weights proportionally to keep the sum at 1. Concept D and Concept B scores then become:

$$S_D = \frac{1 - w_f}{0.85} \times 3.40 + 3\,w_f \qquad\qquad S_B = \frac{1 - w_f}{0.85} \times 3.00 + 5\,w_f$$

Setting $S_D = S_B$ gives $w_f \approx 0.19$.

**Output**

- At nominal flexibility weight 0.15, D leads (3.85 vs 3.75).
- Above a flexibility weight of about 0.19, the servo-electric concept B overtakes D.
- At $w_f = 0.30$: A ≈ 3.44, B ≈ 3.97, C ≈ 3.36, D ≈ 3.70, so B ranks first.

The decision therefore hinges on how much the business values variant flexibility. A shift from 0.15 to 0.19 reverses the winner.

**Conclusion (Worked Example)**

The weighted matrix does not justify a confident pick between D and B on its own. The correct next steps are to confirm the flexibility weighting with stakeholders (will new variants be added?), measure the real friction coefficient on oily parts, and prototype D and B finger sets for a grip-reliability trial.

### Sensitivity and Robustness of the Decision

- **One-at-a-time weight sweeps:** vary each weight across a plausible range and record ranking changes.
- **Scoring uncertainty:** treat each score as a range (for example ±1 point) and check whether the winner persists.
- **Monte Carlo weights/scores:** sample weights and scores from distributions and report the probability that each concept ranks first. This is a more honest output than a single total.
- **Rank reversal:** adding or removing a concept can change relative rankings in some methods (notably AHP variants). Re-run the analysis whenever the concept set changes.
- **Correlated criteria:** avoid scoring the same underlying property twice (for example "cost" and "complexity" when complexity is only a proxy for cost), which silently over-weights it.

### Validation Before Commitment

Evaluation produces a ranked hypothesis. Evidence confirms it.

- **Simulation:** reachability, collision checking, and cycle-time simulation in the robot cell model, plus finite element analysis (FEA) of fingers and brackets.
- **Rapid prototyping:** 3D-printed finger sets or adapter plates for fit and function trials.
- **Grip trials:** run repeated pick-place cycles with real, contaminated parts. With zero failures in $n$ independent trials, the 95 % upper confidence bound on the failure probability is approximately:

$$p_{upper} \approx \frac{3}{n}$$

For example, 300 failure-free trials supports a bound of roughly 1 %. Demonstrating 99.9 % reliability therefore needs thousands of trials, so plan test effort accordingly.

- **Vendor trials:** request loan units or application engineering support for COTS candidates.

### Safety and Standards Considerations

- **Fail-safe holding:** the tool should retain the part on loss of air, vacuum, or power (spring-biased jaws, check valves, or vacuum reservoirs) where dropping a part is hazardous.
- **Industrial robot safety:** consult the currently applicable editions of ISO 10218-1 and ISO 10218-2, and for collaborative operation the force and pressure guidance (ISO/TS 15066 and its successors in current editions). Gripper clamping force, sharp edges, and part hazards must be assessed as part of the whole application.
- **Mounting interface:** ISO 9409-1 defines the standard mechanical flange pattern for robot-to-tool attachment. Matching it simplifies swapping tools and robots.
- **Tool changers:** consult ISO 11593 for terminology and characteristics of automatic end-effector exchange systems. Evaluate locking safety (the lock must hold on power loss), repeatability, and utility pass-through.
- **Safety-related control:** hold-force monitoring and release interlocks may need to meet a performance level under ISO 13849-1, depending on risk assessment.

### Documentation and Traceability

A concept decision should be reviewable months later.

- **Decision record:** problem statement, requirements, concepts considered, screening results, criteria and weights with rationale, scores with evidence, sensitivity results, and the chosen option.
- **Assumption log:** friction coefficients, air supply pressure, cycle-time assumptions, and expected variant roadmap, each with an owner and a verification plan.
- **Requirements traceability:** map each requirement to the concept feature that satisfies it and the test that proves it.

### Common Pitfalls

- Scoring concepts before the requirements are measurable, so criteria become opinions.
- Fixating on a familiar technology and generating variants of it instead of diverse principles.
- Treating small differences in weighted totals as decisive without sensitivity analysis.
- Ignoring operating costs (air consumption, wear parts, downtime) and comparing only purchase price.
- Overlooking robot-side limits (wrist moment, inertia, utility routing) until late in integration.
- Selecting on nominal catalog values instead of measured performance on the actual part and surface condition.
- Neglecting changeover and future variants, which makes a lowest-cost concept the most expensive over the product's life.
- Excluding maintenance access and spare strategy from the evaluation.

**Key Points**

- Start from measurable requirements, then separate hard constraints from scored preferences.
- Generate diverse concepts using decomposition and a morphological chart, and include a COTS baseline.
- Screen with go/no-go checks first. Score only the survivors.
- Back scores with calculations (grip force, payload and inertia, accuracy stack-up, cycle time, TCO) instead of impressions.
- Use weighted matrices, AHP, TOPSIS, QFD, and FMEA for structure, and always test ranking robustness with sensitivity analysis.
- Treat the result as a hypothesis to validate with simulation and physical trials before committing.
- Record decisions, assumptions, and evidence for traceability.

**Conclusion**

Good tooling concept selection is a disciplined loop of requirement definition, broad generation, quantitative estimation, structured scoring, robustness checking, and physical validation. The method matters more than any single scoring tool. A transparent, tested decision keeps the rationale defensible when requirements shift, and it keeps costly late-stage tooling changes from occurring.

**Related Topics**

- Gripper force and finger design calculations
- Vacuum system sizing (ejectors versus pumps, cup selection)
- Tool changer selection and utility pass-through
- Compliance devices and collision protection
- Force/torque and tactile sensing integration
- Robot payload, inertia, and load-diagram analysis
- Design for manufacturing and assembly of custom fingers
- Risk assessment and functional safety for end-effectors
- Simulation-based cell validation and digital twins
- Total cost of ownership and payback analysis