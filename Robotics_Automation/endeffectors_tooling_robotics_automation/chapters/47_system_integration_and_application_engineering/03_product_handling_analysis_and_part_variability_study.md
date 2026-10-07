## Product Handling Analysis and Part Variability Study


### Purpose and Scope

A product handling analysis documents what the end-effector must physically do to a product. It covers the product's properties, how it is presented, the loads it experiences, and which surfaces and features can be touched. A part variability study quantifies how much those properties differ from one part to the next, from lot to lot, and from variant to variant. Together they convert "pick up the part" into a numeric **design envelope**: minimum and maximum sizes, masses, friction values, pose errors, and load cases that the tooling must tolerate.

Two things justify the effort:

- Tooling designed around a single nominal part tends to fail at the extremes: the largest part that will not fit, the lightest-friction part that slips, the part presented a few millimeters off.
- The study turns later selection and sizing decisions (grip principle, stroke, force, compliance, sensing) into calculations on documented data rather than assumptions.

The scope covers data collection, load-case analysis, variability sources, sampling and measurement, statistical treatment, envelope construction, variant coverage strategy, validation with boundary samples, and documentation.

### Workflow

```mermaid
flowchart TD
    A["Define handling task and boundaries"] --> B["Collect product data and drawings"]
    B --> C["Map handling sequence and load cases"]
    C --> D["Identify variability sources"]
    D --> E["Plan sampling and measurement"]
    E --> F["Measure and analyze statistically"]
    F --> G["Build design envelope"]
    G --> H["Derive tooling requirements"]
    H --> I["Validate with boundary samples"]
    I -->|"gaps found"| D
    I --> J["Release handling specification"]
```

The loop from validation back to variability identification reflects a common outcome. Boundary-sample trials often reveal a variability source that nobody listed.

### Product Handling Analysis

#### Product Data Sheet

Every product and variant in scope gets a handling data sheet. Fields that are unknown are recorded as unknown, not silently assumed.

| Category | Data to Capture | Why It Matters |
| --- | --- | --- |
| Geometry | Envelope dimensions, critical features, bores, flats, radii, draft angles | Grip principle, jaw geometry, access |
| Tolerances | Drawing tolerances and, separately, measured values | Stroke range, centering accuracy |
| Mass properties | Mass, center of gravity (CG), moments of inertia | Grip force, payload, wrist moment |
| Material | Base material, hardness, magnetic behavior, thermal properties | Magnetic or vacuum feasibility, pad material |
| Surface | Roughness, coating, oil or coolant film, porosity, texture | Friction, vacuum sealing, cosmetic risk |
| Fragility | Allowable contact pressure, no-touch zones, cosmetic classes | Force limits, pad design |
| Condition | Temperature, wetness, dust, static charge, cleanliness class | Material selection, sealing, hygiene |
| Packaging | Trays, dunnage, bags, interleaving paper, labels | Added mass, double-pick risk |
| Volume | Annual quantity and mix per variant | Coverage strategy economics |
| Roadmap | Planned variants, design changes, supplier changes | Future flexibility margin |

#### Handling Sequence and State Analysis

Break the cycle into states and record the demands on the tool in each:

| State | Typical Demands |
| --- | --- |
| Presented | Pose uncertainty, neighbors and clutter, access direction |
| Acquired | Capture range, approach clearance, self-centering, impact at contact |
| Transported | Acceleration loads, orientation relative to gravity, vibration |
| Reoriented or processed | Rotation, process forces (insertion, screwing, dispensing), in-grip stability |
| Placed | Placement accuracy, lead-in features, force limits on contact |
| Released | Clean release, no part disturbance, residual adhesion or vacuum decay |

#### Load Case Analysis

The grip must hold the part against every force it sees. For each state, compute the loads and take the governing case.

Vertical lift with acceleration:

$$F_{load} = m\,(g + a)$$

where $m$ is part mass, $g$ is gravitational acceleration, and $a$ is the peak acceleration along the load direction, taken from the planned motion profile. When the part spins about a wrist axis at angular speed $\omega$ at radius $r$ from the rotation axis, the centrifugal contribution is:

