## Cup Sizing, Quantity, and Layout Design


Cup sizing, quantity, and layout design turns a handling requirement (part mass, geometry, surface, and motion profile) into a concrete vacuum end-effector: how large each cup must be, how many cups are needed, and where they should be placed so the part is held without leaking, peeling, tilting, or oscillating. Sizing sets the force capacity of each cup, quantity sets the total capacity and redundancy, and layout controls how loads are shared, how moments are resisted, and how the part behaves dynamically. A design that is correct on total force but poorly laid out can still drop parts because individual cups peel, the part flexes, or the load is unevenly shared.

### Fundamental Relationships

#### Force per Cup and Total Capacity

Each sealed cup with effective sealing area $A_{eff}$ at working differential pressure $\Delta p$ provides a normal force:

$$F_{cup} = \Delta p \cdot A_{eff}, \qquad A_{eff} = \frac{\pi d_{eff}^2}{4}$$

For $n$ identical cups sharing the load equally:

$$F_{total} = n \cdot \Delta p \cdot A_{eff}$$

Key points:

- Force scales with the square of the effective diameter, so a small diameter change has a large effect.
- The effective sealing diameter is smaller than the nominal cup diameter because of lip width and deformation. Use manufacturer effective-area or holding-force tables for final selection.
- $\Delta p$ must be the working vacuum reliably reached at the cups under real leakage, altitude, and supply variation, not the generator's maximum.
- The force acts normal to the surface. Shear capacity is limited by friction, $F_{shear,max} = \mu F_{normal}$, and by lip stiffness.

#### Required Force

For a load acting along the cup axis (cups on top of the part):

$$F_{req} = m\,(g + a)\,S$$

For a friction-limited shear hold (cups on a vertical or steeply inclined face):

$$F_{normal,req} = \frac{m\,(g + a)\,S}{\mu}$$

Here $m$ is part mass, $a$ is peak acceleration including emergency-stop deceleration, $\mu$ is the measured friction coefficient at the cup-part interface, and $S$ is the safety factor. Typical practice uses about 1.5 to 2 for horizontal lifts of smooth, sealed parts and about 2 to 4 or more for vertical holds, dynamic, or uncertain conditions; follow manufacturer guidance and the risk assessment. [Inference: the appropriate value depends on surface condition, consequence of failure, and how the vendor defines catalog holding force.]

### Sizing Procedure

1. Determine part mass, center of mass (CoM), dimensions, surface finish, porosity, flexibility, and orientation(s) during the cycle.
2. Determine peak acceleration in each direction from the motion profile, and include emergency-stop deceleration.
3. Select the load case (axial, shear, combined, or moment-dominated) and safety factor.
4. Determine the working vacuum level from the generator, leakage, altitude, and line losses.
5. Compute the required total normal force.
6. Choose a trial cup quantity $n$ from the available footprint and layout constraints.
7. Compute the required area and diameter per cup:

$$A_{req} = \frac{F_{req}}{n\,\Delta p}, \qquad d_{req} = \sqrt{\frac{4A_{req}}{\pi}}$$

8. Select the next standard cup at or above $d_{req}$ (effective diameter) using manufacturer data.
9. Check moments, peel, shear, oscillation, part flexure, and redundancy (see below).
10. Check evacuation time and generator flow, then validate by pull-off and cycle tests on real parts.

#### Trade-Off Between Cup Size and Quantity

For a fixed total area, more smaller cups versus fewer larger cups changes several behaviors:

| Consideration | Fewer, larger cups | More, smaller cups |
| --- | --- | --- |
| Force per unit of footprint | Higher for a given seal quality | Lower (more lip perimeter per unit area) |
| Peel and moment resistance | Lower unless spread widely | Higher when spread over the part |
| Sensitivity to leakage at one cup | High (one leak can matter a lot) | Lower per cup, but more leak paths overall |
| Support for thin or flexible parts | Poor (large unsupported span) | Better (distributed support) |
| Evacuation volume | Larger cavity per cup | Smaller cavity per cup, more total tubing |
| Complexity, cost, plumbing | Lower | Higher |
| Redundancy on loss of one cup | Poor | Better |

The relationship between diameter and quantity for a given required total area $A_{tot}$:

$$d = \sqrt{\frac{4A_{tot}}{\pi n}}$$

so halving the diameter requires four times as many cups for the same force.

### Layout Design Principles

#### Center Pattern on the Center of Mass

- Place the cup pattern centroid (weighted by cup force capacity) at, or very near, the part's CoM in the plane of the cups.
- An offset $e$ between the CoM and the pattern centroid produces a moment $M = F_{load}\,e$ that loads some cups more than others and can peel edge cups.
- If the CoM is unknown, estimate it from CAD or a balance test; parts with uneven mass distribution (cut-outs, attached components) can have a CoM far from the geometric center.

#### Spread the Pattern

- Restoring moment capacity increases with the distance of cups from the tilt axis. Spreading cups widely is generally more effective against tilt than adding cups near the center.
- Keep cups away from part edges by a margin at least equal to the seal lip width plus expected positional error, so the seal is never partly off the part.
- Avoid placing cups on features that break the seal: holes, embossing, ribs, slots, seams, or folds.

#### Symmetry and Load Sharing

- Use symmetric patterns about both principal axes of the part when possible, for predictable load sharing.
- With a rigid part and rigid cups, load sharing is statically indeterminate; compliance in cups and fittings makes the load distribution depend on cup stiffness and approach accuracy. Using identical cups and height-compensating fittings promotes even sharing.
- Where cups differ in size, distribute them so the force-weighted centroid still coincides with the CoM.

#### Common Layout Patterns

| Part type | Typical layout | Notes |
| --- | --- | --- |
| Small, light, compact part | Single cup centered on CoM | Verify moment resistance if the part is tall or accelerating hard |
| Long narrow part (rail, profile, strip) | Two or more cups in a line along the long axis, or oval cups | Oval cups add peel resistance along the length |
| Rectangular sheet or panel | Rectangular grid, 4 or more cups at roughly $\tfrac{1}{4}$ to $\tfrac{1}{6}$ of edge lengths from the edges | Add intermediate cups for thin, flexible sheets |
| Large, thin, flexible sheet | Grid with intermediate rows, plus zoned vacuum | Prevents sag, flutter, and progressive peel |
| Round part or disc | Symmetric ring (3 or more cups on a circle) | Use 3 cups for statically determinate support |
| Heavy or high-consequence load | Redundant cups on independent vacuum circuits | Loss of one circuit still leaves adequate holding |
| Variable part sizes | Zoned foam gripper or cups on adjustable or slotted bars | Valve off uncovered cups |

For flexible sheets, the unsupported span between cups controls sag and flutter. Cup spacing is often chosen from sheet stiffness and the allowed deflection; simple beam or plate estimates or manufacturer guidance can bound it, but testing is usually necessary. [Inference: allowable spacing depends strongly on sheet thickness, material stiffness, and motion profile.]

### Load Sharing and Moment Analysis

#### Combined Load on an Individual Cup

For a rigid part held by cups at positions $(x_i, y_i)$ measured from the pattern centroid, an axial load $F_z$ applied at an offset $(e_x, e_y)$ from the centroid produces moments $M_x = F_z e_y$ and $M_y = F_z e_x$. A standard rigid-plate distribution for equal cups gives the force on cup $i$:

$$F_i = \frac{F_z}{n} + \frac{M_x\,y_i}{\sum y_j^2} + \frac{M_y\,x_i}{\sum x_j^2}$$

(signs depend on the direction of the moments). The highest-loaded cup must satisfy:

$$F_{i,max}\,S \leq \Delta p \cdot A_{eff}$$

when $S$ is applied to the load side, or equivalently the design uses $F_{i,max}$ computed with the factored load. This treats the plate and cups as rigid and cups as linear supports; actual sharing differs with compliance. Treat it as a first-order check, then confirm by test.

#### Peel and Tilt about an Edge

A conservative check considers tilt about the edge of the cup pattern. Taking the tilt axis at the outermost restraining cup line, the resisting moment from cups at distances $r_i$ from that axis is:

$$M_{res} = \sum_i F_{vac,i}\,r_i$$

and the requirement is:

$$M_{res} \geq M_{load}\,S$$

