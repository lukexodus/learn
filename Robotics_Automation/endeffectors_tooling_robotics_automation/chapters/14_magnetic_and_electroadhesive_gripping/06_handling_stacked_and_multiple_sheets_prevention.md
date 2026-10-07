## Handling Stacked and Multiple Sheets Prevention


### Overview

Double-pick (or multi-pick) occurs when a gripper lifts more than one sheet from a stack in a single cycle. It is one of the most consequential failure modes in sheet-metal and panel handling: a double blank fed into a press can crack dies, damage the press, ruin tooling, and cause unplanned downtime, while in laser cutting, welding, and coating cells it causes scrap, jams, and collisions. Prevention combines **physics-aware gripper selection**, **stack conditioning** (separating the sheets before the pick), **process control** (force, current, and motion recipes), and **detection with rejection** (verifying that exactly one sheet was lifted).

Magnetic grippers (permanent, switchable permanent, electro-permanent, and electromagnetic) are especially prone to multi-pick on thin ferrous sheet because the field passes through the top sheet into the sheets beneath. Vacuum and electroadhesive grippers face a different set of causes: inter-sheet adhesion, trapped air, static charge, and surface film effects. This topic covers causes, countermeasures, and detection for all of these.

**Key Points**

- Multi-pick is rarely caused by one mechanism. Typical contributors are **flux penetration**, **oil or coolant adhesion**, **burr interlock**, **residual magnetism**, **vacuum or air-film adhesion between smooth sheets**, and **static cling**.
- Countermeasures work best in layers: condition the stack, pick gently and selectively, then **verify single-sheet pick** before committing the sheet to the press or process.
- Detection is generally treated as **safety- and equipment-protection critical** in press automation; its sensitivity must be validated against the actual material, thickness range, and coating variability.
- No single method is universally reliable. [Unverified] Effectiveness of each method varies with material, thickness, surface condition, and stack quality, so commissioning trials with production blanks are required.

### Causes of Multiple-Sheet Pick-Up

| Cause | Mechanism | Typical Conditions |
| --- | --- | --- |
| Flux penetration | Magnetic flux passes through the top sheet and magnetizes or attracts sheets below | Thin ferrous sheet, strong or wide-pitch magnetic grippers |
| Residual magnetism in sheets | Sheets retain magnetization from coil handling, slitting, magnetic lifting, or prior processing and cling together | Hard or alloyed steels, coil-fed blanks, previously magnetized stock |
| Oil or coolant film adhesion | Viscous and surface-tension forces between wet sheets resist separation | Oiled or washed blanks, fresh from lubrication or forming |
| Burr interlock and edge nesting | Mechanical engagement of cut edges and burrs between adjacent sheets | Punched, sheared, or laser-cut blanks with burr on stacked sides |
| Vacuum or air-film adhesion | Low pressure forms between smooth flat sheets as they separate | Smooth, flat, polished, or coated sheets, especially with limited edge air access |
| Static electricity | Electrostatic attraction between sheets | Films, foils, plastic-coated or dry non-metallic sheets |
| Stack compression and nesting | Load on the stack presses sheets tightly together | Tall or heavy stacks, transport stress |
| Sheet flatness and deformation | Bowed or dished sheets nest into each other | Formed or warped blanks |
| Cup or pad grip on lower sheets | Vacuum cups deform the top sheet, and leakage or edge suction draws the second sheet | Thin, flexible sheets, large cups, high vacuum |
| Excessive holding force | Force far above the top sheet's need reaches the next layer | Over-specified magnetic or vacuum settings |

**Key Points**

- Diagnosing the dominant cause determines which countermeasure will work. For example, fanning magnets help with magnetic and oil adhesion in ferrous stacks but do nothing for aluminum, and air knives address oil and air-film adhesion but not burr interlock.
- Several causes often act together; a wet, burred, thin steel blank may need magnetic separation, air, and detection.

### Physics of Flux Penetration in Magnetic Grippers

The top sheet carries flux between the gripper poles. When the sheet is too thin to carry all the flux, it saturates and the surplus flux passes into the next sheet:

$$\Phi_{part,max} \approx B_{sat} \cdot t \cdot w_{eff}$$

