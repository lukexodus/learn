## Temperature, Flow and Retraction Calibration


Calibrating temperature, flow and retraction tunes the three variables that govern melt quality, extrusion volume and ooze control in Fused Filament Fabrication (FFF) / Fused Deposition Modeling (FDM). Together they determine whether a print has strong layer bonds, accurate dimensions, clean surfaces and no stringing. They interact, so they are calibrated in a specific order, with each result recorded per printer, nozzle and filament.

**Key Points**

- Calibrate per combination of printer, nozzle, material and (ideally) filament brand and colour. Pigments, additives and moisture shift the optimum.
- Fix the mechanical baseline first: dry filament, correct extruder step calibration, tuned heater PID, a clean unworn nozzle.
- Change one variable at a time and record every result.
- Suggested order: extruder steps, heater PID, temperature, maximum volumetric flow, pressure advance, flow ratio, retraction. Practitioners differ on the order of flow ratio and pressure advance, and iterating once is common.
- Treat all numeric ranges here as typical starting points. Real optima depend on hardware (hotend design, heater power, extruder type, tube length) and vary between filament batches.

### Foundations

#### Extrusion Mathematics

Slicers convert toolpaths into extruder (E) distances. The filament cross-section area for diameter $d_f$ is:

$$A_f = \frac{\pi d_f^2}{4}$$

For 1.75 mm filament, $A_f \approx 2.405\ \text{mm}^2$. For 2.85 mm filament it is about $6.38\ \text{mm}^2$.

Volumetric flow through the hotend is filament feed speed times filament area:

$$Q = A_f \, v_f$$

Slicers commonly approximate the deposited road (extrusion line) as a rectangle with rounded ends. For line width $w$ and layer height $h$:

$$A_r = h\,(w-h) + \frac{\pi h^2}{4}$$

The E distance for a move of length $L$ with flow ratio $k$ (the "extrusion multiplier") is:

$$\Delta E = k\,\frac{A_r L}{A_f}$$

The print speed implied by a flow limit $Q_{max}$ is:

$$v_{max} = \frac{Q_{max}}{A_r}$$

**Example**

For $w = 0.45$ mm, $h = 0.2$ mm, $d_f = 1.75$ mm and $k = 1.0$:

- $A_r = 0.2(0.25) + \pi(0.2)^2/4 \approx 0.0814\ \text{mm}^2$
- A 10 mm move requires $\Delta E = 0.0814 \times 10 / 2.405 \approx 0.338$ mm of filament.
- At 60 mm/s, $Q = 0.0814 \times 60 \approx 4.9\ \text{mm}^3/\text{s}$.

#### Why Temperature, Flow and Retraction Are Coupled

- Melt viscosity falls as temperature rises. A hotter melt flows more easily and bonds layers better, but oozes more, which affects retraction.
- Nozzle pressure scales with viscosity, flow and the inverse fourth power of the nozzle radius. For a Newtonian fluid in a straight channel of length $L$ and radius $R$ (Hagen–Poiseuille):

$$\Delta P = \frac{8\,\mu\,L\,Q}{\pi R^4}$$

Real polymer melts are shear-thinning, so this is a scaling guide rather than a predictive model. It still explains why small nozzles, high flow and cooler (more viscous) melts increase pressure, under-extrusion risk and pressure-related defects after travel moves.

- Heating filament from room temperature to printing temperature needs a minimum power of roughly $P \approx \rho\,Q\,c_p\,\Delta T$. For PLA at about $12\ \text{mm}^3/\text{s}$ this is an order-of-magnitude figure of a few watts (using $\rho \approx 1.24\ \text{g/cm}^3$ and $c_p \approx 1.8\ \text{J/(g·K)}$, both approximate). Real hotend flow limits are set mainly by heat transfer through the melt zone and by losses, not by heater wattage alone.

#### Pressure Advance Refresher

