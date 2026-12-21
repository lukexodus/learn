## Failure Diagnosis and Troubleshooting Catalog


Material extrusion (FDM/FFF) deposits molten thermoplastic through a heated nozzle, layer by layer. Print failures come from interactions among four subsystems: the **material** (moisture, rheology, shrinkage), the **thermal system** (nozzle, bed, chamber, cooling), the **motion system** (steppers, belts, frame, firmware kinematics) and the **toolpath** (slicer parameters). This catalog gives a method for localizing a fault, a verification baseline, and a symptom-indexed reference of causes, diagnostics and corrections. Material and firmware behavior varies by vendor and version, so treat numeric ranges as typical starting points, not guarantees.

---

### Diagnostic Methodology

**Key Points**

- Change **one variable at a time** and record it; simultaneous changes make cause and effect indistinguishable.
- Classify the defect by **when** it appears (first layer, mid-print, throughout), **where** it appears (specific Z heights, corners, one axis direction, one side of the bed) and **how it repeats** (periodic, random, progressive).
- Verify the **baseline** (mechanics, extruder calibration, thermals, dry filament) before tuning slicer parameters. Slicer tuning on top of a hardware fault produces settings that only mask the problem.
- Prefer a **small, fast test geometry** (single-wall cube, temperature tower, calibration cube) over repeating full-size failed prints.

#### Failure Domain Taxonomy

| Domain | Typical Symptoms | Primary Evidence |
| --- | --- | --- |
| Material | Popping/hissing, stringing, rough surfaces, brittle parts, inconsistent diameter | Bubbles in extrudate, steam, filament snaps when bent |
| Thermal (hotend) | Under-extrusion at speed, clogs, heat creep, layer splitting | Temperature trace deviates, jams after pauses |
| Thermal (bed/chamber/cooling) | Warping, poor adhesion, elephant foot, curling overhangs | Corner lift, first-layer texture, edge curl |
| Extrusion mechanics | Grinding, skipped extrusion, gaps, inconsistent width | Filament shavings, clicking extruder |
| Motion | Layer shifts, ringing, Z-banding, dimensional error | Shifts in one axis, periodic ripples |
| Toolpath/slicer | Gaps in infill, seam blobs, pillowing, bridging sag | Defect aligned with specific features or settings |
| Environment/operations | Mid-print detachment, drafts, power loss | Intermittent, time-of-day or location dependent |

#### Fault Localization Decision Tree

```mermaid
flowchart TD
    A["Defect observed"] --> B{"When does it appear?"}
    B -->|"First layer only"| C["Adhesion: Z-offset, bed surface, bed temp, cleanliness"]
    B -->|"Sudden, mid-print"| D["Detachment, jam, layer shift, runout, thermal event"]
    B -->|"Throughout print"| E{"Pattern type?"}
    E -->|"Periodic along Z"| F["Z-axis mechanics, temperature oscillation, flow variation"]
    E -->|"Echoes after sharp corners"| G["Ringing: acceleration, input shaping, loose belts"]
    E -->|"Random blobs or gaps"| H["Moisture, partial clog, retraction or pressure advance"]
    E -->|"Uniform dimensional error"| I["Flow, steps per mm, shrinkage, horizontal expansion"]
    E -->|"Layers splitting apart"| J["Nozzle too cool, cooling too high, drafts, enclosure"]
```

#### Visualizing the Extrusion Flow Spectrum

Many surface and dimensional defects sit on a single continuum of delivered volume relative to demanded volume.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 230" width="760" height="230" role="img">
<title>Extrusion Flow Spectrum (svg_diagram)</title>
<rect x="0" y="0" width="760" height="230" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Extrusion Flow Spectrum (svg_diagram)</text>
<rect x="40" y="60" width="680" height="36" rx="6" fill="url(#flowGrad)" stroke="#444" />
<line x1="380" y1="52" x2="380" y2="104" stroke="#222" stroke-width="2" />
<text x="380" y="120" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Calibrated flow (100%)</text>
<text x="40" y="140" font-family="sans-serif" font-size="13" font-weight="bold" fill="#a94442">Under-extrusion</text>
<text x="40" y="160" font-family="sans-serif" font-size="12" fill="#333">Gaps between lines, weak walls,</text>
<text x="40" y="177" font-family="sans-serif" font-size="12" fill="#333">sparse top surfaces, dimension too small</text>
<text x="720" y="140" text-anchor="end" font-family="sans-serif" font-size="13" font-weight="bold" fill="#8a6d3b">Over-extrusion</text>
<text x="720" y="160" text-anchor="end" font-family="sans-serif" font-size="12" fill="#333">Blobs, ridged top surface, elephant foot,</text>
<text x="720" y="177" text-anchor="end" font-family="sans-serif" font-size="12" fill="#333">dimension too large, nozzle dragging</text>
<text x="380" y="210" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#555">Delivered volume relative to demanded volume</text>
</svg>

