## Bearing Failure Modes and Diagnostics


### Overview

Bearing failure modes and diagnostics covers how rolling element and plain bearings actually fail in service, the root causes behind each characteristic failure pattern, and the diagnostic methods used to identify a failure mode from a damaged bearing's appearance or from condition-monitoring data. Understanding these patterns connects directly back to the selection, lubrication, and mounting practices discussed under Rolling Element Bearings: Ball and Roller Types, Bearing Lubrication Methods, and Bearing Mounting and Preload, since the majority of premature bearing failures trace to a specific, identifiable deviation from correct application of those practices rather than to random or unavoidable material fatigue.

### Normal Fatigue Failure

**Key Points**

- Under correct lubrication, loading, and mounting conditions, a rolling element bearing's ultimate failure mode is rolling contact fatigue, the mechanism underlying the L10 statistical life rating discussed under Bearing Load Ratings and Life Calculations — subsurface fatigue cracks initiate beneath the raceway surface from repeated cyclic contact stress and eventually propagate to the surface, producing spalling (flaking) of material.
- Normal fatigue spalling typically appears as a roughly circular or elongated flaked area within the load zone of the raceway, distinguishable from most premature failure modes by its location (concentrated in the actual load-carrying zone) and progressive, gradual onset rather than sudden or widespread damage.
- [Inference] In well-designed, well-maintained industrial applications, the proportion of bearings actually reaching end of life through pure normal fatigue (rather than a premature failure mode) is often cited in industry discussion as a minority of in-service failures, with lubrication and contamination-related premature failure modes cited as more common root causes; exact proportions vary by industry, application, and maintenance practice quality, so this should be treated as a general industry observation rather than a precise universal statistic.

### Lubrication-Related Failure Modes

**Key Points**

- **Inadequate lubrication (starvation)**: Insufficient film thickness allows metal-to-metal contact, producing surface discoloration (bluing/browning from frictional heat), smearing, and accelerated wear; often traces to incorrect re-lubrication interval, wrong lubricant viscosity, or a failed/blocked lubrication delivery system.
- **Over-lubrication**: Excess grease churning generates internal heat, which can degrade the grease itself and elevate operating temperature enough to accelerate both lubricant breakdown and bearing wear, despite lubricant technically being present in abundance.
- **Lubricant contamination**: Water, dirt, or process fluid ingress (often from inadequate sealing, discussed under Bearing Lubrication Methods) introduces abrasive particles and can chemically degrade the lubricant, producing accelerated abrasive wear patterns and, with water specifically, potential corrosion damage to the raceways.
- **False brinelling**: Vibration while the bearing is stationary (e.g., during shipping or while adjacent equipment operates) causes small oscillating movements that squeeze lubricant from the contact points and produce shallow wear marks at the rolling element spacing intervals, resembling true brinelling but arising from a fundamentally different (vibration-under-static-load) mechanism.

### Mounting and Fit-Related Failure Modes

**Key Points**

- **Brinelling**: Permanent indentations in the raceway at rolling element spacing, caused by excessive static or impact load — commonly from mounting force being transmitted through the rolling elements rather than the correct ring during installation (as discussed under Bearing Mounting and Preload), or from severe shock loading in service.
- **Fretting corrosion**: Fine reddish-brown wear debris and surface damage at the bore or OD contact surface, resulting from microscopic relative movement between a ring and its mating shaft/housing surface due to an incorrectly loose fit, as discussed under Bearing Mounting and Preload.
- **Electrical arcing (fluting)**: Stray electrical current passing through the bearing (common in variable-frequency-drive-fed motors without adequate shaft grounding/bonding) creates small electrical discharge pits at the contact points; repeated arcing across many rotations can produce a characteristic fluted (washboard) pattern across the raceway width.
- **Misalignment damage**: Angular misalignment (from installation error, shaft deflection, or housing bore misalignment) concentrates load unevenly across the raceway width, producing wear or fatigue spalling offset to one side of the raceway rather than centered in the normal load zone.

### Diagram — Characteristic Failure Pattern Comparison

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 280" font-family="sans-serif">
<text x="310" y="24" font-size="16" text-anchor="middle" font-weight="bold">Characteristic Raceway Damage Patterns (svg_diagram)</text>

<text x="130" y="55" font-size="12" text-anchor="middle" font-weight="bold">Normal Fatigue</text>