Pressure advance (Klipper) or Linear Advance (Marlin) is a firmware feature that adds extra extruder motion proportional to extrusion velocity changes, compensating for the delay between extruder motion and nozzle flow. It affects corner bulging, line-end gaps and the apparent flow ratio, so it interacts with the calibrations below.

### Pre-Calibration Checklist

| Item | Check | Why it matters |
| --- | --- | --- |
| Filament moisture | Dry per material; listen for popping, look for bubbles and surface haze | Moisture mimics too-high temperature and causes stringing, which corrupts every test |
| Filament diameter | Measure at 5–10 points along the spool and use the average in the slicer | Diameter error of 0.03 mm in 1.75 mm filament changes area by about 3.5% |
| Nozzle condition | Clean, undamaged, not worn (especially after abrasive filaments), not partially clogged | Partial clogs look like low flow or wrong temperature |
| Extruder hardware | No loose gear or grub screw; tension appropriate; no filament grinding | Slippage invalidates flow results |
| Hotend assembly | Nozzle tightened hot; heatbreak and heat sink cooling functional | Leaks and heat creep imitate flow problems |
| Belts and frame | Reasonable tension, no loose eccentrics | Dimensional errors are confused with flow errors |
| First layer and bed | Level, clean, proper Z offset | A bad first layer ruins towers and cubes |
| Slicer sanity | Correct filament diameter, nozzle diameter, no leftover flow overrides (`M221`, speed overrides) in start G-code | Stray overrides silently skew results |