$$F_c = m\,\omega^2 r$$

When several load components act tangentially to the contact surfaces (weight, inertia, process forces), combine them as a resultant:

$$F_{res} = \sqrt{F_x^2 + F_y^2 + F_z^2}$$

For a friction grip with $n_f$ friction faces, friction coefficient $\mu$, safety factor $SF$, and per-jaw normal force $F_g$, the retention requirement is:

$$n_f\,\mu\,F_g \ge SF \cdot F_{res}$$

The friction coefficient $\mu$ should be a lower-bound value from measurements on the actual pad and part surface. Process torques (for example from screwing) require a separate torque-capacity check, and the contact geometry strongly affects the result.

For fragile products, contact pressure is also a limit:

$$p = \frac{F_g}{A_c} \le p_{allow}$$

where $A_c$ is the contact area and $p_{allow}$ comes from damage testing or specifications. Compliant pads increase $A_c$ with load, so treat the calculated pressure as an estimate and confirm by test.

#### Contact and Access Analysis

- **Grip zones:** identify surfaces that may be touched, their orientation, and available area.
- **Keep-out zones:** cosmetic surfaces, sealing faces, sensors, wet adhesive, or features that will be processed.
- **Access envelope:** the volume the tool occupies during approach, grip, and retreat, checked against neighbors, fixtures, trays, and walls.
- **Datum strategy:** which features the tool uses to locate the part, and whether they are the same datums used downstream.
- **Re-grasp need:** whether the part must change grip between pick and place, which implies a regrip station or a second tool.

#### Presentation and Pose Uncertainty

How the part arrives sets the capture range the tooling needs. Typical presentation methods and their uncertainty sources:

| Presentation | Dominant Uncertainty Sources |
| --- | --- |
| Fixed nest or pallet pocket | Pocket clearance, part tolerance, debris |
| Conveyor with tracking | Encoder accuracy, slip, part rotation on belt, latency |
| Vision-guided | Calibration error, lighting, pose estimation error, latency |
| Vibratory or flexible feeder | Orientation scatter, part bounce, tangling |
| Bin picking | Six-degree-of-freedom pose, entanglement, occlusion, collision with bin walls |

Independent position errors are combined either by worst case or by root-sum-square (RSS):

$$e_{wc} = \sum_i |e_i| \qquad\qquad e_{rss} = \sqrt{\sum_i e_i^2}$$

Worst case is conservative. RSS assumes independent, roughly random errors and gives a smaller figure. State which method was used, and prefer worst case for contributions that are not random (for example, a fixed calibration offset).

#### Product Categories and Tooling Implications

| Category | Typical Variability | Tooling Implication |
| --- | --- | --- |
| Machined metal parts | Small dimensional scatter, oil film, burrs | Shaped jaws, friction-pad selection, cleanliness |
| Castings and forgings | Draft, flash, parting-line mismatch, scale, thermal growth | Wide capture range, tolerant pads, high-temperature materials |
| Injection-molded plastics | Cavity-to-cavity differences, shrinkage, warpage, gate vestiges | Sampling by cavity, compliant fingers, vacuum seal checks |
| Stamped sheet metal | Burrs, oil, springback, double sheets | Magnetic or vacuum with separation, edge-safe pads |
| Flexible or bagged goods | Shape and mass redistribution, wrinkles, leaks | Vacuum with large seal area, soft or enveloping grips |
| Fragile items (glass, wafers, ceramics) | Edge chips, thickness variation | Pressure limits, edge or Bernoulli handling, force control |
| Food and organics | Natural size and shape variation, moisture, hygiene rules | Soft fingers, hygienic design, washdown rating |
| Packaged goods and cartons | Box deformation, label position, load shift inside | Surface-conforming vacuum cups, supports under load |
| Electronics | Delicate leads, electrostatic discharge (ESD) sensitivity | ESD-safe materials, low force, precise alignment |

### Part Variability Study

#### Sources of Variability

