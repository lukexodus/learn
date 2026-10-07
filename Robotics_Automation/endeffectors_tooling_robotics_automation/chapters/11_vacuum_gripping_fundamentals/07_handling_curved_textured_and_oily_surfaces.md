## Handling Curved, Textured, and Oily Surfaces


Curved, textured, and oily surfaces are the three most common reasons a vacuum gripper that works on flat, smooth, clean test parts fails in production. Curvature prevents the lip from contacting evenly, texture creates leak channels under the lip, and oil reduces friction, contaminates the vacuum circuit, and swells incompatible elastomers. Each problem is manageable by matching cup geometry, lip material, generator flow, and layout to the actual surface, and by designing from the working vacuum and measured friction rather than catalog maximums. In practice the three conditions often occur together, for example oiled, embossed, or drawn sheet metal, or wet, textured plastic housings, so the design has to address their combined effect.

### Fundamentals

#### Why These Surfaces Are Difficult

| Condition | Primary effect on vacuum gripping | Secondary effects |
| --- | --- | --- |
| Curved (convex, concave, compound) | Lip cannot conform evenly, so gaps form on the high or low side | Peel under shear, tilt of the cup, reduced effective sealed area |
| Textured (embossed, grained, blasted, knurled, ribbed) | Continuous leak channels under the lip | Lower working vacuum, faster lip wear, higher generator flow demand |
| Oily or wet | Reduced friction, so shear capacity drops | Fluid ingestion into generator, elastomer swelling, slow or unpredictable release, film that can help or hurt sealing |

#### Governing Relationships

Normal holding force per cup depends on the working vacuum actually reached and the effective sealed area:

$$F_{cup} = \Delta p_{work} \cdot A_{eff}$$

On leaky (textured or imperfectly conforming) surfaces, the working vacuum settles where generator flow equals leakage flow:

$$Q_{gen}(\Delta p) = Q_{leak}(\Delta p)$$

For shear-loaded holds, which dominate on oily and vertical or inclined surfaces, the required normal force scales inversely with friction:

$$F_{normal,req} = \frac{m\,(g + a)\,S}{\mu}$$

Because oil can reduce $\mu$ substantially compared with dry contact, the required normal force, and therefore cup area, can rise severalfold. Friction values must be measured on the real surface in its real contamination state. [Inference: friction coefficients vary widely with fluid type, film thickness, lip material, and lip texture, so catalog or textbook values are only indicative.]

### Curved Surfaces

#### Curvature Mechanics

A rigid, flat lip pressed on a convex surface of radius $R$ contacts only along a line or small patch. A lip of effective diameter $d$ must bridge a gap (sagitta) at its edge of approximately:

$$s \approx \frac{d^2}{8R}$$

This shows two design levers: the required lip conformity grows with the square of cup diameter and inversely with curvature radius, so a smaller cup or a more compliant lip tolerates tighter curvature. For a lip that can deflect by $\delta_{lip}$ before sealing is lost, a first-order sealing condition is:

$$\frac{d^2}{8R} \leq \delta_{lip}$$

Real limits also depend on lip stiffness, applied vacuum, and approach force, so treat this as a screening check, then test. [Inference: lip deflection capacity depends on hardness, geometry, and vacuum-assisted compression, and is best taken from manufacturer data or measurement.]

#### Cup Choices for Curvature

- **Deep cups:** Tall, flexible skirt lets the lip roll and follow strong convex curvature (bottles, cans, spherical parts). Lower stiffness, so control sway and shear.
- **Bellows cups:** Axial stroke and tilt tolerance conform to angled or moderately curved surfaces. Lower positional accuracy and slower evacuation.
- **Swivel or ball-joint fittings:** Let a stiffer cup align to inclined or curved faces at the cost of some lateral stiffness.
- **Profiled or molded lip cups:** Lip shaped to the part contour (for example a concave saddle for a cylinder) give the most reliable seal on a fixed part family.
- **Oval cups:** Aligned along the axis of a cylinder, where curvature is zero along the length, they use the straight direction to seal and avoid the curved direction.
- **Foam pads:** Compressible foam conforms to gentle curvature and gaps but suits only moderate vacuum levels and cleaner conditions.
- **Custom nests with cups:** Support the part in a form-fit shell while cups supply the holding force.