where $M_{load}$ includes weight offset, dynamic acceleration acting at the CoM height, and any external process force. Because part height above the cups creates lever arms for horizontal acceleration, tall parts require wider cup spacing or additional support.

#### Horizontal Acceleration and Shear

Horizontal acceleration $a_h$ produces a shear load $F_h = m\,a_h$ that the cups resist by friction (and lip stiffness):

$$\mu\,F_{normal,available} \geq F_h\,S$$

and also produces an overturning moment about the cup plane:

$$M_h = m\,a_h\,h_{CoM}$$

where $h_{CoM}$ is the height of the CoM above the cup sealing plane. Include both checks, because a design that holds the part statically may still slip or tilt during fast lateral moves. Where shear is critical, add mechanical stops, locating pins, or a support frame so the cups carry mostly normal load.

### Illustration: Cup Layout Patterns

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" font-family="sans-serif" font-size="12">
<title>Cup Layout Patterns (svg_diagram)</title>
<text x="360" y="20" text-anchor="middle" font-weight="bold">Cup Layout Patterns (svg_diagram)</text>


<text x="120" y="46" text-anchor="middle" font-weight="bold">Panel: 2 x 2 grid</text>

<rect x="30" y="60" width="180" height="110" fill="`#cfd8dc`" stroke="#333" />

<circle cx="70" cy="90" r="14" fill="`#90caf9`" stroke="#333" />

<circle cx="170" cy="90" r="14" fill="`#90caf9`" stroke="#333" />

<circle cx="70" cy="140" r="14" fill="`#90caf9`" stroke="#333" />

<circle cx="170" cy="140" r="14" fill="`#90caf9`" stroke="#333" />

<circle cx="120" cy="115" r="4" fill="`#c62828`" />

<text x="120" y="195" text-anchor="middle">Centroid at CoM,</text>

<text x="120" y="211" text-anchor="middle">spread toward edges</text>



<text x="360" y="46" text-anchor="middle" font-weight="bold">Long profile: in-line / oval</text>

<rect x="260" y="80" width="200" height="30" fill="`#cfd8dc`" stroke="#333" />

<circle cx="295" cy="95" r="11" fill="`#90caf9`" stroke="#333" />

<circle cx="360" cy="95" r="11" fill="`#90caf9`" stroke="#333" />

<circle cx="425" cy="95" r="11" fill="`#90caf9`" stroke="#333" />

<circle cx="360" cy="95" r="3" fill="`#c62828`" />

<text x="360" y="195" text-anchor="middle">Cups along the long axis;</text>

<text x="360" y="211" text-anchor="middle">oval cups raise peel resistance</text>



<text x="600" y="46" text-anchor="middle" font-weight="bold">Disc: 3-cup ring</text>

<circle cx="600" cy="115" r="60" fill="`#cfd8dc`" stroke="#333" />

<circle cx="600" cy="80" r="12" fill="`#90caf9`" stroke="#333" />

<circle cx="570" cy="135" r="12" fill="`#90caf9`" stroke="#333" />

<circle cx="630" cy="135" r="12" fill="`#90caf9`" stroke="#333" />

<circle cx="600" cy="115" r="3" fill="`#c62828`" />

<text x="600" y="195" text-anchor="middle">Symmetric ring,</text>

<text x="600" y="211" text-anchor="middle">statically determinate</text>

<line x1="30" y1="250" x2="690" y2="250" stroke="#333" stroke-width="1" />
<text x="360" y="274" text-anchor="middle">Red dot: pattern centroid; blue circles: cups; gray: workpiece</text>
</svg>

### Design Workflow

```mermaid
flowchart TD
    A[Collect part mass, CoM, geometry, surface, flexibility, motion profile] --> B[Determine peak accelerations and load directions]
    B --> C[Select safety factor and working vacuum level]
    C --> D[Compute required normal force per load case]
    D --> E[Choose trial cup quantity and type]
    E --> F[Compute required effective diameter d = sqrt of 4F over pi n delta p]
    F --> G[Select standard cups from manufacturer data]
    G --> H[Lay out pattern: centroid on CoM, spread, clear of edges and features]
    H --> I[Check moment, peel, shear, and worst-loaded cup]
    I --> J{Flexible part or long span?}
    J -- Yes --> K[Add intermediate cups or zoned vacuum]
    J -- No --> L{Redundancy required?}
    K --> L
    L -- Yes --> M[Split into independent circuits, verify N-1 capacity]
    L -- No --> N[Check evacuation time and generator flow]
    M --> N
    N --> O{All checks pass?}
    O -- No --> E
    O -- Yes --> P[Prototype, pull-off and cycle test on real parts]
    P --> Q[Set vacuum thresholds and document design basis]
```