---

### Baseline Verification

Confirm these items before attributing a defect to slicer settings.

#### Mechanical Checks

- **Frame and motion:** tighten frame fasteners, check belt tension (belts should be taut and equal, not guitar-string tight), inspect idlers and pulleys for set screw slippage, and confirm wheels or linear bearings are free of play and flat spots.
- **Z-axis:** check lead screw straightness, coupler tightness and binding. Z-axis misalignment typically appears as periodic banding.
- **Hotend assembly:** confirm the nozzle is seated against the heat break (tightened hot per most manufacturer guidance), the heatsink fan runs, and the PTFE tube (if present) is cut square and seated.
- **Extruder:** check idler tension, drive gear cleanliness, and that the filament path has no sharp bends or friction.

#### Extruder Steps Calibration

The extruder should deliver the commanded filament length. Mark the filament a known distance (for example 120 mm) from the extruder entrance, command 100 mm of extrusion (hotend at printing temperature), then measure the remaining distance $L_{rem}$ from the mark to the entrance.

$$E_{new} = E_{old} \times \frac{100}{120 - L_{rem}}$$

where $E_{old}$ is the current rotation distance or steps per mm of the extruder.

**Example**

```gcode
; Marlin: read current value, set new value, save
M503              ; report settings (find M92 E value)
M92 E415.2        ; set new E steps/mm (value is illustrative)
M500              ; save to EEPROM
```

```ini
# Klipper: edit rotation_distance in [extruder]
# rotation_distance_new = rotation_distance_old * (actual_extruded / requested)
```

#### Thermal Verification

- Run **PID autotune** for hotend and bed (`M303` in Marlin, `PID_CALIBRATE` in Klipper). Oscillations greater than a few °C during steady printing cause periodic flow variation.
- Verify thermistor or thermocouple readings against a reference measurement. A sensor offset of 10 to 15 °C turns "correct" temperature settings into failures.
- Confirm thermal runaway protection is enabled in firmware (see Safety).

#### Filament Condition

- Measure diameter at several points. Consistent deviation beyond roughly ±0.05 mm can cause flow inconsistency, and Slicer flow modifiers assume nominal diameter.
- Dry filament if there is any sign of moisture (see Moisture Diagnostics).

#### Bed Leveling and First Layer Geometry

- Heat the bed to printing temperature before leveling, since thermal expansion changes the gap.
- Use mesh bed leveling or tramming as the hardware requires, then calibrate Z-offset with a live adjustment during a first-layer test pattern.

---

### Failure Catalog

Each entry lists symptom, probable causes (roughly most to least common) and corrective actions.

#### Group A: Adhesion and First Layer

##### A1. First Layer Not Sticking

- **Symptom:** Lines curl up, drag with the nozzle, or the print pushes loose.
- **Causes:** Z-offset too high; dirty or oily build surface; bed temperature too low for the material; first-layer speed too high; first-layer cooling active; bed not tram-level.
- **Fixes:**
  - Lower the Z-offset in 0.02 mm steps until adjacent lines fuse into a continuous sheet without ridges.
  - Clean the surface with isopropyl alcohol (and with warm water and dish soap for PEI sheets, as the surface type allows).
  - Raise bed temperature in 5 °C steps within the material's range.
  - Reduce first-layer speed (typically 15 to 30 mm/s) and disable fan on layer 1.
  - Use a first layer height of 0.25 to 0.3 mm with 100% to 120% first-layer width for improved tolerance.
  - Use a brim, adhesive (glue stick or specialized adhesive), or a more suitable build surface.

