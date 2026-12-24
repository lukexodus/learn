## Electric and pneumatic actuation trade studies


### Purpose and Scope

An actuation trade study is a structured, documented comparison of candidate actuation architectures against weighted requirements. It ends in a decision that can be defended and revisited. For end effectors (parallel and angular grippers, tool-changer locks, vacuum generators, compliance devices, screwdriving and process heads), the usual candidates are:

- **Pneumatic:** compressed-air pistons, vanes, diaphragms, Venturi ejectors, soft inflatable actuators.
- **Electric:** motor-driven mechanisms using brushed DC, BLDC, stepper, voice-coil or linear motors, with lead screws, cams, racks, planetary or strain-wave gearing.
- **Hybrid:** electric fingers with a pneumatic tool-changer lock, pneumatic grippers with proportional pressure control, servo-pneumatic axes, or an electric vacuum pump feeding pneumatic-style cups.

Hydraulic actuation is rarely used in end effectors and is outside this scope. The scope covers requirement capture, first-order sizing models, energy and lifecycle cost, weighted scoring with sensitivity analysis, risk review and verification testing.

**Key Points**

- A trade study compares architectures at the application level (supply, tubing or cabling, controls, diagnostics, maintenance), not catalogue part-to-part.
- Define pass/fail gates (force, stroke, cycle time, environment, safety behavior) before scoring. A candidate that fails a gate is not rescued by a high weighted score elsewhere.
- Pneumatic actuation is typically strong in force per unit size and weight at the tool, simplicity, low unit cost, passive compliance and robustness to harsh environments.
- Electric actuation is typically strong in programmable force, speed and stroke, quick changeover, diagnostics, energy efficiency at low duty, and independence from an air supply.
- Energy cost at the single-gripper level is often small. Differences usually come from capital cost, changeover flexibility, uptime and infrastructure, so model total cost of ownership (TCO) instead of electricity alone.
- Always run sensitivity analysis on weights. If the winner flips with a small weight change, the decision needs measurement or prototyping.
- Document assumptions, because every number in a trade study (cost, air price, duty cycle) is an input that changes the answer.

### Technology Baselines

#### Pneumatic Actuation

A pneumatic end-effector circuit typically consists of a compressed-air source (compressor, receiver, dryer), air preparation (filter, regulator, optional lubricator), directional valves (3/2, 5/2, 5/3, or proportional), flow controls and silencers, tubing and fittings, and the actuator itself (piston gripper, rotary vane, diaphragm, ejector). Sensing usually consists of magnetic reed or Hall switches on the piston, pressure switches, vacuum switches, and sometimes analog position sensors.

Units and references:

- 1 bar = 100 kPa = 0.1 MPa. Pressure may be gauge ($p_g$) or absolute ($p_{abs}=p_g+p_{atm}$), and mixing them is a frequent error.
- Air volumes are quoted as free air delivery (FAD) or normal liters (ANR/Nl), referenced to a standard atmosphere (see ISO 8778). Reference conditions differ between vendors, so check the datasheet.

The piston force, including mechanism efficiency $\eta$ (friction, seals, kinematics), is:

$$F=p_gA\eta-F_{spring}$$

where $A$ is the effective piston area. For the annular (rod) side, use $A_{ann}=A_{cap}-A_{rod}$. For a wedge, lever or toggle gripper, multiply by the mechanical advantage as well.

For choked flow, ISO 6358 models mass flow through a component using sonic conductance $C$ and critical pressure ratio $b$:

$$q_m=C\rho_0p_1\sqrt{\frac{T_0}{T_1}}\quad\text{for}\quad\frac{p_2}{p_1}\le b$$

Actuator speed is flow-limited:

$$v=\frac{Q_{act}}{A}$$

For example, a 20 mm bore ($A=3.14\times10^{-4}\,m^2$) at 0.5 m/s needs about $1.57\times10^{-4}\,m^3/s$ (about 9.4 L/min) at working pressure. At 5 bar gauge, that is about 56 L/min of free air. The valve, tubing and silencer must pass this flow without a large pressure drop, otherwise the delivered force and speed fall below the catalogue value.

Air compressibility makes the actuator behave like a gas spring. For small displacements, with adiabatic index $\gamma\approx1.4$, trapped volume $V$ and absolute pressure $p_{abs}$:

$$k_{pneu}=\frac{\gamma p_{abs}A^2}{V}$$

For $A=3.14\times10^{-4}\,m^2$, $p_{abs}=6.01\times10^5\,Pa$ and $V=10\,mL$, $k_{pneu}\approx8.3\,N/mm$. This is a first-order estimate that ignores leakage and valve dynamics. It explains why pneumatic grippers are naturally compliant and absorb impact, and also why they are poor at holding a precise intermediate position.

Control options span a range. Binary on/off valves with mechanical end stops are the cheapest and most repeatable for fixed strokes. Proportional pressure regulators allow adjustable grip force (for example, a force reduction for fragile parts). Servo-pneumatic axes with proportional valves and position feedback give programmable positioning, but at higher cost and tuning effort. Achievable accuracy depends on the hardware, so use datasheet values.

#### Electric Actuation

