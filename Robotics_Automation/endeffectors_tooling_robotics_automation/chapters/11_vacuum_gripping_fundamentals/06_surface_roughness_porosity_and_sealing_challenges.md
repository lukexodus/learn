## Surface Roughness, Porosity, and Sealing Challenges


A vacuum cup holds a workpiece only if the seal between the lip and the surface keeps leakage below what the vacuum generator can remove. Surface roughness, texture, porosity, contamination, and geometry each create leak paths that reduce the achievable vacuum level, and therefore the holding force $F = \Delta p \cdot A$. Handling smooth, sealed, rigid parts is straightforward; handling rough castings, embossed sheet, corrugated cardboard, wood, foam, fabric, perforated material, or oily and dusty parts requires deliberate choices of cup type, lip material, generator flow, and cup layout. The central design principle is that on leaky surfaces the achievable vacuum is set by the balance between leakage flow and generator flow capacity, not by the generator's maximum vacuum rating.

### Fundamentals of Sealing

#### How a Lip Seal Forms

- The lip is pressed onto the surface by the cup's approach force and, once evacuation begins, by the pressure difference itself, which raises contact pressure and improves the seal as vacuum increases.
- A soft, compliant lip fills micro-irregularities and follows curvature; a hard lip needs a smoother surface but resists shear and wear.
- A thin film of oil or water can fill micro-gaps and improve sealing temporarily, but it reduces friction and can be drawn into the vacuum system.
- Sealing is lost when leak paths through or under the lip carry more flow than the generator can remove at the target vacuum.

#### The Flow Balance That Determines Vacuum Level

At steady state, the vacuum level settles where generator flow equals leakage flow:

$$Q_{gen}(p) = Q_{leak}(p)$$

Consequences:

- If leakage at a given vacuum exceeds generator flow at that vacuum, the system cannot reach that level.
- A generator with a high maximum vacuum but low flow performs poorly on leaky surfaces; a high-flow generator with a lower maximum vacuum often performs better.
- The working vacuum, not the maximum vacuum, must be used in force sizing:

$$F_{cup} = \Delta p_{work} \cdot A_{eff}$$

#### Leak Flow Through Small Gaps and Orifices

Leakage through a small gap or pore between atmosphere and the cup cavity is often choked (sonic) when the absolute pressure ratio satisfies:

$$\frac{p_{cavity}}{p_{atm}} \leq \left(\frac{2}{\gamma+1}\right)^{\frac{\gamma}{\gamma-1}} \approx 0.528 \quad (\gamma = 1.4)$$

Under choked conditions the leak mass flow depends on the leak area and upstream (atmospheric) conditions and does not increase as the cavity vacuum deepens. The choked mass flow through an effective leak area $A_L$ is:

$$\dot m = C_d\,A_L\,p_{atm}\sqrt{\frac{\gamma}{R_sT}}\left(\frac{2}{\gamma+1}\right)^{\frac{\gamma+1}{2(\gamma-1)}}$$

This is why deep vacuum on a leaky part is hard to reach: leak flow stays roughly constant while the generator's flow capacity falls as vacuum rises. Leakage is often expressed as an equivalent volumetric flow at atmospheric (free-air) conditions, such as L/min (ANR), which can be compared directly with generator flow ratings at the working vacuum.

### Surface Roughness

#### Characterizing Roughness

- **Arithmetic mean roughness ($R_a$)** and **mean peak-to-valley height ($R_z$)** are the common parameters; $R_z$ correlates better with leak gaps than $R_a$.
- **Lay and texture direction:** Machining or grinding marks running across the lip create channels, while marks running parallel to the lip contour leak less.
- **Waviness and flatness:** Long-wavelength deviations that the lip must conform to; large waviness leaks even when $R_a$ is low.
- **Surface features:** Embossing, dimples, ribs, weld seams, burrs, and protective film wrinkles break the seal.

Guidance in general terms (values are indicative and depend on cup type, lip hardness, and generator):