<rect x="60" y="70" width="140" height="30" fill="none" stroke="#333" stroke-width="2" />

<ellipse cx="130" cy="85" rx="18" ry="8" fill="`#c0392b`" fill-opacity="0.5" />

<text x="130" y="115" font-size="10" text-anchor="middle">Localized spall in load zone</text>

<text x="310" y="55" font-size="12" text-anchor="middle" font-weight="bold">Brinelling</text>

<rect x="240" y="70" width="140" height="30" fill="none" stroke="#333" stroke-width="2" />

<circle cx="270" cy="85" r="5" fill="`#c0392b`" />

<circle cx="295" cy="85" r="5" fill="`#c0392b`" />

<circle cx="320" cy="85" r="5" fill="`#c0392b`" />

<circle cx="345" cy="85" r="5" fill="`#c0392b`" />

<text x="310" y="115" font-size="10" text-anchor="middle">Evenly spaced dents</text>

<text x="490" y="55" font-size="12" text-anchor="middle" font-weight="bold">Electrical Fluting</text>

<rect x="420" y="70" width="140" height="30" fill="none" stroke="#333" stroke-width="2" />

<path d="M 425 85 Q 435 78 445 85 Q 455 92 465 85 Q 475 78 485 85 Q 495 92 505 85 Q 515 78 525 85 Q 535 92 545 85 Q 550 82 555 85" fill="none" stroke="`#c0392b`" stroke-width="2" />

<text x="490" y="115" font-size="10" text-anchor="middle">Fine washboard ridges</text>

<text x="130" y="155" font-size="12" text-anchor="middle" font-weight="bold">Misalignment</text>

<rect x="60" y="170" width="140" height="30" fill="none" stroke="#333" stroke-width="2" />

<ellipse cx="90" cy="185" rx="15" ry="8" fill="`#c0392b`" fill-opacity="0.5" />

<text x="130" y="215" font-size="10" text-anchor="middle">Wear offset to one edge</text>

<text x="490" y="155" font-size="12" text-anchor="middle" font-weight="bold">Lubricant Starvation</text>

<rect x="420" y="170" width="140" height="30" fill="none" stroke="#333" stroke-width="2" />

<rect x="425" y="175" width="130" height="20" fill="`#e67e22`" fill-opacity="0.4" />

<text x="490" y="215" font-size="10" text-anchor="middle">Discoloration, smearing across width</text>

</svg>

### Contamination and Environmental Failure Modes

**Key Points**

- **Abrasive wear**: Hard particulate contamination trapped between rolling elements and races produces a dulled, frosted, or scratched raceway appearance with gradual dimensional wear, distinct from the discrete spalling of fatigue failure.
- **Corrosion**: Moisture ingress (from condensation, washdown, or seal failure) produces surface rust/pitting, which can act as stress concentration points accelerating subsequent fatigue failure even after the immediate corrosion event; identifiable by characteristic reddish-brown surface staining and pitting rather than metallic-colored spalling.
- **Chemical attack**: Incompatible process chemicals or cleaning agents contacting the bearing (through inadequate sealing or splash exposure) can degrade seals, lubricant, or in severe cases attack the bearing steel itself, producing etched or discolored surfaces distinct from mechanical wear patterns.

### Diagnostic Approach

```mermaid
flowchart TD
    A[Observe failed bearing<br/>and failure context] --> B{Damage pattern<br/>location and appearance}
    B -- Localized spall,<br/>within load zone --> C[Likely normal fatigue<br/>check if life met expectation]
    B -- Evenly spaced dents<br/>at rolling element pitch --> D[Brinelling or false brinelling<br/>check installation/shipping history]
    B -- Fine washboard/fluting --> E[Electrical arcing<br/>check grounding/VFD bonding]
    B -- Wear offset to<br/>one raceway edge --> F[Misalignment<br/>check shaft/housing alignment]
    B -- Discoloration,<br/>smearing, overheating --> G[Lubrication starvation<br/>or over-lubrication]
    B -- Frosted/scratched,<br/>dimensional wear --> H[Abrasive contamination<br/>check sealing effectiveness]
    B -- Rust/pitting,<br/>reddish staining --> I[Corrosion<br/>check moisture ingress path]
    C --> J[Confirm/adjust load,<br/>speed, life calculation inputs]
    D --> K[Review handling and<br/>mounting procedures]
    E --> L[Add shaft grounding/<br/>insulated bearing if needed]
    F --> M[Correct alignment;<br/>review mounting practice]
    G --> N[Review lubrication<br/>schedule and quantity]
    H --> O[Improve sealing;<br/>review environment]
    I --> O
```