An electric gripper typically combines a motor (BLDC, brushed DC or stepper), a transmission (lead or ball screw, rack and pinion, cam, planetary or strain-wave gearing), a drive and controller (often integrated), position feedback (encoder, hall sensors, potentiometer) and an interface (digital I/O, IO-Link, fieldbus). Grip force follows from motor torque. For a lead-screw gripper with motor torque $\tau$, reduction ratio $G$, screw lead $\ell$ (m/rev) and overall efficiency $\eta$:

$$F_{grip}=\frac{2\pi\eta G\tau}{\ell}$$

Force estimated from motor current is limited by how much efficiency $\eta$ varies with temperature, speed, direction and wear. If force accuracy matters, specify a direct force measurement (strain gauge or load cell) or confirm the vendor's force-repeatability data.

Dynamic performance is limited by torque, inertia and heating. Inertia matching and reflected inertia for a load inertia $J_L$ and motor inertia $J_m$ are:

$$J_{refl}=\frac{J_L}{G^2},\qquad G_{opt}=\sqrt{\frac{J_L}{J_m}}$$

Thermal duty limits the repeated peak, so the RMS current over a cycle must remain below the continuous rating:

$$I_{rms}=\sqrt{\frac{1}{T}\int_0^Ti^2\,dt}\le I_{cont}$$

Behavioral notes vary by design. A self-locking transmission (high-ratio worm or screw) retains grip without power or holding current, whereas a backdrivable transmission does not. Stall against a part is allowed for some servo grippers (within a duty and time limit) but is stressful for others, so check the datasheet.

#### Hybrid and Alternative Architectures

| Architecture | Description | Typical reason to choose it |
| --- | --- | --- |
| Pneumatic gripper with proportional regulator | Grip force set electrically via pressure | Soft force control while keeping simple, low-cost actuators |
| Servo-pneumatic axis | Proportional valves plus position sensor | Large stroke and force with programmable position |
| Electric fingers plus pneumatic tool-changer lock | Split by function | Existing air at the tool changer, programmable gripping |
| Electric vacuum pump or blower instead of Venturi ejector | Vacuum without continuous air consumption | Efficiency, mobile platforms, large flow |
| Pneumatic soft gripper | Inflatable elastomer fingers | Delicate or irregular items, passive conformity |
| Electro-permanent magnet or electroadhesion | Electrically switched holding | Ferrous parts or flat surfaces without air or vacuum |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 260" width="900" height="260" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Pneumatic and electric actuation chains (svg_diagram)</title>
<rect width="900" height="260" fill="#ffffff" />
<text x="450" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Pneumatic and electric actuation chains (svg_diagram)</text>
<text x="10" y="50" font-size="12" font-weight="bold" fill="#92400e">Pneumatic chain</text>
<rect x="10" y="58" width="125" height="56" rx="6" fill="#fde68a" stroke="#92400e" stroke-width="1.5" />
<text x="72" y="82" text-anchor="middle" font-size="11" fill="#111111">Compressor +</text>
<text x="72" y="98" text-anchor="middle" font-size="11" fill="#111111">dryer / receiver</text>
<rect x="160" y="58" width="125" height="56" rx="6" fill="#fde68a" stroke="#92400e" stroke-width="1.5" />
<text x="222" y="82" text-anchor="middle" font-size="11" fill="#111111">Filter /</text>
<text x="222" y="98" text-anchor="middle" font-size="11" fill="#111111">regulator</text>
<rect x="310" y="58" width="125" height="56" rx="6" fill="#fde68a" stroke="#92400e" stroke-width="1.5" />
<text x="372" y="82" text-anchor="middle" font-size="11" fill="#111111">Valve manifold</text>
<text x="372" y="98" text-anchor="middle" font-size="11" fill="#111111">(on/off or prop.)</text>
<rect x="460" y="58" width="125" height="56" rx="6" fill="#fde68a" stroke="#92400e" stroke-width="1.5" />
<text x="522" y="82" text-anchor="middle" font-size="11" fill="#111111">Tubing +</text>
<text x="522" y="98" text-anchor="middle" font-size="11" fill="#111111">fittings</text>
<rect x="610" y="58" width="125" height="56" rx="6" fill="#fde68a" stroke="#92400e" stroke-width="1.5" />
<text x="672" y="82" text-anchor="middle" font-size="11" fill="#111111">Piston +</text>
<text x="672" y="98" text-anchor="middle" font-size="11" fill="#111111">jaws</text>
<rect x="760" y="58" width="125" height="56" rx="6" fill="#e5e7eb" stroke="#374151" stroke-width="1.5" />
<text x="822" y="90" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Part</text>
<line x1="135" y1="86" x2="158" y2="86" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow2)" />
<line x1="285" y1="86" x2="308" y2="86" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow2)" />
<line x1="435" y1="86" x2="458" y2="86" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow2)" />
<line x1="585" y1="86" x2="608" y2="86" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow2)" />
<line x1="735" y1="86" x2="758" y2="86" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow2)" />
<text x="10" y="134" font-size="11" fill="#111111">Feedback: reed/Hall switch, pressure or vacuum switch, optional analog position</text>
<text x="10" y="160" font-size="12" font-weight="bold" fill="#1e3a8a">Electric chain</text>
<rect x="10" y="168" width="125" height="56" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="1.5" />
<text x="72" y="192" text-anchor="middle" font-size="11" fill="#111111">24/48 V supply</text>
<text x="72" y="208" text-anchor="middle" font-size="11" fill="#111111">+ protection</text>
<rect x="160" y="168" width="125" height="56" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="1.5" />
<text x="222" y="192" text-anchor="middle" font-size="11" fill="#111111">Controller +</text>
<text x="222" y="208" text-anchor="middle" font-size="11" fill="#111111">fieldbus / IO-Link</text>
<rect x="310" y="168" width="125" height="56" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="1.5" />
<text x="372" y="192" text-anchor="middle" font-size="11" fill="#111111">Motor drive</text>
<text x="372" y="208" text-anchor="middle" font-size="11" fill="#111111">(current loop)</text>
<rect x="460" y="168" width="125" height="56" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="1.5" />
<text x="522" y="192" text-anchor="middle" font-size="11" fill="#111111">Motor +</text>
<text x="522" y="208" text-anchor="middle" font-size="11" fill="#111111">transmission</text>
<rect x="610" y="168" width="125" height="56" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="1.5" />
<text x="672" y="192" text-anchor="middle" font-size="11" fill="#111111">Screw / cam +</text>
<text x="672" y="208" text-anchor="middle" font-size="11" fill="#111111">jaws</text>
<rect x="760" y="168" width="125" height="56" rx="6" fill="#e5e7eb" stroke="#374151" stroke-width="1.5" />
<text x="822" y="200" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Part</text>
<line x1="135" y1="196" x2="158" y2="196" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow2)" />
<line x1="285" y1="196" x2="308" y2="196" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow2)" />
<line x1="435" y1="196" x2="458" y2="196" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow2)" />
<line x1="585" y1="196" x2="608" y2="196" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow2)" />
<line x1="735" y1="196" x2="758" y2="196" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow2)" />
<text x="10" y="244" font-size="11" fill="#111111">Feedback: encoder, motor current, temperature, optional load cell</text>
</svg>