### Worked Example 1: Rectangular Panel

**Example**

A flat, sealed steel panel of 600 mm by 400 mm has mass $m = 8.0$ kg with the CoM at its geometric center. It is lifted horizontally (cups on top) with peak vertical acceleration $a = 8\ \text{m/s}^2$, a safety factor $S = 2$, and a working vacuum $\Delta p = 60\ \text{kPa}$ at the cups. Four cups are proposed.

Required total force:

$$F_{req} = m\,(g + a)\,S = 8.0 \times (9.81 + 8) \times 2 = 285.0\ \text{N}$$

Required area and effective diameter per cup ($n = 4$):

$$A_{req} = \frac{285.0}{4 \times 60{,}000} = 1.19 \times 10^{-3}\ \text{m}^2 = 11.9\ \text{cm}^2$$



$$d_{req} = \sqrt{\frac{4 \times 11.9}{\pi}} \approx 3.89\ \text{cm} \approx 39\ \text{mm}$$

Selecting a standard cup with an effective diameter of about 45 mm gives $A_{eff} = 15.9\ \text{cm}^2$, a margin on area of:

$$\frac{15.9}{11.9} \approx 1.34$$

Layout: place the cups on a 2 x 2 grid at roughly one quarter of the panel length and width from the edges, that is at $x = \pm 150$ mm and $y = \pm 100$ mm from the center. The pattern centroid coincides with the CoM, so the axial load is shared equally at $F_z/n$ per cup.

Redundancy check: if one cup fails, three cups must still carry the unfactored load with a reasonable margin. Unfactored load $= 8.0 \times 17.81 = 142.5\ \text{N}$. Three cups of 45 mm at 60 kPa give:

$$3 \times 60{,}000 \times 15.9 \times 10^{-4} = 286.2\ \text{N}$$

which is about twice the unfactored load, though the loss of one cup would also shift the centroid and create a moment that needs a separate check.

**Output**

- Minimum effective diameter for the four-cup pattern: about 39 mm.
- Selected cup: about 45 mm effective diameter, with about 34% area margin.
- Layout: 2 x 2 grid at $\pm 150$ mm by $\pm 100$ mm from the panel center.
- Three-cup remaining capacity is about 286 N against a 142.5 N unfactored load.

**Conclusion**

Because the CoM is centered and the panel is rigid and sealed, a symmetric four-cup grid handles the load with margin, and the pattern can still hold the part if one cup fails, subject to a moment check for the shifted centroid. Real sharing depends on cup compliance and approach accuracy, so verify by pull-off and cycle tests. Actual behavior may vary with surface, leakage, and hardware.

### Worked Example 2: Off-Center Load and Peel Check

**Example**

A plate of total load $F_{load} = m(g + a) = 120\ \text{N}$ is held by four equal cups on a rectangle with $x_i = \pm 0.15$ m and $y_i = \pm 0.10$ m from the pattern centroid. The CoM is offset from the centroid by $e_x = 0.05$ m along the $x$ direction (no $y$ offset). Each cup has capacity $F_{cup} = \Delta p \cdot A_{eff} = 90\ \text{N}$ at the working vacuum.

Moment about the $y$ axis:

$$M_y = F_{load}\,e_x = 120 \times 0.05 = 6.0\ \text{N·m}$$

Sum of squared $x$ coordinates for the four cups:

$$\sum x_j^2 = 4 \times (0.15)^2 = 0.09\ \text{m}^2$$

Force on the most heavily loaded cup (at $x = +0.15$ m, on the side toward the offset):

$$F_{max} = \frac{F_{load}}{n} + \frac{M_y\,x_i}{\sum x_j^2} = \frac{120}{4} + \frac{6.0 \times 0.15}{0.09} = 30 + 10 = 40\ \text{N}$$