#### Curved-Surface Layout Guidance

- Place cups where curvature is lowest, such as the crown of a shallow dome or the flat land on a molded part.
- For cylinders, orient oval or profiled cups along the axis and use a symmetric arrangement about the axis so the part cannot roll.
- For three-point support on rounded parts, a three-cup ring on a circle is statically determinate and avoids over-constraint.
- Align cup axes normal to the local surface so the lip loads evenly, using tilted fittings or angled mounts on inclined faces.
- Keep cups away from sharp curvature transitions, edges, and tangent lines where the lip loses contact.

### Textured Surfaces

#### Types of Texture

- **Embossed or grained:** Leather grain, plastic texture, and pattern-rolled sheet form continuous shallow channels.
- **Blasted or rough-cast:** Random peaks and valleys, with $R_z$ often more relevant to sealing than $R_a$.
- **Ribbed or corrugated:** Regular channels that can connect the lip interior to atmosphere.
- **Directional machining marks:** Grooves running across the lip leak more than those running parallel to it.
- **Perforated or dimpled patterns:** Discrete holes or pockets that break the seal if the lip overlaps them.

#### How Texture Leaks

Texture creates an effective leak area $A_L$ under the lip. Because leakage through small gaps is typically choked at deep vacuum, leak mass flow depends mainly on $A_L$ and atmospheric conditions:

$$\dot m = C_d\,A_L\,p_{atm}\sqrt{\frac{\gamma}{R_sT}}\left(\frac{2}{\gamma+1}\right)^{\frac{\gamma+1}{2(\gamma-1)}}$$

This leak flow stays nearly constant as vacuum deepens, while generator flow falls, so the achievable vacuum on textured surfaces is set by generator flow capacity, not maximum vacuum rating.

#### Mitigation for Textured Surfaces

- **Softer, wider, or double lips:** Increase contact width and fill valleys. Soft compounds and wide sealing beads help most on shallow texture.
- **Polyurethane lips:** Better abrasion resistance where texture wears the lip quickly.
- **Bellows and deep cups:** Additional compliance helps the lip seat on uneven texture.
- **Foam grippers:** Preferred when texture depth exceeds what a lip can conform to.
- **Higher-flow generators:** Multi-stage ejectors, blowers, or regenerative pumps with high flow at moderate vacuum.
- **Larger cup area at lower vacuum:** Since $F = \Delta p \cdot A$, more area compensates for a lower working vacuum, provided the generator can still sustain it.
- **Seat dwell and controlled approach:** A short dwell lets the lip conform before the load is applied.
- **Choose seal locations on smooth lands:** Use flat, smooth regions between texture features when the part has them.

### Oily and Wet Surfaces

#### Effects of Oil, Coolant, and Water

- **Reduced friction:** Shear capacity falls, so vertical, inclined, and high-acceleration holds are most at risk.
- **Temporary sealing benefit:** A thin film can fill micro-gaps and improve sealing on rough surfaces, but it also lubricates the interface.
- **Fluid ingestion:** Oil and coolant are drawn through the cup into tubing, valves, sensors, and the generator, causing contamination, sluggish valves, and blocked ejector nozzles.
- **Elastomer attack:** Incompatible oils swell, soften, or harden lips, changing friction, stiffness, and sealing.
- **Hydroplaning-like sliding:** Thick films or pooled fluid let the part slide even at high normal force.
- **Release behavior:** Fluid can cause suction-like adhesion after vacuum is removed, or uneven release.
- **Foaming and mist:** Fluids drawn into ejectors can atomize and be exhausted as mist, which is a housekeeping and health concern.

#### Material Selection for Oily Conditions

| Fluid condition | Typical lip choice | Notes |
| --- | --- | --- |
| Mineral oils, cutting oils, greases | Nitrile (NBR) or polyurethane (PU) | Verify the specific oil, since additives can affect swelling |
| Aggressive coolants, fuels, hot oils, solvents | Fluoroelastomer (FKM) | Confirm the FKM type against the chemical |
| Water-based coolants, humid or washdown areas | Polyether-based PU, EPDM where oil is absent | Ester-based PU can hydrolyze in hot, humid conditions |
| Food-grade oils and cleaning agents | Compliant silicone or food-grade grades | Silicone has poor resistance to many mineral oils |

