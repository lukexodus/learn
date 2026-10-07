## Grip Stroke, Opening Width, and Part Variation Tolerance


A gripper must open wide enough to approach a part, close far enough to clamp it, and still work when the part is not exactly the nominal size. This topic covers how stroke and opening width are defined, how part dimensional variation, positioning error, and finger design combine to set the required stroke, and how compliance, sensing, and adjustable fingers extend the tolerance a gripper can absorb.

### Fundamentals

**Key Points**

- **Stroke** is the total travel of the gripper's moving jaw or jaws between fully open and fully closed. It is usually specified per jaw and, for two-jaw grippers, as a total (total = 2 × per-jaw stroke on a symmetric, centering design).
- **Opening width** (or jaw opening) is the distance between the finger contact surfaces at a given position. The maximum opening equals the minimum closed width plus the total stroke.
- **Grip range** is the span of part dimensions the gripper can clamp with its fingers in place. It is a subset of the stroke, since some travel is consumed by approach clearance and by finger geometry.
- **Part variation tolerance** is the amount by which the gripped dimension can deviate from nominal while the grasp remains valid (part acquired, force in range, position repeatable).
- Manufacturers publish stroke in the datasheet. Actual usable range depends on finger design, so always compute it from the fingers actually mounted.

### Terminology and Geometry

```mermaid
flowchart LR
    A[Fully closed: width W_min] --> B[Part contact: width W_part]
    B --> C[Approach clearance position: width W_approach]
    C --> D[Fully open: width W_max]
    A -. total stroke S .-> D
```

For a symmetric parallel gripper with finger contact surfaces mounted at offset from the jaw datum:

$$W_{max} = W_{min} + S$$

where $W_{min}$ is the finger-to-finger distance when the jaws are fully closed (often set by finger geometry, and can be zero or slightly negative if fingers overlap or are inset), and $S$ is total stroke.

Finger mounting shifts these values. If each finger contact face is offset inward by $o$ from the jaw datum, then:

$$W_{min,eff} = W_{min} - 2o$$



$$W_{max,eff} = W_{max} - 2o$$

Inward-offset fingers reduce the effective opening; outward-offset fingers (for example, for internal or bore grips) extend it. The sign convention should be defined explicitly on each gripper drawing.

### External and Internal Gripping

| Mode | Fingers act | Part dimension gripped | Stroke direction used |
| --- | --- | --- | --- |
| External (OD) grip | Closing on outside of part | Outer width or diameter | Jaws close onto part |
| Internal (ID) grip | Expanding inside a bore or cavity | Inner width or diameter | Jaws open against part |

For internal grips, the closed position is the approach state and the opening motion generates clamp force. The available range is therefore bounded by the *minimum* insertion size (fingers fully closed plus finger thickness) and the *maximum* expansion (fingers fully open). Many datasheets quote grip force differently for opening versus closing, so verify which direction the rated force applies to.

### Required Stroke Calculation

The stroke needed for an application is the sum of the part variation, the approach clearance, and any allowances for positioning error.

#### Part dimension variation

If the gripped dimension varies over a tolerance band $[D_{min}, D_{max}]$ (including all part-to-part variation, manufacturing tolerance, thermal effects, and variants sharing the same gripper):

$$\Delta D = D_{max} - D_{min}$$

#### Approach clearance

To place the open gripper around the part without contact, the opening must exceed the largest part dimension by a clearance that covers positioning uncertainty:

$$W_{approach} = D_{max} + 2 c$$

where $c$ is the per-side clearance. The clearance should cover the sum of:

- Robot repeatability at the pick pose
- Part positioning error at the presentation point (fixture, feeder, or vision error)
- Part orientation error (a rotated rectangular part presents a larger effective width)
- Finger deflection and gripper backlash

A common approach is to combine independent contributions by root-sum-square, while adding worst-case terms for systematic errors:

$$c = \sqrt{e_{robot}^2 + e_{fixture}^2 + e_{vision}^2} + e_{systematic}$$

[Inference: RSS combination assumes independent, roughly Gaussian errors; use worst-case summation where safety or process capability demands it.]

#### Total required stroke

Because the grip must reach from the approach width down to the smallest part and still develop clamp force:

$$S_{req} = W_{approach} - D_{min} + s_{clamp}$$

where $s_{clamp}$ is the reserve travel below the smallest part needed so the jaw is not at its mechanical end stop when clamping (recommended to protect force accuracy and to avoid bottoming out). Substituting:

$$S_{req} = (D_{max} + 2c) - D_{min} + s_{clamp} = \Delta D + 2c + s_{clamp}$$

The gripper's total stroke must satisfy $S \ge S_{req}$, adjusted for any finger offsets.

**Example**

A cell picks rectangular housings whose gripped width is 50.0 mm ± 0.5 mm. Robot repeatability is ±0.05 mm, fixture error ±0.3 mm, vision error ±0.1 mm, and systematic finger deflection allowance is 0.1 mm. Reserve clamp travel is 1.0 mm.

$$\Delta D = 50.5 - 49.5 = 1.0\ \text{mm}$$



$$c = \sqrt{0.05^2 + 0.3^2 + 0.1^2} + 0.1 = 0.320 + 0.1 = 0.42\ \text{mm}$$



$$S_{req} = 1.0 + 2(0.42) + 1.0 = 2.84\ \text{mm}$$

**Output**

Total stroke of about 2.84 mm is required. A gripper with at least 4 mm total stroke provides a margin of about 40%. Larger strokes have costs (see below), so the smallest gripper with an adequate margin is usually preferred.

### Positioning Error and the Capture Envelope

The **capture envelope** is the region in which a part can lie and still be acquired successfully. For a parallel gripper approaching from above, lateral tolerance in the closing direction is bounded by the approach clearance $c$. Tolerance perpendicular to the closing direction is bounded by the finger overlap on the part face, and tolerance in the approach axis depends on finger length and part height.

Self-centering geometry expands the effective tolerance:

- **Chamfered or V-shaped finger tips** guide the part toward the center as the jaws close.
- **Lead-in tapers** on internal-grip fingers accept a misaligned bore.
- **Symmetric (centering) jaw mechanisms** (rack-and-pinion, synchronized linkage) force the part onto the gripper's centerline, so the part is displaced during the close rather than the gripper.

**Key Points**

- A centering gripper relocates the part to its centerline. This is desirable for consistent placement, but the part must be free to slide (supported on a surface or fixture with low friction) or the fixture and gripper will fight each other.
- A non-centering (independent jaw or single-jaw-driven) design keeps one jaw as a fixed datum. Part position after the grasp is referenced to that jaw, which suits precision locating against a datum.

### Stroke Versus Force, Speed, and Size

Longer stroke usually comes with penalties. The trends below are general; specific values depend on the model.

| Design consequence | Effect of longer stroke |
| --- | --- |
| Body size and mass | Larger housing and guide length, more tool weight |
| Cycle time | More travel per open/close cycle at the same speed |
| Guide moment capacity | Fingers extended at large opening can reduce permissible moment |
| Grip force at extended opening | May drop with distance in some linkage or angular designs |
| Cost | Typically higher |
| Repeatability | Often slightly worse than short-stroke designs [Inference] |

To cut cycle time, the gripper should be commanded to open only as far as the approach clearance requires, not to full stroke. Electric grippers with programmable positions and pneumatic grippers with adjustable end-of-stroke stops (or intermediate stop kits) support this.

### Handling Part Variation

#### Adjustable and interchangeable fingers

- **Adjustable-stop or slotted finger mounts** allow reconfiguring finger position for different part families.
- **Quick-change finger systems** let the same gripper cover several part sizes with dedicated finger sets.
- **Stepped fingers** grip more than one size at different heights on the finger.

#### Programmable position (electric grippers)

Electric grippers typically allow position, speed, and force to be set per recipe, so a single gripper can service multiple part sizes by changing the target width rather than the hardware. The controller can also measure the achieved width upon closing.

Measurement of the gripped part width during grasp is useful for:

- **Part presence detection:** Closed width lies inside the expected window.
- **Part size verification:** Width outside tolerance indicates a wrong part, misgrasp, or defect.
- **Empty grip detection:** Jaws reach the end of travel without contact.

A simple acceptance window check:

```python
def classify_grip(measured_width_mm, nominal_mm, tol_mm, w_closed_mm, eps_mm=0.2):
    """Classify a grasp from the measured jaw width after closing.

    measured_width_mm: finger-to-finger width reported by the gripper
    nominal_mm: expected part dimension
    tol_mm: allowed +/- deviation
    w_closed_mm: finger-to-finger width when fully closed (empty grip)
    """
    if measured_width_mm <= w_closed_mm + eps_mm:
        return "EMPTY"            # jaws closed with nothing in between
    if abs(measured_width_mm - nominal_mm) <= tol_mm:
        return "GOOD"
    if measured_width_mm > nominal_mm + tol_mm:
        return "OVERSIZE_OR_MISGRASP"
    return "UNDERSIZE_OR_MISGRASP"
```

