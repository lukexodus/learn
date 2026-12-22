## Tolerance Stack-Up and Geometric Dimensioning and Tolerancing


Tolerance stack-up analysis and Geometric Dimensioning and Tolerancing (GD&T) are the two disciplines that decide whether an end-effector assembles, locates a workpiece, and performs repeatably. GD&T is a symbolic language, standardized in ASME Y14.5 and ISO 1101, for defining the allowable variation of a feature's form, orientation, location, and runout relative to a datum reference frame. A tolerance stack-up is a mathematical analysis that accumulates the variation of every dimension and geometric control in a chain, to predict the variation of a functional requirement such as a clearance, a gap, or the lateral error at a tool center point (TCP).

**Key Points**

- GD&T states functional intent (how a part must fit, locate, or orient) and ties it to datums that mirror how the part is assembled and inspected.
- A stack-up converts per-feature tolerances into a predicted variation of an assembly-level requirement, using worst-case, statistical (RSS), or Monte Carlo methods.
- End-effectors amplify small angular and positional errors across long lever arms (fingers, nozzles, tool shanks), so tolerance budgets must be allocated deliberately.
- Tolerance analysis is an allocation exercise. Each tolerance is a cost decision between machining capability, inspection capability, and functional margin.

---

### 1. Why Tolerancing Matters for End-Effectors and Tooling

End-effectors sit at the end of a long error chain: robot repeatability, tool changer repeatability, tool body geometry, finger or pad geometry, and the workpiece itself. Unlike a static fixture, an end-effector also moves, loads, and wears.

| Tooling Element | Typical Functional Requirement | Tolerancing Concern |
| --- | --- | --- |
| Robot flange interface (ISO 9409-1 style) | Repeatable mounting and clocking | Flatness of mating face, pilot fit, dowel location |
| Tool changer (master/tool plate) | Re-mate repeatability | Locating pin/bushing fits, seating faces, coupling repeatability |
| Parallel/angular gripper jaws | Open clearance, closed grip range, centering | Linear stack of stop spacing, jaw thickness, pad thickness |
| Locating pins (round and diamond) | Accurate part registration | Hole-to-pin float, pin position, datum shift |
| Vacuum cups and pad arrays | Cup standoff, seal contact | Profile of pad surface, mounting hole position |
| Welding torch / dispensing nozzle / spindle | TCP accuracy | Perpendicularity, runout, length lever-arm effects |
| Clamping fixtures and nests | Part location, clamp reach | 3-2-1 datum scheme, profile of nest surfaces |

**Key Points**

- Errors that are stable and repeatable (a fixed offset) can often be removed by TCP calibration.
- Variation that changes each time the tool is re-mated, re-gripped, or re-seated cannot be calibrated out and must be controlled by tolerances.
- Angular errors become linear errors proportional to the distance from the interface to the working point.

---

### 2. Tolerancing Fundamentals

#### 2.1 Dimensions and Tolerance Expressions

| Form | Example | Limits |
| --- | --- | --- |
| Bilateral (equal) | 25.00 ± 0.10 | 24.90 – 25.10 |
| Bilateral (unequal) | 25.00 +0.15/−0.05 | 24.95 – 25.15 |
| Unilateral | 25.00 +0.20/−0 | 25.00 – 25.20 |
| Limit | 24.95 – 25.15 | as stated |

For stack-up math, convert every dimension to an equal-bilateral form, using the midpoint of the limits as the mean dimension:

$$N_{mid} = \frac{L_{max} + L_{min}}{2}, \qquad t = \frac{L_{max} - L_{min}}{2}$$

For example, 25.0 +0.2/−0 becomes 25.1 ± 0.1.

#### 2.2 Limits and Fits

A fit describes the relationship between a hole and a shaft (or pin). Clearance is defined as:

$$C_{min} = D_{hole,min} - d_{shaft,max}, \qquad C_{max} = D_{hole,max} - d_{shaft,min}$$

| Fit Type | Condition | Tooling Example | Common ISO 286 Pairing |
| --- | --- | --- | --- |
| Clearance | $C_{min} > 0$ | Sliding jaw in guide, locator pin to part hole | H7/g6, H7/f7 |
| Transition | Clearance or interference possible | Dowel-located plates | H7/k6, H7/n6 |
| Interference | $C_{max} < 0$ | Press-fit dowel or bushing | H7/p6, H7/s6 |

Standard tolerance grades (ISO 286, IT grades) give width of tolerance by nominal size range. Representative values in micrometres:

| Grade | 10–18 mm | 18–30 mm |
| --- | --- | --- |
| IT5 | 8 | 9 |
| IT6 | 11 | 13 |
| IT7 | 18 | 21 |
| IT8 | 27 | 33 |
| IT9 | 43 | 52 |

