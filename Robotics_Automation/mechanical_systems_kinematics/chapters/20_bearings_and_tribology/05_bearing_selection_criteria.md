## Bearing selection criteria


### Overview

Bearing selection is a systems-level decision that integrates load character, speed, life requirement, environment, and cost — synthesizing the design principles established for sliding contact bearings, rolling contact bearing load ratings, and the underlying lubrication regime and wear mechanism considerations that govern how any bearing actually performs in service. No single criterion dominates universally; selection is the process of weighing these factors against the specific application's constraints to arrive at the bearing type, size, and lubrication approach best matched to the duty.

### Load Character

**Magnitude:** the fundamental starting point — radial load, axial (thrust) load, or a combination — determines whether a bearing type with primarily radial capacity (deep-groove ball, cylindrical roller), primarily axial capacity (thrust bearings), or combined capacity (angular contact, tapered roller, spherical roller) is appropriate. Refresher: combined radial and axial loading is converted to a single equivalent dynamic load $P = XF_r + YF_a$ using catalog-specific factors, as established under rolling contact bearing load ratings.

**Steadiness vs. shock:** a bearing subjected to smooth, steady load can be sized primarily against fatigue life (L10), whereas a bearing subjected to shock or impulsive loading (punch presses, crushers, reciprocating machinery) requires additional attention to the **static load rating** and static safety factor $s_0 = C_0/P_0$, since a momentary shock load — even if brief — can cause permanent brinelling (indentation) damage at the rolling element/raceway contact even when the bearing's dynamic (fatigue) life rating would otherwise be more than adequate for the steady-state load.

**Rotating vs. stationary load direction relative to the ring:** whether the *inner* ring or the *outer* ring rotates relative to the direction of the applied load affects the appropriate fit selection (interference vs. clearance fit) for each ring, since the ring experiencing a rotating load relative to itself is prone to **fretting/creep** if not adequately restrained by an interference fit, while the ring experiencing a stationary load relative to itself can typically use a lighter, more easily serviceable fit.

### Speed

**Limiting speed:** every bearing type and size has a manufacturer-rated limiting speed (often expressed as a DN value — bearing bore diameter in mm × speed in rpm, or as a direct rpm rating for a specific bearing/lubrication combination), beyond which centrifugal effects on the rolling elements, cage dynamics, and heat generation from churning/friction losses become limiting. Ball bearings generally tolerate higher speed than roller bearings of comparable size (due to lower rolling element mass and generally lower friction), and sliding (journal) bearings, once operating in the full hydrodynamic regime, can often exceed the speed capability of rolling bearings in large, high-speed turbomachinery applications — a key reason large steam and gas turbines predominantly use hydrodynamic journal (and thrust) bearings rather than rolling-element bearings.

**Low-speed/oscillating duty:** at very low speed or in purely oscillating (non-full-rotation) applications, hydrodynamic film generation is difficult or impossible to sustain (refer to lubrication regimes and friction — such duty persists in boundary or mixed lubrication), favoring either rolling-element bearings (whose rolling friction advantage over sliding bearings is greatest at low speed) or specifically designed slow-speed/oscillating plain bearings with boundary-lubrication-optimized materials (e.g., self-lubricating polymer or oil-impregnated sintered bushings).

### Required Life and Reliability

**Design life target:** expressed typically as L10 life in hours or total revolutions for rolling bearings (see the L10 equation and life exponent convention under rolling contact bearing load ratings), informed by the application's expected duty cycle, maintenance philosophy (e.g., "life of the machine" vs. "scheduled replacement interval"), and cost of failure (a bearing in a easily accessible, low-consequence location can be sized for a shorter, more economical life than one buried inside an expensive gearbox or in a safety-critical location).

**Reliability level beyond 90%:** standard L10 rating corresponds to 90% survival probability; applications demanding higher reliability (aerospace, safety-critical industrial equipment) apply a reliability adjustment factor $a_1$ (per current ISO 281 methodology) to size the bearing for a higher survival probability (e.g., L1 or L5 life), which requires a correspondingly larger/higher-rated bearing than a 90%-reliability design for the same nominal operating conditions.

**Sliding bearing "life"** is conceptually different — a well-designed hydrodynamic journal bearing operating continuously in the full-film regime does not wear at a predictable fatigue-driven rate the way a rolling bearing does, so plain bearing "life" is often governed instead by the fatigue life of the bushing lining material itself (particularly relevant for babbitt, which can fatigue-crack under sustained cyclic loading even with adequate film separation) or by the number of boundary-lubrication start/stop cycles the lining can tolerate before wear accumulates unacceptably.