Typical drying parameters (approximate; follow the manufacturer's guidance):

| Material | Typical drying temperature | Typical time |
| --- | --- | --- |
| PLA | 45–50 °C | 4–6 h |
| PETG | 60–65 °C | 4–6 h |
| ABS / ASA | 70–80 °C | 4 h |
| Nylon (PA) | 70–80 °C | 8–12 h |
| TPU | 50–55 °C | 4–6 h |

### Calibration Workflow

```mermaid
flowchart TD
    A["Dry filament and verify hardware"] --> B["Calibrate extruder E-steps or rotation distance"]
    B --> C["PID tune hotend and bed"]
    C --> D["Temperature tower at intended fan and speed"]
    D --> E["Maximum volumetric flow test"]
    E --> F["Pressure advance calibration"]
    F --> G["Flow ratio calibration"]
    G --> H["Retraction tuning"]
    H --> I["Validation prints"]
    I --> J{"Defects remain?"}
    J -- "Yes" --> K["Revisit the stage matching the defect"]
    K --> D
    J -- "No" --> L["Save profile and log values"]
```

### Extruder Step Calibration

This establishes that the commanded filament length equals the actual length fed. Every later flow measurement assumes this is correct.

#### Procedure

1. Heat the hotend to the printing temperature of the filament so the extruder pushes through molten plastic.
2. Mark the filament 120 mm above the extruder entry point (a fine marker or tape flag).
3. Command a 100 mm extrusion at a slow feed rate.
4. Measure the distance from the extruder entry to the mark. The extruded length is $120 - \text{remaining}$.
5. Compute and apply the correction.

**Marlin** (steps per mm):

$$\text{steps}_{new} = \text{steps}_{old} \times \frac{\text{requested}}{\text{actual}}$$

```gcode
M503            ; report settings, note current M92 E value
M83             ; relative extrusion
G1 E100 F100    ; extrude 100 mm at 100 mm/min
M92 E97.89      ; apply new value
M500            ; save to EEPROM
```

**Klipper** (rotation distance):

$$\text{rotation\_distance}_{new} = \text{rotation\_distance}_{old} \times \frac{\text{actual}}{\text{requested}}$$

```ini
[extruder]
rotation_distance: 22.4   ; update with calculated value, then restart
```

**Example**

Old steps = 93.0, requested = 100 mm, remaining distance to mark = 25 mm, so actual = 95 mm. New steps = $93.0 \times 100 / 95 \approx 97.89$.

**Notes**

- Direct drive extruders with gear reduction can be calibrated the same way. The calibration is independent of nozzle size.
- Repeat the test to confirm the error is under about 1%.
- If results vary run to run, suspect slippage, a worn drive gear or insufficient tension rather than a configuration value.

### Heater PID Tuning

Temperature oscillation of several degrees produces periodic surface banding and inconsistent bonding. Tune PID at the temperature you actually print at, with the part cooling fan at its typical printing speed.

```gcode
; Marlin
M106 S128                ; fan to ~50%
M303 E0 S210 C8 U1       ; autotune hotend at 210 C, 8 cycles, use result
M303 E-1 S60 C8 U1       ; autotune bed at 60 C
M500
```

```gcode
; Klipper
PID_CALIBRATE HEATER=extruder TARGET=210
PID_CALIBRATE HEATER=heater_bed TARGET=60
SAVE_CONFIG
```

Verify displayed temperature accuracy with a calibrated thermocouple where possible. Thermistor tables and sensor placement can differ from true melt temperature by several degrees, and slicer-reported temperatures are only as accurate as the sensor.

### Temperature Calibration

#### Effects of Temperature

| Too low | Too high |
| --- | --- |
| Weak layer adhesion, brittle parts | Stringing and oozing |
| Under-extrusion, extruder clicking at speed | Drooping overhangs, poor bridging |
| Rough, matte, ridged surfaces | Degraded filament, discolouration, odour |
| Poor first-layer bonding | Excess gloss, dimensional bulging, heat creep clogs |

Typical nozzle and bed ranges (approximate; follow the filament label first):

| Material | Nozzle (°C) | Bed (°C) | Notes |
| --- | --- | --- | --- |
| PLA | 190–225 | 50–65 | Low-temperature, high-speed formulations differ |
| PETG | 225–250 | 70–85 | Prone to stringing, hygroscopic |
| ABS | 230–260 | 90–110 | Enclosure recommended |
| ASA | 235–260 | 90–110 | Enclosure recommended |
| TPU | 210–235 | 30–60 | Slow, direct drive preferred |
| Nylon (PA) | 240–275 | 70–90 | Very hygroscopic |
| PC | 260–310 | 90–120 | Needs high-temperature hotend and enclosure |

#### Temperature Tower Method

A temperature tower is a stacked, multi-block model where the nozzle temperature drops at each block. Each block has features that stress different properties: overhangs, bridges, small posts that reveal stringing, and sharp edges that reveal detail.

1. Choose the starting temperature at the top of the manufacturer's range and set a step of 5 °C. Use 10 °C steps for a first coarse sweep.
2. Print at the speed, fan and layer height you intend to use in production. Temperature optimum depends on volumetric flow, because faster printing needs a hotter melt.
3. Generate the tower using one of:
   - A slicer's built-in calibration menu (for example OrcaSlicer's Calibration menu includes a Temperature test).
   - A community-modelled tower with the slicer's "change temperature at height" feature or a post-processing script (for example Cura's Tweak at Z).
   - The G-code post-processing script below.
4. Inspect each block for surface finish, overhang droop, bridge sagging and stringing. Perform a snap test or bend test on block segments to compare layer adhesion.
5. Pick the block that best balances adhesion and appearance, not the one with the best single attribute. Often this is 5 °C above the cleanest-looking block when strength matters.

#### Temperature Tower Post-Processing Script

This minimal Python script inserts a parameterised command at layer-change heights. It also works for retraction sweeps (see the retraction section). It assumes the slicer emits `;Z:<height>` markers (PrusaSlicer-family and OrcaSlicer-family slicers do). Inspect your slicer's output first, because markers differ.