Silicone can transfer low-molecular-weight residue to parts and disrupt painting, coating, or bonding, so it is generally avoided upstream of those processes unless a validated low-transfer grade is used.

#### Friction Recovery Techniques

- **Textured, ribbed, or grooved lip faces:** Channels displace oil and raise effective friction. Their effect on sealing must be verified, since channels can also leak on smooth parts.
- **Higher-friction compounds:** Softer NBR or natural-rubber-like compounds where compatible.
- **More cups or larger cups:** Raises total normal force to offset lower $\mu$.
- **Mechanical support:** Edge stops, locating pins, or support frames reduce the share of load carried by friction.
- **Degrease or wipe stations:** Remove excess fluid before the pick where the process allows.
- **Orient the pick so load is axial:** Lift with cups on top rather than on a vertical face whenever possible.
- **Dwell to drain:** Allow excess fluid to run off or be displaced before the vacuum threshold is confirmed.

#### Protecting the Vacuum Circuit

- **Inline filters and separators:** Install between cups and generator, sized for the expected fluid load, with accessible drains or replaceable elements.
- **Flow-limiting or self-closing fittings:** Prevent fluid from being drawn continuously through unsealed cups.
- **Generator location and orientation:** Place filters and drains at low points, and position sensors so they are not in the direct fluid path.
- **Blow-off:** A short air pulse at release clears fluid from the cup and lip, helping repeatability.
- **Exhaust management:** Use silencers or mist collectors on ejector exhaust where oil mist is generated.
- **Maintenance:** Monitor filter differential, evacuation time, and vacuum plateau to detect loading before performance degrades.

### Illustration: Surface Conditions and Lip Response

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" font-family="sans-serif" font-size="12">
<title>Lip Response to Curved, Textured, and Oily Surfaces (svg_diagram)</title>
<text x="360" y="20" text-anchor="middle" font-weight="bold">Lip Response to Curved, Textured, and Oily Surfaces (svg_diagram)</text>


<text x="120" y="46" text-anchor="middle" font-weight="bold">Curved (convex)</text>

<polygon points="90,70 150,70 165,105 75,105" fill="`#b0bec5`" stroke="#333" />

<path d="M40,160 Q120,100 200,160 L200,190 L40,190 Z" fill="`#cfd8dc`" stroke="#333" />

<line x1="78" y1="108" x2="92" y2="128" stroke="`#c62828`" stroke-width="2" />

<line x1="162" y1="108" x2="148" y2="128" stroke="`#c62828`" stroke-width="2" />

<text x="120" y="215" text-anchor="middle">Edge gap forms;</text>

<text x="120" y="231" text-anchor="middle">deep or bellows lip conforms</text>



<text x="360" y="46" text-anchor="middle" font-weight="bold">Textured (embossed)</text>

<polygon points="330,70 390,70 405,100 315,100" fill="`#b0bec5`" stroke="#333" />

<rect x="315" y="100" width="90" height="8" fill="`#455a64`" stroke="#333" />

<polyline points="290,128 305,118 320,130 335,118 350,130 365,118 380,130 395,118 410,130 425,118 440,128" fill="none" stroke="#333" stroke-width="2" />

<rect x="290" y="128" width="150" height="40" fill="`#cfd8dc`" stroke="#333" />

<line x1="318" y1="112" x2="322" y2="124" stroke="`#c62828`" stroke-width="2" />

<line x1="402" y1="112" x2="398" y2="124" stroke="`#c62828`" stroke-width="2" />

<text x="360" y="215" text-anchor="middle">Leak channels under lip;</text>

<text x="360" y="231" text-anchor="middle">soft wide lip or foam, high flow</text>



<text x="600" y="46" text-anchor="middle" font-weight="bold">Oily or wet</text>

<polygon points="570,70 630,70 645,100 555,100" fill="`#b0bec5`" stroke="#333" />