| Surface condition | Typical sealing behavior |
| --- | --- |
| Polished, ground, glass-smooth | Seals easily; soft lip can stick; release may need blow-off |
| Machined or pickled sheet, low $R_z$ | Seals well with standard cups |
| Cast, forged, or shot-blasted | Leak paths through valleys; soft lip, PU, bellows, or higher-flow generator |
| Embossed or textured plastic, leather grain | Continuous leak channels; soft-lip cups, foam, or larger lip contact |
| Rough or split surfaces (wood, concrete-like, raw castings) | Foam gripper or very soft lip with high-flow generator |

[Inference: there is no universal roughness threshold for sealing, since the outcome depends on lip hardness, contact pressure, oil film, and available generator flow.]

#### Roughness Effects on Friction and Wear

- Rough surfaces can raise friction on a soft lip through mechanical interlocking, but they also abrade the lip and shorten cup life.
- Very smooth, clean, dry surfaces can produce high adhesion with soft lips, sometimes causing slow release.
- Oily smooth surfaces lower friction significantly, so shear-loaded holds need larger cups, more cups, or textured lips.

#### Mitigation for Rough Surfaces

- Use softer lip compounds or double-lip and wide-lip designs to increase the contact width and conform to valleys.
- Use polyurethane for abrasion resistance where rough parts wear the lip quickly.
- Use bellows or deep cups that can tilt and conform to uneven surfaces.
- Increase generator flow rather than maximum vacuum.
- Use foam-faced grippers when roughness or texture exceeds what a lip can conform to.
- Increase cup diameter to compensate for reduced working vacuum.
- Allow a short dwell or ramped approach so the lip can seat before the load is applied.

### Porosity

#### Types of Porous and Permeable Materials

- **Through-porous materials:** Uncoated paper, corrugated cardboard, wood, foam, fabric, sintered parts, ceramics with open porosity, and some concrete or brick.
- **Surface-porous materials:** Rough castings, anodized or coated surfaces with micro-cracks, and paperboard with a thin coating.
- **Perforated or slotted parts:** Sheets with holes or punched patterns, meshes, and grilles.
- **Permeable films and laminates:** Some plastic films and bags with micro-perforations or air-permeable layers.
- **Gaps in stacked or nested items:** Bags, loose bundles, and layered materials that pass air between layers.

#### Effect of Porosity on Vacuum Level

Leakage through the workpiece adds to leakage at the lip, so the effective leak flow is the sum:

$$Q_{leak,total} = Q_{lip} + Q_{through-part}$$

For laminar flow through a porous medium, Darcy's law gives a simple estimate of the through-part flow rate for thickness $t$, permeability $k$, area $A$, dynamic viscosity $\mu_g$, and pressure difference $\Delta p$:

$$Q = \frac{k\,A\,\Delta p}{\mu_g\,t}$$

This shows that through-part leakage scales with covered area and applied differential pressure, and falls with material thickness. Two practical consequences follow:

- Larger cups and foam plates cover more porous area, so leakage grows with area even though holding force also grows with area. Compare the two using the force-per-leakage ratio when choosing size.
- Because leakage rises with $\Delta p$ in laminar through-flow, the working vacuum on a porous part settles at a low level (often a small fraction of the maximum), so the holding force must be computed at that low level.

[Inference: real porous materials often show non-Darcy behavior at higher flow rates, and permeability varies widely between and within batches, so measurement is more reliable than calculation.]

#### Working Vacuum on Porous Parts

For a generator whose flow-vacuum curve is $Q_{gen}(\Delta p)$, the operating point is found at the intersection with the leak curve $Q_{leak}(\Delta p)$. Because permeability and coverage vary, design for the lowest working vacuum expected, and apply the safety factor to that value:

$$F_{req} = m\,(g + a)\,S \leq \Delta p_{min,work}\cdot A_{covered}$$

#### Mitigation for Porous Surfaces