##### A2. Elephant Foot

- **Symptom:** The first few layers bulge outward past the nominal outline.
- **Causes:** Z-offset too low (over-squished), bed too hot for the first layers, insufficient cooling of early layers, heavy part weight on still-soft layers.
- **Fixes:** Raise the Z-offset slightly, reduce bed temperature after the first layer, enable fan from layer 2 or 3, and use the slicer's elephant foot compensation setting (a small inward offset of the first layers, typically 0.1 to 0.3 mm [varies by slicer]).

##### A3. Warping and Corner Lift

- **Symptom:** Corners or edges lift from the bed, or the base bows.
- **Mechanism:** The deposited layer cools and contracts while constrained by cooler or already-solid material below. A simplified model of the stress from fully constrained thermal contraction is:

$$\sigma \approx E \cdot \alpha \cdot \Delta T$$

where $E$ is the elastic modulus, $\alpha$ the coefficient of thermal expansion and $\Delta T$ the temperature drop from the setting point to ambient. This is a simplification ([Inference] for real parts, since viscoelastic relaxation and layer geometry also matter), but it explains why high-$\alpha$, high-temperature materials such as ABS, ASA, PC and nylon warp most.

- **Causes:** Drafts; low or no chamber temperature for high-temperature materials; poor adhesion; large flat footprint; sharp corners; excessive part cooling.
- **Fixes:** Enclose the printer and let the chamber heat-soak; add a brim (5 to 10 mm) or mouse ears at corners; round sharp corner geometry; reduce or disable part cooling for ABS, ASA, PC and nylon; use a build surface with strong adhesion for the material; avoid placing parts near the bed edge where bed temperature is lowest.

##### A4. First Layer Gaps or Inconsistent Lines

- **Causes:** Uneven bed (mesh not applied or stale), partial clog, Z-offset too high in some regions, warped build plate.
- **Fixes:** Re-run mesh leveling hot; inspect the plate for flatness; run a first-layer test pattern covering the whole bed and compare regions.

#### Group B: Extrusion Volume Errors

##### B1. Under-Extrusion

- **Symptom:** Visible gaps between lines, thin or hollow walls, weak or sparse top layers, intermittent missing material.
- **Causes:** Nozzle partially clogged; temperature too low for the print speed; volumetric flow demand exceeds hotend capacity; extruder gear slipping or filament grinding; flow ratio or e-steps incorrect; wet filament; tight filament path or spool snag; wrong filament diameter in the slicer.
- **Diagnostics:**
  1. Extrude manually at the printing temperature and compare the stream to a free-air reference. A curling or thin stream indicates a partial clog.
  2. Compute the required volumetric flow:

$$Q = w \cdot h \cdot v$$

where $w$ is extrusion width (mm), $h$ is layer height (mm) and $v$ is print speed (mm/s), giving $Q$ in mm³/s. Compare against the hotend's practical limit for the material (many standard hotends sustain on the order of 10 to 15 mm³/s with PLA, with higher values for high-flow hotends [varies widely by hotend and material]).

3. Run a maximum volumetric flow test (increase speed in steps until extrusion degrades).

- **Fixes:** Cold pull or replace the nozzle; raise temperature by 5 to 10 °C; cap volumetric flow in the slicer; verify extruder idler tension and calibrate e-steps; dry the filament.

**Example**

For a 0.4 mm nozzle printing 0.45 mm wide, 0.2 mm tall lines at 150 mm/s:

$$Q = 0.45 \times 0.2 \times 150 = 13.5 \text{ mm}^3/\text{s}$$

If the hotend's tested limit for the material is about 10 mm³/s, the speed should be capped near $v = 10 / (0.45 \times 0.2) \approx 111$ mm/s, or temperature, nozzle type or layer geometry must change.

##### B2. Over-Extrusion

- **Symptom:** Excess material on walls, blobs, rough ridged top surface, dimensions larger than nominal, nozzle dragging through previous lines.
- **Causes:** Flow ratio too high; e-steps too high; filament diameter set larger than actual; temperature too high (excess ooze); incorrect nozzle diameter in slicer.
- **Fixes:** Calibrate flow with a single-wall cube. Measure the actual wall width $w_{avg}$ with calipers at several points and adjust:

$$M_{new} = M_{old} \times \frac{w_{target}}{w_{avg}}$$

where $M$ is the flow multiplier (extrusion multiplier).

##### B3. Gaps Between Infill and Walls

- **Causes:** Infill overlap too low, infill and wall lines not touching, under-extrusion.
- **Fixes:** Increase infill/wall overlap (commonly 10% to 25%), verify flow calibration, or reduce infill speed.

##### B4. Pillowing (Sunken or Bumpy Top Surfaces)

- **Symptom:** Top surface has holes or bulges over sparse infill.
- **Causes:** Too few top layers; insufficient cooling for the first top layers; low-density infill with large unsupported spans.
- **Fixes:** Add top layers (aim for a top thickness of at least about 0.8 to 1.2 mm), increase part cooling for top layers, increase infill density, or use infill patterns that provide more continuous support (such as gyroid).

##### B5. Inconsistent Extrusion Width (Periodic Thick and Thin Segments)

- **Causes:** Worn or dirty drive gear; eccentric gear; filament diameter variation; temperature oscillation; mechanical binding in filament path.
- **Fixes:** Clean or replace the drive gear; re-tune PID; replace out-of-tolerance filament; inspect extruder gear mounting.

#### Group C: Flow Path and Hardware

##### C1. Nozzle Clog (Partial or Full)

- **Causes:** Debris or burnt residue; mixed-material residue after a material change; abrasive filament wearing the nozzle (see Nozzle Wear); heat creep; printing too cold.
- **Fixes:**
  - **Cold pull (atomic method):** heat to printing temperature, push filament through, cool to about 90 to 100 °C for PLA-class materials (material dependent), then pull the filament out sharply to extract debris; repeat until the pulled plug comes out clean.
  - Use a nozzle cleaning needle when hot (appropriate gauge for the orifice).
  - Replace the nozzle if cleaning fails.
  - After switching from high-temperature material to low-temperature material, purge at the higher temperature first.

##### C2. Heat Creep

- **Symptom:** Prints start well and then fail after tens of minutes, or after a pause. Filament softens above the melt zone and jams in the cold zone.
- **Causes:** Heatsink fan failure or insufficient airflow, high ambient or enclosure temperature, retractions that pull molten material into the cold zone, long retraction distances, loose heat break.
- **Fixes:** Verify the heatsink fan runs and is unobstructed; shorten retraction distance; lower chamber temperature or add heatsink ducting; ensure good thermal contact and proper heat break installation.

##### C3. Extruder Grinding or Skipping

- **Symptom:** Clicking sounds, filament chewed by the drive gear, filament not advancing.
- **Causes:** Nozzle clog or excess resistance; temperature too low; retraction speed too high; idler tension too high or too low; extruder motor current too low (driver overheating); excessive print speed.
- **Fixes:** Address the downstream restriction first; reduce retraction speed and distance; verify idler tension; check driver current and cooling; clean the drive gear.

##### C4. Leaking from the Heat Block

- **Symptom:** Plastic accumulates around nozzle or heater block, drips or smoke.
- **Causes:** Nozzle not properly torqued against the heat break (must typically be tightened while hot), damaged threads, nozzle swapped without proper reseat.
- **Fixes:** Hot re-tighten per the hotend manufacturer's procedure, clean residue, and replace damaged components.

##### C5. Nozzle Wear

- **Symptom:** Gradual under-extrusion or inconsistent line width with abrasive materials such as carbon-fiber, glass-fiber or glow-in-the-dark filaments. Orifice enlarges over time.
- **Fixes:** Use hardened steel, ruby-tipped or similar wear-resistant nozzles for abrasive materials. Replace brass nozzles on a schedule appropriate to usage.

#### Group D: Stringing, Oozing and Blobs

##### D1. Stringing and Oozing

- **Symptom:** Thin strands of plastic bridge open travel gaps between features.
- **Causes:** Wet filament; nozzle temperature too high; retraction too low or disabled; travel speed too slow; long travel moves across open space; no pressure advance tuning.
- **Fixes:** Dry the filament first; run a temperature tower and use the lowest temperature giving acceptable layer adhesion; tune retraction distance and speed with a retraction tower (typical direct-drive starting points are on the order of 0.4 to 2 mm, Bowden systems often 3 to 6 mm [varies by hardware]); increase travel speed; enable "avoid crossing perimeters" or combing; enable wipe or coast features if available.