### Misalignment and Mounting Tolerance

**Expected misalignment:** shaft deflection under load, housing bore misalignment from manufacturing tolerance, and thermal growth differentials between shaft and housing all contribute to angular misalignment at the bearing location. Bearing types vary substantially in their tolerance for this (refresher, from rolling contact bearings: spherical roller bearings offer the highest self-aligning tolerance; deep-groove ball and cylindrical roller bearings tolerate comparatively little). Where significant misalignment cannot be economically eliminated through tighter manufacturing tolerances or a stiffer shaft/housing design, selecting an inherently self-aligning bearing type is often more cost-effective than attempting to eliminate the misalignment source.

**Mounting arrangement — locating vs. non-locating bearings:** in a typical two-bearing shaft support arrangement, one bearing is designated the **locating (fixed)** bearing, constrained axially in both directions to fix the shaft's axial position, while the other is the **non-locating (floating)** bearing, permitted to move axially within its housing (via a sliding fit on the outer ring, or an internally free bearing type such as a cylindrical roller bearing with a separable/non-flanged race) to accommodate thermal expansion of the shaft without inducing axial preload or binding.

### Environmental Conditions

**Temperature:** affects lubricant viscosity (and therefore both hydrodynamic film generation in journal bearings and EHL film thickness in rolling bearings), bearing internal clearance (differential thermal expansion between rolling elements/races and the shaft/housing), and seal/grease thermal degradation limits. High-temperature applications may require specialized high-temperature greases, ceramic rolling elements (which also offer benefits in electrically isolating applications, discussed below), or a shift toward oil-lubricated designs with active cooling.

**Contamination:** dust, moisture, or process chemical exposure drives sealing requirements (contact seals, labyrinth seals, or positive-pressure purge systems) and directly influences abrasive wear risk (refer to wear mechanisms in mechanical systems — three-body abrasive wear from ingested contamination is a leading real-world bearing failure cause), which in turn affects both bearing type selection (some designs accept integral seals/shields more readily than others) and lubricant/filtration maintenance planning.

**Electrical environment:** shafts driven by variable-frequency drives (VFDs) can develop induced shaft voltages that discharge through the bearing, causing **electrical fluting** — a specific wear/damage mechanism (small, regularly-spaced corrugations on the raceway from repeated arcing/micro-melting) distinct from the mechanical wear mechanisms covered previously. Mitigation includes insulated bearings, ceramic (electrically non-conductive) rolling elements, or shaft grounding rings/brushes to divert the current path away from the bearing.

### Cost, Availability, and Maintainability

**First cost vs. life-cycle cost:** a more expensive bearing type (e.g., angular contact ball bearing pairs, or a higher-grade sealed/shielded bearing) may offer lower total cost of ownership through extended service life, reduced maintenance labor, or avoided unplanned downtime, particularly in applications where bearing replacement requires significant disassembly of surrounding machinery.

**Standardization and availability:** selecting from widely available standard bearing bore/OD/width series (following ISO or ABMA dimensional standards) simplifies spare parts sourcing and reduces lead time risk compared to a custom or less common bearing design, an important practical consideration alongside the purely technical load/life/speed analysis.

**Maintainability:** sealed-for-life bearings reduce maintenance labor but preclude relubrication and eventual bearing replacement without full disassembly; open bearings with accessible relubrication points support scheduled maintenance but require a reliable maintenance program to actually realize their potential life benefit — this is as much an organizational/maintenance-culture consideration as a purely engineering one.

### Selection Criteria Summary Table

| Criterion | Key Question | Primary Bearing-Type Impact |
| --- | --- | --- |
| Load character | Radial, axial, combined? Steady or shock? | Ball vs. roller; angular contact/tapered roller for combined load; static rating check for shock |
| Speed | Above or below rolling-bearing DN limits? | Rolling bearing vs. hydrodynamic journal bearing |
| Life/reliability | Required L10 hours, reliability level? | Bearing size/series selection, reliability factor $a_1$ |
| Misalignment | Expected angular misalignment magnitude? | Spherical roller (self-aligning) vs. rigid types |
| Environment | Temperature, contamination, electrical exposure? | Sealing, specialized greases, ceramic elements, insulated bearings |
| Cost/maintainability | First cost vs. life-cycle cost, sealed vs. serviceable? | Sealed/shielded vs. open, standard vs. custom sizing |