| Source | Examples | Tooling Impact | How to Characterize |
| --- | --- | --- | --- |
| Dimensional | Tolerance spread, cavity-to-cavity, tool wear drift | Stroke range, centering | Calipers, CMM (coordinate measuring machine), vision gauging |
| Form and geometry | Warpage, flash, burrs, draft, ovality | Contact stability, vacuum seal | Form measurement, visual and gauge checks |
| Mass and CG | Casting porosity, fill level, packaging | Force, payload, moment | Precision scale, pendulum or multi-point scale CG tests |
| Surface and friction | Oil, dust, release agent, roughness, coating | Slip, vacuum leakage | Tilt-table or pull tests, profilometry |
| Material | Magnetic permeability differences, hardness, stiffness | Magnet feasibility, deformation | Material certificates, simple tests |
| Thermal | Hot parts, shrinkage after cooling | Pad material, size change | Temperature logging, dimensional checks hot and cold |
| Presentation | Position and orientation scatter, neighbors | Capture range, collision | Vision logs, placement trials |
| Batch and supplier | Lot changes, second sources, process changes | Drift of all of the above | Stratified sampling across lots and suppliers |
| Time-dependent | Aging, moisture uptake, creep, tool wear | Gradual shift in performance | Repeat sampling over weeks or months |
| Variants | Different sizes and features in one product family | Coverage strategy | Variant matrix, annual volumes |

#### Sampling Plan

- **Stratify, don't just sample at random.** Sample across lots, mold cavities, machines, shifts, suppliers, and tool-wear states. A total variance can be split as



  $$\sigma_{total}^2 = \sigma_{between}^2 + \sigma_{within}^2$$

  and the dominant component tells you whether to widen the tooling envelope or push the problem upstream.
- **Include worst credible cases**, such as the freshest oiled part, the coldest or hottest part, and the first article after a tool change.
- **Collect enough samples for the claim you intend to make.** Small samples yield wide tolerance intervals (see below).
- **Record measurement conditions** (temperature, time since production, cleaning state), because they often explain outliers.

#### Measurement System Quality

Variability measured with a poor instrument is partly instrument noise. A gauge repeatability and reproducibility (gauge R&R) study estimates how much of the observed spread comes from the measurement process. A commonly used guideline treats a gauge consuming under 10 % of the tolerance as acceptable and 10–30 % as conditionally acceptable. Verify the criteria your organization uses.

#### Statistical Treatment

**Descriptive statistics.** Sample mean $\bar{x}$ and sample standard deviation:

$$s = \sqrt{\frac{1}{n-1}\sum_{i=1}^{n}(x_i - \bar{x})^2}$$

**Why not just use the mean plus or minus 3 standard deviations?** With a small sample, $\bar{x}$ and $s$ are themselves uncertain. A **tolerance interval** with coverage $p$ and confidence $\gamma$ is the correct tool for design envelopes:

$$\bar{x} \pm k\,s$$

The factor $k$ depends on $n$, $p$, and $\gamma$, and is larger for small samples. For $p = \gamma = 0.95$ and $n = 10$, tabulated two-sided factors are about 3.38, versus 1.96 if the true mean and standard deviation were known. This assumes approximately normal data, which should be checked with a normal probability plot or a normality test. Small samples have little power to detect non-normality.

**Distribution-free option.** If you do not want to assume normality, use the sample minimum and maximum as the interval. The confidence that this range covers at least a proportion $p$ of the population is:

$$C = 1 - n\,p^{\,n-1} + (n-1)\,p^{\,n}$$

For a one-sided bound, $C = 1 - p^{n}$, so the required sample size is:

$$n \ge \frac{\ln(1-C)}{\ln p}$$

For $p = C = 0.95$, the one-sided requirement is $n = 59$. The two-sided min–max requirement is about $n = 93$.

**Process capability of the incoming parts.** To judge whether the supplied parts meet the drawing, use:

$$C_{pk} = \min\left(\frac{USL - \bar{x}}{3s},\ \frac{\bar{x} - LSL}{3s}\right)$$

where $USL$ and $LSL$ are the upper and lower specification limits. A low $C_{pk}$ means real parts exceed drawing tolerance. Design the tool for measured reality, and report the nonconformance to quality so it can be addressed.

