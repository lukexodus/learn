## Sheet Metal, Glass, and Cardboard Handling Applications

### Overview

Sheet metal, glass, and cardboard represent three of the most common material categories handled by vacuum end-effectors in industrial automation, and each presents a distinct combination of surface characteristics, rigidity, fragility, and porosity that drives specific cup, array, and vacuum-source design decisions drawn from the principles established earlier in this chapter — suction cup materials, bellows profiles, and durometer selection; single-cup versus multi-cup and array configurations; and vacuum flow, leakage compensation, and porous-material handling. This item synthesizes those principles into application-specific guidance for these three material categories.

### Sheet Metal Handling

**Key Points**

- Surface characteristics: sheet metal is typically non-porous and rigid, offering excellent sealing potential against a well-fitted cup, but frequently presents oily or lightly lubricated surfaces (from stamping or rolling processes), surface coatings that must not be marked or scratched, and, for thinner gauges, some flexibility/sag risk across large unsupported spans similar in principle to the glass panel sag risk discussed under single-cup versus multi-cup and array configurations.
- Material and durometer selection: nitrile or polyurethane cup materials are common defaults for sheet metal handling, chosen for oil resistance (nitrile) or abrasion/cut resistance against sharp-edged stamped or sheared metal parts (polyurethane), as discussed under suction cup materials, bellows profiles, and durometer selection; where the metal surface is cosmetically finished or coated, a softer durometer cup reduces marking risk, paralleling the fingertip material trade-offs discussed for mechanical grippers under fingertip and jaw insert design.
- Array configuration for large or thin sheets: large or thin-gauge sheet metal panels commonly require a grid/matrix array of cups distributed across the panel to prevent sag and to distribute the total lift force, particularly relevant for handling stamped body panels, large enclosure panels, or coil-fed blanks; individually zoned valve shutoff, as discussed under single-cup versus multi-cup and array configurations, supports handling multiple sheet sizes on shared tooling.
- Vacuum level and flow: because sheet metal is generally non-porous, achievable vacuum level typically approaches the source's rated maximum, and sustained flow demand is comparatively low once initial pull-down is achieved, in contrast to porous materials, as discussed under vacuum flow, leakage compensation, and porous-material handling — meaning vacuum source sizing for sheet metal is generally driven by initial pull-down time and total lift force requirement rather than sustained leakage compensation.
- Edge and hole avoidance: stamped or laser-cut sheet metal parts frequently contain cutouts, holes, or slots; cup placement must avoid positioning cups directly over such features, since a cup spanning or adjacent to a hole will fail to seal, consistent with the multi-hole/perforated part handling considerations discussed under vacuum flow, leakage compensation, and porous-material handling.

### Glass Handling

**Key Points**

- Surface characteristics: glass presents an extremely smooth, non-porous, and generally very flat surface, offering excellent sealing potential, but is highly fragile with a low tolerance for point-load stress, edge chipping, or scratching, and often carries coatings (low-emissivity, anti-reflective, or tempering-related surface treatments) that must not be marked or chemically attacked by the cup material.
- Material and durometer selection: silicone is a common material choice for glass handling given its generally low surface-marking tendency and, in some formulations, food/cleanroom-grade purity relevant to specialized glass applications (e.g., display or optical glass); softer durometer cups are frequently favored to distribute contact pressure evenly across the glass surface and minimize localized stress concentration that could initiate a crack, particularly important given glass's brittle failure mode compared to the ductile deformation more typical of metals.
- Array configuration and breakage risk: large glass panels (architectural, automotive, or display glass) typically require a grid array of cups distributing support across the panel, both to manage total weight and, critically, to minimize the bending stress a large glass panel would otherwise experience if supported at too few points — a consideration with more severe consequences for glass than for sheet metal, since glass's brittle fracture mode offers little warning before catastrophic failure compared to a metal panel's more gradual, ductile sag.
- Tilt and shock sensitivity: because glass is intolerant of impact loading, bellows profile selection (as discussed under suction cup materials, bellows profiles, and durometer selection) often favors a moderate-compliance profile that cushions the initial contact shock during the pick approach, without introducing so much compliance that panel sway or tilt during transport risks an uncontrolled edge impact against adjacent panels, tooling, or fixtures.
- Vacuum level and safety margin: because a dropped or cracked glass panel represents both a safety hazard (sharp fragments) and a high scrap cost, glass-handling vacuum systems typically apply a larger safety margin between calculated required lift force and available vacuum-derived lift force than might be applied for a less fragile, lower-consequence material, and grip-verification monitoring (as discussed under vacuum switches, sensors, and grip-verification logic) is correspondingly emphasized.