### Condition Monitoring for Early Detection

**Key Points**

- **Vibration analysis**: Detects characteristic frequency signatures associated with specific bearing defect locations (outer race, inner race, rolling element, or cage defect frequencies, calculable from bearing geometry and shaft speed), often allowing defect identification and severity trending well before failure becomes audible or the bearing seizes.
- **Thermography/temperature monitoring**: Elevated bearing temperature can indicate developing lubrication problems, misalignment, or excessive preload before the underlying damage becomes severe, though temperature alone does not typically identify the specific failure mode without additional diagnostic context.
- **Oil analysis**: For oil-lubricated bearings (per Bearing Lubrication Methods), wear metal content, particle counts, and lubricant condition trends can indicate developing wear before vibration signatures become pronounced, complementing vibration-based monitoring.
- **Acoustic (ultrasonic) monitoring**: Some condition-monitoring programs use ultrasonic emission monitoring, particularly effective for detecting early-stage lubrication deficiency before more advanced defect-frequency vibration signatures develop.
- [Inference] Combining multiple condition-monitoring methods (vibration, temperature, and oil analysis where applicable) generally provides more reliable early failure detection and root-cause identification than any single method alone, since different failure modes manifest more clearly in different monitoring data types; specific program design should reflect the criticality and failure consequence of the particular machine.

### Root Cause Analysis Practice

**Key Points**

- Failure analysis should examine not just the failed bearing itself but the surrounding system context: lubrication records, alignment history, electrical grounding practices (for VFD-driven equipment), mounting/installation records, and operating load/speed history relative to the original design calculation.
- A single failure mode observed in isolation can sometimes mask or be compounded by a secondary contributing factor (e.g., initial misalignment accelerating wear that then leads to lubricant contamination through a resulting seal failure); thorough root cause analysis considers the full failure sequence rather than stopping at the first identifiable damage pattern.
- Documenting failure mode findings across a facility's bearing population over time can reveal systemic issues (e.g., a specific lubrication practice, a recurring misalignment source, or a grounding deficiency affecting multiple VFD-driven machines) that would not be apparent from any single failure investigated in isolation.

### Example — Failure Investigation Walkthrough

A pump bearing fails after approximately 2,000 hours of service, far short of a calculated 20,000+ hour design life target; inspection reveals fine, evenly spaced fluting marks across the full width of both raceways.

1. The fluting pattern's location (full raceway width, evenly spaced, fine ridged appearance) is characteristic of electrical arcing damage rather than normal fatigue, brinelling, or lubrication starvation, per the diagnostic pattern reference above.
2. Investigation reveals the pump motor is VFD-driven without a shaft grounding ring or insulated bearing, a common root cause of stray shaft current passing through the bearing raceways as described under electrical arcing failure modes.
3. Corrective action specifies either a shaft grounding ring to provide a lower-resistance path for stray current to bypass the bearing, or an insulated bearing (with a ceramic or coated ring designed to break the electrical circuit through the bearing) on the affected shaft location, consistent with standard practice for VFD-driven motor bearing protection.
4. The short 2,000-hour failure life, dramatically below the calculated L10-based design target, is now explained by this specific premature failure mechanism rather than indicating an error in the original load/life calculation itself.

### Conclusion

Bearing failure modes each leave a characteristic damage signature — localized fatigue spalling, evenly spaced brinelling dents, fine electrical fluting, offset misalignment wear, or lubrication-related discoloration and smearing — that, combined with installation, lubrication, and electrical context, allows accurate root cause identification rather than treating every failure as generic wear-out. Because the majority of premature bearing failures trace to identifiable deviations from correct selection, lubrication, or mounting practice rather than pure statistical fatigue, systematic failure diagnosis feeds directly back into improving the practices discussed under Rolling Element Bearings: Ball and Roller Types, Bearing Lubrication Methods, and Bearing Mounting and Preload.

**Related Topics**

- Rolling Element Bearings: Ball and Roller Types
- Bearing Load Ratings and Life Calculations
- Bearing Lubrication Methods
- Bearing Mounting and Preload
- Plain and Sleeve Bearings
- Shaft Alignment Methods (Dial Indicator and Laser)