#### Friction and Surface Characterization

Friction is usually the most variable and least documented input to a grip calculation.

- **Static friction by tilt test:** place the part on a flat sample of the pad material, raise the incline until slip begins, and record the angle:



  $$\mu_s = \tan\theta_{slip}$$
- **Pull test:** measure the force to start sliding under a known normal load, giving $\mu_s = F_{pull}/F_N$.
- Test under realistic contamination (oil, coolant, dust), at operating temperature, and with both new and worn pads.
- Use the **lower tolerance bound** of $\mu$ in the grip-force calculation, not the mean.
- For vacuum handling, characterize surface roughness, porosity, and leakage instead. The theoretical holding force is



  $$F_{vac} = n\,\Delta P\,\frac{\pi d^2}{4}$$

  for $n$ cups of effective diameter $d$ at differential pressure $\Delta P$, but leakage on rough or porous surfaces can reduce $\Delta P$ well below the pump's nominal figure. Measure it on real parts.

#### Computing Tolerance Factors

The following Python sketch calculates tolerance factors and an envelope. It uses Howe's approximation for the two-sided factor and the noncentral t distribution for the one-sided factor. Library versions and numerical settings can change results slightly.

```python
import numpy as np
from scipy import stats

def k_two_sided_howe(n, coverage=0.95, confidence=0.95):
    nu = n - 1
    z = stats.norm.ppf((1 + coverage) / 2)
    chi2 = stats.chi2.ppf(1 - confidence, nu)
    return z * np.sqrt(nu * (1 + 1 / n) / chi2)

def k_one_sided(n, coverage=0.95, confidence=0.95):
    zp = stats.norm.ppf(coverage)
    return stats.nct.ppf(confidence, n - 1, zp * np.sqrt(n)) / np.sqrt(n)

od = np.array([59.82, 59.91, 60.05, 60.12, 59.95,
               60.20, 59.88, 60.03, 60.15, 59.97])

mean, s = od.mean(), od.std(ddof=1)
k2 = k_two_sided_howe(len(od))
print(f"mean={mean:.3f}  s={s:.3f}  k={k2:.2f}")
print(f"envelope: {mean - k2*s:.2f} to {mean + k2*s:.2f} mm")
# Expected approximately: mean=60.008  s=0.124  k=3.38
# envelope: 59.59 to 60.43 mm
```

### Building the Design Envelope

Combine the study results into a table of worst-case values that feed directly into tooling requirements.

| Parameter | Worst-Case Basis | Drives |
| --- | --- | --- |
| Minimum and maximum size | Two-sided tolerance interval across all variants | Stroke, jaw geometry |
| Maximum mass | One-sided upper tolerance bound plus packaging | Grip force, payload |
| Maximum CG offset | Upper bound of CG scatter | Wrist moment, grip stability |
| Minimum friction coefficient | One-sided lower tolerance bound, contaminated | Grip force, pad choice |
| Maximum acceleration | Motion profile peak, including stops and emergency stops | Load case |
| Presentation error | Worst case or RSS of pose error sources | Capture range, lead-ins |
| Temperature and contamination range | Extremes seen in process | Materials, sealing |
| Fragility limit | Damage test result | Maximum contact pressure |

#### Stroke Budget

For a parallel gripper with jaw-to-jaw opening width $W$, let $D_{min}$ and $D_{max}$ be the smallest and largest part dimensions along the jaw direction across all variants. Let $e$ be the presentation position error along that direction (half-range, plus or minus), $c$ the required approach clearance per side, and $\delta_r$ a reserve so the jaws can still close on the smallest part with usable stroke left. The jaws must satisfy:

$$W_{closed} \le D_{min} - \delta_r \qquad\qquad W_{closed} + S \ge D_{max} + 2e + 2c$$

Eliminating $W_{closed}$ gives the required total change in opening width:

$$S \ge (D_{max} - D_{min}) + \delta_r + 2e + 2c$$