```python
#!/usr/bin/env python3
"""Insert a templated G-code command at layer changes for stepped calibration towers."""
import argparse
import re

Z_MARKER = re.compile(r"^;Z:([0-9]+(?:\.[0-9]+)?)")


def apply_steps(src, dst, template, start, step, block_height, base_height):
    current_block = -1
    with open(src, "r", encoding="utf-8") as fin, open(dst, "w", encoding="utf-8") as fout:
        for line in fin:
            fout.write(line)
            match = Z_MARKER.match(line)
            if not match:
                continue
            z = float(match.group(1))
            if z <= base_height:
                continue
            block = int((z - base_height) // block_height)
            if block != current_block:
                current_block = block
                value = round(start + block * step, 4)
                command = template.format(value=f"{value:g}")
                fout.write(f"{command} ; calibration block {block}\n")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("src")
    parser.add_argument("dst")
    parser.add_argument("--template", required=True, help='e.g. "M104 S{value}"')
    parser.add_argument("--start", type=float, required=True)
    parser.add_argument("--step", type=float, required=True)
    parser.add_argument("--block-height", type=float, default=10.0)
    parser.add_argument("--base-height", type=float, default=1.0)
    args = parser.parse_args()
    apply_steps(args.src, args.dst, args.template, args.start, args.step,
                args.block_height, args.base_height)
```

Usage for a PETG tower stepping down from 245 °C by 5 °C per 10 mm block:

```bash
python3 steps.py tower.gcode tower_temp.gcode --template "M104 S{value}" --start 245 --step -5 --block-height 10 --base-height 1
```

**Output**

```gcode
;LAYER_CHANGE
;Z:1.2
M104 S245 ; calibration block 0
...
;LAYER_CHANGE
;Z:11.2
M104 S240 ; calibration block 1
```

The script uses `M104` (set without waiting) so printing is not paused. The nozzle needs a few seconds to settle after each change, so results near block boundaries are slightly blended. Verify the output file before printing, because it is a minimal sketch.

#### Interpreting Results

| Observation | Likely interpretation | Action |
| --- | --- | --- |
| Overhangs droop, bridges sag, strings everywhere in top blocks | Excess temperature | Choose a lower block, or improve cooling |
| Layers separate when flexed in bottom blocks | Insufficient temperature | Choose a hotter block |
| Gloss varies strongly between blocks | Material-dependent melt behaviour | Choose a middle block for stability |
| Bubbling, popping, rough surface at all blocks | Wet filament | Dry and repeat |
| Extruder clicks at all temperatures | Flow or hardware limit, not temperature | Check max volumetric flow and nozzle clog |

#### Supplementary Temperature Tests

- **Layer adhesion bars:** Print thin vertical bars (for example 20 × 5 mm cross-section, laid on end) at several temperatures and break them. Compare breaking force by feel or with a fixture.
- **Stringing test:** Print two thin pillars separated by a travel gap at several temperatures with fixed retraction. The temperature where strings disappear while layers still bond is the window.
- **Bridging and overhang test:** Print bridges of increasing length and overhangs at 30°–70° at several temperatures.
- **Bed temperature:** Adjust in 5 °C steps until first-layer adhesion is reliable without elephant foot or warping. Brim or enclosure may be needed for high-shrinkage materials.
- **Speed coupling:** Re-test temperature when changing nozzle size, layer height or speed substantially. High-flow profiles often need 10–20 °C more than slow profiles for the same filament (typical, not guaranteed).

### Flow Calibration

"Flow" covers two separate questions:

1. **Maximum volumetric flow:** what the hotend can melt without under-extruding.
2. **Flow ratio (extrusion multiplier):** what scaling factor makes the extruded line width match the slicer's model.

#### Maximum Volumetric Flow

When the commanded volumetric flow exceeds what the hotend can melt, the filament cannot be heated enough, extrusion lags, and defects appear: extruder skipping or clicking, thinning lines, rough surfaces and weak parts.

Typical figures (heavily hardware-dependent; treat as orientation only):