### Trade Study Method

#### Process

```mermaid
flowchart TD
    A["1. Capture requirements and constraints"] --> B["2. Enumerate candidate architectures"]
    B --> C{"3. Pass/fail gates satisfied?"}
    C -- "No" --> X["Discard or modify candidate"]
    X --> B
    C -- "Yes" --> D["4. Quantitative models: force, speed, energy, mass, life"]
    D --> E["5. Weighted scoring and sensitivity analysis"]
    E --> F{"6. Winner robust to weight changes?"}
    F -- "No" --> G["Prototype and measure the discriminating criteria"]
    G --> D
    F -- "Yes" --> H["7. Risk review: FMEA, safety behavior, supply chain"]
    H --> I["8. Decision record and design baseline"]
```

#### Step Details

1. **Capture requirements.** Record quantities with units and tolerances. These include grip force range and its tolerance, part mass and friction, stroke and part-size range, cycle time, duty (cycles per hour, hours per year), environment (temperature, washdown, dust, hazardous area), safety behavior on loss of power or air, interface and controls, payload budget of the robot flange, mounting envelope, noise limit, service-life target and budget.
2. **Enumerate candidates.** Include at least one of each family plus a hybrid, and one option for "keep the incumbent" so the cost of change is visible.
3. **Apply gates.** A gate is a hard requirement (for example, "retain the part for 10 s after power loss" or "operate in an ATEX zone"). Gates remove candidates before weights can mask a failure.
4. **Build quantitative models.** Use first-order models for force, flow, energy, mass, life and cost. Models expose assumptions and are easy to update.
5. **Score with a weighted sum.** Define scale anchors so scores are repeatable, for example 1 = fails the need, 3 = meets the need, 5 = exceeds the need with margin.
6. **Test sensitivity.** Sweep each major weight, and vary key inputs (air cost, duty cycle, maintenance interval) across a plausible range.
7. **Review risk.** Use an FMEA-style table, covering power/air loss, contamination, wear-out, obsolescence, single-source supply and integration effort.
8. **Record the decision.** Capture requirements, candidates, assumptions, scores, sensitivity results, risks and the conditions under which the decision should be revisited.

#### Weighting and Scoring Methods

| Method | Use | Caution |
| --- | --- | --- |
| Pugh matrix (relative to a baseline: better, same, worse) | Early screening with little data | Hides magnitude of differences |
| Weighted sum (weights sum to 1, scores 1–5) | Standard decision matrix | Sensitive to weights, so always sweep them |
| Pairwise comparison (AHP-style) | Deriving defensible weights from stakeholder judgments | Needs a consistency check of the judgments |
| Utility functions or normalized metrics | When criteria have measurable values (watts, grams) | Requires agreeing on utility curves |
| Monte Carlo on inputs | Uncertain cost and duty assumptions | Output is only as good as the input distributions |

Avoid double counting. If TCO already includes energy and maintenance, do not also score them as separate criteria with large weights.

### Evaluation Criteria in Detail

The table summarizes typical tendencies, which vary by product and application. Treat them as prompts for discriminating questions, not as facts about any particular product.