Repeatability and resolution of the reported position vary by gripper model, so thresholds should be calibrated with reference parts.

#### Compliance

Compliance absorbs variation without measuring it:

- **Soft or elastomer finger pads** conform to small dimensional differences and irregular shapes.
- **Spring-loaded or floating fingers** allow individual jaws to deflect.
- **Adaptive (underactuated) fingers** wrap around varying geometry using linkages or tendons.
- **Remote center compliance (RCC) devices** at the tool flange accommodate positional misalignment during insertion after the grasp.

Compliance adds part-position uncertainty within the grip (the part can shift by the compliance deflection under load), so it trades tolerance absorption for positional precision.

#### Force-controlled closing

For soft or fragile parts with dimensional variation, closing under force or current control produces consistent clamp force regardless of size. For rigid parts with tight positional requirements, closing to a position produces consistent location but force varies with part size. The relationship for a stiff part treated as a spring of stiffness $k$:

$$F = k\,(D_{nominal} - W_{target})$$

so a target width slightly below the part size produces a force proportional to the interference. With stiff parts and finite gripper stiffness, small size variation causes large force variation, so force control is preferred when variation is significant [Inference: the linear spring model is a simplification; contact stiffness is generally nonlinear].

### Force Variation Across the Tolerance Band

For a position-controlled or spring-preloaded grip, the sensitivity of force to size variation matters. Suppose the gripper acts with effective stiffness $k_g$ in series with the part stiffness $k_p$:

$$k_{eff} = \frac{k_g k_p}{k_g + k_p}$$

and a commanded closing target that produces interference $\delta = D - W_{target}$:

$$F = k_{eff}\,\delta$$

The force spread across the tolerance band is:

$$\Delta F = k_{eff}\,\Delta D$$

**Example**

Effective stiffness $k_{eff} = 20\ \text{N/mm}$ and part variation $\Delta D = 1.0\ \text{mm}$:

$$\Delta F = 20 \times 1.0 = 20\ \text{N}$$

**Output**

Grip force varies by about 20 N across the tolerance band. If the nominal design force is 40 N, this is ±25% around nominal. A designer would either accept this (with safety factor), add compliance to lower $k_{eff}$, or use force-controlled closing.

### Tolerance Stack-Up on the Finger Path

Beyond the part, the gripper and fingers contribute their own variation to the achieved width:

- Jaw-to-jaw backlash and guide clearance
- Finger mounting tolerances (dowel pin fit, screw clearance)
- Finger deflection under grip load
- Thermal expansion of fingers and gripper body
- Wear of contact pads over time

A worst-case stack of the width error contributions:

$$e_{width} = \sum_i |e_i|$$

and an RSS estimate:

$$e_{width,RSS} = \sqrt{\sum_i e_i^2}$$

Designers compare these against the process requirement (for example, a locating accuracy of ±0.1 mm after the grasp).

### Finger Deflection

A finger loaded at its tip behaves as a cantilever. For a rectangular finger of length $L$, width $b$, thickness $h$ (in the bending direction), modulus $E$, under tip force $F$:

$$\delta = \frac{F L^3}{3 E I}, \qquad I = \frac{b h^3}{12}$$

**Example**

Aluminum finger ($E = 70\ \text{GPa}$), $L = 60\ \text{mm}$, $b = 20\ \text{mm}$, $h = 8\ \text{mm}$, tip force $F = 40\ \text{N}$:

$$I = \frac{20 \times 8^3}{12} = 853.3\ \text{mm}^4$$



$$\delta = \frac{40 \times 60^3}{3 \times 70{,}000 \times 853.3} = \frac{8.64 \times 10^{6}}{1.792 \times 10^{8}} = 0.048\ \text{mm}$$

**Output**

Each finger deflects about 0.048 mm at the tip, so the closed width is reduced by about 0.1 mm across two fingers. The deflection is small here but grows with the cube of finger length, so long fingers can consume a significant part of the tolerance budget and reduce effective grip force at the part.

### Selection Workflow