##### D2. Blobs and Zits

- **Symptom:** Small bumps at layer start/end points or after retraction.
- **Causes:** Over-extrusion at seam; pressure buildup at start/stop of extrusion; retraction mismatch.
- **Fixes:** Tune pressure advance (Klipper) or linear advance (Marlin); adjust seam position (aligned, rear, or random); add small coast distance; tune retraction extra-prime values.

**Example**

```ini
# Klipper: tune pressure advance with a tuning tower
SET_VELOCITY_LIMIT SQUARE_CORNER_VELOCITY=1 ACCEL=500
TUNING_TOWER COMMAND=SET_PRESSURE_ADVANCE PARAMETER=ADVANCE START=0 FACTOR=.005
# Print a tall box, find the height where corners look best, then:
# pressure_advance = START + FACTOR * height_mm
```

```gcode
; Marlin: linear advance K-factor
M900 K0.05   ; K value is illustrative; calibrate per material and hotend
```

##### D3. Visible Seam

- **Causes:** Layer start/end location aligned, inconsistent pressure at seam, wall order.
- **Fixes:** Place seams in concave corners or hidden faces, use scarf seam features where the slicer supports them, tune pressure advance, and choose inner-to-outer wall order experimentally.

#### Group E: Motion and Geometry

##### E1. Layer Shifts

- **Symptom:** Part is displaced abruptly along X or Y at some height and subsequent layers continue offset.
- **Causes:** Nozzle collision with curled material or a blob; loose belt or pulley set screw; stepper driver current too low or overheating; excessive acceleration or speed; cable drag or obstruction; extreme vibration.
- **Fixes:** Tighten pulleys and belts; check stepper driver current and cooling; lower acceleration; increase Z-hop only if it addresses collisions with curled parts; enable travel avoidance; improve part cooling to reduce curl.

##### E2. Ringing (Ghosting)

- **Symptom:** Repeating ripples echo sharp corners and features along the surface, decaying away from the feature.
- **Mechanism:** Frame and toolhead resonate after abrupt acceleration changes. The ripple wavelength relates to speed $v$ and resonant frequency $f$:

$$\lambda = \frac{v}{f}$$

- **Causes:** High acceleration or jerk; loose belts; heavy or unbalanced moving mass; resonance in frame or mounting.
- **Fixes:** Reduce acceleration; tighten belts and fasteners; enable input shaping (Klipper `SHAPER_CALIBRATE` with an accelerometer, or Marlin input shaping on supporting firmware); stiffen the frame; reduce moving mass.

##### E3. Z-Banding and Z-Wobble

- **Symptom:** Horizontal bands at regular Z intervals.
- **Causes:** Bent or misaligned lead screw; loose Z coupler; inconsistent layer heights from non-ideal Z motor microsteps; temperature or flow oscillation synchronized to layer height.
- **Fixes:** Use layer heights that are integer multiples of the full-step distance of the Z motor and lead screw ($h = n \times \text{full step distance}$, which for a common 8 mm lead screw and 1.8° motor is 0.04 mm); straighten and align lead screws; fix Z coupler; remove binding; re-tune PID.

##### E4. Dimensional Inaccuracy

- **Symptom:** Parts are consistently too large or too small, or holes are undersized.
- **Causes:** Steps per mm miscalibrated; flow ratio; material shrinkage (higher for ABS, nylon and PC than PLA); slicer horizontal expansion; elephant foot.
- **Fixes:** Calibrate axis steps against a measured test part; calibrate flow; apply per-material scaling or slicer shrinkage compensation; use horizontal expansion or hole compensation settings. For holes, expect them to print undersize, as extruded lines bulge inward.

**Example**

$$\text{scale}_{new} = \text{scale}_{old} \times \frac{L_{target}}{L_{measured}}$$

For a 40.00 mm calibration cube measuring 39.60 mm (and after flow is already calibrated), the shrink or axis scale correction is $40.00 / 39.60 \approx 1.0101$, or about +1.0%.