Applying the safety factor $S = 2$ to the load side:

$$F_{max}\,S = 80\ \text{N} \leq F_{cup} = 90\ \text{N}$$

**Output**

The worst-loaded cup carries about 40 N (80 N factored) against a 90 N capacity, a margin of about 12%.

**Conclusion**

The CoM offset raises the load on one side cup by one third compared with the uniform share of 30 N. The margin is thin, so shifting the pattern toward the CoM, widening the $x$ spacing, or selecting a larger cup would restore margin. This is a rigid-plate estimate that ignores compliance and dynamic moments from horizontal acceleration, so confirm the design by test.

### Zoning, Circuits, and Flow Considerations

- **Independent circuits:** Group cups into circuits, each with its own generator or valve, so that a leak or failure in one group does not collapse the whole gripper. Verify that the remaining circuits meet the required force with an acceptable reduced factor.
- **Flow-limiting or self-closing cup fittings:** Shut off individual cups when uncovered or when the seal breaks, preserving vacuum on the remaining cups. Confirm that the shut-off does not prevent the cup from initially evacuating.
- **Zoned vacuum for variable part sizes:** Individually valved zones let a fixed gripper handle parts of different sizes, evacuating only zones covered by the part.
- **Evacuation time:** More cups and longer tubing increase total volume $V$. Estimated pump-down time for total system volume $V$ and effective pumping speed $S_{eff}$:

$$t \approx \frac{V}{S_{eff}}\,\ln\!\left(\frac{p_0 - p_{ult}}{p_t - p_{ult}}\right)$$

Real evacuation is slower because generator flow falls as vacuum rises; use manufacturer evacuation data where available. [Inference: idealized formulas underestimate cycle time.]

- **Generator flow for leaky parts:** For porous or rough surfaces, size the generator on flow at the working vacuum level, not on maximum vacuum, and consider the number of cups on that generator.
- **Tubing and manifold design:** Use short runs, adequate diameter, and low-restriction fittings; equalize line lengths to cups when synchronized evacuation matters.

### Support, Stiffness, and Dynamics

- **Thin or flexible parts:** Add intermediate cups and consider support pads or a backing plate so the sheet cannot sag between cups, flutter during motion, or peel from a corner.
- **Height compensation:** Where approach height varies or the part is slightly warped, use spring-loaded fittings or bellows cups; keep all cups within the same compensation range so they seat together.
- **Oscillation:** Compliant cups form a mass-spring system with a natural frequency $f = \dfrac{1}{2\pi}\sqrt{k/m}$, where $k$ is the effective lateral stiffness of the cup group. Keep motion profiles smooth, or use stiffer cups and wider spacing, to avoid exciting the part.
- **Mechanical support and stops:** Fixed locating pins, edge stops, or a support frame reduce shear and peel loads on cups and improve positional repeatability.
- **Cup height matching:** Mixed cup types or sizes must be set to a common contact plane, with fittings adjusted so all cups contact simultaneously.
- **Approach speed and impact:** Reduce speed near contact and use compliance to avoid bouncing, which causes cup edges to seal unevenly.

### Practical Layout Constraints

- **Keep-out zones:** Avoid holes, ribs, embossed areas, seams, and protective film edges within the sealing footprint.
- **Edge margin:** Keep at least one lip width plus positioning tolerance between the seal and any part edge.
- **Positioning tolerance:** The vision or fixture tolerance must be smaller than the edge margin; otherwise, use larger margins or fewer cups near edges.
- **Part variants:** If the gripper must serve several part sizes, use adjustable cup positions (slotted rails or indexed holes), zoned foam, or a common pattern that lies within all parts' flat regions.
- **Interference:** Check cup and fitting clearances against fixtures, adjacent parts in a stack, and nesting features at pick and place.
- **Mass of the tooling:** More cups, tubing, and plates add mass, reducing payload and increasing inertia; include tool mass in the robot payload check.
- **Serviceability:** Allow tool-free cup changes and access to filters and sensors.

### Verification and Testing