where $B_{sat}$ is the saturation flux density (about 1.5 to 2.1 T for common steels; [Unverified] grade-dependent), $t$ is sheet thickness, and $w_{eff}$ is the effective width of the flux path. If the gripper's available flux $\Phi_{grip}$ exceeds $\Phi_{part,max}$, the excess flux crosses into the sheets below and attracts them.

The force on the second sheet is a function of the leaked flux density and the (usually small) gap between sheets:

$$F_2 \approx \frac{B_{2}^2 A}{2\mu_0}$$

where $B_2$ is the flux density crossing into the second sheet. The second sheet lifts if $F_2$ exceeds its weight plus adhesion and friction resisting separation:

$$F_2 > m_2 g + F_{adh} + F_{interlock}$$

For thin sheets, $m_2 g$ is small, so even modest leakage flux plus adhesion can produce a double pick.

**Design implications**

- **Narrow pole pitch** confines flux near the surface of the top sheet, reducing penetration depth.
- **Reduced field strength** (adjustable current in electromagnets) limits leakage.
- **Match gripper capacity to sheet thickness**: an oversized gripper on thin sheet is a prime cause of double picks.
- [Inference] The critical thickness at which penetration becomes significant increases with pole pitch and gripper strength, and should be identified by test.

**Example**

Estimate whether flux penetration is a concern. A gripper delivers usable flux $\Phi = 0.5\ \text{mWb}$ through the sheet between poles. Sheet effective flux-path width $w_{eff} = 25\ \text{mm}$, $B_{sat} = 1.7\ \text{T}$.

1. Critical thickness: $t_{crit} = \frac{\Phi}{B_{sat} w_{eff}} = \frac{0.5 \times 10^{-3}}{1.7 \times 0.025} \approx 0.0118\ \text{m} = 11.8\ \text{mm}$
2. A 1.5 mm sheet can carry only about $1.5 / 11.8 \approx 13\%$ of the flux

**Conclusion**

The sheet is heavily saturated, so most of the gripper flux passes into the stack and multiple sheets are likely to lift unless the flux is reduced, the pole pitch narrowed, or separation and detection are added. [Unverified] The numbers are illustrative; use manufacturer data and tests for real designs.

### Stack Conditioning (Separation Before the Pick)

#### Fanning Magnets

Permanent or electromagnets mounted at the sides of the stack induce like magnetic polarity in the top sheets near the edges; the sheets repel and their edges fan apart, breaking adhesion and letting air enter.

**Key Points**

- Effective for **ferrous** blanks of moderate thickness; less effective on very thick plate and not applicable to non-ferrous sheet.
- Position, height, and field strength are adjustable; the fan-out should be enough to separate the top sheet without lifting several sheets.
- Fanning magnets are often used in combination with air knives.
- Stack tracking is needed because the optimal magnet height changes as the stack depletes (or the stack is lifted automatically to maintain constant top position).
- [Unverified] Optimal settings depend on thickness, material, oil condition, and stack height; commission per part family.

#### Air Knives and Air Blasts

Directed air jets between the top sheets break oil or film adhesion and let air enter the interface so vacuum-like adhesion cannot form.

**Key Points**

- Suitable for **ferrous and non-ferrous** sheet, including aluminum and stainless steel.
- Nozzle position, pressure, and timing must be tuned; too much air can shift the stack or scatter thin blanks.
- Air should be clean and dry; oil-contaminated air worsens adhesion.
- Air knives are commonly combined with fanning magnets for oily steel.

#### Blank Separators and Mechanical Devices

| Device | Principle | Notes |
| --- | --- | --- |
| Mechanical fingers or wedges | Insert between top sheets at the edge | Suits stiff blanks with accessible edges; risk of scratching |
| Bending or flexing devices | Elastic bending peels the top sheet from the next | Requires suitable sheet stiffness and geometry |
| Vibrating tables or shakers | Vibration reduces adhesion and nesting | Can shift stacks; noise |
| Stack tilting | Angle assists peeling | Requires geometry and safe handling of stacks |
| Lift tables with height control | Keeps top sheet at a consistent position for fanning and sensing | Standard in destacking cells |
| Rollers or brushes | Assist air flow and sheet peeling | Surface marking risk on coated sheet |