<rect x="555" y="100" width="90" height="8" fill="`#455a64`" stroke="#333" />

<rect x="540" y="108" width="120" height="8" fill="`#ffe082`" stroke="#333" />

<rect x="540" y="116" width="120" height="50" fill="`#cfd8dc`" stroke="#333" />

<line x1="600" y1="180" x2="660" y2="180" stroke="`#c62828`" stroke-width="3" />

<polygon points="662,180 650,174 650,186" fill="`#c62828`" />

<text x="600" y="215" text-anchor="middle">Oil film lowers friction;</text>

<text x="600" y="231" text-anchor="middle">part slides under shear load</text>

<line x1="30" y1="260" x2="690" y2="260" stroke="#333" stroke-width="1" />
<text x="360" y="282" text-anchor="middle">Red marks: leak or slip paths; yellow: oil film</text>
</svg>

### Selection Workflow

```mermaid
flowchart TD
    A[Characterize surface: curvature radius, texture depth and pattern, oil type and film, orientation] --> B{Strongly curved?}
    B -- Yes --> C[Deep or bellows cups, profiled lips, swivel fittings, oval cups along axis]
    B -- No --> D{Textured or embossed?}
    C --> D
    D -- Yes --> E[Soft or wide lip, PU for wear, foam if texture is deep, high-flow generator]
    D -- No --> F{Oily or wet?}
    E --> F
    F -- Yes --> G[Compatible lip material, textured lip, filters and separators, blow-off]
    F -- No --> H[Standard cup selection]
    G --> I{Load shear-dominated?}
    H --> I
    I -- Yes --> J[Size from friction formula with measured mu, add stops or supports]
    I -- No --> K[Size from F = delta p work x A with safety factor]
    J --> L[Measure working vacuum on worst-case parts]
    K --> L
    L --> M{Grip reliable at worst case?}
    M -- No --> B
    M -- Yes --> N[Set vacuum thresholds, define inspection and replacement interval]
```

### Worked Example 1: Oily Vertical Hold

**Example**

A robot holds an oiled sheet-steel bracket of mass $m = 2.0$ kg on a vertical face using four cups. Peak acceleration is $a = 8\ \text{m/s}^2$, the safety factor is $S = 3$, and the working vacuum is $\Delta p = 55\ \text{kPa}$. Measured friction is $\mu = 0.45$ with a plain NBR lip and $\mu = 0.70$ with a ribbed NBR lip on this oily surface (illustrative measured values).

Required normal force with the plain lip:

$$F_{normal} = \frac{m\,(g + a)\,S}{\mu} = \frac{2.0 \times 17.81 \times 3}{0.45} = 237.5\ \text{N}$$

Required area per cup ($n = 4$):

$$A_{req} = \frac{237.5}{4 \times 55{,}000} = 1.08 \times 10^{-3}\ \text{m}^2 = 10.8\ \text{cm}^2, \quad d \approx 3.7\ \text{cm}$$

With the ribbed lip:

$$F_{normal} = \frac{2.0 \times 17.81 \times 3}{0.70} = 152.7\ \text{N}$$



$$A_{req} = \frac{152.7}{4 \times 55{,}000} = 6.94\ \text{cm}^2, \quad d \approx 3.0\ \text{cm}$$

**Output**

| Lip | Friction $\mu$ | Required normal force | Minimum effective diameter (4 cups) |
| --- | --- | --- | --- |
| Plain NBR | 0.45 | about 238 N | about 37 mm |
| Ribbed NBR | 0.70 | about 153 N | about 30 mm |

**Conclusion**

Raising effective friction with a ribbed lip reduces required cup diameter by roughly 19% in this case. Because the friction values are illustrative and depend on oil type and film thickness, measure $\mu$ on the production surface and confirm with a shear test. Where possible, reorient the pick so cups lift axially, which removes the dependence on friction. Actual results may vary with surface, fluid, and hardware.

### Worked Example 2: Curved Part Sealing Check

**Example**

A cylindrical part of radius $R = 40$ mm is gripped by a single cup of effective diameter $d = 30$ mm placed across the curvature. The lip can conform to a gap of about $\delta_{lip} = 0.8$ mm before sealing is lost (assumed from a datasheet-type value for illustration).

