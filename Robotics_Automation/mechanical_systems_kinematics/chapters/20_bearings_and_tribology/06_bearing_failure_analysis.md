## Bearing failure analysis


### Overview

Bearing failure analysis is the diagnostic discipline of examining a failed or degraded bearing to identify its **root cause failure mode**, distinguishing among the various wear mechanisms in mechanical systems (adhesive, abrasive, fatigue, corrosive, erosive) and other bearing-specific damage patterns to determine whether the failure originated from design inadequacy, installation error, lubrication deficiency, contamination, misapplication, or normal fatigue end-of-life. Correct diagnosis is essential because the corrective action differs substantially depending on root cause — replacing a bearing with an identical part after a contamination-driven failure, for example, simply guarantees a repeat failure unless the underlying sealing or filtration deficiency is also addressed.

### Fatigue Spalling (Classic End-of-Life Failure)

**Appearance:** discrete pits or flaking (spalled) areas on the raceway or rolling element surface, typically with a rough, irregular fracture-like texture at the spall edges, often beginning subsurface and propagating to the surface. Refresher: this is the same subsurface-crack-initiation mechanism described under wear mechanisms in mechanical systems, and is the failure mode explicitly modeled by the L10 dynamic load rating equations covered under rolling contact bearing load ratings.

**Diagnostic significance:** classic fatigue spalling occurring at or near the bearing's rated L10 life, without other complicating symptoms (no discoloration from overheating, no embedded contamination, no evidence of misalignment wear pattern), is generally consistent with normal statistical end-of-life failure — i.e., the bearing simply reached the natural fatigue limit of its material under the applied load, and no corrective action beyond routine replacement is indicated. Fatigue spalling occurring **substantially earlier** than the calculated L10 life, however, is a signal that the actual operating conditions (load, misalignment, contamination, lubrication) differed from the design assumptions, and should prompt investigation into the other failure modes below as the true root cause, rather than being attributed to "bad luck" within normal statistical scatter.

### Contamination-Induced Damage

**Appearance:** fine, randomly-oriented scratching or "frosting" across the raceway and rolling element surfaces (distinct from the smooth, directionally-consistent burnishing of normal running-in), sometimes with visible embedded particles in softer bearing components, or a generally dulled/matte surface finish compared to the mirror-like finish of an undamaged raceway.

**Diagnostic significance:** this pattern is the signature of three-body abrasive wear (refer to wear mechanisms in mechanical systems), indicating a breach in sealing or lubricant cleanliness. Root cause investigation should examine seal condition and type adequacy for the environment, lubricant filtration (if oil-lubricated) or relubrication interval/grease cleanliness practice (if grease-lubricated), and the surrounding environment for contamination sources (nearby grinding/machining operations generating airborne grit, water ingress points, etc.).

### Lubrication-Deficiency Damage (Overheating and Adhesive Wear)

**Appearance:** discoloration (straw, blue, or purple temper colors on steel components, indicating localized overheating), smearing or adhesive wear scars (rather than discrete rolling-fatigue pits) on raceways, and in severe cases, cage damage or fracture from thermal softening and increased friction-generated heat, potentially culminating in complete seizure.

**Diagnostic significance:** this pattern points toward inadequate lubrication — insufficient grease/oil quantity, wrong viscosity grade for the operating temperature and speed (refer to lubrication regimes and friction: insufficient viscosity or insufficient quantity prevents adequate film formation, forcing the bearing into sustained boundary/mixed lubrication and the correspondingly elevated adhesive wear and frictional heat generation), lubricant degradation from extended relubrication intervals, or a lubricant unsuited to the actual operating temperature range experienced (as opposed to the originally specified design temperature).

### Misalignment-Induced Damage

**Appearance:** wear or fatigue damage concentrated asymmetrically across the raceway width — for example, heavier wear/spalling on one edge of the raceway track rather than uniformly distributed across the full raceway width — indicating the rolling elements are not tracking centrally, consistent with angular misalignment between the shaft and bearing housing bore.

**Diagnostic significance:** points toward installation misalignment (housing bore not square to the shaft axis), shaft deflection under load exceeding the bearing type's misalignment tolerance (refer to bearing selection criteria — a non-self-aligning bearing type installed where deflection was underestimated), or foundation/mounting distortion introduced during assembly. Corrective action may involve re-machining or shimming the housing, verifying shaft stiffness/deflection calculations, or switching to a self-aligning bearing type (spherical roller bearing) if misalignment cannot be economically eliminated.

### Fretting Corrosion at Fits

**Appearance:** reddish-brown oxide debris ("cocoa" colored, a characteristic iron oxide fretting product) and fine surface damage specifically at the interface between the bearing bore/OD and the shaft/housing (not at the rolling element raceway itself), often accompanied by a slightly loosened or "polished" fit surface upon disassembly.