| Criterion | Pneumatic tendency | Electric tendency | Discriminating question |
| --- | --- | --- | --- |
| Force range | High force for small envelope | Limited by motor, gearing and thermal duty | Is peak force needed, and for how long? |
| Force control | Pressure-based, coarse unless proportional | Current/torque-based, programmable, adjustable per part | Do parts vary or need a force recipe? |
| Stroke and positioning | Fixed strokes with hard stops; intermediate positions are difficult | Programmable stroke and intermediate positions | How many part sizes and stops are required? |
| Speed and cycle time | Fast on/off motion, bounded by valve and flow | Bounded by motor torque, inertia and thermal duty | What is the required cycle time at full force? |
| Compliance | Inherent softness (gas spring) | Needs software or mechanical compliance | Is crash tolerance or part float needed? |
| Mass and envelope at wrist | Light actuator, plus valves and tubing | Heavier actuator plus drive; one cable | What is the payload and moment budget? |
| Energy | Continuous cost of compressed air, inefficient end to end | Draws power mostly when moving or holding | What are duty cycle and idle fraction? |
| Infrastructure | Needs compressor, dryer, distribution, maintenance | Needs power and communications only | Is air already available at the cell? |
| Environment | Tolerates heat, dust, washdown and explosive atmospheres well when selected properly | Sealed units are available; harsh or hazardous areas need rated designs | What IP rating, temperature, ATEX zone applies? |
| Cleanliness | Exhaust may carry oil mist or particles unless filtered or ducted | Grease and wear particles unless sealed | What cleanliness class is required? |
| Safety on loss of power | Depends on valve type and mechanism (spring return, check valve, locking piston) | Depends on transmission (self-locking, brake) | What must happen at power or air loss? |
| Diagnostics | Basic (switches), more with smart sensors | Rich (current, position, temperature, cycle counts) | Is predictive maintenance or data logging required? |
| Maintenance and life | Seals, filters, condensate, leaks | Bearings, gearing, cable flex, electronics | What is the service interval target and who performs it? |
| Noise | Exhaust noise unless silenced | Typically quieter | Is there a noise limit? |
| Flexibility and scalability | Hardware changes for new strokes or forces | Software parameters | How often does the product change? |
| Mobile platforms | Needs onboard compressor or reservoir | Battery compatible | Is the robot on an AMR or AGV? |
| Cost | Low unit cost, plus infrastructure cost (often shared) | Higher unit cost, lower infrastructure cost | What is the 5-year TCO including infrastructure? |

#### Safety and Failure-State Considerations

For every candidate, define the behavior at loss of power, loss of air, E-stop, brownout and restart, and check it against the risk assessment. For example, a spring-closed pneumatic gripper retains the part when air is lost but may not open, and a single-acting piston with a check valve retains pressure for a limited time while leakage drains it. An electric gripper with a self-locking drive holds a part without power but a backdrivable drive releases it. Locking and holding behavior is a gate criterion, not a score.

Relevant standards (verify the edition in force before citing): ISO 4414 (pneumatic fluid power safety requirements), ISO 13849-1/-2 (safety-related parts of control systems), ISO 10218-1/-2 (industrial robot safety; the 2025 revision incorporates collaborative-operation requirements formerly in ISO/TS 15066), ISO 8573-1 (compressed-air purity classes), ISO 6358 (pneumatic flow-rate characteristics), ISO 8778 (standard reference atmosphere), ISO 11593 (automatic end-effector exchange systems), IEC 60529 (IP ratings), and the EU ATEX product directive 2014/34/EU for explosive atmospheres. In the EU, Machinery Regulation 2023/1230 is scheduled to replace the Machinery Directive; verify its application date for your project.

### Quantitative Models

All models below are first-order estimates for comparing options. Real behavior varies with product, supply conditions, wiring or tubing, temperature and wear, so confirm critical numbers against datasheets and measurements.

#### Pneumatic Force and Bore Selection

To select a bore for a required force $F_{req}$ at available gauge pressure $p_g$ and mechanism efficiency $\eta$:

$$A_{req}=\frac{F_{req}}{p_g\eta},\qquad D_{min}=\sqrt{\frac{4A_{req}}{\pi}}$$

Use the pressure that is actually available at the actuator during motion, not the regulator setting. Pressure drop through valves, tubing and fittings can be substantial at high flow.

#### Air Consumption

The free-air volume consumed per stroke is the pressurized volume (cylinder chamber plus tubing and valve dead volume) multiplied by the pressure ratio:

$$V_{FAD}=\frac{p_g+p_{atm}}{p_{atm}}\,V_{fill}$$

Dead volume in tubing often exceeds the cylinder volume for small grippers. A 1 m length of 4 mm inside-diameter tubing holds about 12.6 mL, which is more than a 20 mm bore piston with a 12 mm stroke (about 3.8 mL). Mounting the valve at the gripper (a short tubing run) reduces both air consumption and response time.

Compressed-air energy is commonly cited at roughly 0.1 to 0.15 kWh per cubic meter of free air for typical industrial compressor systems. Actual values depend on pressure, compressor type, load profile and distribution losses, so use the plant's measured number where available. Leakage is a further, often substantial, share of total air use in many plants, so include a leak allowance for each fitting and moving joint.

#### Vacuum Handling

For vacuum cups, the holding force and payload limit are:

$$F_{total}=N\,\Delta p\,A_{cup},\qquad m_{max}=\frac{F_{total}}{SF\cdot g}$$