#### Process-Side Measures

- **Oil control**: minimize lubricant amount and use consistent washing and oiling to reduce adhesion; oil-free or dry-film lubricants change adhesion.
- **Interleaving paper or films**: prevents adhesion and scratching on sensitive stock, but adds handling steps.
- **Burr control**: maintain shear and blanking tools to limit burrs; orient burr-side in the stack away from adjacent sheets where possible.
- **Demagnetization of the stack or blanks**: reduces mutual magnetic attraction from residual magnetization.
- **Stack preparation**: limit stack height and compression, and prevent nesting from transport damage.

### Gripper-Side Countermeasures

#### Magnetic Gripper Settings

| Measure | Applies To | Effect |
| --- | --- | --- |
| Lower field strength / reduced current | Electromagnetic, electro-permanent (where adjustable) | Reduces flux penetration into lower sheets |
| Narrow pole pitch (multipole faces) | All magnetic types | Confines flux near the top sheet |
| Right-sized gripper | All | Avoids excess capacity on thin sheet |
| Partial-strength or adjustable-force designs | [Unverified] Some products only | Tune capacity to thickness |
| Thickness recipes | Controlled grippers | Stores current or field level per material and thickness |
| Soft touch-down and gentle lift | All | Reduces mechanical interlock and wedging |
| Shear or peel motion at lift-off | All | Slide or peel the top sheet away from adhesion |

#### Vacuum Gripper Settings

- **Moderate vacuum**: excessive vacuum can deform the top sheet and draw the next sheet against it.
- **Smaller cups and zoned vacuum**: reduce area and edge leakage that draws air and the sheet beneath.
- **Edge-first peel**: lifting from one edge first breaks the seal between sheets progressively.
- **Bellows or soft cups with controlled sag**: help peel the top sheet.
- **Dwell and lift profile**: a slow initial lift lets air enter; a fast lift can carry a second sheet by adhesion.

#### Electroadhesive Gripper Settings

- **Voltage control**: lower voltage limits field penetration and electrostatic attraction to sheets beneath.
- **Discharge and release control**: apply reversed polarity or ground the pad to remove residual charge, otherwise the picked sheet carries charge that attracts more sheets.
- **Ionization**: neutralize static on films and foils in the stack.

### Detection of Multiple Sheets

Detection is applied after a short lift or during transfer, and before the sheet enters a press or process.

| Method | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Thickness gauge (contact or rollers) | Measures total thickness passing between rollers or probes | Direct, works for many materials | Contact marking, wear, calibration; unsuitable for delicate surfaces |
| Laser or optical triangulation (edge) | Measures stack thickness at the edge | Non-contact, fast | Needs edge access, reflective or dark surfaces can affect it |
| Ultrasonic sensing | Transmit or receive through sheets; air gap between sheets alters signal | Works on many materials, detects doubles through gaps | Sensitive to tuning; may miss tightly adhered (oil-bonded) doubles; [Unverified] depends on coating and geometry |
| Eddy-current / inductive sensing | Measures conductivity and thickness through induced current | Reliable on metals, works with oil | Calibration by material and thickness; edge effects |
| Weight / force-torque check | Compares measured load to expected mass | Simple, integrates with robot | Resolution limited on thin light sheets; needs stable, accurate readings |
| Capacitive sensing | Measures dielectric changes from sheet count or air gaps | Non-contact | Sensitive to humidity and conductivity |
| Magnetic sensing (Hall or flux) | Detects stray field or induced flux changes with sheet count | Uses existing magnetic setup | Calibration per material; [Inference] indirect measurement |
| Vision-based edge inspection | Camera sees stacked edges or double outlines | Flexible, integrates with vision guidance | Lighting, edge visibility, and geometry constraints |
| Coil self-sensing (electromagnetic grippers) | Inductance or current-rise time changes with sheet count | No extra hardware | Requires per-tool calibration; [Unverified] sensitivity varies |

**Key Points**

- **Combine two independent methods** (for example weight plus thickness, or eddy-current plus ultrasonic) for high-value or high-risk applications, because each method has blind spots.
- Detection thresholds must handle **legitimate variation** in sheet thickness, coating, and oil, or false rejects will disrupt throughput.
- Commissioning should include **deliberate double-blank samples**, including tightly adhered (oiled) doubles, to prove detection.