##### E5. Skewed or Non-Square Parts

- **Causes:** Frame not square, belt tension imbalance (CoreXY), gantry racking.
- **Fixes:** Square the frame; equalize belt tension; use a skew-correction feature only after mechanical causes are eliminated.

#### Group F: Layer Bonding, Cooling and Overhangs

##### F1. Delamination and Layer Splitting

- **Symptom:** Layers separate under load or visibly crack apart during the print.
- **Causes:** Nozzle temperature too low; excessive part cooling; drafts or cold chamber; layer height too large for nozzle; print speed too high for the heat input; wet filament.
- **Fixes:** Raise temperature in 5 °C steps; reduce part cooling (especially for ABS, ASA, PC, nylon); enclose the printer; keep layer height at or below roughly 75% of nozzle diameter; slow down.

##### F2. Cracking Along Layer Lines in Tall Parts

- **Causes:** Accumulated thermal stress in high-shrinkage materials, chamber temperature too low, abrupt cooling.
- **Fixes:** Increase chamber temperature, reduce cooling, increase wall count, and add fillets that spread stress.

##### F3. Overhang Curling and Drooping

- **Symptom:** Edges on overhangs lift upward or sag.
- **Causes:** Insufficient cooling; temperature too high; overhang angle beyond material and cooling capability (commonly around 45° to 60° from vertical for many materials [varies]); over-extrusion.
- **Fixes:** Increase part cooling (ducting improvements help); reduce temperature; slow outer walls on overhangs; redesign angles; add supports; use slicer "slow down for overhangs" settings.

##### F4. Poor Bridging

- **Symptom:** Sagging strands or broken lines across open spans.
- **Causes:** Bridge flow ratio and speed not tuned; insufficient cooling; temperature too high.
- **Fixes:** Maximize fan, reduce bridge flow slightly (commonly 80% to 95% [varies]), tune bridge speed, and use a bridge test print.

##### F5. Corner Bulging

- **Causes:** Over-extrusion at direction changes, lack of pressure advance, insufficient cooling.
- **Fixes:** Tune pressure advance or linear advance, enable cooling, reduce acceleration.

#### Group G: Surface Quality

##### G1. Rough Top Surface

- **Causes:** Over-extrusion; top surface infill pattern not suited; nozzle temperature too high; too few top layers.
- **Fixes:** Calibrate flow; use ironing where appropriate; increase top layers; reduce top-layer speed.

##### G2. Vertical Fine Artifacts (VFA)

- **Symptom:** Fine, regular vertical stripes on walls unrelated to layers.
- **Causes:** Stepper resonance and microstepping behavior at certain speeds, belt or pulley inconsistency.
- **Fixes:** Adjust print speed away from the resonant speed, use quality belts and pulleys, tune stepper driver interpolation and mode (StealthChop vs SpreadCycle on Trinamic drivers), and tension belts evenly.

##### G3. Support Scarring

- **Causes:** Support interface too dense or too close to the model.
- **Fixes:** Increase Z distance of support interface to about one layer height or the slicer's recommended value, use tree supports, use soluble supports for dual-material printers, or change orientation.

#### Group H: Mid-Print and Catastrophic Failures

##### H1. Detachment and "Spaghetti"

- **Causes:** Adhesion failure, warping, tall narrow parts with weak base, layer shift, nozzle collision knocking the part loose, bed temperature loss.
- **Fixes:** Improve adhesion (see Group A), add brim or larger base, orient parts for stability, add stabilizing geometry, and consider enabling camera-based failure detection.

##### H2. Filament Runout or Tangle

- **Fixes:** Install a filament runout sensor, use a spool holder with low friction, rewind poorly wound spools, and keep the filament path free of loops.

##### H3. Power Loss and Print Interruption

- **Fixes:** Use a UPS for critical prints, enable power-loss recovery in firmware where supported (behavior and reliability vary), and check for loose power connectors.

##### H4. Thermal Runaway or Heater Fault

- **Fixes:** See Safety. Never disable protection to "fix" a recurring error.

---

### Moisture Diagnostics

Hygroscopic filaments absorb atmospheric water that flashes to steam in the nozzle.

**Indicators**