where $N$ is the number of cups, $\Delta p$ is the vacuum level (pressure difference), $A_{cup}$ is the effective sealing area and $SF$ is a safety factor. Vendor guidance for $SF$ spans roughly 1.5 to 4 depending on orientation, acceleration and surface condition, so use the cup manufacturer's recommendation. Compare a Venturi ejector (simple, light, consumes air whenever generating vacuum unless an air-saving circuit shuts it off) with an electric pump or blower (efficient, heavier, needs power, often preferred on mobile platforms and for large porous or high-flow loads).

#### Electric Sizing and Duty

Size the required motor torque from the grip-force equation, add margin for efficiency variation, check the peak current against the driver limit, and check the RMS current over the real duty cycle against the continuous rating. Energy per cycle is $E=\int Vi\,dt$, and for a trapezoidal profile it is the sum of $V_{bus}\,i_k\,t_k$ over the cycle phases (close, hold, open, idle). Include electronics idle power and supply efficiency.

#### Reliability and Life

For pneumatic or electric components used in a safety function, ISO 13849-1 estimates mean time to dangerous failure from the component's $B_{10d}$ (cycles until 10 % of samples fail dangerously) and annual operations:

$$n_{op}=\frac{d_{op}h_{op}3600}{t_{cycle}},\qquad MTTF_d=\frac{B_{10d}}{0.1\,n_{op}}$$

where $d_{op}$ is operating days per year, $h_{op}$ is hours per day and $t_{cycle}$ is seconds per cycle. Informative $B_{10d}$ defaults for some pneumatic components appear in ISO 13849-1 Annex C (verify the edition). Vendor-supplied values should be preferred when available. For wear-out in non-safety applications, compare vendor life ratings (cycles or travel distance) under matched conditions of load, speed and temperature, since ratings measured differently are not directly comparable.

### Energy and Cost Model

The total cost of ownership over $N$ years with discount rate $r$ is:

$$TCO=C_{capex}+\sum_{y=1}^{N}\frac{C_{energy,y}+C_{maint,y}+C_{down,y}}{(1+r)^{y}}$$

Capital cost should include everything the architecture adds: gripper, valve or drive, sensors, tubing or cabling, fieldbus modules, an air-preparation share, and engineering and commissioning time. Operating cost includes energy, consumables (filters, seals, grease, cable replacement), planned maintenance labor, and unplanned downtime (cost per hour times expected hours). Changeover and flexibility value (time saved per product change) is often the largest benefit of electric actuation and should be quantified separately from cost, rather than hidden inside a score.

### Weighted Decision Matrix and Sensitivity

The matrix below is for a mixed-part pick-and-place cell with moderate duty. Weights and scores are illustrative and must be replaced with project data. Scores use a 1–5 scale with higher being better for the application.

| Criterion | Weight | Pneumatic | Electric |
| --- | --- | --- | --- |
| Force and stroke capability | 0.15 | 4 | 3 |
| Cycle time and speed | 0.15 | 5 | 3 |
| Force and position programmability | 0.20 | 2 | 5 |
| Weight and size at wrist | 0.10 | 4 | 3 |
| Energy efficiency | 0.10 | 2 | 4 |
| Capital cost and TCO | 0.15 | 5 | 3 |
| Diagnostics and integration | 0.10 | 2 | 5 |
| Environmental robustness | 0.05 | 4 | 3 |
| **Weighted total** | **1.00** | **3.50** | **3.70** |

The totals are close, so the weight on programmability matters. If the programmability weight is changed while the remaining weights are rescaled proportionally, the totals vary linearly and the ranking flips at a programmability weight of about 0.143. Below it the pneumatic option scores higher, above it the electric option does.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" width="700" height="340" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Weighted score versus programmability weight (svg_diagram)</title>
<rect width="700" height="340" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Weighted score versus programmability weight (svg_diagram)</text>
<line x1="80" y1="280" x2="520" y2="280" stroke="#555555" stroke-width="1.5" />
<line x1="80" y1="60" x2="80" y2="280" stroke="#555555" stroke-width="1.5" />
<line x1="80" y1="188.3" x2="520" y2="188.3" stroke="#d1d5db" stroke-width="1" stroke-dasharray="4,4" />
<line x1="80" y1="96.7" x2="520" y2="96.7" stroke="#d1d5db" stroke-width="1" stroke-dasharray="4,4" />
<text x="72" y="284" text-anchor="end" font-size="11" fill="#111111">3.0</text>
<text x="72" y="192" text-anchor="end" font-size="11" fill="#111111">3.5</text>
<text x="72" y="100" text-anchor="end" font-size="11" fill="#111111">4.0</text>
<text x="80" y="298" text-anchor="middle" font-size="11" fill="#111111">0.0</text>
<text x="190" y="298" text-anchor="middle" font-size="11" fill="#111111">0.1</text>
<text x="300" y="298" text-anchor="middle" font-size="11" fill="#111111">0.2</text>
<text x="410" y="298" text-anchor="middle" font-size="11" fill="#111111">0.3</text>
<text x="520" y="298" text-anchor="middle" font-size="11" fill="#111111">0.4</text>
<text x="300" y="322" text-anchor="middle" font-size="12" fill="#111111">Weight on force/position programmability</text>
<text x="22" y="170" text-anchor="middle" font-size="12" fill="#111111" transform="rotate(-90 22 170)">Weighted score (1 to 5 scale)</text>
<polyline points="80,119.6 300,188.3 520,257.1" fill="none" stroke="#b45309" stroke-width="2.5" />
<polyline points="80,211.3 300,151.7 520,92.1" fill="none" stroke="#1d4ed8" stroke-width="2.5" />
<circle cx="80" cy="119.6" r="4" fill="#b45309" /><circle cx="300" cy="188.3" r="4" fill="#b45309" /><circle cx="520" cy="257.1" r="4" fill="#b45309" />
<circle cx="80" cy="211.3" r="4" fill="#1d4ed8" /><circle cx="300" cy="151.7" r="4" fill="#1d4ed8" /><circle cx="520" cy="92.1" r="4" fill="#1d4ed8" />
<circle cx="237.1" cy="168.7" r="6" fill="none" stroke="#111111" stroke-width="1.5" />
<text x="245" y="214" font-size="11" fill="#111111">break-even weight about 0.143</text>
<line x1="241" y1="198" x2="238" y2="176" stroke="#111111" stroke-width="1" />
<line x1="535" y1="100" x2="565" y2="100" stroke="#b45309" stroke-width="2.5" />
<text x="572" y="104" font-size="12" fill="#111111">Pneumatic</text>
<line x1="535" y1="125" x2="565" y2="125" stroke="#1d4ed8" stroke-width="2.5" />
<text x="572" y="129" font-size="12" fill="#111111">Electric</text>
</svg>