### Cardboard Handling

**Key Points**

- Surface characteristics and porosity: cardboard, particularly corrugated board, is inherently porous, presenting the continuous, distributed air-ingress challenge discussed in detail under vacuum flow, leakage compensation, and porous-material handling; surface texture (printed graphics, varying paper finish) can also introduce minor cup-sealing variability distinct from the bulk porosity issue.
- Material and durometer selection: nitrile is a common general-purpose choice for cardboard handling; durometer selection often leans toward a moderately soft compound to improve conformability against the box's often slightly uneven or printed surface, without being so soft that cycle speed or dimensional stability under repeated high-speed handling is compromised, following the durometer trade-off principles discussed under suction cup materials, bellows profiles, and durometer selection.
- Vacuum source flow sizing: as established under vacuum flow, leakage compensation, and porous-material handling, cardboard's inherent porosity generally requires a higher sustained-flow vacuum source (frequently a multi-stage venturi ejector or an appropriately sized mechanical pump) than an equivalent-size non-porous application, and achievable steady-state vacuum level should be empirically characterized for the specific board grade and construction (single-wall versus double-wall corrugated, for example) rather than assumed from the vacuum source's rated maximum.
- Array configuration for varying box sizes: because cardboard box handling frequently spans a wide range of box sizes within the same facility or even the same line, array configurations with individually zoned valve shutoff (as discussed under single-cup versus multi-cup and array configurations) are common, allowing a single tooling platform to adapt its active cup footprint to each box's actual top-panel dimensions.
- Grip-verification threshold calibration: given cardboard's inherently lower achievable steady-state vacuum level relative to non-porous materials, grip-verification thresholds (as discussed under vacuum switches, sensors, and grip-verification logic) must be calibrated specifically against cardboard's empirically measured vacuum characteristics, particularly important in mixed-material facilities also handling non-porous totes or containers on the same line.

### Application Comparison Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" font-family="sans-serif">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">Material-Specific Vacuum Handling Considerations (svg_diagram)</text>


<text x="110" y="55" text-anchor="middle" font-size="12" font-weight="bold">Sheet Metal</text>

<rect x="60" y="80" width="100" height="60" fill="`#b0b0b8`" stroke="#333" stroke-width="2" />

<circle cx="90" cy="95" r="10" fill="#ccc" stroke="#333" stroke-width="1.5" />

<circle cx="130" cy="95" r="10" fill="#ccc" stroke="#333" stroke-width="1.5" />

<circle cx="90" cy="120" r="10" fill="#ccc" stroke="#333" stroke-width="1.5" />

<circle cx="130" cy="120" r="10" fill="#ccc" stroke="#333" stroke-width="1.5" />

<text x="110" y="165" text-anchor="middle" font-size="8">Non-porous, oily surface</text>

<text x="110" y="180" text-anchor="middle" font-size="8">Nitrile/polyurethane, grid array</text>



<text x="320" y="55" text-anchor="middle" font-size="12" font-weight="bold">Glass</text>

<rect x="270" y="80" width="100" height="60" fill="#cde" stroke="#333" stroke-width="2" opacity="0.7" />

<circle cx="300" cy="95" r="10" fill="#ccc" stroke="#333" stroke-width="1.5" />

<circle cx="340" cy="95" r="10" fill="#ccc" stroke="#333" stroke-width="1.5" />

<circle cx="300" cy="120" r="10" fill="#ccc" stroke="#333" stroke-width="1.5" />

<circle cx="340" cy="120" r="10" fill="#ccc" stroke="#333" stroke-width="1.5" />

<text x="320" y="165" text-anchor="middle" font-size="8">Fragile, brittle failure</text>

<text x="320" y="180" text-anchor="middle" font-size="8">Silicone, soft durometer, grid array</text>



<text x="530" y="55" text-anchor="middle" font-size="12" font-weight="bold">Cardboard</text>

<rect x="480" y="80" width="100" height="60" fill="`#c9a876`" stroke="#333" stroke-width="2" />

<circle cx="500" cy="110" r="12" fill="#ccc" stroke="#333" stroke-width="1.5" />

<circle cx="560" cy="110" r="12" fill="#ccc" stroke="#333" stroke-width="1.5" />

<line x1="490" y1="90" x2="490" y2="70" stroke="#c00" stroke-width="2" marker-end="url(#poreArrow)" />

<line x1="530" y1="90" x2="530" y2="70" stroke="#c00" stroke-width="2" marker-end="url(#poreArrow)" />

<line x1="570" y1="90" x2="570" y2="70" stroke="#c00" stroke-width="2" marker-end="url(#poreArrow)" />