**Diagnostic significance:** indicates micro-motion (fretting) at a fit that was intended to be a rigid, non-slipping interference fit — refer to wear mechanisms in mechanical systems for the underlying fretting corrosion mechanism. Root cause is typically insufficient interference fit for the vibration/load environment, or a fit tolerance selection error during design or manufacturing; corrective action generally involves increasing the interference fit tightness (within material stress limits) or, in severe cases, redesigning the mounting arrangement.

### Brinelling (True and False)

**True brinelling:** permanent indentations at the rolling element contact points on the raceway, caused by a static or momentary load exceeding the static load rating $C_0$ (refer to the static safety factor $s_0 = C_0/P_0$ under rolling contact bearing load ratings) — commonly from impact loading during installation (hammering a bearing onto a shaft without proper tooling) or a severe shock load during service exceeding the design static rating.

**False brinelling:** superficially similar indentation-like marks, but actually caused by fretting wear (not plastic deformation) occurring when a stationary bearing is subjected to small-amplitude vibration without rotation — for example, a bearing sitting idle during shipping/storage or during extended equipment downtime while subjected to ambient vibration from nearby machinery. [Inference] Distinguishing true from false brinelling generally requires closer metallurgical or microscopic examination, since both produce regularly-spaced marks at the rolling element pitch spacing; false brinelling marks are typically shallower fretting-wear scars rather than true plastic deformation, but a definitive determination in a specific case may require laboratory analysis beyond visual inspection alone.

### Electrical Fluting

**Appearance:** a series of closely and regularly spaced, shallow, washboard-like corrugations across the raceway, distinct from both the random pattern of contamination damage and the discrete, irregularly-spaced pits of fatigue spalling.

**Diagnostic significance:** as introduced under bearing selection criteria, this pattern is caused by electrical discharge (arcing) through the bearing, typically from induced shaft voltages in variable-frequency-drive-powered motors or generators. Corrective action involves shaft grounding (brushes or conductive grounding rings), insulated bearings, or ceramic (non-conductive) rolling elements to interrupt the current path.

### Failure Mode Comparison Table

| Failure Mode | Key Visual Signature | Typical Root Cause | Corrective Action |
| --- | --- | --- | --- |
| Fatigue spalling (normal life) | Discrete pits/spalls at/near rated L10 | Normal statistical fatigue end-of-life | Routine replacement |
| Fatigue spalling (premature) | Same appearance, but well before rated life | Load, lubrication, or contamination deviation from design assumptions | Investigate other modes below as root cause |
| Contamination wear | Random fine scratching, matte/frosted surface | Seal breach, lubricant contamination, poor filtration | Improve sealing, filtration, relubrication practice |
| Lubrication deficiency | Discoloration, smearing, adhesive scars, cage damage | Insufficient quantity/wrong viscosity/degraded lubricant | Correct lubricant type/quantity/interval |
| Misalignment | Asymmetric wear across raceway width | Housing/shaft misalignment, excessive deflection | Correct mounting, verify deflection, consider self-aligning type |
| Fretting corrosion (at fits) | Reddish-brown debris at bore/OD fit surfaces | Inadequate interference fit, vibration | Increase fit interference, redesign mounting |
| True brinelling | Static indentations at rolling element pitch | Impact/static overload exceeding $C_0$ | Improve installation practice, verify static safety factor |
| False brinelling | Similar indentation pattern, shallower | Vibration during non-rotating storage/idle periods | Rotate shaft periodically during storage, isolate from vibration source |
| Electrical fluting | Regular, closely-spaced washboard corrugations | Induced shaft voltage discharge (VFD-driven equipment) | Shaft grounding, insulated bearings, ceramic elements |

### Failure Analysis Workflow

A systematic bearing failure investigation generally proceeds through:

1. **Document the failure context:** operating hours since installation/last service, actual vs. rated L10 life, recent process changes, maintenance history, and any anomalous events (noise, vibration, temperature alarms) preceding failure.
2. **Visual inspection:** examine raceways, rolling elements, cage, and seals under adequate lighting/magnification for the signature patterns above before cleaning or further disassembly disturbs evidence.
3. **Compare against reference failure-mode photographs/descriptions** (commonly provided in bearing manufacturer failure analysis guides) to narrow the likely failure mode.
4. **Cross-check against maintenance and environmental records** — does the visual evidence align with a plausible root cause (e.g., a known recent seal failure, a documented relubrication interval lapse, a known VFD retrofit)?
5. **Implement corrective action targeting the root cause**, not merely bearing replacement, to prevent recurrence.