#### 2.3 Governing Standards

| Standard | Scope |
| --- | --- |
| ASME Y14.5 (2018 edition widely used) | Dimensioning and tolerancing, US practice |
| ASME Y14.5.1 | Mathematical definition of GD&T |
| ISO 1101 | Geometrical tolerancing (form, orientation, location, runout) |
| ISO 5459 | Datums and datum systems |
| ISO 8015 | GPS fundamentals, including the independence principle |
| ISO 14405-1 | Linear sizes |
| ISO 286 | Limits and fits |
| ISO 2768-1/-2 | General tolerances for linear/angular and geometrical features |
| ISO 9409-1 | Manipulating industrial robots, mechanical interface (flange) |

Revision details and some symbol behaviors differ between editions and between ASME and ISO. Verify the edition invoked on your drawing.

---

### 3. GD&T Core Concepts

#### 3.1 Feature of Size, Rule #1, and the Independence Principle

A feature of size (FOS) is a feature with an opposing-point or opposing-element size: a cylinder (pin or hole), a width (slot or tab), or a sphere.

- **ASME Rule #1 (Envelope Principle):** Where only a size tolerance applies to a regular feature of size, the surface may not exceed a perfect-form boundary at Maximum Material Condition (MMC). Size therefore also limits form (a pin at MMC must be perfectly straight).
- **ISO Independence Principle (ISO 8015):** Size and geometry are controlled independently unless the envelope requirement (Ⓔ) is added.

Rule #1 does not control orientation or location between features. It also does not apply to stock such as bar, tube, and sheet, or to certain free-state parts.

#### 3.2 Feature Control Frame

A feature control frame (FCF) is read left to right:

```plaintext
┌───┬──────────┬───┬───────┬───┐
│ ⌖ │ Ø0.20 Ⓜ │ A │ B Ⓜ  │ C │
└───┴──────────┴───┴───────┴───┘
  1       2       3     4     5

1 = geometric characteristic symbol (position)
2 = tolerance zone shape (Ø), value, material condition modifier
3 = primary datum reference
4 = secondary datum reference (with datum modifier)
5 = tertiary datum reference
```

#### 3.3 Geometric Characteristics

| Category | Characteristic | Symbol | Datum Needed? | EOAT Example |
| --- | --- | --- | --- | --- |
| Form | Straightness | ⏤ | No | Long guide rod, rail |
| Form | Flatness | ⏥ | No | Flange mounting face, pad seating surface |
| Form | Circularity | ○ | No | Pin or bore cross-section |
| Form | Cylindricity | ⌭ | No | Pilot cylinder, bushing bore |
| Profile | Profile of a line | ⌒ | Optional | Cross-section of a contoured finger |
| Profile | Profile of a surface | ⌓ | Optional | Contoured nest, conformal gripper pad |
| Orientation | Perpendicularity | ⟂ | Yes | Tool axis to flange face |
| Orientation | Angularity | ∠ | Yes | Angled suction cup axis |
| Orientation | Parallelism | ∥ | Yes | Jaw face to guide rail |
| Location | Position | ⌖ | Yes | Dowel holes, pin patterns, bolt circles |
| Location | Concentricity | ◎ | Yes | Retained in ISO (coaxiality); removed from ASME Y14.5-2018 |
| Location | Symmetry | ⌯ | Yes | Retained in ISO; removed from ASME Y14.5-2018 |
| Runout | Circular runout | ↗ | Yes | Spindle tool shank, collet seat |
| Runout | Total runout | ⌰ | Yes | Rotary tool body, roller |

In ASME Y14.5-2018, position or profile is generally used where concentricity and symmetry were previously used.

#### 3.4 Material Condition and Other Modifiers

| Modifier | Symbol (text) | Meaning |
| --- | --- | --- |
| MMC | Ⓜ | Tolerance grows as the feature departs from its maximum-material size (bonus tolerance) |
| LMC | Ⓛ | Tolerance grows as the feature departs from its least-material size |
| RFS | (none in ASME 2018) | Tolerance is fixed regardless of feature size |
| Free state | Ⓕ | Applies to a non-rigid part in its unrestrained condition |
| Tangent plane | Ⓣ | Controls the tangent plane of a surface |
| Projected tolerance zone | Ⓟ | Extends the zone beyond the feature (fastener or pin protrusion) |
| Statistical tolerance | ST | Tolerance may be applied statistically under process control |
| Unequally disposed | Ⓤ | Profile zone not centered on the true profile |
| Independency | Ⓘ | Opts a size feature out of Rule #1 form control |

In ASME Y14.5-2018, RFS is the default for tolerances and datum references unless Ⓜ or Ⓛ is specified. Earlier editions (1994) used Rule #2, where RFS was applied implicitly in a different way. Check the edition on the drawing.