### Worked Example

**Example**

Requirement: a parallel gripper must deliver 100 N of grip force in a pick-and-place cell running one cycle per 2 s, 16 h per day, 250 days per year (7.2 million cycles per year, 4000 operating hours). Assumptions (all replaceable with project data):

- Pneumatic: 5 bar gauge available at the gripper, mechanism efficiency 0.7, 20 mm bore, 8 mm rod, 12 mm stroke, 1 m of 4 mm inside-diameter tubing per port, 0.5 L/min steady leakage while pressurized, 0.12 kWh per m³ of free air.
- Electric: lead 3 mm/rev, reduction 4, overall efficiency 0.3, 24 V bus, per-cycle phases of close (3.0 A, 0.25 s), hold (0.8 A, 0.5 s), open (2.5 A, 0.25 s) and idle (0.15 A, 1.0 s), supply efficiency 0.9.
- Cost: electricity 0.15 USD per kWh. Pneumatic capital 700 USD (gripper, valve, sensors, tubing, air-prep share) plus 60 USD per year maintenance. Electric capital 1800 USD (gripper, cable, I/O) plus 20 USD per year maintenance. Five-year horizon without discounting. These cost inputs are illustrative assumptions, not market data.
- Also computed: the vacuum payload for four 40 mm cups at 60 kPa vacuum and safety factor 4, and the valve $MTTF_d$ using an assumed $B_{10d}$ of 20 million cycles.