Edge gap:

$$s \approx \frac{d^2}{8R} = \frac{(30)^2}{8 \times 40} = \frac{900}{320} \approx 2.8\ \text{mm}$$

Since $2.8\ \text{mm} > 0.8\ \text{mm}$, a flat lip will not seal. Trying a smaller cup with $d = 16$ mm:

$$s \approx \frac{16^2}{8 \times 40} = \frac{256}{320} = 0.8\ \text{mm}$$

which just meets the limit with no margin. Using a deep or profiled cup with $\delta_{lip} \approx 3$ mm allows the 30 mm cup:

$$2.8\ \text{mm} \leq 3\ \text{mm}$$

Orienting an oval cup with its long axis along the cylinder axis instead lets the curved dimension be its short width, for example $w = 12$ mm:

$$s \approx \frac{12^2}{8 \times 40} = 0.45\ \text{mm}$$

**Output**

| Option | Curved-direction size | Edge gap $s$ | Lip capability | Seals |
| --- | --- | --- | --- | --- |
| Flat 30 mm cup | 30 mm | 2.8 mm | 0.8 mm | No |
| Flat 16 mm cup | 16 mm | 0.8 mm | 0.8 mm | Marginal |
| Deep or profiled 30 mm cup | 30 mm | 2.8 mm | about 3 mm | Yes, small margin |
| Oval cup, 12 mm width across curvature | 12 mm | 0.45 mm | 0.8 mm | Yes |

**Conclusion**

Orienting an oval cup along the axis of a cylinder, or using a deep or profiled lip, is more effective than shrinking a round cup, because the smaller round cup also loses force through the square of its diameter. The gap formula is a geometric screening check that ignores vacuum-assisted lip deformation; verify sealing and holding force on real parts.

### Combined Conditions

- **Oiled textured sheet:** Use soft or wide ribbed NBR or PU lips, a high-flow generator, an inline separator, and size for reduced friction. Consider moving the cups to smooth lands between embossing.
- **Curved and oily (bottles, cylinders with film):** Deep or profiled lips, with mechanical support (cradle or nest) so friction does not carry the load alone.
- **Curved and textured (grained housings):** Bellows or deep cups with soft lips, or foam pads if grain depth is large, with generator flow matched to leakage.
- **All three:** Prefer a form-fit support with vacuum as the retention aid, since a design that depends on friction on a curved, oily, leaky surface has little margin.
- **Hot oily parts:** Confirm the lip material against part-surface temperature as well as the fluid, and note that hot fluid attacks many elastomers faster.

### Motion, Layout, and Redundancy

- **Reduce acceleration:** For friction- and leak-limited holds, the load term $m(g+a)$ dominates; smoother motion profiles are among the most effective fixes.
- **Cup spacing:** Wider spacing resists peel on curved parts; keep cups away from tangent edges and steep curvature.
- **Load direction:** Prefer axial (cups on top) loading over shear; where shear is unavoidable, add locating pins, edge stops, or a nest.
- **Redundancy:** Use independent circuits or flow-limiting fittings so a single unsealed cup does not collapse vacuum for the whole gripper; verify remaining capacity after a single-cup failure.
- **Height matching and compliance:** Use spring-loaded or bellows fittings so all cups seat on a curved or uneven surface at the same time.
- **Approach:** Slow the final approach and add a short dwell so the lip conforms and excess fluid displaces before the threshold is confirmed.

### Sensing and Verification

- **Thresholds:** Set the "grip OK" threshold at or above the vacuum assumed in the calculation, with hysteresis, and well above no-part leakage.
- **Analog vacuum sensing:** Trend the plateau and evacuation time to reveal fluid loading, lip wear, or batch changes before failures occur.
- **Pull-off test:** Measure the normal release force on real curved parts at working vacuum.
- **Shear test:** Measure sliding force on the actual oily or textured surface to derive in-situ friction.
- **Leak-flow measurement:** Measure flow into the cup on the real surface to compare against generator flow at the working vacuum.
- **Worst-case sampling:** Test the oiliest, smoothest-when-wet, most textured, and most strongly curved parts, and vary oil film thickness.
- **Cycle test at speed:** Run the real program with load margin and log vacuum dips.
- **Endurance:** Track lip wear, elastomer swelling, and filter loading over many cycles, and repeat after any fluid, supplier, or process change.