| Hotend class | Approximate PLA limit |
| --- | --- |
| Standard 0.4 mm brass nozzle, short melt zone | about 8–15 mm³/s |
| Longer melt zone or high-flow hotend | about 15–30 mm³/s |
| Very high-flow designs and large nozzles | above 30 mm³/s |

##### Manual Extrusion Test

1. Heat to printing temperature and extrude filament in the air (a free-flowing test, so back-pressure is lower than printing).
2. Increase feed rate in steps while watching the strand and listening to the extruder.
3. Note the speed where the strand becomes wavy or thin, or the extruder clicks.
4. Convert to volumetric flow.

**Example**

Clicking begins at 6.5 mm/s filament feed with 1.75 mm filament: $Q = 6.5 \times 2.405 \approx 15.6\ \text{mm}^3/\text{s}$. Apply a safety margin of 10–20% in practice, giving about $12.5\ \text{mm}^3/\text{s}$.

##### Printed Test

Print a tower or a series of single-wall lines with progressively increasing speed or volumetric flow (OrcaSlicer's Calibration menu has a Max volumetric speed test). Find the point where surface quality collapses, then compute:

$$Q = A_r\, v$$

Set the filament profile's "Max volumetric speed" at roughly 80–90% of the failing value. The slicer then slows moves automatically whenever requested flow would exceed it. A value of 0 usually means "unlimited" and gives no protection.

**Example**

Layer height 0.2 mm, width 0.42 mm: $A_r = 0.2(0.22) + \pi(0.2)^2/4 \approx 0.0754\ \text{mm}^2$. Surface quality fails at 14 mm³/s. The setting is 12 mm³/s, so the maximum speed is $12 / 0.0754 \approx 159$ mm/s for that layer height and width.

Notes:

- Larger nozzles and thicker layers raise the road area $A_r$, so they raise volumetric flow at the same speed. Wide lines and tall layers hit the limit sooner.
- Hotter melt allows a higher limit, with the usual stringing and cooling penalties.
- Different filaments and colours have different limits, so record per profile.

#### Flow Ratio (Extrusion Multiplier)

Flow ratio calibration corrects residual systematic error in actual deposited volume: filament diameter variation, slicer model approximations, melt compressibility and material shrinkage or swell.

##### Over- and Under-Extrusion Signatures

| Over-extrusion | Under-extrusion |
| --- | --- |
| Bulging corners, ridged or rough top surfaces | Gaps between top-layer lines, infill visible through tops |
| Dimensions oversized, tight-fitting parts | Dimensions undersized, loose parts |
| Elephant foot, nozzle dragging through previous layers | Weak walls, thin or broken lines |
| Increased stringing and blobs | Pinholes at line starts and ends |

Over-extrusion and a missing pressure advance setting look similar at corners, so calibrate pressure advance before judging corner quality.

##### Single-Wall Calibration Cube Method

1. Prepare a cube in vase mode or with one perimeter, no top layers, no infill, with extrusion width set to a known value (for example 0.45 mm).
2. Print it at production temperature and speed.
3. Measure wall thickness with calipers at eight or more points around the upper half of the wall. Average them.
4. Compute the corrected flow ratio:

$$k_{new} = k_{old}\cdot\frac{w_{expected}}{w_{measured}}$$

**Example**

Slicer width 0.45 mm, measured average 0.47 mm, current ratio 0.98: $k_{new} = 0.98 \times 0.45/0.47 \approx 0.938$.

Wall thickness does not scale perfectly linearly with flow because the extruded road is squished between layers. Treat this method as an approximation and confirm visually. Measurement noise is typically 0.01–0.02 mm.

##### Top-Surface Pattern Method

Print a set of small plates, each with a different flow modifier, then choose the plate with the smoothest top surface without gaps or ridges. OrcaSlicer's Calibration menu includes a Flow rate test that runs a coarse pass followed by a fine pass (the exact modifier ranges and step sizes vary by version).

The corrected ratio from the selected plate is:

$$k_{new} = k_{current}\cdot\frac{100 + \text{modifier}}{100}$$

For example, selecting the plate with modifier $-4$ gives $k_{new} = k_{current} \times 0.96$. This method judges the surface directly and needs no calipers, but it depends on lighting and the observer's judgement.

##### Weight and Length Cross-Checks

- Extrude a known length and weigh it, or weigh a printed object against the slicer's predicted mass. This verifies the diameter and density assumptions, but not line width.
- Compare outer dimensions of a calibrated test cube; remember that dimensional errors also arise from shrinkage, backlash and belts.

##### Practical Rules

- Keep the flow ratio in the slicer's filament profile, not in firmware overrides, so the setting follows the material.
- Remove stray `M221` flow overrides from start G-code.
- After changing nozzle temperature by more than about 10 °C, recheck the ratio.
- Typical final values are roughly 0.92–1.05 for most materials. A value far outside this range suggests an upstream problem (extruder steps, filament diameter or moisture).

### Retraction Calibration

Retraction reverses the extruder briefly before a non-printing travel move to relieve nozzle pressure and draw molten plastic slightly back into the hotend, preventing ooze and strings. The extruder then primes forward again before printing resumes.

#### Retraction Cycle

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 280" width="640" height="280" font-family="sans-serif" font-size="12">
<rect width="640" height="280" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Retraction Cycle: Filament Position vs Time (svg_diagram)</text>
<line x1="60" y1="240" x2="600" y2="240" stroke="#444444" stroke-width="1.5" />
<line x1="60" y1="240" x2="60" y2="45" stroke="#444444" stroke-width="1.5" />
<text x="330" y="268" text-anchor="middle" fill="#111111">Time</text>
<text x="20" y="145" transform="rotate(-90 20 145)" text-anchor="middle" fill="#111111">Filament position (E)</text>
<line x1="185" y1="143" x2="405" y2="143" stroke="#999999" stroke-dasharray="4 3" />
<polyline points="60,210 160,143 185,193 380,193 405,143 560,40" fill="none" stroke="#1f77b4" stroke-width="3" />
<line x1="300" y1="143" x2="300" y2="193" stroke="#d62728" stroke-width="2" stroke-dasharray="4 3" />
<text x="310" y="172" fill="#d62728">Retract distance</text>
<text x="85" y="160" fill="#111111">Printing</text>
<text x="120" y="120" fill="#111111">Retract</text>
<text x="250" y="212" fill="#111111">Travel (no extrusion)</text>
<text x="385" y="125" fill="#111111">Unretract (prime)</text>
<text x="470" y="95" fill="#111111">Printing resumes</text>
</svg>

#### Parameters

| Parameter | Role | Typical effect of increasing |
| --- | --- | --- |
| Retraction distance | Length of filament pulled back | Less ooze, but more risk of heat creep, grinding, gaps after restart |
| Retraction speed | Feed rate of the pull-back and prime | Better ooze control up to a limit, then filament grinding or skipping |
| Extra restart length | Additional length primed after retraction | Fixes post-travel gaps (positive) or blobs (negative) |
| Z-hop | Nozzle lifts during travel | Avoids collisions but adds strings, time and Z-scarring |
| Minimum travel before retract | Skips retraction on short moves | Fewer retractions, less wear, but possible ooze on short hops |
| Wipe on retract | Moves nozzle back along printed path while retracting | Reduces blobs and seam artefacts |
| Travel speed and acceleration | Time the nozzle spends oozing | Faster travel reduces stringing |
| Combing / avoid crossing walls | Routes travel over printed areas | Fewer retractions and fewer visible defects |
| Max retraction count / extrusion window | Limits repeated retractions on the same filament section | Protects filament from grinding (mainly Bowden) |

Retraction can be done in the slicer (G1 E moves) or by the firmware (`G10`/`G11`). Enable only one method at a time. If both are active, the retraction doubles.

#### Typical Starting Points

| Setup | Distance | Speed |
| --- | --- | --- |
| Direct drive, rigid filament | 0.4–1.5 mm | 25–45 mm/s |
| Bowden (about 400–700 mm tube) | 3–7 mm | 30–60 mm/s |
| Flexible filament (TPU), direct drive | 0–1 mm | 10–25 mm/s |

These are community-typical starting values, not guarantees. Hotend geometry, tube compliance and material determine the optimum.

#### Retraction Tower / Sweep Procedure

1. Dry the filament and set the temperature from the temperature calibration. High temperature is the most common hidden cause of stringing.
2. Disable z-hop and wipe at first so the effect of distance is clear.
3. Print a stringing-sensitive model: two or more thin towers separated by travel gaps, or a retraction tower where distance increases with height.
4. Sweep distance in small steps at fixed speed. For direct drive try 0 to 2 mm in 0.2 mm steps. For Bowden try 0 to 8 mm in 0.5–1 mm steps.
5. Choose the lowest distance that eliminates strings with no gaps after travel.
6. Sweep speed (for example 20–60 mm/s) at the chosen distance. Choose the speed just before grinding, skipping or weakened line starts.
7. Reintroduce z-hop only if collisions occur, using the smallest height that works (often 0.2–0.4 mm).
8. Tune travel speed, combing and wipe last.

The same post-processing script can drive firmware-retraction sweeps if the slicer is set to use firmware retraction:

```bash
python3 steps.py retract_tower.gcode retract_sweep.gcode --template "SET_RETRACTION RETRACT_LENGTH={value}" --start 0 --step 0.2 --block-height 5 --base-height 0.6
```

For Marlin with `FWRETRACT` enabled, use for example `--template "M207 S{value} F2400"` (retract length in mm, feed rate in mm/min, so F2400 is 40 mm/s).

#### Firmware Retraction Configuration

```ini
# Klipper
[firmware_retraction]
retract_length: 0.8
retract_speed: 35
unretract_extra_length: 0
unretract_speed: 35
```

```gcode
; Klipper runtime adjustment
SET_RETRACTION RETRACT_LENGTH=1.0 RETRACT_SPEED=40
GET_RETRACTION
```

```gcode
; Marlin (requires FWRETRACT enabled at compile time)
M207 S0.8 F2100   ; retract length mm, feedrate mm/min
M208 S0 F2100     ; recover extra length, recover feedrate
```

#### Troubleshooting Retraction

| Symptom | Likely cause | Adjustment |
| --- | --- | --- |
| Fine hairs between features | Temperature too high, wet filament, retraction too small | Lower temperature, dry filament, increase distance in small steps |
| Gaps or under-extruded line starts after travel | Too much retraction, extra restart too low | Reduce distance, add small positive extra restart |
| Blobs at the start or end of lines | Too little retraction, wipe disabled, excess pressure | Add wipe, calibrate pressure advance, adjust restart |
| Filament grinding or flattened section | Too fast, too frequent or too long retraction | Lower speed, increase minimum travel, limit retraction count |
| Clogs after long prints | Heat creep from long, slow retractions | Shorten distance, improve heat sink cooling, raise speed |
| Z-scarring or surface marks from z-hop | Z-hop too tall or on every move | Reduce height, disable except when needed |
| Strings only on certain long travels | Travel path crosses open space | Enable combing or "avoid crossing walls" and shorten paths |

#### Stringing Decision Flow

```mermaid
flowchart TD
    S["Stringing observed"] --> M{"Filament dry?"}
    M -- "No" --> M1["Dry filament"] --> S
    M -- "Yes" --> T{"Temperature at upper end of range?"}
    T -- "Yes" --> T1["Lower temperature in 5 C steps"] --> R2["Re-test"]
    T -- "No" --> R{"Retraction tuned?"}
    R -- "No" --> R1["Tune distance then speed"] --> R2
    R -- "Yes" --> V{"Over-extrusion or no pressure advance?"}
    V -- "Yes" --> V1["Check flow ratio and pressure advance"] --> R2
    V -- "No" --> W["Raise travel speed, enable wipe, shorten travel paths"] --> R2
```

### Interactions and Re-Calibration Triggers

| Change | Re-check |
| --- | --- |
| New filament brand or colour | Temperature, flow ratio, max volumetric flow, retraction |
| Nozzle diameter or material change | Temperature, max volumetric flow, flow ratio, pressure advance, retraction |
| Layer height or line width change | Max volumetric flow limits, flow ratio |
| Raised print speed or acceleration | Temperature, max volumetric flow, pressure advance |
| Temperature change over about 10 °C | Flow ratio, retraction, stringing |
| Hotend rebuild, new heatbreak or tube replacement | Everything from extruder steps onward |
| Humid weeks or opened spool for long time | Moisture check, then temperature and retraction |

### Validation and Records

After calibration, validate with prints that stress different behaviours: a benchmark boat or similar (overhangs, bridging, fine details), a dimensional test cube or tolerance model, a long-travel multi-object plate (stringing), and a functional part such as a snap-fit or threaded assembly.

Record every result so profiles are reproducible:

| Field | Example |
| --- | --- |
| Printer / hotend / nozzle | Printer A, 0.4 mm hardened steel |
| Filament (brand, material, colour, batch) | Brand X PETG, black |
| Drying history | 65 °C for 5 h |
| Nozzle temperature / bed temperature | 235 °C / 75 °C |
| Fan speed | 40% |
| Max volumetric speed | 12 mm³/s |
| Flow ratio | 0.96 |
| Pressure advance | 0.045 |
| Retraction distance / speed | 0.8 mm / 35 mm/s |
| Z-hop, wipe | 0.2 mm, wipe 1.5 mm |
| Test prints and verdict | Clean overhangs, minimal strings |

Save the settings in the slicer's filament profile and printer profile with a descriptive name that includes the material, brand and nozzle size. Date or version the profile so changes can be traced.

### Common Pitfalls

- Calibrating with wet filament, then treating the compensation as permanent.
- Adjusting temperature, flow and retraction in the same print without isolating variables.
- Using flow ratio to hide an extruder steps error, which then breaks other materials and speeds.
- Trusting a single caliper reading instead of averaging many points.
- Forgetting a leftover `M221`, `M220` or pressure advance command in start G-code that overrides the slicer profile.
- Leaving max volumetric speed unset, so the slicer never slows down for thick or wide lines.
- Enabling slicer retraction and firmware retraction together.
- Accepting a "perfect" tower result produced at speeds and fan settings never used in real prints.
- Ignoring nozzle wear: an enlarged orifice changes both flow and pressure behaviour.
- Assuming an optimum for one filament transfers to another of the same polymer type.

**Conclusion**

Temperature, flow and retraction calibration forms a feedback loop rather than a one-time procedure. Establish a trustworthy mechanical baseline (dry filament, calibrated extruder, tuned PID), find the temperature window for the intended speed and cooling, determine the hotend's volumetric limit, correct the flow ratio against measured geometry, and then tune retraction to suppress ooze without starving the nozzle. Log every value, validate with representative prints, and repeat the affected stages whenever material, nozzle, temperature or speed changes materially.

**Related Topics**

- Pressure Advance and Linear Advance calibration
- Input shaping and acceleration tuning
- Cooling, fan and overhang tuning
- Filament drying, storage and moisture management
- Nozzle materials, wear and diameter selection
- First layer, bed adhesion and Z-offset tuning
- Dimensional accuracy, shrinkage and tolerance calibration
- High-flow hotends and heat creep management
- Slicer profile management and calibration logging