**Example**

Set a weight-based threshold for a 1.2 mm steel blank measuring 600 mm × 400 mm.

1. Volume: $V = 0.6 \times 0.4 \times 0.0012 = 2.88 \times 10^{-4}\ \text{m}^3$
2. Mass at density $7850\ \text{kg/m}^3$: $m = 2.26\ \text{kg}$
3. Double-blank mass: $\approx 4.52\ \text{kg}$
4. Assume the weight measurement uncertainty and blank thickness tolerance total $\pm 5\%$, so the single-sheet acceptance window is about $2.26 \pm 0.11\ \text{kg}$ (2.15 to 2.37 kg)

**Conclusion**

A double blank at about 4.5 kg is far outside the single-sheet window, so weight detection is decisive for this size, provided the robot's force-torque sensing is stable during acceleration and settling. For smaller or thinner blanks the ratio of measurement noise to sheet mass worsens, and a second method (thickness, eddy-current, or ultrasonic) is recommended.

### Rejection and Recovery Strategies

When a double is detected:

- **Return to stack**: place the sheets back on the stack, or on a reject position, and retry with adjusted parameters.
- **Divert to reject station**: move sheets to a reject bin or table for manual inspection.
- **Separate on a station**: use a shaking, flexing, or separating device to split the sheets, then re-pick.
- **Adjust and retry**: reduce magnetic strength or vacuum, add air knife dwell, or change lift motion on the retry.
- **Alarm and escalation**: after a set number of failed retries, stop and alert an operator.
- **Log events**: record double-pick events with material batch and settings to spot trends.

```mermaid
flowchart TD
    A[Stack presented; lift table sets top height] --> B[Condition stack: fanning magnets, air knife]
    B --> C[Approach; gripper set for thickness recipe]
    C --> D[Pick top sheet]
    D --> E[Short lift; measure weight, thickness, or eddy current]
    E --> F{Exactly one sheet?}
    F -- Yes --> G[Transfer to press or process]
    F -- No --> H[Return to stack or reject position]
    H --> I{Retry count below limit?}
    I -- Yes --> J[Adjust recipe: lower field or vacuum, add air, change lift]
    J --> B
    I -- No --> K[Alarm and operator intervention]
    G --> L[Log cycle and detection data]
```