### Common Problems and Mitigations

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Part slides on a vertical or inclined face | Oil film reduces friction | Ribbed lip, larger or more cups, stops or nest, axial pick orientation |
| Cup will not seal on a cylinder | Lip cannot bridge edge gap | Deep, bellows, or profiled cup; oval cup along axis; smaller cup |
| Vacuum plateau low on embossed parts | Texture leak channels | Softer or wider lip, foam, higher-flow generator, seal on smooth lands |
| Lip swells or turns sticky | Incompatible oil or coolant | Switch to NBR, PU, or FKM per fluid, verify by immersion test |
| Oil reaches generator or sensors | No filtration, unsealed cups drawing fluid | Inline separator, flow-limiting fittings, drains, relocate sensors |
| Slow or erratic release | Fluid adhesion on smooth wet surface | Blow-off pulse, textured lip, controlled vent |
| Cup wears quickly on rough texture | Abrasion of a soft lip | Polyurethane or harder compound, scheduled replacement |
| Part rocks or rolls on curved surface | Two-point or unsymmetric support | Three-cup ring, nest or cradle, wider spacing |
| Sway or oscillation with deep cups | Low lateral stiffness | Smoother profile, guides, stiffer cups, wider spacing |
| Marks or rings on cosmetic curved parts | Dark or soft lip compound | Non-marking grade, lower vacuum, larger contact area |
| Works dry, fails when oiled | Design validated on clean parts | Redesign using measured wet friction and working vacuum |
| Fluid mist at exhaust | Fluid ingested into ejector | Separator upstream, exhaust silencer or collector |

### Best-Practice Checklist

- Characterize curvature radius, texture depth and pattern, oil type and film, orientation, and temperature before selecting cups.
- Match cup geometry to curvature: deep, bellows, profiled, swivel-mounted, or oval cups aligned to the straight direction.
- Use soft, wide, or double lips or foam for texture, and generator flow rather than maximum vacuum as the key rating.
- Choose lip material for the specific oil, coolant, temperature, and marking needs, and avoid standard silicone upstream of painting or bonding.
- Design shear-loaded holds from measured friction on the real contaminated surface, and prefer axial load paths.
- Recover friction with ribbed or textured lips, more cups, and mechanical supports such as stops or nests.
- Protect the circuit with filters, separators, flow-limiting fittings, and blow-off, and provide drains and maintenance access.
- Place cups on the lowest-curvature, smoothest regions, clear of edges, holes, and tangent lines.
- Provide redundancy and verify capacity after a single-cup failure.
- Validate on worst-case real parts, in worst-case fluid states, and re-verify after any material or process change.

### Standards and References

- Robot and machinery safety for end-effectors: ISO 10218-1/-2 (industrial robots), ISO/TS 15066 (collaborative operation), and ISO 12100 (risk assessment and risk reduction).
- Surface texture parameters: ISO 21920 (profile roughness) and ISO 25178 (areal surface texture); confirm the applicable edition.
- Elastomer hardness, compression set, and fluid immersion testing: ASTM D2240, ASTM D395, and ASTM D471 (or ISO equivalents).
- Manufacturer datasheets, flow-vacuum curves, and chemical-compatibility charts are the primary source for effective area, lip conformity, holding force, and fluid resistance.

**Related Topics**

- Surface roughness, porosity, and sealing challenges
- Suction cup types: flat, bellows, oval, deep, and foam
- Suction cup materials: nitrile, silicone, polyurethane, and fluoroelastomer
- Friction and shear capacity of suction cups
- Cup sizing, quantity, and layout design
- Vacuum filtration, separators, and contamination control
- Vacuum generators and flow-vacuum curves
- Form-fit nests and supports for vacuum-assisted handling
- Blow-off and release control
- Vacuum sensing, thresholds, and grip verification