For a symmetric two-jaw gripper, the stroke per jaw is half of $S$. Vendors specify stroke differently (per jaw or total), so confirm which definition a data sheet uses.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 250" width="640" height="250" role="img" aria-label="Jaw stroke budget (svg_diagram)">
<title>Jaw Stroke Budget (svg_diagram)</title>
<rect x="0" y="0" width="640" height="250" fill="#ffffff" />
<text x="320" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Jaw Stroke Budget (svg_diagram)</text>
<rect x="50" y="90" width="30" height="50" fill="#c0504d" />
<rect x="80" y="90" width="386" height="50" fill="#4a7ebb" />
<rect x="466" y="90" width="60" height="50" fill="#e0a030" />
<rect x="526" y="90" width="60" height="50" fill="#2e9e6b" />
<text x="65" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">δr = 1.0</text>
<text x="273" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#ffffff">Part spread Dmax − Dmin = 12.86 mm</text>
<text x="496" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">2e = 2.0</text>
<text x="556" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">2c = 2.0</text>
<line x1="50" y1="170" x2="586" y2="170" stroke="#444444" stroke-width="1.5" />
<line x1="50" y1="162" x2="50" y2="178" stroke="#444444" stroke-width="1.5" />
<line x1="586" y1="162" x2="586" y2="178" stroke="#444444" stroke-width="1.5" />
<text x="318" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">Required total opening change S ≥ 17.86 mm (per-jaw stroke ≥ 8.93 mm)</text>
<text x="318" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#666666">Segment widths drawn to scale: 30 px = 1 mm</text>
</svg>

### Variant Coverage and Tooling Strategy

#### Variant Coverage Matrix

List every variant against the features that matter for gripping. Variants that share a compatible envelope can usually share a tool.

| Variant | Size Range (mm) | Mass (kg) | Surface | Grip Feature | Annual Volume |
| --- | --- | --- | --- | --- | --- |
| V1 | 59.6–60.4 | 1.2 | Machined, oiled | External cylinder | High |
| V2 | 71.6–72.5 | 1.5 | Machined, oiled | External cylinder | Medium |
| V3 | 90–95 | 1.8 | Painted | Bore available | Low |

Volume-weighted coverage of a proposed tool is:

$$\kappa_V = \frac{\sum_{i \in covered} V_i}{\sum_i V_i}$$

where $V_i$ is the annual volume of variant $i$. A tool with high $\kappa_V$ that excludes one low-volume variant may be the economic choice, with that variant handled manually or by a second tool.

#### Choosing a Coverage Strategy

```mermaid
flowchart TD
    S["Variant set and design envelope"] --> Q1{"Single envelope within one gripper capability?"}
    Q1 -->|"Yes"| A1["Fixed or adjustable single gripper"]
    Q1 -->|"No"| Q2{"Variants differ mainly in size?"}
    Q2 -->|"Yes"| Q3{"Changeover time acceptable?"}
    Q3 -->|"Yes"| A2["Quick-change fingers or jaws"]
    Q3 -->|"No"| A3["Programmable servo gripper or dual gripper"]
    Q2 -->|"No"| Q4{"Different grip principles needed?"}
    Q4 -->|"Yes"| A4["Tool changer with dedicated grippers"]
    Q4 -->|"No"| A5["Adaptive or soft gripper, then validate"]
```

| Strategy | Variability Absorbed | Cost | Changeover | Complexity |
| --- | --- | --- | --- | --- |
| Fixed single gripper | Within one stroke range | Lowest | None | Lowest |
| Adjustable stroke (manual) | Moderate size ranges | Low | Minutes, manual | Low |
| Quick-change fingers | Size and geometry families | Low to moderate | Minutes | Low |
| Programmable servo gripper | Size and force per variant | Moderate to high | Seconds, in program | Moderate |
| Dual gripper or turret | Two variants without changeover | Moderate | Fast | Moderate |
| Tool changer plus dedicated grippers | Different grip principles | High | Seconds | High |
| Adaptive or soft gripper | Irregular shapes and natural variation | Varies | None | Varies, validation heavier |

This table is a generalization. Real costs, speeds, and capabilities depend on the specific products and vendors.

### Worked Example