- **Foam grippers or foam-faced cups** provide a large compliant sealing area on rough or porous stock.
- **High-flow generators:** Multi-stage ejectors with high flow at moderate vacuum, or blowers and regenerative pumps for very leaky loads.
- **Zoned vacuum:** Valve off zones that are not covered by the part so leakage does not consume generator flow.
- **Flow-limiting or self-closing fittings** on individual cups shut off cups that fail to seal.
- **Larger contact area at lower vacuum:** Since force is $\Delta p \cdot A$, doubling the covered area offsets a halving of the vacuum level, provided the generator can still maintain it.
- **Surface sealing aids:** Where allowed, sealing films, coatings, or sacrificial layers on the part can reduce through-leakage (validate against the process).
- **Alternative gripping:** Needle grippers, clamps, mechanical fingers, or Bernoulli/other methods for materials that cannot be sealed effectively.
- **Bag and film handling:** Use low-volume, soft-lip cups and consider handling from the bag's flat, sealed regions; loose contents can migrate and block ports.

### Other Sealing Challenges

#### Contamination: Oil, Water, Dust, and Films

- **Oil and coolant:** Reduce friction, are drawn into the vacuum circuit, and can swell incompatible elastomers. Use compatible lip material (for example NBR or FKM for oils), textured lips, and inline separators or filters.
- **Water and moisture:** Can seal micro-gaps but can also form a lubricating film and be drawn into the generator; use filters, drains, and water-tolerant materials. In humid environments, polyether-based PU resists hydrolysis better than ester-based grades.
- **Dust and debris:** Prevents sealing, abrades the lip, and clogs filters and generators. Use blow-off cleaning, wipers, vacuum-line filters, and scheduled cup replacement.
- **Protective films and paper interleaves:** Wrinkles create leak channels; verify seal on film-covered parts and place cups on flat film regions.
- **Release agents and lubricants:** Reduce friction and change sealing behavior.

#### Geometry and Flexibility

- **Curved surfaces:** Convex or concave parts need lips and cup bodies matched to the curvature, such as deep, bellows, or profiled cups.
- **Tilted parts:** Angled surfaces need swivel fittings, bellows, or angle compensation so the lip contacts evenly.
- **Thin, flexible parts:** Sheets, films, and foils deform into the cup, block the port, wrinkle at the lip, or peel; use cups with support ribs, smaller diameters, more cups, or a support plate.
- **Warped or uneven parts:** Height variation across the pattern leaves some cups unsealed; use height-compensating fittings.
- **Edges, holes, and cutouts:** Keep the seal fully on intact surface with margin equal to the lip width plus positioning tolerance.

#### Temperature and Material Effects

- Low temperatures stiffen the lip and reduce sealing; high temperatures soften it and increase compression set.
- Thermal contraction of a hot part as it cools under the cup can change contact and leakage.
- Static charge on films and insulating parts can attract dust and affect handling; use ESD-suitable materials where relevant.

#### Dynamic Sealing Loss

- Acceleration, vibration, and shear can cause lip roll, edge peel, or momentary leaks that let vacuum decay.
- Impact at approach can cause the lip to bounce and seat unevenly.
- Progressive leakage as the part flexes or shifts can drop vacuum below the safe threshold during motion.

### Illustration: Leakage Paths at the Seal

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" font-family="sans-serif" font-size="12">
<title>Leakage Paths at a Vacuum Cup Seal (svg_diagram)</title>
<text x="360" y="20" text-anchor="middle" font-weight="bold">Leakage Paths at a Vacuum Cup Seal (svg_diagram)</text>


<text x="130" y="46" text-anchor="middle" font-weight="bold">Rough surface</text>

<polygon points="70,70 190,70 200,90 60,90" fill="`#b0bec5`" stroke="#333" />

<rect x="60" y="90" width="140" height="10" fill="`#455a64`" stroke="#333" />

<polyline points="40,118 60,110 75,120 90,108 105,121 120,109 135,120 150,110 165,121 180,110 200,118 220,112" fill="none" stroke="#333" stroke-width="2" />

<rect x="40" y="120" width="180" height="40" fill="`#cfd8dc`" stroke="#333" />