[Unverified] Definitive root-cause determination in ambiguous or mixed-mode failures sometimes requires laboratory-level analysis (metallurgical sectioning, scanning electron microscopy, lubricant analysis) beyond visual field inspection, particularly when multiple damage patterns are present simultaneously or when a false brinelling/true brinelling distinction is critical to the investigation; field visual inspection following the patterns above provides a strong initial diagnostic screen but is not always conclusive on its own.

### Illustration — Comparative Failure Signatures

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" font-family="sans-serif">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">Bearing Raceway Failure Signatures (svg_diagram)</text>

<g>
<text x="110" y="55" text-anchor="middle" font-size="11" font-weight="bold">Fatigue Spalling</text>
<rect x="50" y="90" width="120" height="30" fill="#cfd8dc" stroke="#333" />
<ellipse cx="90" cy="105" rx="8" ry="5" fill="#1a1a1a" opacity="0.6" />
<ellipse cx="135" cy="108" rx="6" ry="4" fill="#1a1a1a" opacity="0.6" />
<text x="110" y="140" text-anchor="middle" font-size="9">Discrete irregular pits</text>
</g>

<g>
<text x="320" y="55" text-anchor="middle" font-size="11" font-weight="bold">Contamination</text>
<rect x="260" y="90" width="120" height="30" fill="#b0b8bc" stroke="#333" />
<line x1="270" y1="95" x2="280" y2="118" stroke="#555" stroke-width="1" />
<line x1="290" y1="100" x2="300" y2="92" stroke="#555" stroke-width="1" />
<line x1="310" y1="115" x2="325" y2="98" stroke="#555" stroke-width="1" />
<line x1="340" y1="95" x2="350" y2="115" stroke="#555" stroke-width="1" />
<line x1="360" y1="105" x2="370" y2="92" stroke="#555" stroke-width="1" />
<text x="320" y="140" text-anchor="middle" font-size="9">Random fine scratching</text>
</g>

<g>
<text x="530" y="55" text-anchor="middle" font-size="11" font-weight="bold">Electrical Fluting</text>
<rect x="470" y="90" width="120" height="30" fill="#cfd8dc" stroke="#333" />
<line x1="480" y1="90" x2="480" y2="120" stroke="#a84300" stroke-width="1.5" />
<line x1="492" y1="90" x2="492" y2="120" stroke="#a84300" stroke-width="1.5" />
<line x1="504" y1="90" x2="504" y2="120" stroke="#a84300" stroke-width="1.5" />
<line x1="516" y1="90" x2="516" y2="120" stroke="#a84300" stroke-width="1.5" />
<line x1="528" y1="90" x2="528" y2="120" stroke="#a84300" stroke-width="1.5" />
<line x1="540" y1="90" x2="540" y2="120" stroke="#a84300" stroke-width="1.5" />
<line x1="552" y1="90" x2="552" y2="120" stroke="#a84300" stroke-width="1.5" />
<line x1="564" y1="90" x2="564" y2="120" stroke="#a84300" stroke-width="1.5" />
<line x1="576" y1="90" x2="576" y2="120" stroke="#a84300" stroke-width="1.5" />
<text x="530" y="140" text-anchor="middle" font-size="9">Regular washboard corrugations</text>
</g>
</svg>

### Failure Diagnosis Decision Flow

```mermaid
flowchart TD
    A[Bearing removed for inspection: record operating hours vs. rated L10] --> B{Discrete irregular pits/spalls?}
    B -->|Yes, at/near rated life| C[Normal fatigue end-of-life: routine replacement]
    B -->|Yes, well before rated life| D[Premature fatigue: investigate contributing root cause below]
    B -->|No| E{Random fine scratching or frosted matte finish?}
    E -->|Yes| F[Contamination wear: inspect seals, filtration, relubrication practice]
    E -->|No| G{Discoloration, smearing, cage damage?}
    G -->|Yes| H[Lubrication deficiency: check quantity, viscosity, interval]
    G -->|No| I{Asymmetric wear across raceway width?}
    I -->|Yes| J[Misalignment: check housing/shaft alignment, deflection]
    I -->|No| K{Reddish debris at bore/OD fit surfaces?}
    K -->|Yes| L[Fretting at fit: increase interference, redesign mounting]
    K -->|No| M{Regular washboard corrugations?}
    M -->|Yes| N[Electrical fluting: add shaft grounding or insulated bearing]
    M -->|No| O[Static indentations at rolling element pitch: brinelling, check installation/shock history]
```

**Related Topics**

- Rolling contact bearing L10 life and static load rating fundamentals
- Wear mechanisms in mechanical systems (adhesive, abrasive, fatigue, fretting)
- Bearing selection criteria: environment, mounting, and reliability factors
- Lubrication regimes and friction: film formation and boundary lubrication risk
- Vibration monitoring and condition-based maintenance for early failure detection
- Bearing installation best practices (induction heating, proper tooling) to prevent installation-induced damage