**When to use which:**

- **MMC**: clearance-type assembly features (bolt holes, floating pins) where size and position trade off.
- **LMC**: minimum wall thickness or minimum material removal protection.
- **RFS**: precision locating, centering, and tool-changer coupling features where float is undesirable.

#### 3.5 Position Tolerance Mathematics

For a hole or pin whose axis position is controlled with a cylindrical zone of diameter $t$:

- Maximum radial deviation of the axis from true position: $t/2$.
- Maximum deviation along any one coordinate axis: $t/2$.
- Resultant deviation from coordinates $(x, y)$ (offsets from true position):

$$\delta = 2\sqrt{x^2 + y^2} \le t_{total}$$

**Bonus tolerance (MMC):**

$$t_{total} = t_{stated} + \left| S_{actual} - S_{MMC} \right|$$

**Virtual condition (worst-case boundary the feature must not violate):**

$$VC_{internal} = MMC - t_{geo}, \qquad VC_{external} = MMC + t_{geo}$$

**Resultant condition (worst-case boundary at LMC with full bonus):**

$$RC_{internal} = LMC + \left(t_{geo} + |LMC - MMC|\right)$$



$$RC_{external} = LMC - \left(t_{geo} + |LMC - MMC|\right)$$

**Fastener formulas** (for mounting plates, tool-changer adapter plates, and finger attachments). Let $H$ be the MMC size of the clearance hole and $F$ the maximum fastener size:

$$\text{Floating fastener (clearance holes in both parts): } T = H - F$$



$$\text{Fixed fastener (threaded or pressed in one part): } T = \frac{H - F}{2}$$

Here $T$ is the position tolerance diameter applied to the holes at MMC. For fixed fasteners that protrude into a mating part, a projected tolerance zone (Ⓟ) is applied to the threaded or pressed feature.

**Coordinate zone vs. position zone:** A coordinate tolerance of $\pm t$ in X and Y defines a square zone of side $2t$. A cylindrical position zone circumscribing that square has diameter $2\sqrt{2}\,t \approx 2.83t$, giving about 57% more usable area for the same corner-case acceptance. This is a standard argument for position tolerancing over coordinate dimensioning.

#### 3.5.1 Composite Position

A composite position tolerance uses a two-segment frame:

- **Upper segment (Pattern-Locating Tolerance Zone Framework, PLTZF):** controls location of the pattern relative to the datums.
- **Lower segment (Feature-Relating Tolerance Zone Framework, FRTZF):** controls feature-to-feature spacing and orientation within the pattern, at a typically tighter value.

This is useful for finger-mounting hole patterns where pattern-to-pattern accuracy is looser than hole-to-hole accuracy.

#### 3.6 Orientation, Profile, and Runout

- **Perpendicularity of an axis (cylindrical zone, diameter $t$):** The axis must lie within a cylinder of diameter $t$ perpendicular to the datum plane. Over a feature length $\ell$, the maximum tilt is approximately:

$$\theta_{max} \approx \frac{t}{\ell}$$

- **Profile of a surface:** The surface must lie between two boundaries offset from the true profile. Total zone width is $t$, normally equally disposed ($\pm t/2$) unless Ⓤ is specified. Profile is the preferred control for pads, nests, and contoured surfaces because it simultaneously controls size, form, orientation, and location when datums are referenced.
- **Circular runout:** Checked per circular element as the part rotates about the datum axis. It controls the combined effect of circularity and coaxiality, per element.
- **Total runout:** Checked across the entire surface. It controls cumulative variation including taper, straightness, and coaxiality along the axis.

Runout is always applied RFS and requires a datum axis. It is directly relevant to rotating tools (deburring spindles, collet-held tools) and to roller or wheel end-effectors.

---

### 4. Datum Strategy for End-Effector Design

#### 4.1 Degrees of Freedom and the Datum Reference Frame

A rigid body has 6 degrees of freedom (DOF): three translations and three rotations. A datum reference frame (DRF) uses three mutually perpendicular planes built from datum features to constrain them.

| Datum | Contact Concept | DOF Constrained | Cumulative |
| --- | --- | --- | --- |
| Primary (plane) | 3 points | 1 translation + 2 rotations | 3 |
| Secondary (plane or axis) | 2 points (plane) | 1 translation + 1 rotation | 5 |
| Tertiary | 1 point | 1 translation | 6 |

When the secondary datum feature is a cylinder (such as a pilot), it constrains two translations instead. This is the pilot-bore plus clocking-pin strategy common on robot flanges.