- Popping, crackling or hissing at the nozzle
- Visible steam or bubbles in the extrudate
- Stringing, rough or matte surfaces, weak and brittle parts
- Inconsistent extrusion despite verified calibration

**Typical Drying Ranges** (consult the filament manufacturer, as values vary by brand and formulation)

| Material | Typical Drying Temp | Typical Time |
| --- | --- | --- |
| PLA | 45 to 55 °C | 4 to 6 h |
| PETG | 60 to 65 °C | 4 to 6 h |
| ABS / ASA | 70 to 80 °C | 2 to 4 h |
| TPU | 50 to 60 °C | 4 to 8 h |
| Nylon (PA) | 70 to 80 °C | 8 to 12 h or more |
| PC | 80 to 100 °C | 4 to 8 h |
| PVA / BVOH | 45 to 55 °C | 4 to 6 h |

Store dried filament in sealed containers with desiccant, or print directly from a dry box. Avoid drying temperatures near the material's glass transition temperature, as spools can deform and fuse.

---

### Material-Specific Failure Profiles

| Material | Common Failures | Primary Mitigations |
| --- | --- | --- |
| PLA | Heat creep, stringing when wet, softening in warm environments, brittle layers if cold | Strong part cooling, adequate heatsink airflow, dry storage |
| PETG | Stringing, blobs, sticking too strongly to PEI (risking surface damage), cooling-related delamination | Lower temp, tuned retraction, release agent on PEI, moderate cooling |
| ABS | Warping, cracking, delamination, odor and fumes | Enclosure, minimal cooling, brim, ventilation |
| ASA | Similar to ABS but typically slightly easier | Enclosure, minimal cooling, ventilation |
| Nylon (PA) | Severe moisture sensitivity, warping, poor adhesion to bare glass or standard PEI | Thorough drying, adhesive layer, enclosure, dry box feeding |
| PC / PC blends | High-temperature requirements, warping, delamination | All-metal hotend, heated chamber, high bed temperature |
| TPU/flexibles | Filament buckling in extruder, stringing, slow print requirement | Direct drive, reduced speed, tight filament path, low retraction |
| Carbon/glass-filled | Nozzle abrasion, clogs, brittle parts | Hardened nozzle, larger orifice (0.5 mm or more), reduced retraction |

---

### Calibration Test Prints and Procedures

| Test | Purpose | Variable Swept | Outcome |
| --- | --- | --- | --- |
| First layer pattern | Z-offset and bed mesh quality | Z-offset | Uniform, fused lines |
| Temperature tower | Optimal nozzle temperature | Temperature by section | Best layer bonding, bridging, stringing balance |
| Retraction tower | Stringing control | Retraction distance/speed by height | Minimum retraction that eliminates strings |
| Single-wall flow cube | Flow multiplier | Measured wall width | Corrected $M$ |
| Pressure/linear advance pattern | Corner and seam quality | K or advance value | Sharp corners without gaps or bulges |
| Max volumetric flow test | Hotend limit | Speed or flow rate | Maximum reliable $Q$ |
| Input shaping resonance test | Ringing | Frequency | Shaper type and frequency |
| Overhang test | Cooling and geometry limits | Angle | Maximum clean overhang angle |
| Bridge test | Bridge settings | Span, flow, speed | Clean bridge parameters |
| Dimensional cube/gauge | Axis scaling | None | Steps per mm and shrink scale |

**Recommended Calibration Order**

1. Mechanical inspection
2. PID tuning and sensor verification
3. Dry filament
4. Extruder e-steps (rotation distance)
5. First layer and bed mesh
6. Temperature tower
7. Max volumetric flow
8. Flow multiplier
9. Pressure or linear advance
10. Retraction
11. Input shaping and acceleration
12. Dimensional scaling, overhang and bridging refinement

---

### Symptom-to-Check Quick Reference