**Example**

**Scenario:** A robot handles machined aluminum cylindrical housings in two variants (A and B) from a conveyor nest. The surfaces are oily. The drawing tolerance for variant A outer diameter (OD) is 60 ± 0.3 mm.

**Measured data (n = 10 parts per characteristic):**

| Parameter | n | Mean | s | Method | Design Value |
| --- | --- | --- | --- | --- | --- |
| OD, variant A (mm) | 10 | 60.008 | 0.124 | Two-sided 95/95, $k \approx 3.38$ | 59.59 to 60.43 |
| OD, variant B (mm) | assumed | assumed | assumed | Same analysis, assumed result | 71.55 to 72.45 |
| Mass, heaviest variant (kg) | 10 | 1.42 | 0.03 | Upper one-sided 95/95, $k \approx 2.91$ | 1.51, rounded to 1.55 |
| Static friction $\mu$, oiled pad on part | 10 | 0.28 | 0.04 | Lower one-sided 95/95, $k \approx 2.91$ | 0.16 |

The variant B envelope is an assumption for this example. The mass is rounded up to 1.55 kg to leave margin for residual coolant film and unmeasured lots.

#### Step 1: Stroke

Use $e = 1.0$ mm, $c = 1.0$ mm, $\delta_r = 1.0$ mm:

$$S \ge (72.45 - 59.59) + 1.0 + 2(1.0) + 2(1.0) = 17.86\ \text{mm}$$

A symmetric two-jaw gripper therefore needs at least 8.93 mm per jaw, so a 10 mm per-jaw model is the smallest standard choice, if one is available.

#### Step 2: Grip Force

With $SF = 2$, $m = 1.55$ kg, $a = 6$ m/s², $n_f = 2$, and $\mu = 0.16$:

$$F_g = \frac{SF \cdot m\,(g + a)}{n_f\,\mu} = \frac{2 \times 1.55 \times (9.81 + 6)}{2 \times 0.16} \approx 153\ \text{N per jaw}$$

If the mean friction value of 0.28 had been used instead, the result would be about 88 N per jaw. Designing for the lower friction bound raises the requirement by roughly 75 %. This is the practical cost of ignoring friction variability. Confirm whether a catalog's quoted gripping force is per jaw or total, and at what finger length.

#### Step 3: Moment Check

If the part's CG sits 120 mm from the flange, the static moment from the part is $1.55 \times 9.81 \times 0.120 \approx 1.82$ N·m. A CG scatter of ±3 mm adds only about 0.05 N·m, which is negligible against that nominal offset. The check against the robot's permitted wrist moment and inertia must still use the manufacturer's load diagram.

#### Step 4: Incoming Process Capability

For variant A with $USL = 60.3$ and $LSL = 59.7$:

$$C_{pk} = \min\left(\frac{60.3 - 60.008}{3 \times 0.124},\ \frac{60.008 - 59.7}{3 \times 0.124}\right) \approx \min(0.79,\ 0.83) = 0.79$$

Assuming normality, this suggests roughly 1.5 % of parts fall outside the drawing tolerance. With $n = 10$, this estimate is uncertain.

**Output**

- Required total opening change: about 17.9 mm (about 9 mm per jaw).
- Required friction-grip normal force: about 153 N per jaw at the part contact.
- The incoming parts appear not to meet the drawing tolerance reliably, so the tool is designed to the measured envelope and the finding is passed to quality for investigation. [Inference] The cause may be tool wear or lot differences, but this sample cannot confirm that.
- Because $n = 10$ is small, the next step is to enlarge the sample, stratified by lot and cavity, and repeat the calculation.

### Validation with Boundary Samples

Statistical envelopes should be confirmed physically.

- **Build a boundary sample set:** smallest part, largest part, heaviest part, part with lowest measured friction (oiled and worn-pad condition), and worst-case surface condition.
- **Run trials at the corners:** each boundary part at maximum acceleration and worst presentation error.
- **Count failures with sufficient trials.** With zero failures in $n$ independent trials, the 95 % upper confidence bound on the failure probability is approximately:



  $$p_{upper} \approx \frac{3}{n}$$

  Proving a failure probability near 0.1 % therefore needs on the order of thousands of failure-free cycles.