<line x1="45" y1="102" x2="65" y2="112" stroke="`#c62828`" stroke-width="2" />

<line x1="215" y1="102" x2="195" y2="112" stroke="`#c62828`" stroke-width="2" />

<text x="130" y="185" text-anchor="middle">Leak through valleys</text>

<text x="130" y="201" text-anchor="middle">under the lip</text>



<text x="360" y="46" text-anchor="middle" font-weight="bold">Porous material</text>

<polygon points="300,70 420,70 430,90 290,90" fill="`#b0bec5`" stroke="#333" />

<rect x="290" y="90" width="140" height="10" fill="`#455a64`" stroke="#333" />

<rect x="290" y="100" width="140" height="60" fill="`#ffe0b2`" stroke="#333" />

<circle cx="315" cy="120" r="3" fill="`#ffb74d`" />

<circle cx="345" cy="135" r="3" fill="`#ffb74d`" />

<circle cx="375" cy="118" r="3" fill="`#ffb74d`" />

<circle cx="405" cy="138" r="3" fill="`#ffb74d`" />

<line x1="360" y1="185" x2="360" y2="110" stroke="`#c62828`" stroke-width="2" />

<line x1="320" y1="185" x2="320" y2="112" stroke="`#c62828`" stroke-width="2" />

<line x1="400" y1="185" x2="400" y2="112" stroke="`#c62828`" stroke-width="2" />

<text x="360" y="205" text-anchor="middle">Flow through the part itself</text>



<text x="600" y="46" text-anchor="middle" font-weight="bold">Smooth, sealed</text>

<polygon points="540,70 660,70 670,90 530,90" fill="`#b0bec5`" stroke="#333" />

<rect x="530" y="90" width="140" height="10" fill="`#455a64`" stroke="#333" />

<rect x="520" y="100" width="160" height="60" fill="`#cfd8dc`" stroke="#333" />

<text x="600" y="185" text-anchor="middle">Negligible leakage:</text>

<text x="600" y="201" text-anchor="middle">high vacuum reachable</text>

<line x1="30" y1="250" x2="690" y2="250" stroke="#333" stroke-width="2" />
<polygon points="690,250 680,245 680,255" fill="#333" />
<text x="360" y="275" text-anchor="middle">Increasing leakage: generator flow becomes the limiting factor</text>
</svg>

### Selection Logic for Difficult Surfaces

```mermaid
flowchart TD
    A[Characterize surface: roughness, porosity, contamination, curvature, flexibility] --> B{Through-porous or perforated?}
    B -- Yes --> C[Foam gripper with zoned vacuum, high-flow generator, or alternative gripping]
    B -- No --> D{Rough, textured, or embossed?}
    D -- Yes --> E[Soft or wide-lip cups, bellows or PU, high-flow generator]
    D -- No --> F{Curved or uneven?}
    F -- Yes --> G[Deep or bellows cups, swivel or height-compensating fittings]
    F -- No --> H{Oily, wet, or dusty?}
    H -- Yes --> I[Compatible lip material, textured lip, filters, blow-off]
    H -- No --> J[Standard flat cups]
    C --> K[Estimate leak flow and working vacuum at generator curve]
    E --> K
    G --> K
    I --> K
    J --> K
    K --> L[Size cup area from F = delta p work x A with safety factor]
    L --> M[Test on worst-case real parts and set vacuum thresholds]
    M --> N{Grip reliable?}
    N -- No --> B
    N -- Yes --> O[Document design basis and inspection interval]
```

### Worked Example

**Example**