```python
import math

ATM_BAR = 1.013
G_ACC = 9.81

# ---- Duty and economics (assumptions) ----
CYCLES_PER_YEAR = 7_200_000        # 1 cycle / 2 s, 16 h/day, 250 days/yr
HOURS_PER_YEAR = 16 * 250
PRICE = 0.15                       # USD per kWh
AIR_KWH_PER_M3 = 0.12              # assumed specific energy per m3 of free air
LEAK_L_MIN = 0.5                   # assumed steady leakage while pressurized
YEARS = 5

# ---- Requirement ----
F_REQ = 100.0                      # N grip force

# ---- Pneumatic sizing and air use ----
P_G_BAR, ETA_P = 5.0, 0.7
a_req = F_REQ / (P_G_BAR * 1e5 * ETA_P)
d_req_mm = math.sqrt(4 * a_req / math.pi) * 1000
D, ROD, STROKE = 0.020, 0.008, 0.012
LINE_ID, LINE_LEN = 0.004, 1.0     # tubing per port
f_pneu = P_G_BAR * 1e5 * math.pi * D**2 / 4 * ETA_P

ratio = (P_G_BAR + ATM_BAR) / ATM_BAR
a_cap = math.pi * D**2 / 4
a_ann = a_cap - math.pi * ROD**2 / 4
v_line = math.pi * LINE_ID**2 / 4 * LINE_LEN
fad_l = ((a_cap * STROKE + v_line) + (a_ann * STROKE + v_line)) * ratio * 1000

air_m3 = CYCLES_PER_YEAR * fad_l / 1000
leak_m3 = LEAK_L_MIN * 60 * HOURS_PER_YEAR / 1000
e_pneu_kwh = (air_m3 + leak_m3) * AIR_KWH_PER_M3
cost_pneu = e_pneu_kwh * PRICE

# ---- Electric sizing and energy ----
LEAD, G_RATIO, ETA_E, V_BUS = 0.003, 4.0, 0.3, 24.0
tau_req = F_REQ * LEAD / (2 * math.pi * ETA_E * G_RATIO)
phases = [(3.0, 0.25), (0.8, 0.5), (2.5, 0.25), (0.15, 1.0)]  # (A, s)
e_cycle = sum(V_BUS * i * t for i, t in phases)
e_elec_kwh = e_cycle * CYCLES_PER_YEAR / 3.6e6 / 0.90
cost_elec = e_elec_kwh * PRICE

# ---- Five-year TCO (no discounting) ----
tco_p = 700 + YEARS * (cost_pneu + 60)
tco_e = 1800 + YEARS * (cost_elec + 20)
delta = tco_e - tco_p

# ---- Weighted matrix and sensitivity ----
W  = [0.15, 0.15, 0.20, 0.10, 0.10, 0.15, 0.10, 0.05]
SP = [4, 5, 2, 4, 2, 5, 2, 4]
SE = [3, 3, 5, 3, 4, 3, 5, 3]
K = 2  # index of the programmability criterion

def total(w, s):
    return sum(a * b for a, b in zip(w, s))

def sweep(wk):
    scale = (1 - wk) / (1 - W[K])
    w = [x * scale for x in W]
    w[K] = wk
    return total(w, SP), total(w, SE)

oth = 1 - W[K]
a_p = (total(W, SP) - W[K] * SP[K]) / oth
a_e = (total(W, SE) - W[K] * SE[K]) / oth
w_star = (a_p - a_e) / ((a_p - a_e) + (SE[K] - SP[K]))

# ---- Valve life and vacuum payload ----
mttfd = 20e6 / (0.1 * CYCLES_PER_YEAR)
n_cup, d_cup, dp, sf = 4, 0.040, 60e3, 4.0
f_tot = n_cup * dp * math.pi * d_cup**2 / 4
m_max = f_tot / (sf * G_ACC)

print(f"Pneumatic: minimum bore {d_req_mm:.1f} mm -> select 20 mm, force {f_pneu:.1f} N")
print(f"Air per cycle (free air): {fad_l:.4f} L")
print(f"Annual air: {air_m3:.1f} m3 + {leak_m3:.1f} m3 leakage")
print(f"Pneumatic energy: {e_pneu_kwh:.1f} kWh/yr, {cost_pneu:.2f} USD/yr")
print(f"Electric: motor torque {tau_req * 1000:.1f} mN*m, {e_cycle:.1f} J/cycle")
print(f"Electric energy: {e_elec_kwh:.1f} kWh/yr at the wall, {cost_elec:.2f} USD/yr")
print(f"5-year TCO: pneumatic {tco_p:.2f} USD, electric {tco_e:.2f} USD, delta {delta:.2f} USD")
print(f"Break-even extra value for electric: {delta / YEARS:.2f} USD/yr")
print(f"Weighted score: pneumatic {total(W, SP):.2f}, electric {total(W, SE):.2f}")
for wk in (0.0, 0.2, 0.4):
    p, e = sweep(wk)
    print(f"  w_prog = {wk:.1f}: pneumatic {p:.3f}, electric {e:.3f}")
print(f"Break-even programmability weight: {w_star:.3f}")
print(f"Valve MTTFd at {CYCLES_PER_YEAR:,} cycles/yr: {mttfd:.1f} years")
print(f"Vacuum: {f_tot:.1f} N total, max payload {m_max:.2f} kg at SF {sf:.0f}")
```

**Output**



```
Pneumatic: minimum bore 19.1 mm -> select 20 mm, force 110.0 N
Air per cycle (free air): 0.1904 L
Annual air: 1370.6 m3 + 120.0 m3 leakage
Pneumatic energy: 178.9 kWh/yr, 26.83 USD/yr
Electric: motor torque 39.8 mN*m, 46.2 J/cycle
Electric energy: 102.7 kWh/yr at the wall, 15.40 USD/yr
5-year TCO: pneumatic 1134.15 USD, electric 1977.00 USD, delta 842.85 USD
Break-even extra value for electric: 168.57 USD/yr
Weighted score: pneumatic 3.50, electric 3.70
  w_prog = 0.0: pneumatic 3.875, electric 3.375
  w_prog = 0.2: pneumatic 3.500, electric 3.700
  w_prog = 0.4: pneumatic 3.125, electric 4.025
Break-even programmability weight: 0.143
Valve MTTFd at 7,200,000 cycles/yr: 27.8 years
Vacuum: 301.6 N total, max payload 7.69 kg at SF 4
```

Interpretation:

- For this single gripper, the electric option uses about 57 % of the pneumatic energy, yet the annual saving is only about 11 USD. Energy alone would never justify the higher capital cost.
- The pneumatic option is about 843 USD cheaper over five years under these assumptions. The electric option must therefore create about 169 USD per year of other value (changeover time, scrap reduction from force control, diagnostics, avoided air infrastructure) to break even.
- The weighted matrix favors the electric option only when programmability carries a weight above about 0.143. A high-mix cell would justify that weight, and a single-part dedicated cell would not.
- Tubing dead volume contributes most of the air consumption in this example, so a valve mounted at the gripper would cut it substantially. Re-run the model with a short tubing length before concluding.
- These are first-order estimates. Real results vary with component efficiency, supply pressure drop, actual leak rates, electricity and air pricing, and vendor-specific ratings.

### Application Guidance

The table lists common outcomes. A project-specific trade study can overturn them.