A datum feature simulator represents the perfect inspection counterpart (granite surface, gauge pin, expanding mandrel). Datum targets (points, lines, and areas) are used when a whole feature is too irregular to contact, such as on castings or formed sheet.

**Datum shift:** When a datum feature of size is referenced at MMB (Maximum Material Boundary), the feature is allowed to move within the simulator as its size departs from MMB. This shift adds variation to every feature related to that datum, and it must be included in a stack-up.

#### 4.2 Mapping a Datum Scheme to a Robot Interface

| Datum | Feature | Role |
| --- | --- | --- |
| A | Flange mounting face | Primary: normal to tool axis |
| B | Pilot bore or pilot cylinder | Secondary: X–Y centering |
| C | Dowel/clocking hole | Tertiary: rotation about the axis (clocking) |

Features that matter functionally (finger pads, cup pads, nozzle bore) are then located relative to A | B | C. This mirrors how the tool is actually assembled to the robot, and it is how it should be inspected.

**Part-side datums:** When a gripper locates a workpiece using pins or nests, the gripper's locating features should be toleranced against a DRF that mirrors the workpiece's own DRF (the part's A, B, C). Otherwise the stack-up between the two frames will not close.

**Avoiding over-constraint:** Use a round pin plus a diamond (relieved) pin for two-hole location so that pin-to-pin pitch variation does not cause binding. Applying 4 or more locating points to a 3-2-1 scheme without compliance leads to unpredictable contact.

---

### 5. Tolerance Stack-Up Analysis

#### 5.1 Definitions

- **Closure (gap/requirement):** The dimension being analyzed (clearance, interference, overlap, offset).
- **Dimension chain (loop):** The ordered path of dimensions from one side of the closure to the other through the assembly.
- **Contributor:** Each dimension or geometric tolerance in the chain.
- **Direction/sign:** Contributors that lengthen the closure are positive. Those that shorten it are negative.

#### 5.2 Stack-Up Types

| Type | Description | Typical Use |
| --- | --- | --- |
| 1D | Contributors collinear along one axis | Gap, clearance, stroke |
| 2D | Contributors in a plane; vector loop required | Pattern position, link geometry |
| 3D | Contributors in space; often requires software or CAD-based analysis | TCP, multi-axis tool alignment |

#### 5.3 Workflow

```mermaid
flowchart TD
    A["Define functional requirement and its limit"] --> B["Identify the closed dimension loop"]
    B --> C["Assign direction and sign to each contributor"]
    C --> D["Convert tolerances to equal-bilateral form"]
    D --> E["Add geometric tolerance contributions: position, orientation, form, datum shift, bonus"]
    E --> F["Compute mean closure"]
    F --> G["Compute variation: worst-case, RSS, Monte Carlo"]
    G --> H{"Closure within limits?"}
    H -- "No" --> I["Reallocate tolerances, change datum scheme, or add adjustment feature"]
    I --> B
    H -- "Yes" --> J["Document assumptions and release to inspection planning"]
```

#### 5.4 Core Equations

**Mean closure:**

$$\mu_y = \sum_{i} s_i \, N_i, \qquad s_i = \pm 1$$

**Worst-case (arithmetic) tolerance:**

$$T_{WC} = \sum_{i} t_i$$

Worst-case guarantees 100% conformance if every feature is within its stated limits. It tends to force tight, expensive tolerances when the chain is long.

**Root Sum Square (RSS), statistical:**

$$T_{RSS} = \sqrt{\sum_{i} t_i^{\,2}}$$

RSS assumes independent contributors, roughly normal distributions, centered means, and that each tolerance equals $\pm 3\sigma$. Under those assumptions about 99.73% of assemblies fall within $\mu_y \pm T_{RSS}$. This is an inference that is sensitive to violations of the assumptions.

**Modified RSS (Bender):**

$$T_{Bender} = 1.5 \sqrt{\sum_{i} t_i^{\,2}}$$

The 1.5 factor is an empirical allowance for mean shift and non-normality. Other correction factors exist.

**Process-capability-based statistical model:**

$$\sigma_i = \frac{t_i}{3\,C_{p,i}}, \qquad \sigma_y = \sqrt{\sum_i \sigma_i^{\,2}}$$

If individual means are shifted by $\delta_i$ from their midpoint, the closure mean becomes $\mu_y = \sum_i s_i (N_i + \delta_i)$.

**Probability of meeting a lower limit, and assembly capability:**

$$P(y \ge y_{min}) = \Phi\!\left(\frac{\mu_y - y_{min}}{\sigma_y}\right)$$



$$C_{pk,asm} = \min\!\left(\frac{USL - \mu_y}{3\sigma_y},\; \frac{\mu_y - LSL}{3\sigma_y}\right)$$

**Nonlinear (sensitivity) form for a closure $y = f(x_1, \dots, x_n)$:**

$$\Delta y \approx \sum_i \frac{\partial f}{\partial x_i}\,\Delta x_i, \qquad \sigma_y^2 \approx \sum_i S_i^{\,2}\sigma_i^{\,2}, \quad S_i = \frac{\partial f}{\partial x_i}$$

For 2D and 3D chains, a vector-loop closure $\sum_i \vec{L}_i = \vec{0}$ is differentiated to get the sensitivities $S_i$. A lever arm of length $L$ on an angular error $\theta$ has sensitivity $S = L$ to the angle.

**Tolerance allocation** (equal allocation across $n$ contributors for a total budget $T$):

$$t_i^{WC} = \frac{T}{n}, \qquad t_i^{RSS} = \frac{T}{\sqrt{n}}$$

Weighted allocation (by process capability, cost, or nominal size) is generally preferred over equal allocation.

#### 5.5 Including Geometric Tolerances in a Stack

| Control | How it Enters a 1D Stack Along an Axis |
| --- | --- |
| Size tolerance | ± half-range of the size limits |
| Position (Ø zone) | ± $t/2$ along the measured direction (more at MMC/LMC with bonus) |
| Position at MMC | Use the total tolerance including bonus for the as-produced size, or evaluate at virtual/resultant conditions |
| Perpendicularity / angularity | Lateral contribution = (zone / feature length) × lever arm |
| Parallelism | Contribution depends on the face length over which it applies |
| Flatness | Contributes as a face-form band, often half its value in a one-sided contact stack |
| Datum shift (MMB/LMB) | Add shift = size departure of the datum feature from MMB |
| Profile | ± half of total zone width in the normal direction |

For features with material-condition modifiers, the boundary method is typically simpler than adding individual bonus values:

- **Outer boundary** (virtual condition): worst-case boundary at MMC plus full geometric tolerance.
- **Inner boundary** (resultant condition): worst-case boundary at LMC plus full tolerance and bonus.

A clearance stack then uses the virtual condition of the mating features, which gives the assembly-critical case directly.

---

#### 5.6 Worked Example 1: Parallel Gripper Open Clearance (1D)

A parallel gripper has two jaws that ride in a body and are pushed against hard stops when fully open. The open clearance $C$ between the workpiece and the pads must be at least 2.0 mm to allow robot approach, and no more than 6.0 mm to maintain acceptable centering error.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 270" width="100%" role="img" aria-label="Gripper open-clearance dimension chain">
<title>Gripper Open-Clearance Dimension Chain (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Gripper Open-Clearance Dimension Chain (svg_diagram)</text>
<line x1="40" y1="75" x2="40" y2="175" stroke="currentColor" stroke-width="4" />
<line x1="600" y1="75" x2="600" y2="175" stroke="currentColor" stroke-width="4" />
<text x="40" y="190" text-anchor="middle" font-size="10" fill="currentColor">stop</text>
<text x="600" y="190" text-anchor="middle" font-size="10" fill="currentColor">stop</text>
<line x1="40" y1="58" x2="600" y2="58" stroke="currentColor" stroke-width="1" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="320" y="50" text-anchor="middle" font-size="11" fill="currentColor">S = 100.00 ± 0.10 (+)</text>
<rect x="40" y="95" width="112" height="60" fill="#cfe3ff" stroke="currentColor" />
<text x="96" y="130" text-anchor="middle" font-size="12" fill="#111111">Jaw 1</text>
<rect x="163" y="85" width="314" height="80" fill="#ffe3b3" stroke="currentColor" />
<text x="320" y="130" text-anchor="middle" font-size="12" fill="#111111">Workpiece P</text>
<rect x="488" y="95" width="112" height="60" fill="#cfe3ff" stroke="currentColor" />
<text x="544" y="130" text-anchor="middle" font-size="12" fill="#111111">Jaw 2</text>
<line x1="40" y1="200" x2="152" y2="200" stroke="currentColor" stroke-width="1" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="163" y1="200" x2="477" y2="200" stroke="currentColor" stroke-width="1" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="488" y1="200" x2="600" y2="200" stroke="currentColor" stroke-width="1" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="96" y="218" text-anchor="middle" font-size="11" fill="currentColor">J1 = 20.00 ± 0.05 (−)</text>
<text x="320" y="218" text-anchor="middle" font-size="11" fill="currentColor">P = 56.00 ± 0.30 (−)</text>
<text x="544" y="218" text-anchor="middle" font-size="11" fill="currentColor">J2 = 20.00 ± 0.05 (−)</text>
<text x="320" y="248" text-anchor="middle" font-size="12" fill="currentColor">C = S − J1 − J2 − P = 4.00 nominal (two gaps of about 2.00 when centered)</text>
</svg>

**Example**

Chain: $C = S - J_1 - J_2 - P$

| Contributor | Nominal | ± Tol | Direction |
| --- | --- | --- | --- |
| S (stop-to-stop spacing) | 100.00 | 0.10 | + |
| J1 (jaw 1 thickness incl. pad) | 20.00 | 0.05 | − |
| J2 (jaw 2 thickness incl. pad) | 20.00 | 0.05 | − |
| P (workpiece width) | 56.00 | 0.30 | − |

Mean closure: $\mu_C = 100 - 20 - 20 - 56 = 4.00$ mm.

Worst-case: $T_{WC} = 0.10 + 0.05 + 0.05 + 0.30 = 0.50$, so $C \in [3.50, 4.50]$.

RSS: $T_{RSS} = \sqrt{0.10^2 + 0.05^2 + 0.05^2 + 0.30^2} = \sqrt{0.105} \approx 0.324$, so $C \in [3.676, 4.324]$.

Bender: $1.5 \times 0.324 \approx 0.486$, so $C \in [3.514, 4.486]$.

| Method | Closure Range (mm) | Meets 2.0 – 6.0? |
| --- | --- | --- |
| Worst-case | 3.50 – 4.50 | Yes |
| RSS | 3.68 – 4.32 | Yes |
| Bender | 3.51 – 4.49 | Yes |

The workpiece width dominates the stack. Tightening the jaw tolerances would not meaningfully reduce variation, so any effort should instead go toward the part tolerance or toward a compliant or adjustable jaw design.

---

#### 5.7 Worked Example 2: Locating Pin and Part Hole with GD&T

An end-effector uses a round locating pin to register a part by a hole. All features are controlled against their own DRF.

- Part hole: Ø8.00 – 8.10, position Ø0.20 Ⓜ to the part datums.
- EOAT pin: Ø7.50 ± 0.02 (limits 7.48 – 7.52), position Ø0.10 Ⓜ to the tool datums.

**Virtual conditions:**

$$VC_{hole} = 8.00 - 0.20 = 7.80, \qquad VC_{pin} = 7.52 + 0.10 = 7.62$$

**Assembly check (floating-fastener style):**

$$H - F = 8.00 - 7.52 = 0.48 \;\ge\; t_{hole} + t_{pin} = 0.20 + 0.10 = 0.30 \quad \checkmark$$

The minimum clearance margin is $VC_{hole} - VC_{pin} = 7.80 - 7.62 = 0.18$ mm.

**Location uncertainty at LMC extremes** (worst-case part-to-tool lateral error at this one pin):

| Contributor | Value | Radial Contribution |
| --- | --- | --- |
| Hole position at LMC: $0.20 + (8.10 - 8.00)$ = Ø0.30 | zone Ø0.30 | 0.150 |
| Pin position at LMC: $0.10 + (7.52 - 7.48)$ = Ø0.14 | zone Ø0.14 | 0.070 |
| Radial float: $(8.10 - 7.48)/2$ | clearance | 0.310 |
| **Worst-case total** |  | **0.530** |

**Key Points**

- Material-condition modifiers help assembly (clearance margin grows when features are not at MMC) but they enlarge the location uncertainty.
- If the pin must register the part precisely, the hole and pin should be controlled RFS with a tight fit (for example H7/g6 or tighter), and a second diamond pin should control rotation.
- The worst-case uncertainty at the pin is not the same as the uncertainty at a distant point on the part; angular error from two-pin spacing must be added.

---

#### 5.8 Worked Example 3: Mounting Plate Bolt Pattern

A tool-changer adapter plate is bolted to an EOAT frame with four M6 screws. Clearance holes in the adapter plate have MMC size $H = 6.60$ mm. Maximum fastener size is taken as $F = 6.00$ mm.

- **Floating fastener** (clearance holes in both the adapter and the frame): $T = H - F = 0.60$ mm. Each part's pattern may use position Ø0.60 Ⓜ if each part consumes the whole budget, or the budget is divided between the two parts (for example 0.30 each).
- **Fixed fastener** (threaded holes in the frame, clearance in the adapter): $T = (H - F)/2 = 0.30$ mm for each part, with a projected tolerance zone Ⓟ on the threaded holes equal to the adapter thickness.

If the plate must also be positioned precisely (not merely assembled), dowel pins should locate it and the screw pattern should be tolerated for assembly only. This separates the locating function from the clamping function.

---

#### 5.9 Worked Example 4: Lever-Arm Error at the TCP (Angular Contribution)

A tool (a torch or probe) is mounted to the flange with its working point (TCP) at distance $L = 250$ mm from the mounting face (Datum A). The tool axis must be perpendicular to A.

| Contributor | Control | Radial/Lateral Effect at TCP |
| --- | --- | --- |
| Pilot clearance (H7/g6, Ø50) | Max diametral clearance 0.050 | 0.025 |
| Tool axis position to B | Ø0.10 RFS | 0.050 |
| Tool axis perpendicularity to A | Ø0.05 over feature length $\ell = 100$ mm | $L \cdot t/\ell = 250 \times 0.05/100 = 0.125$ |

Worst-case: $0.025 + 0.050 + 0.125 = 0.200$ mm.

RSS: $\sqrt{0.025^2 + 0.050^2 + 0.125^2} = \sqrt{0.01875} \approx 0.137$ mm.

The extrapolation $t \cdot L/\ell$ is a conservative bound [Inference], since it assumes the axis sits at opposite edges of the zone at the two ends of the feature and then extends that tilt to the TCP.

**Key Points**

- Perpendicularity dominates this stack, and the cure is a longer datum or axis length $\ell$ (stiffer interface), a tighter orientation tolerance, or a TCP calibration step.
- Calibration removes the stable portion of the error. Re-mating repeatability (pilot float, coupling play) remains.

---

#### 5.10 Monte Carlo Simulation

Monte Carlo analysis samples each contributor from an assumed distribution and builds the closure distribution directly. It handles non-normal inputs, truncated processes, and nonlinear closures without needing closed-form formulas.

```python
import numpy as np

rng = np.random.default_rng(seed=1)
N = 1_000_000

# name, nominal, half-tolerance, direction (+1 adds to the gap, -1 subtracts)
chain = [
    ("S_stop_spacing", 100.00, 0.10, +1),
    ("J1_jaw",          20.00, 0.05, -1),
    ("J2_jaw",          20.00, 0.05, -1),
    ("P_part_width",    56.00, 0.30, -1),
]

Cp = 1.33          # assumed process capability for every contributor
LSL, USL = 2.0, 6.0

nominal = sum(d * n for _, n, _, d in chain)
wc  = sum(t for _, _, t, _ in chain)
rss = np.sqrt(sum(t**2 for _, _, t, _ in chain))

samples = np.zeros(N)
for _, n, t, d in chain:
    sigma = t / (3 * Cp)
    samples += d * rng.normal(n, sigma, N)

mean, std = samples.mean(), samples.std()
cpk = min((USL - mean) / (3 * std), (mean - LSL) / (3 * std))

print(f"nominal    = {nominal:.3f}")
print(f"worst-case = ±{wc:.3f} -> [{nominal - wc:.3f}, {nominal + wc:.3f}]")
print(f"RSS        = ±{rss:.3f} -> [{nominal - rss:.3f}, {nominal + rss:.3f}]")
print(f"MC mean = {mean:.4f}, sigma = {std:.4f}, min = {samples.min():.3f}, max = {samples.max():.3f}")
print(f"assembly Cpk = {cpk:.2f}")
```

**Output**

Illustrative output (exact values vary with the random seed, sample size, and assumed distributions):

```plaintext
nominal    = 4.000
worst-case = ±0.500 -> [3.500, 4.500]
RSS        = ±0.324 -> [3.676, 4.324]
MC mean = 4.0000, sigma = 0.0812, min = 3.6xx, max = 4.3xx
assembly Cpk = 8.2x
```

The Monte Carlo spread is narrower than the RSS band here because $C_p = 1.33$ makes each $\sigma_i$ smaller than $t_i/3$. If the real processes have $C_p \approx 1.0$ or are off-center, the spread widens, and the analysis should be rerun with measured process data.

#### 5.11 Software Tools

| Tool Class | Examples | Notes |
| --- | --- | --- |
| Spreadsheet / script | Excel, Python (NumPy) | Good for 1D and simple 2D chains, transparent assumptions |
| CAD-integrated statistical tolerance analysis | CETOL 6σ, 3DCS, Siemens VSA | Handle 3D chains, GD&T, and assembly constraints; features vary by version |
| Metrology and GD&T verification | CMM software | Compares measured data to GD&T callouts |

---

### 6. Design Guidelines and Practical Tooling Considerations

#### 6.1 Illustrative GD&T Callouts for an End-Effector

The values below are illustrative starting points, not prescriptions. Adjust to the application, process capability, and cost.

| Feature | Illustrative Callout | Rationale |
| --- | --- | --- |
| Robot flange mating face (Datum A) | Flatness 0.02 | Stable seating, accurate perpendicularity reference |
| Pilot bore (Datum B) | Ø H7, cylindricity 0.01 | Centering accuracy |
| Dowel hole (Datum C) | Position Ø0.05 to A, B | Clocking |
| Finger mounting holes | Position Ø0.05 to A, B, C | Pad location accuracy |
| Pad contact surface | Profile 0.10 to A, B, C | Controls grip geometry directly |
| Tool-axis bore | Perpendicularity Ø0.02 to A | Limits lever-arm error |
| Rotary tool shank seat | Total runout 0.02 to B | Spindle-type end-effector accuracy |

#### 6.2 Process Capability Reference

| Process | Typical Achievable Tolerance (indicative) |
| --- | --- |
| General CNC milling/turning | ±0.025 to ±0.1 mm |
| Precision grinding | ±0.005 mm or better |
| Wire EDM | ±0.005 mm |
| Laser-cut sheet metal | ±0.1 to ±0.2 mm |
| 3D printed polymer (FDM) | ±0.1 to ±0.3 mm [Unverified; strongly machine- and material-dependent] |

These are indicative ranges. Actual capability varies by machine, material, feature size, and shop.

#### 6.3 Non-Geometric Contributors to Include in a Budget

- **Thermal growth:** $\Delta L = \alpha L \Delta T$. For a 300 mm aluminum finger ($\alpha \approx 23 \times 10^{-6}$ per K) over a 20 K rise, $\Delta L = 23\times10^{-6} \times 300 \times 20 \approx 0.138$ mm. Steel ($\alpha \approx 12 \times 10^{-6}$ per K) grows roughly half as much.
- **Elastic deflection:** Cantilevered fingers and long tool arms deflect under grip, acceleration, and process loads.
- **Wear:** Pads, pins, and bushings change size over life; budget for end-of-life size, not just as-new.
- **Backlash and slop:** Gear, rack, and guide clearance in actuated mechanisms.
- **Tool changer repeatability:** Vendor-specific; consult data for the specific model [Unverified without a datasheet].
- **Robot repeatability:** Characterized under ISO 9283; compare against the tooling tolerance budget.

#### 6.4 Measurement Considerations

- A common guideline is that measurement uncertainty should be no more than about 10% of the tolerance being verified (the "rule of ten", with a minimum test uncertainty ratio often cited as 4:1).
- Inspect to the same datum scheme used in the design: CMM alignment should follow the DRF on the drawing.
- Functional gauges (pins at virtual condition) give pass/fail checks for MMC features quickly in production.
- Perform a gauge repeatability and reproducibility (GR&R) study on critical features.

#### 6.5 Common Mistakes

- Dimensioning from a convenient edge instead of a functional datum.
- Over-constraining a part with more than six points of contact (no compliance, no diamond pin).
- Applying MMC to features where precise centering is needed.
- Combining coordinate (±) and position tolerances on the same feature without understanding the interaction.
- Ignoring datum shift when a datum feature of size is referenced at MMB.
- Running a statistical stack-up without confirming that the processes are in control and independent.
- Ignoring the lever-arm amplification of orientation errors.
- Relying on general title-block tolerances for functional interface features.

#### 6.6 Drawing Review Checklist

1. Are datums chosen from functional mating features, in order of precedence?
2. Does every functional feature have a tolerance, either explicit or via a documented default?
3. Are material-condition modifiers appropriate for each feature's function?
4. Is the standard and edition (ASME Y14.5 or ISO 1101) stated on the drawing?
5. Can every callout be inspected with available equipment and acceptable uncertainty?
6. Has a stack-up been performed for every assembly-critical requirement, with assumptions recorded?

---

**Conclusion**

GD&T provides an unambiguous, function-driven language for specifying allowable variation, and tolerance stack-up analysis turns those specifications into a prediction of assembly-level performance. For end-effectors and tooling, the combination is essential because small tolerances at the robot interface are amplified across tool length, and re-mating repeatability cannot be calibrated away. A good design chooses datums that mirror the assembly and inspection sequence, applies material-condition modifiers only where float is acceptable, evaluates stacks with worst-case and statistical methods, and allocates the tolerance budget to the contributors that dominate the closure. Behavior in real systems varies with manufacturing capability, wear, temperature, and load, so analytical predictions should be confirmed through measurement of first articles.

**Related Topics**

- Datum reference frame design for tool-changer interfaces
- Fit selection and ISO 286 limits and fits for pins, bushings, and guides
- Locating schemes: 3-2-1 principle, round and diamond pins, nest design
- Vector-loop and Jacobian-based 3D tolerance analysis
- Statistical process control and process capability ($C_p$, $C_{pk}$) for tooling manufacture
- TCP calibration and robot kinematic calibration
- Thermal and elastic error budgeting for end-effectors
- Metrology for GD&T: CMM strategies, functional gauging, measurement uncertainty
- Composite position and profile tolerancing for patterned features
- Compliance and adjustment mechanisms for absorbing tolerance accumulation (floating plates, remote center compliance)