- **Repeat after changes:** new lots, new suppliers, new pads, and process changes all warrant re-verification.
- **Monitor in production:** log grip-detection failures, regrips, and vacuum levels. Drift in these signals is an early warning that part variability has moved outside the studied envelope.

### Failure Mode Linkage

Variability findings map directly to failure modes. A structured ranking such as FMEA (failure mode and effects analysis, which scores each failure mode by severity, occurrence, and detection) should cite the variability data for its occurrence ratings.

| Variability Finding | Failure Mode | Mitigation Options |
| --- | --- | --- |
| Oversized parts beyond the stroke | Jam or no-grip | Wider stroke, vision pre-check, reject station |
| Low friction on oily lots | Slip during acceleration | Higher force, shaped jaws, pad change, reduced acceleration |
| Large CG scatter | Rotation in grip | Form-fit jaws, grip near CG, dual contact points |
| Porous or rough surface | Vacuum loss | Larger seal, higher flow, alternate principle |
| Presentation error above capture range | Collision or mis-pick | Lead-in chamfers, vision correction, compliance |
| Heavy lot or added packaging | Payload or moment exceedance | Lightweight fingers, lower acceleration |

### Documentation

Deliver the study as a traceable record:

- **Handling data sheet** per variant (the table in the data sheet section).
- **Variability report** with sampling plan, instruments, raw data location, statistics, assumptions (such as normality), and the resulting envelope.
- **Load case register** listing each state, loads, and governing case.
- **Assumption log** with owner and verification plan for each unmeasured value.
- **Boundary sample register** identifying the physical parts used for validation and their measured properties.
- **Revision triggers:** conditions that require the study to be repeated (new supplier, new variant, drawing change, repeated unexplained failures).

### Common Pitfalls

- Using nominal or catalog values and never measuring the real parts.
- Taking mean friction instead of a lower bound, and ignoring contamination.
- Sampling a single lot or cavity and generalizing to production.
- Applying a mean ± 3 standard deviation range to a very small sample.
- Forgetting packaging, dunnage, or coolant film in the mass budget.
- Treating presentation error as zero because a nest or vision system exists.
- Not recording measurement conditions (temperature, time, cleanliness).
- Designing to the drawing tolerance when the parts actually vary more.
- Skipping future variants, then discovering the tool cannot adapt.
- Validating only with average parts instead of boundary samples.

**Key Points**

- A handling analysis defines what the tool must do. A variability study defines how much the part changes while it does it.
- Capture product data, handling states, load cases, contact zones, and presentation uncertainty in a structured data sheet.
- Identify variability sources across dimensions, mass, surface, material, temperature, presentation, lots, and variants, then sample in a stratified way.
- Use tolerance intervals (or distribution-free bounds with adequate sample sizes) to build the envelope, not just means and standard deviations.
- Design to worst credible values: maximum mass, minimum friction, extreme sizes, and presentation error budgets.
- Calculate required stroke and force from the envelope, and compare variant coverage strategies using volume-weighted coverage and changeover cost.
- Validate with boundary samples and enough trials to support the reliability claim, and keep the study traceable and revisable.

**Conclusion**

Product handling analysis and part variability study give the tooling designer measured inputs instead of assumptions. The discipline lies in quantifying variability statistically, translating it into a design envelope, and confirming it physically with boundary samples. A gripper sized from that envelope fits the parts that actually arrive, holds them under the real worst-case loads, and keeps working when the next lot, supplier, or variant appears.

**Related Topics**

- Gripper force and finger design calculations
- Friction measurement and pad material selection
- Vacuum gripping on rough, porous, and flexible surfaces
- Vision-guided pick-and-place and pose error budgeting
- Compliance devices and lead-in design for placement
- Quick-change finger systems and tool changers
- Measurement system analysis (gauge R&R)
- Statistical tolerance intervals and process capability
- Failure mode and effects analysis for end-effectors
- Simulation of handling cycles and boundary-case testing