### Diagram: Destacking Station with Separation and Detection

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" font-family="sans-serif" font-size="12">
<title>Destacking Station Layout (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-weight="bold">Destacking Station Layout (svg_diagram)</text>

<rect x="160" y="290" width="240" height="14" fill="#888" stroke="#333" />
<text x="280" y="322" text-anchor="middle" font-size="11">Lift table (keeps top sheet at constant height)</text>

<rect x="190" y="200" width="180" height="90" fill="#f4b183" stroke="#333" />
<line x1="190" y1="215" x2="370" y2="215" stroke="#333" />
<line x1="190" y1="230" x2="370" y2="230" stroke="#333" />
<line x1="190" y1="245" x2="370" y2="245" stroke="#333" />
<line x1="190" y1="260" x2="370" y2="260" stroke="#333" />
<line x1="190" y1="275" x2="370" y2="275" stroke="#333" />
<text x="280" y="255" text-anchor="middle" font-size="11">Sheet stack</text>

<rect x="140" y="190" width="40" height="60" fill="#c9a0dc" stroke="#333" />
<rect x="380" y="190" width="40" height="60" fill="#c9a0dc" stroke="#333" />
<text x="120" y="270" text-anchor="middle" font-size="10">Fanning</text>
<text x="120" y="283" text-anchor="middle" font-size="10">magnet</text>
<text x="440" y="270" text-anchor="start" font-size="10">Fanning magnet</text>

<rect x="100" y="215" width="35" height="10" fill="#9ec5fe" stroke="#333" />
<rect x="425" y="215" width="35" height="10" fill="#9ec5fe" stroke="#333" />
<text x="70" y="212" text-anchor="middle" font-size="10">Air knife</text>
<text x="490" y="212" text-anchor="middle" font-size="10">Air knife</text>

<rect x="250" y="50" width="60" height="18" fill="#888" stroke="#333" />
<text x="280" y="63" text-anchor="middle" font-size="10" fill="#fff">Robot Flange</text>
<rect x="180" y="68" width="200" height="16" fill="#d0d7de" stroke="#333" />
<text x="280" y="80" text-anchor="middle" font-size="10">Gripper (magnet or vacuum)</text>
<rect x="200" y="84" width="160" height="10" fill="#ffd966" stroke="#333" />
<text x="280" y="110" text-anchor="middle" font-size="11">Top sheet picked</text>

<rect x="500" y="90" width="80" height="50" fill="#a5d6a7" stroke="#333" />
<text x="540" y="112" text-anchor="middle" font-size="10">Double-sheet</text>
<text x="540" y="126" text-anchor="middle" font-size="10">sensor(s)</text>
<line x1="380" y1="90" x2="500" y2="110" stroke="#333" stroke-dasharray="4,3" />
<text x="320" y="345" text-anchor="middle" font-size="11">Condition the stack, pick gently, then verify a single sheet</text>
</svg>

### Application by Material and Process

| Material / Case | Main Risks | Recommended Approach |
| --- | --- | --- |
| Thin mild steel blanks (below about 1 mm) | Flux penetration, oil adhesion | Vacuum preferred; if magnetic, narrow pitch, reduced field, fanning magnets, air knife, two-method detection |
| Medium steel blanks (1 to 3 mm) | Oil, burrs, moderate flux penetration | Fanning magnets, air knife, tuned magnetic strength, eddy-current or weight detection |
| Thick plate (above roughly 6 to 10 mm) | Low multi-pick risk from flux; weight matters | Rated magnets or vacuum; weight check; mechanical support |
| Aluminum sheet | Oil and air-film adhesion, no fanning by magnets | Air knives, vacuum with edge-peel, mechanical separators, ultrasonic or thickness detection |
| Stainless steel (austenitic) | Non-magnetic; smooth surface adhesion | Vacuum with peel motion, air knives, thickness or weight detection |
| Coated or pre-painted sheet | Marking risk, static and adhesion | Soft cups, low vacuum, interleaf paper, ionization |
| Perforated sheet | Interlock through holes and burrs | Magnets or clamps, mechanical separation, weight detection |
| Foils and films | Static, air film | Ionization, air knife, non-contact separation, gentle vacuum |
| Formed or nested parts | Nesting and wedging | Depth-aware separation, vision-guided picking, mechanical separators |
| Stacks with interleaf paper | Extra sheet types picked | Dedicated slip-sheet handling with vacuum zone and sensor |

### Sensing and Control Integration

- **Recipe management**: store gripper strength, air-knife timing, fanning magnet setting, and detection thresholds by material and thickness.
- **Stack tracking**: use a height sensor and lift table so the top sheet is at a consistent position for magnets, air, and gripper approach.
- **Timing coordination**: trigger air knife and fanning magnets before the pick, and keep them active or pulse them as required through initial lift.
- **Detection window**: perform checks at a stable phase of motion (after the short lift and before transfer) to avoid accelerations corrupting weight readings.
- **Interlocks**: prevent the robot or press from proceeding until a valid single-sheet confirmation is received.
- **Data logging**: track double-pick rate, retry count, and settings, and use trends to tune the process or flag a problem in incoming material.

**Example**

Pseudocode for a destacking cycle with conditioning and detection:

```plaintext
1. Read recipe (material, thickness, gripper setting, air-knife and fanning parameters)
2. Lift table adjusts until top-sheet height sensor is in range
3. Enable fanning magnets and air knife for conditioning time t_cond
4. Move gripper to approach; lower to touch-down
5. Activate gripper at recipe strength (current, vacuum level, or voltage)
6. Confirm grip (presence, vacuum, or state sensor)
7. Lift short distance with peel or tilt motion per recipe
8. Read detection sensors (weight, eddy-current, ultrasonic, or thickness)
9. If single sheet: continue transfer with jerk-limited motion
10. If multiple: return to stack or reject; adjust recipe per retry policy; log event
11. If retry limit reached: stop, alarm, wait for operator
```

### Safety and Reliability Considerations

- **Press protection**: double-blank detection in press lines is generally treated as an equipment-protection and safety function; specify its performance level and diagnostics according to the risk assessment (for example ISO 13849 for safety-related control functions where applicable). [Unverified] Whether detection is formally safety-related depends on the site risk assessment.
- **Fail-safe behavior**: sensor failure, cable break, or out-of-range readings should produce a safe response (stop or reject), not a pass.
- **Dropped sheets**: a double pick with a weak hold can drop one sheet during transfer; keep exclusion zones and mechanical backups per the gripper type.
- **Sharp edges and stack handling**: operators need guarding and cut-resistant procedures when clearing rejected doubles.
- **Magnet safety**: fanning and gripper magnets create strong fields; apply exclusion for implanted-device wearers and manage attraction hazards.
- **Robot-cell standards**: apply ISO 10218 and related standards; lifting attachments may fall under additional standards (for example EN 13155). Verify current versions and regional requirements.
- **Validation and periodic proof testing**: test detection regularly with known double samples, especially after tool changes, material changes, or sensor maintenance.

### Design Guidelines

1. **Identify the dominant multi-pick mechanism** for the material and process before choosing countermeasures.
2. **Choose the gripping principle wisely**: vacuum is often better for thin sheet and non-ferrous material; magnets for perforated, oily, or thick ferrous sheet, with separation and detection.
3. **Right-size and tune the gripper** (field, vacuum, voltage) to the thickness, using stored recipes.
4. **Condition the stack** with fanning magnets and air knives, and keep the top sheet at a consistent height.
5. **Control the lift**: a slow, peeling or tilting initial lift lets air enter and breaks adhesion.
6. **Detect with independent methods** for high-risk applications, and validate detection with deliberate doubles.
7. **Define rejection and retry logic** with clear limits and safe reject positions.
8. **Manage process variables**: oil quantity, burr height, demagnetization, and stack condition.
9. **Instrument and log** double-pick events to enable trend analysis.
10. **Document safety** (press protection, fail-safe sensor behavior, magnet field hazards) and verify against applicable standards.

### Troubleshooting

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Two sheets lifted on thin steel | Flux penetration, excess field | Lower current or field, narrow pole pitch, add fanning magnets, add detection |
| Doubles only with freshly oiled blanks | Oil adhesion | Add or tune air knife, adjust oiling and washing, use peel lift |
| Doubles with sheared or laser-cut blanks | Burr interlock | Reduce burr at source, flip stack orientation, add mechanical separator |
| Doubles that appear only on some coils or batches | Residual magnetism in blanks | Demagnetize stock, use fanning magnets, adjust recipe by batch |
| Vacuum picks two smooth sheets | Air-film adhesion, high vacuum | Air knife, lower vacuum, edge-peel lift, slower initial lift |
| Weight check gives false rejects | Vibration during measurement, tolerance too tight | Measure during a stable phase, filter signal, widen window with validated limits |
| Detection misses tightly bonded doubles | Ultrasonic or optical method blind to zero-gap doubles | Add eddy-current, weight, or thickness measurement |
| Fanning magnets do not separate sheets | Wrong height, weak field, non-ferrous or non-magnetic stainless material | Retune height and field, add air knife or mechanical method |
| Air knife scatters thin blanks | Excess pressure or bad nozzle angle | Reduce pressure, adjust aim, use shorter pulses |
| Sheets cling after release | Residual magnetism or static charge | Demagnetize, ionize, apply release sequence and lift-off |
| Retry loop does not clear a double | Recipe unchanged between retries | Adjust settings on retry, add separator station, escalate after limit |
| Press strike from an undetected double | Detection failure or bypass | Re-validate detection with known doubles, add second method, review interlock and diagnostics |

### Related Topics

- Fanning magnet design, placement, and stack-tracking control
- Air-knife design, nozzle geometry, and pressure selection for sheet separation
- Eddy-current, ultrasonic, and capacitive double-blank sensor technologies
- Thickness recipes and current control for electromagnetic and electro-permanent grippers
- Residual magnetism management and demagnetization of coil-fed blanks
- Vacuum peel and edge-lift techniques for thin sheet
- Slip-sheet and interleaf-paper handling
- Press-line automation, destacking, and blank-centering stations
- Safety-related control functions for press protection and robot cells