```mermaid
flowchart TD
    A[Collect part dimensions and tolerance band] --> B[Estimate positioning errors]
    B --> C[Compute approach clearance c]
    C --> D[Compute required stroke S_req]
    D --> E[Select gripper with stroke >= S_req plus margin]
    E --> F[Check force at extended opening and finger length]
    F --> G{Force and moment OK?}
    G -- No --> H[Shorten fingers or choose larger gripper]
    H --> E
    G -- Yes --> I[Design finger geometry and compliance]
    I --> J[Set open position to minimum safe clearance]
    J --> K[Validate with parts at min and max tolerance limits]
```

### Multi-Variant and Mixed-Part Cells

When one gripper serves several part types:

1. Build a table of each variant's gripped dimension and tolerance band.
2. Compute the combined range $D_{min,all}$ to $D_{max,all}$ and the required stroke for the whole family.
3. If the range exceeds one gripper's capability, use quick-change fingers, a tool changer, or a multi-gripper end-effector.
4. Assign recipe parameters (open width, close target, force, speed) per variant.

| Variant | Gripped width (mm) | Tolerance (mm) | Open width (mm) | Grip mode |
| --- | --- | --- | --- | --- |
| A | 30 | ±0.3 | 33 | Position |
| B | 50 | ±0.5 | 53 | Position |
| C | 42 | ±1.5 | 46 | Force |

Values are illustrative. Variant C uses force control because its wider tolerance would create large force variation under position control.

### Special Cases

- **Round parts (diameter variation):** V-shaped fingers center the part; stroke needed depends on diameter variation, and the part center height moves with diameter unless the V-angle is chosen to limit it.
- **Non-rigid or bagged parts:** Size varies with fill and handling. Use compliant pads, force control, and wide opening margins.
- **Thermally variable parts:** Hot forgings or molded parts shrink as they cool. Compute the tolerance band at the temperature at which the part is gripped, and consider that finger expansion also shifts width.
- **Two-jaw versus three-jaw:** A three-jaw centering gripper holds round parts on axis; stroke is per jaw radially, so diameter change equals twice the radial stroke.
- **Bore expansion grips:** Account for wall thickness, the risk of deforming thin-walled parts, and the difference between insertion clearance and full expansion.

### Common Failure Modes

| Failure | Typical cause | Mitigation |
| --- | --- | --- |
| Fingers collide with part on approach | Opening less than $D_{max} + 2c$ | Recompute clearance from real error budget; widen open position |
| Jaws bottom out on small part | No reserve clamp travel | Include $s_{clamp}$; verify minimum part size |
| Force too high or too low across parts | Position closing on stiff parts with variation | Force control or added compliance |
| Part shifts after grasp | Centering action against fixture friction | Release fixture constraint or use non-centering datum jaw |
| Slow cycle time | Full-stroke open on every cycle | Set open position to minimum safe width |
| False "part present" signals | Windows too wide or size overlaps | Calibrate acceptance windows with reference parts |
| Reduced force at long opening | Force derating at extended stroke or long fingers | Check manufacturer derating curves |

### Design Checklist

1. Define the gripped dimension and its full tolerance band, including thermal and variant effects.
2. Identify all positioning error sources and combine them into a clearance value.
3. Compute required stroke including reserve clamp travel and finger offsets.
4. Choose a gripper with adequate stroke margin, then verify force and moment at the resulting finger length and opening.
5. Decide between position and force closing based on part stiffness and tolerance.
6. Design finger geometry (lead-ins, centering features, compliance) to widen the capture envelope.
7. Set open width per recipe to the minimum safe clearance.
8. Validate with parts at both tolerance extremes and with worst-case positioning offsets.

### Conclusion

Stroke and opening width are set by three quantities: the part's dimensional variation, the approach clearance derived from positioning error, and the reserve travel needed to develop clamp force. Choosing more stroke than necessary costs size, speed, and sometimes force capacity, while too little causes collisions and inconsistent grips. Tolerance is extended through centering geometry, compliant fingers, adjustable or interchangeable fingers, and force-controlled closing, each of which trades against positional precision or complexity. Datasheet values, force derating, and repeatability differ by product, so final selection should be confirmed against manufacturer data and tested with parts at the extremes of the tolerance band.

**Related Topics**

- Finger design for centering and lead-in geometry
- Parallel versus angular versus three-jaw gripper kinematics
- Force-controlled closing and current-based force estimation
- Adaptive and underactuated finger mechanisms
- Remote center compliance devices for insertion
- Tolerance stack-up analysis (worst-case and statistical methods)
- Quick-change finger systems and tool changers
- Part presence and size verification with gripper position feedback
- Thermal effects on gripper and finger dimensions