### Worked Example — Selection Reasoning for a Fan Shaft Bearing

An industrial exhaust fan shaft rotates at 1,800 rpm, carries a primarily radial load (fan weight plus modest aerodynamic side load) of approximately 3,000 N with negligible axial load, operates in a dusty environment, and must achieve a target L10 life of 40,000 hours with standard 90% reliability.

**Reasoning walkthrough:**

1. **Load character:** predominantly radial, no significant thrust → deep-groove ball bearing or cylindrical roller bearing both plausible; moderate load magnitude favors deep-groove ball bearing for this size class.
2. **Speed:** 1,800 rpm is well within standard rolling bearing speed capability for typical bore sizes in this load range → rolling bearing remains appropriate (hydrodynamic journal bearing not needed at this speed/size).
3. **Life target:** 40,000 hours at 1,800 rpm requires computing the necessary dynamic load rating $C$ from the L10h equation and selecting a bearing bore/series meeting or exceeding that rating.
4. **Environment:** dusty conditions → specify a sealed or shielded bearing variant to exclude contamination, directly addressing the abrasive wear risk identified under wear mechanisms in mechanical systems.
5. **Mounting:** one bearing (near the fan impeller, the locating end) fixed axially; the opposite bearing (motor-coupling end) mounted as a non-locating bearing to accommodate shaft thermal growth.

This walkthrough illustrates that final bearing selection is rarely determined by a single equation — it is the intersection of the L10 life calculation (rolling contact bearing load ratings), a qualitative speed/type check, and an environmental/mounting judgment call, all converging on a specific catalog bearing designation.

### Illustration — Bearing Selection Decision Space

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" font-family="sans-serif">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">Bearing Selection: Load vs. Speed Decision Space (svg_diagram)</text>
<line x1="90" y1="300" x2="580" y2="300" stroke="#333" stroke-width="2" />
<line x1="90" y1="300" x2="90" y2="60" stroke="#333" stroke-width="2" />
<text x="335" y="325" text-anchor="middle" font-size="12">Speed →</text>
<text x="50" y="180" text-anchor="middle" font-size="12" transform="rotate(-90 50 180)">Load →</text>
<rect x="100" y="200" width="180" height="90" fill="#dde8f5" stroke="#2b5d8a" stroke-width="1.5" opacity="0.6" />
<text x="190" y="250" text-anchor="middle" font-size="11">Ball bearings</text>
<rect x="100" y="100" width="180" height="95" fill="#ffcc80" stroke="#a84300" stroke-width="1.5" opacity="0.6" />
<text x="190" y="150" text-anchor="middle" font-size="11">Roller / spherical roller</text>
<rect x="380" y="80" width="190" height="215" fill="#f5d0d0" stroke="#c0392b" stroke-width="1.5" opacity="0.6" />
<text x="475" y="190" text-anchor="middle" font-size="11">High speed + high load:</text>
<text x="475" y="205" text-anchor="middle" font-size="11">hydrodynamic journal bearing</text>
</svg>

### Bearing Selection Decision Flow

```mermaid
flowchart TD
    A[Define load: magnitude, direction, steady vs shock] --> B[Define speed and check against rolling bearing DN limits]
    B --> C{Speed/size within rolling bearing capability?}
    C -->|No, exceeds rolling bearing limits| D[Select hydrodynamic journal/thrust bearing]
    C -->|Yes| E[Select rolling bearing type per load character: ball, roller, angular contact, tapered, spherical]
    E --> F[Compute required dynamic rating C for target L10 life]
    F --> G[Apply reliability factor a1 if higher than 90% reliability required]
    G --> H[Check static safety factor for shock loading]
    H --> I[Specify sealing, lubrication, and fit/mounting arrangement for environment]
    D --> J[Specify lubrication supply, clearance, and bushing material]
    I --> K[Finalize bearing designation and mounting details]
    J --> K
```

**Related Topics**

- Rolling contact bearing dynamic and static load rating calculations
- Sliding contact bearing hydrodynamic design and Sommerfeld number
- Lubrication regime transitions and their effect on bearing type suitability
- Wear mechanisms and their influence on sealing/filtration requirements
- Locating vs. non-locating bearing mounting arrangements
- Electrical fluting damage and mitigation in VFD-driven equipment