- **Pull-off test:** Measure the normal force to failure for individual cups and for the whole gripper on a real part, comparing with $\Delta p \cdot A_{eff}$.
- **Peel test:** Apply a moment through a lever to the pattern and observe which cups release first.
- **Shear test:** Measure the sliding force at working vacuum for the real surface and condition.
- **Cycle test at full speed:** Run the actual program with a load margin above the part weight, monitoring vacuum for dips at acceleration and contact.
- **Fault tests:** Deliberately open one cup or circuit to verify that the part holds and that sensing detects the fault.
- **Worst-case parts:** Test with the dirtiest, roughest, oiliest, lightest-friction, most flexible, and heaviest expected parts.
- **Periodic re-verification:** Repeat after cup replacement, layout changes, or process changes.

### Common Problems and Mitigations

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Part tilts or edge cups peel | CoM offset, narrow cup spacing, tall part | Center pattern on CoM, widen spacing, add support |
| Sheet sags or flutters between cups | Excess span, thin flexible part | Add intermediate cups, zoned vacuum, support pads |
| One cup consistently leaks | Cup on a feature, near edge, or height mismatch | Move cup off features, add edge margin, equalize heights |
| Vacuum drops when one cup fails | All cups on one circuit, no flow limiting | Independent circuits, flow-limiting fittings |
| Part slips during lateral moves | Shear demand exceeds friction capacity | More or larger cups, higher-friction lip, mechanical stops |
| Slow grip time | Large total volume, restrictive tubing | Smaller cups, shorter tubing, larger fittings, generator near the cups |
| Uneven wear across cups | Uneven load sharing or seating | Height-compensating fittings, adjust to a common contact plane |
| Cannot reach threshold on porous stock | Insufficient generator flow for cup count | Higher-flow generator, foam zones, fewer open cups |
| Part swings on bellows cups | Low lateral stiffness at speed | Stiffer cups, slower profile, wider spacing, support guides |
| Works on the bench but fails in production | Design based on maximum vacuum, ideal surfaces | Redesign at working vacuum and worst-case surface, retest |

### Best-Practice Checklist

- Size from the working vacuum level actually reached under leakage, not the generator maximum, and use local ambient pressure at altitude.
- Use peak acceleration (including emergency stops) in the load, and use the friction-based formula with measured $\mu$ for shear-dependent holds.
- Select cups from manufacturer effective-area data, and avoid stacking safety factors on already-derated catalog forces.
- Center the cup pattern on the CoM and spread it as wide as the part allows, with margin from edges and features.
- Use symmetric patterns, with three cups on a circle for statically determinate support of rounded parts.
- Check the worst-loaded cup, peel moment, horizontal shear, and overturning for tall parts.
- Add intermediate cups or zones for thin, flexible, or long-span parts.
- Provide redundancy through independent circuits or flow-limiting fittings for high-consequence loads, and verify the remaining capacity after a single failure.
- Match generator flow, tubing, and evacuation time to the total cup count and volume.
- Match cup heights and use compliant fittings where approach or part height varies.
- Add mechanical stops or support where shear and moment loads are significant.
- Validate with pull-off, peel, shear, fault, and full-speed cycle tests on worst-case parts.

### Standards and References

- Robot and machinery safety for end-effectors: ISO 10218-1/-2 (industrial robots), ISO/TS 15066 (collaborative operation), and ISO 12100 (risk assessment and risk reduction).
- Gripper characteristics and object-handling terminology: ISO 14539; confirm applicable edition and scope.
- Vacuum lifting devices for load handling in lifting applications are covered by separate machinery standards (for example EN 13155 in Europe); these may not apply to robot end-effectors, so verify applicability for the project.
- Manufacturer datasheets and application guides for cups, fittings, generators, and sensors are the primary source for effective area, holding force, flow curves, and recommended safety factors.

**Related Topics**

- Holding force calculation and safety factors
- Suction cup types: flat, bellows, oval, deep, and foam
- Suction cup materials and elastomer selection
- Center of mass estimation and moment analysis for handling
- Foam grippers and zoned vacuum plates
- Vacuum generators: ejectors, pumps, and blowers
- Vacuum circuit design, manifolds, and evacuation time
- Flow-limiting and check-valve fittings for multi-cup arrays
- Vacuum sensing, thresholds, and grip verification
- Fail-safe design and redundancy for vacuum handling