A cell picks corrugated cartons of mass $m = 3.0$ kg with a lightly coated but porous top surface. The peak acceleration is $a = 8\ \text{m/s}^2$ and the safety factor is $S = 2$ (cups on top, axial load). A foam gripper with a covered contact area of $A_{covered} = 200\ \text{cm}^2$ is proposed. A test with a representative carton and the candidate generator shows a steady working vacuum of $\Delta p_{work} = 12\ \text{kPa}$ (a much lower value than the generator's maximum vacuum, because of leakage).

Required force:

$$F_{req} = m\,(g + a)\,S = 3.0 \times (9.81 + 8) \times 2 = 106.9\ \text{N}$$

Available force at the measured working vacuum:

$$F_{avail} = \Delta p_{work} \cdot A_{covered} = 12{,}000 \times 200 \times 10^{-4} = 240\ \text{N}$$

Margin against the factored requirement:

$$\frac{F_{avail}}{F_{req}} = \frac{240}{106.9} \approx 2.2$$

Now consider a smaller carton that covers only $A_{covered} = 60\ \text{cm}^2$ of the foam plate, with all zones open, so uncovered zones leak. Assuming that uncovered zones drop the working vacuum to $5\ \text{kPa}$:

$$F_{avail} = 5{,}000 \times 60 \times 10^{-4} = 30\ \text{N} < 106.9\ \text{N}$$

The grip fails. With zoned valves that close the uncovered zones, the working vacuum rises again to about 12 kPa (assuming leakage of the covered zone alone is unchanged from the first case per unit area):

$$F_{avail} = 12{,}000 \times 60 \times 10^{-4} = 72\ \text{N}$$

which is still below 106.9 N, so the design also requires either a larger covered area, a stronger working vacuum from a higher-flow generator, or a lower acceleration.

**Output**

| Case | Covered area | Working vacuum | Available force | Requirement met |
| --- | --- | --- | --- | --- |
| Large carton, full zone coverage | 200 cm² | 12 kPa | 240 N | Yes (margin about 2.2) |
| Small carton, uncovered zones open | 60 cm² | 5 kPa | 30 N | No |
| Small carton, zones valved off | 60 cm² | 12 kPa | 72 N | No (below 106.9 N) |

**Conclusion**

On porous stock the design is controlled by the working vacuum reached under leakage and by the actually covered area, not by generator maximum vacuum or gripper nominal size. Zoning restores vacuum by removing uncovered leak paths, but for small parts the covered area may still be too small, so lower acceleration, a higher-flow generator, or a different gripping method is needed. The vacuum values are illustrative assumptions and must be measured on real parts and worst-case stock; actual behavior may vary with material batch, moisture, surface, and hardware.

### Sensing and Runtime Safeguards

- **Set the "grip OK" threshold from the design calculation**, at or above the vacuum assumed in sizing, and well above the no-part leakage level, with hysteresis.
- **Monitor evacuation time and steady vacuum:** A slower pump-down or lower plateau signals worn lips, clogged foam, filter loading, or a leakier batch.
- **Use analog vacuum sensors** on leaky applications so trends and marginal grips are visible, rather than only a binary switch.
- **Stage the move:** Begin motion only after the threshold is confirmed, and for marginal parts use reduced acceleration until vacuum stabilizes.
- **Program a grip-loss reaction:** Stop or slow safely if vacuum drops during transport, and avoid releasing over people or equipment.
- **Air-saving controls on ejectors** must be tested on leaky loads, because leakage can drop vacuum below the safe threshold between air pulses.
- **Filtration and separators:** Protect generators and sensors from dust, oil, and moisture drawn in through leaks.

### Verification and Testing

- **Leak-flow measurement:** Measure flow into the cup on the real surface at the working vacuum, using a flow meter or a calibrated orifice, and compare with generator flow at that vacuum.
- **Vacuum plateau test:** Grip the real part and record the steady vacuum level, repeating across batches, orientations, and cleanliness states.
- **Pull-off and shear tests:** Measure normal and sliding force at the working vacuum on worst-case surfaces.
- **Worst-case sampling:** Test the roughest, oiliest, dustiest, most porous, most flexible, and warpiest parts, plus protective-film and coated variants.
- **Environmental testing:** Repeat at temperature and humidity extremes.
- **Endurance testing:** Track lip wear, foam compression set, and filter loading over many cycles.
- **Batch and supplier variation:** Re-test when material, coating, or supplier changes, particularly for paper, board, and wood.

### Common Problems and Mitigations

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Cannot reach the vacuum threshold | Leakage exceeds generator flow | Higher-flow generator, foam or softer lip, zoning, larger contact area |
| Threshold reached slowly | Large volume, leaky surface, restrictive tubing | Smaller cups, shorter and larger tubing, generator near the cups |
| Works on new parts, fails on old cups | Lip wear, hardening, or foam compression set | Scheduled replacement, inspection of lip and foam |
| Random drops on cardboard | Batch variation in porosity, moisture, coating | Design to the worst batch, add margin, use foam with zoning |
| Vacuum decays during motion | Peel or lip roll under shear and acceleration | Wider spacing, stiffer cups, lower acceleration, mechanical stops |
| Cup marks or leaves rings | Soft or dark lip on cosmetic surface | Non-marking grade, lower vacuum, larger contact area |
| Oil drawn into generator | Oily parts and leaks | Inline filter or separator, drains, compatible materials |
| Part slips on oily surface | Reduced friction | Textured or higher-friction lip, more cups, mechanical support |
| Thin sheet blocks port or wrinkles | Flexible part pulled into cup | Support ribs, smaller cups, more cups, support plate |
| Cups on perforated sheet leak | Seal footprint overlaps holes | Reposition cups on solid areas, use foam with zoning, or use other gripping |
| Slow release on smooth surface | Adhesion of soft lip | Blow-off pulse, textured lip, controlled vent |
| Uncovered cups collapse vacuum | No flow limiting or zoning | Self-closing fittings, individual valves |

### Best-Practice Checklist

- Characterize roughness, texture, porosity, contamination, curvature, and flexibility of the actual part before choosing cups.
- Treat generator flow at the working vacuum, not maximum vacuum, as the key rating for leaky surfaces.
- Size force from the measured working vacuum under worst-case leakage: $F = \Delta p_{work} \cdot A_{covered}$.
- Use soft, wide, or double-lip cups and bellows or deep cups on rough or uneven surfaces.
- Use foam grippers with zoned vacuum for porous, rough, or variable-size parts, and valve off uncovered zones.
- Use flow-limiting fittings so a failed cup does not collapse the circuit.
- Choose lip material for oil, moisture, temperature, marking, and abrasion; prefer polyether PU for humid conditions.
- Keep the seal clear of holes, embossing, seams, edges, and film wrinkles, with margin for positioning tolerance.
- Protect the vacuum circuit with filters and separators, and provide blow-off for release and cleaning.
- Monitor evacuation time and vacuum plateau to schedule cup and foam replacement.
- Validate on worst-case parts and every material batch, and re-verify after any process or supplier change.
- Consider alternative gripping methods where sealing cannot be made reliable.

### Standards and References

- Robot and machinery safety for end-effectors: ISO 10218-1/-2 (industrial robots), ISO/TS 15066 (collaborative operation), and ISO 12100 (risk assessment and risk reduction).
- Surface texture parameters: ISO 21920 (roughness profile parameters, which supersedes ISO 4287) and ISO 25178 (areal surface texture); confirm the applicable edition.
- Elastomer hardness, compression set, and fluid resistance testing: ASTM D2240, ASTM D395, and ASTM D471 (or ISO equivalents).
- Manufacturer datasheets, flow-vacuum curves for generators, and application guides for cups and foam grippers are the primary source for effective area, holding force, flow capacity, and recommended safety factors.

**Related Topics**

- Suction cup types: flat, bellows, oval, deep, and foam
- Suction cup materials and elastomer selection
- Holding force calculation and safety factors
- Cup sizing, quantity, and layout design
- Foam grippers and zoned vacuum plates
- Vacuum generators: ejectors, pumps, and blowers, and their flow-vacuum curves
- Vacuum filtration, separators, and contamination control
- Flow-limiting and check-valve fittings for multi-cup arrays
- Vacuum sensing, thresholds, and grip verification
- Handling oily, wet, and dusty surfaces