| Symptom | First Check | Second Check |
| --- | --- | --- |
| Strings between features | Filament dryness | Temperature, retraction |
| Gaps in solid areas | Flow ratio, partial clog | Volumetric flow vs hotend limit |
| Rough, ridged top | Flow ratio | Temperature, top layers |
| Layers splitting | Nozzle temperature | Part cooling, drafts |
| Corner lift | Adhesion and bed temperature | Enclosure, brim |
| Repeating ripples at corners | Acceleration, belt tension | Input shaping |
| Horizontal bands at fixed intervals | Z-axis mechanics | Layer height vs full-step multiple |
| Sudden lateral offset | Belts, pulleys, driver current | Collisions with curled parts |
| Clicking extruder | Nozzle clog | Temperature, retraction speed |
| Failures after 20 to 60 minutes | Heat creep, heatsink fan | Retraction length, enclosure temperature |
| Blobs at layer starts | Pressure advance, seam settings | Retraction |
| Sagging bridges | Cooling | Bridge flow and speed |
| Holes undersize | Horizontal expansion, flow | Hole compensation |

---

### Worked Diagnostic Example

**Scenario:** A PETG part shows stringing, rough walls and occasional popping, with periodic gaps appearing in the top surface. Hotend is set to 245 °C and speed to 120 mm/s using 0.45 mm × 0.2 mm lines.

**Step 1: Compute volumetric demand**

$$Q = 0.45 \times 0.2 \times 120 = 10.8 \text{ mm}^3/\text{s}$$

If the hotend is tested to roughly 8 to 9 mm³/s with PETG at this temperature, the demand exceeds capacity, which would explain top-surface gaps (under-extrusion at high-flow regions).

**Step 2: Evaluate the moisture indicators**

Popping and stringing suggest wet filament. Dry at about 60 to 65 °C for 4 to 6 hours and reprint a small test.

**Step 3: Re-test**

If popping stops but gaps remain, cap the flow in the slicer to the verified maximum, or reduce speed:

$$v_{max} = \frac{Q_{max}}{w \cdot h} = \frac{8.5}{0.45 \times 0.2} \approx 94 \text{ mm/s}$$

**Step 4: Tune stringing**

Run a temperature tower (for example 225 to 250 °C), then a retraction tower. Change only one variable per test.

**Output (Illustrative Result)**

| Parameter | Before | After |
| --- | --- | --- |
| Filament condition | Wet | Dried |
| Nozzle temp | 245 °C | 235 °C |
| Speed | 120 mm/s | 90 mm/s |
| Retraction | 0.8 mm | 1.2 mm |
| Observed | Strings, gaps, popping | Clean surface, minimal strings |

These values are illustrative. Actual optima depend on the hotend, nozzle, material brand and printer.

---

### Maintenance Practices That Prevent Failures

- Clean the build surface regularly, and replace worn or damaged sheets.
- Inspect and clean the extruder drive gear and filament path periodically.
- Check belt tension, fasteners and lubrication on a schedule appropriate to printer type.
- Replace nozzles proactively, particularly after abrasive materials.
- Re-run PID tuning after changing hotend components or fans.
- Log changes and results to build a printer-specific troubleshooting history.

---

### Safety

- **Thermal runaway protection** must stay enabled in firmware. Repeated heater faults indicate a hardware problem (loose thermistor, damaged wiring, failing heater cartridge) that must be repaired.
- Inspect heater and thermistor wiring and connectors for heat damage, as these are a recognized fire risk.
- Hot nozzles and beds cause burns. Avoid hot-tightening without proper tools and care.
- Heated ABS, ASA, nylon and some other polymers emit fumes. Provide ventilation and consider filtration for enclosures.
- Never leave printers unattended without appropriate safeguards such as smoke detection and a tested firmware protection configuration.

---

### Conclusion

**Conclusion**

Effective troubleshooting depends on a structured process: classify the failure by timing and pattern, verify the mechanical, thermal and material baseline, then adjust one parameter at a time using small calibration prints. Most extrusion defects reduce to a mismatch between demanded and delivered volume (flow), uneven heat management (temperature and cooling), or motion-system dynamics (acceleration and resonance). Recording each change and its result makes later failures faster to diagnose.

**Related Topics**

- Pressure advance and linear advance tuning
- Input shaping and resonance compensation
- Hotend design, heat break types and thermal management
- Filament drying, storage and humidity control
- Build surface selection and adhesion chemistry
- Retraction and coasting strategies
- Slicer parameter tuning for walls, infill and seams
- Enclosure and chamber temperature control
- Abrasive and filled filament handling
- Failure detection with cameras and sensors
- Print farm maintenance and quality control