<text x="530" y="165" text-anchor="middle" font-size="8">Porous, continuous leakage</text>

<text x="530" y="180" text-anchor="middle" font-size="8">High-flow source, zoned array</text>

</svg>

### Material Comparison Table

| Attribute | Sheet Metal | Glass | Cardboard |
| --- | --- | --- | --- |
| Porosity | Non-porous | Non-porous | Porous (bulk material) |
| Primary fragility concern | Surface marking/coating damage | Brittle fracture, edge chipping | Crush/deformation of box structure |
| Common cup material | Nitrile, polyurethane | Silicone | Nitrile |
| Typical durometer tendency | Moderate to firm | Soft | Moderate-soft |
| Vacuum source sizing driver | Pull-down time, total lift force | Pull-down time, high safety margin | Sustained flow (leakage/porosity) |
| Common array pattern | Grid (large/thin panels) | Grid (large panels, breakage-averse spacing) | Grid with zoned shutoff (variable box sizes) |
| Key hazard avoided | Cup positioned over cutout/hole | Point-load stress concentration | Under-sized flow capacity for porosity |

### Application-Fit Selection Workflow

**Decision Flow (Mermaid)**

```mermaid
flowchart TD
    A[Identify material category] --> B{Sheet metal?}
    B -->|Yes| C[Nitrile/polyurethane cups; avoid cutouts/holes in cup placement; grid array for large/thin panels]
    B -->|No| D{Glass?}
    D -->|Yes| E[Silicone, soft durometer; grid array with breakage-conscious spacing; elevated safety margin and grip monitoring]
    D -->|No| F{Cardboard or other porous material?}
    F -->|Yes| G[High-flow multi-stage ejector or pump; empirically calibrate achievable vacuum and grip thresholds; zoned array for size variation]
    F -->|No| H[Reassess material properties against general cup/array/flow selection principles]
```

### Worked Example

**Example**

An automotive stamping plant operates three adjacent cells in the same building: one handling large, thin-gauge steel body panels fresh from stamping (oily surface, cosmetically visible outer face), one handling finished automotive windshield glass prior to installation, and one handling corrugated cardboard shipping cartons of packaged small parts for outbound logistics.

The steel-panel cell uses a grid array of nitrile cups in a moderate durometer, sized and positioned to avoid the panel's mounting-hole cutouts, with the vacuum source sized primarily for fast pull-down given the non-porous, oil-tolerant nitrile material and the cell's high-throughput requirement. The windshield-glass cell uses a grid array of soft-durometer silicone cups with a moderate-compliance bellows profile to cushion pick-approach contact shock, an elevated lift-force safety margin given the severe consequence of a dropped or cracked windshield, and enhanced grip-verification monitoring per the principles discussed under vacuum switches, sensors, and grip-verification logic. The cardboard cell uses a zoned grid array of moderate-soft nitrile cups sized to the range of carton dimensions in that shift's order mix, paired with a multi-stage ejector selected specifically for its higher sustained flow capacity, with grip-confirmation thresholds calibrated against the cardboard's empirically measured achievable vacuum level rather than the ejector's rated maximum. [Inference: while these three cells share the same underlying vacuum generation and cup technology categories, the specific ejector/pump models, cup durometers, and threshold values selected for each cell should be independently validated against that cell's actual parts and duty cycle, since generic material-category guidance provides a starting point rather than a substitute for application-specific testing.]

**Conclusion**

Sheet metal, glass, and cardboard each require a distinct application of the general vacuum end-effector design principles established earlier in this chapter: sheet metal handling emphasizes oil/mark resistance and cutout avoidance on an otherwise favorable non-porous surface; glass handling emphasizes fragility management through soft, compliant, well-distributed contact and elevated safety margins given its brittle failure mode; and cardboard handling emphasizes sustained vacuum flow capacity and material-specific threshold calibration to overcome inherent bulk porosity. Recognizing which material-specific factor is the dominant design driver for a given application allows the cup material, durometer, bellows profile, array configuration, and vacuum source sizing decisions to be made coherently rather than through generic, one-size-fits-all defaults.

**Related Topics**

- Automotive body panel handling tooling design and cutout-avoidance cup placement strategies
- Glass breakage risk assessment and safety-critical vacuum system redundancy design
- Corrugated board grade characterization (single-wall, double-wall) for vacuum flow sizing
- Mixed-material facility tooling standardization versus dedicated per-material end-effector design
- Coated and cosmetically finished surface handling across metal and glass applications
- Case study methodologies for empirical vacuum system validation across material categories