| Application | Often favored | Rationale |
| --- | --- | --- |
| High-volume, single part, fixed stroke, binary clamp | Pneumatic | Low cost, speed, simplicity |
| High-mix parts, frequent changeover, collaborative cell | Electric | Programmable stroke and force, parameter recipes |
| Fragile or force-sensitive parts | Electric, or pneumatic with proportional regulator | Controlled, repeatable grip force |
| Washdown or food (sealed environments) | Either, with correct ingress rating and materials | Both are available in washdown-rated versions; compare exhaust handling and sealing |
| Explosive atmospheres | Pneumatic | Avoids electrical ignition sources, subject to the zone assessment |
| Mobile manipulator (AMR/AGV) | Electric, electric vacuum pump | No onboard air supply, battery compatible |
| High clamping force in small envelope (fixtures, welding) | Pneumatic | Force density |
| Cleanroom wafer or electronics handling | Electric or vacuum with filtered, ducted exhaust | Particle and exhaust control |
| Large porous or heavy-box vacuum handling | Blower or electric pump | High flow without continuous air consumption |
| Screwdriving and torque tools | Electric | Torque control, data and traceability |
| Compliance and crash protection | Pneumatic or passive mechanical device | Inherent softness |
| Tool-changer locking | Either, depending on interface design | Choose by available supply at the tool changer and failure-state requirements |

### Common Pitfalls

- Comparing catalogue prices of the gripper alone, and omitting valves, tubing, air preparation, drives, cabling and commissioning labor.
- Assuming the regulator setting equals pressure at the piston during motion. Pressure drop can reduce the delivered force and speed.
- Comparing pneumatic force with electric peak force instead of continuous or time-limited force. Check how long peak force may be held.
- Ignoring dead volume and leakage when estimating air consumption.
- Treating compressed air as free because it is a shared plant utility. Allocate a realistic cost per cubic meter.
- Omitting air quality needs (filtration, dryness, oil content per ISO 8573-1 class) and the cost of maintaining them.
- Ignoring cable and tubing routing on a moving robot, including bend radius, torsion and dress-pack fatigue.
- Ignoring failure states, so a candidate that drops the part on power or air loss is scored instead of gated.
- Incumbent bias, in which the familiar technology gets generous scores. Have a second reviewer score blind.
- False precision, where scores of 3.50 versus 3.70 are treated as decisive without sensitivity analysis.

### Verification and Prototyping

When the sensitivity analysis shows an unstable winner, test the discriminating criteria on real parts.

| Test | Method | What it resolves |
| --- | --- | --- |
| Force at the part | Instrumented dummy part or load cell at working pressure or current, across the part-size range | Delivered force, repeatability and drift |
| Cycle time under load | Timed cycles with the real payload and tubing or cabling | Speed claims versus real flow and thermal limits |
| Pressure at actuator | Pressure sensor at the gripper port during motion | Supply and tubing adequacy |
| Thermal soak | Run at worst-case duty and ambient, monitor motor or housing temperature | Electric duty limits |
| Air or energy measurement | Flow meter or power meter over a representative shift | Actual consumption versus model |
| Power and air loss | Remove power or air with a held payload at several rates | Failure-state behavior |
| Contamination and washdown | Exposure per the intended environment | Seal and ingress performance |
| Endurance | Accelerated cycling, with periodic force and leak checks | Life and drift |
| Integration | Run the real controller or fieldbus recipe changes | Commissioning effort, diagnostics usefulness |

### Decision Record Template

- Decision and date, owner, reviewers.
- Requirements and gates, with units and tolerances.
- Candidates considered, including those rejected by gates and why.
- Model assumptions (duty, pressures, prices, efficiencies) and their sources.
- Scores, weights and sensitivity results, including the break-even weights.
- Risks, mitigations and open items.
- Conditions that would trigger a re-evaluation (for example, a change in air cost, a new product family, a supplier change or a safety-requirement revision).

### Checklist

- Requirements are quantified, with gates separate from scored criteria.
- Failure-state behavior (power loss, air loss, E-stop, restart) is defined for each candidate.
- Force, flow, thermal duty and mass models are built with realistic supply conditions at the tool.
- Air consumption includes dead volume and leakage, and electric energy includes idle and supply losses.
- TCO includes infrastructure, maintenance, downtime and engineering time, and changeover value is quantified separately.
- Weights are justified and swept, and the break-even weight or input is identified.
- Environmental and cleanliness requirements are checked against the exhaust and sealing design.
- Prototype or measurement plans exist for any criterion that decides the outcome.
- The decision record names the triggers for revisiting the decision.

**Conclusion**

Choosing between electric and pneumatic actuation for an end effector is a systems decision, not a technology preference. Pneumatic designs tend to win on unit cost, force density, speed, compliance and harsh-environment simplicity. Electric designs tend to win on programmability, diagnostics, flexibility, mobile-platform compatibility and, at low duty, energy. A sound trade study sets hard gates first, models force, flow, energy, mass and life with realistic supply conditions, quantifies TCO and changeover value separately, and tests how fragile the ranking is to weights and assumptions. When the outcome depends on a close call, measurement on real parts is cheaper than a wrong architecture.

**Related Topics**

- Parallel and angular gripper kinematics and force transmission
- Servo-pneumatic and proportional-valve control for grippers
- Compressed-air system efficiency, leak management and air-saving circuits
- Vacuum generation: ejectors, pumps and blowers, and cup selection
- Power supply design and brownout behavior for electric tooling
- Soft robotic and inflatable grippers
- Electro-permanent magnet and electroadhesive grippers
- Tool-changer interfaces for air, power and signal pass-through
- Safety design for power and air loss: brakes, locking pistons, check valves
- Condition monitoring and predictive maintenance for grippers
- Life-cycle cost modeling and Monte Carlo analysis for equipment selection