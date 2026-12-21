## Surface Defects Including Stringing, Ringing, Z Banding and Elephant Foot


Surface defects in Fused Filament Fabrication (FFF) / Fused Deposition Modeling (FDM) are repeatable artifacts that leave a recognizable pattern on the part. Each pattern points to a different physical cause, so diagnosis starts with where the defect appears and what its geometry does when speed, height or position change. This reference covers four named defects (stringing, ringing, Z banding and elephant foot) plus the related defects that are most often confused with them.

**Key Points**

- Stringing is an ooze problem: melt leaks from the nozzle during travel moves. Dry filament, temperature and retraction are the main levers.
- Ringing is a vibration problem: the toolhead or bed oscillates after direction changes. Its ripple spacing grows with print speed, and its amplitude grows with acceleration.
- Z banding is a vertical-periodicity problem: stripes repeat at fixed heights, tied to the lead screw, layer-height quantization, temperature cycling or extrusion variation.
- Elephant foot is a first-layer problem: the lowest layers bulge outward from squish, bed heat and the weight of the part above.
- Identify the defect by its geometry first (location, periodicity, dependence on speed), then fix mechanics, then extrusion, then settings. Changing several variables at once hides the cause.
- All numeric ranges are typical starting points. Real optima depend on printer, hotend, firmware version, material and environment.

### Defect Overview

| Defect | Appearance | Where it appears | Typical causes | First check |
| --- | --- | --- | --- | --- |
| Stringing | Thin hairs or webs between separate features | Across travel gaps, at any height | Ooze from wet filament, high temperature, weak retraction, long slow travels | Dry the filament, then lower temperature |
| Ringing (ghosting) | Echo ripples after sharp corners, holes or lettering | On XY walls near features | Frame and toolhead resonance, high acceleration, loose belts | Reduce acceleration, check belt tension |
| Z banding | Regular horizontal stripes or periodic wobble | Evenly spaced along the Z height | Lead screw eccentricity, binding, layer-height steps, temperature or extrusion cycling | Measure the stripe period |
| Elephant foot | Bulge at the base of vertical walls | First 1 to 3 layers only | Low Z offset, hot bed, over-extruded first layer | Raise Z offset, reduce bed temperature |
| Blobs and zits | Small bumps at line starts and ends | Often along the seam | Pressure imbalance at start/stop, no pressure advance | Calibrate pressure advance, adjust seam |
| Under-extrusion | Gaps between lines, weak walls | Anywhere | Clog, low flow, low temperature, flow limit | Check flow calibration and temperature |
| Pillowing | Sagging, bumpy top surface | Top layers over sparse infill | Too few top layers, weak cooling | Increase top layers and cooling |
| Layer shifting | Abrupt lateral jump between layers | One height onward | Skipped steps, collision, loose pulley | Check motors, belts, collisions |

### Triage by Pattern

```mermaid
flowchart TD
    S["Observe the defect"] --> Q1{"Only in the first 1 to 3 layers?"}
    Q1 -- "Yes" --> EF["Elephant foot: squish and bed heat"]
    Q1 -- "No" --> Q2{"Regular stripes at fixed height spacing?"}
    Q2 -- "Yes" --> ZB["Z banding: measure the period"]
    Q2 -- "No" --> Q3{"Echoes after corners, ripple spacing changes with speed?"}
    Q3 -- "Yes" --> RG["Ringing: vibration and acceleration"]
    Q3 -- "No" --> Q4{"Hairs between separate features?"}
    Q4 -- "Yes" --> ST["Stringing: ooze and retraction"]
    Q4 -- "No" --> OT["Check related defects: blobs, under-extrusion, pillowing"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" font-family="sans-serif" font-size="12">
<rect width="720" height="340" fill="#ffffff" />
<text x="360" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Where Each Defect Appears on a Test Part, Side View (svg_diagram)</text>
<line x1="60" y1="280" x2="680" y2="280" stroke="#444444" stroke-width="2" />
<rect x="110" y="80" width="60" height="200" fill="#bdd7e7" stroke="#1f4e79" stroke-width="1.5" />
<rect x="110" y="104" width="60" height="7" fill="#6baed6" />
<rect x="110" y="134" width="60" height="7" fill="#6baed6" />
<rect x="110" y="164" width="60" height="7" fill="#6baed6" />
<rect x="110" y="194" width="60" height="7" fill="#6baed6" />
<path d="M110,252 Q101,262 99,280 L110,280 Z" fill="#fdae6b" stroke="#e6550d" stroke-width="1.5" />
<path d="M170,252 Q179,262 181,280 L170,280 Z" fill="#fdae6b" stroke="#e6550d" stroke-width="1.5" />
<rect x="330" y="80" width="60" height="200" fill="#bdd7e7" stroke="#1f4e79" stroke-width="1.5" />
<path d="M170,120 Q250,136 330,120" fill="none" stroke="#756bb1" stroke-width="1.2" />
<path d="M170,150 Q250,166 330,150" fill="none" stroke="#756bb1" stroke-width="1.2" />
<path d="M170,180 Q250,196 330,180" fill="none" stroke="#756bb1" stroke-width="1.2" />
<rect x="480" y="150" width="150" height="130" fill="#bdd7e7" stroke="#1f4e79" stroke-width="1.5" />
<rect x="480" y="186" width="14" height="44" fill="#08519c" />
<line x1="502" y1="186" x2="502" y2="230" stroke="#08519c" stroke-width="2" opacity="0.7" />
<line x1="513" y1="186" x2="513" y2="230" stroke="#08519c" stroke-width="2" opacity="0.5" />
<line x1="524" y1="186" x2="524" y2="230" stroke="#08519c" stroke-width="2" opacity="0.35" />
<line x1="535" y1="186" x2="535" y2="230" stroke="#08519c" stroke-width="2" opacity="0.2" />
<line x1="60" y1="134" x2="100" y2="134" stroke="#111111" stroke-width="1" />
<line x1="60" y1="164" x2="100" y2="164" stroke="#111111" stroke-width="1" />
<line x1="68" y1="134" x2="68" y2="164" stroke="#111111" stroke-width="1" />
<text x="14" y="154" fill="#111111">period p</text>
<text x="140" y="68" text-anchor="middle" fill="#111111">Z banding</text>
<text x="250" y="100" text-anchor="middle" fill="#111111">Stringing across travel gap</text>
<text x="140" y="304" text-anchor="middle" fill="#111111">Elephant foot at base</text>
<text x="555" y="138" text-anchor="middle" fill="#111111">Ringing echoes after a sharp feature</text>
<text x="360" y="326" text-anchor="middle" fill="#111111">Schematic only: sizes are exaggerated</text>
</svg>

### Stringing

#### Mechanism

Between printed features the nozzle travels without extruding, but the melt inside is still under residual pressure from compressed filament and elastic melt, and low-viscosity melt can drain under gravity. The leak draws a thin strand that is stretched into a hair as the nozzle moves away and then cools.

For a Newtonian fluid in a bore of radius $R$ and length $L$ under pressure difference $\Delta P$, viscosity $\mu$, the leak flow rate is:

$$Q = \frac{\pi R^4 \Delta P}{8\,\mu\,L}$$

Real polymer melts are shear-thinning and viscoelastic, and the pressure decays as the melt relaxes, so this overestimates the leak. It still shows the dependences: leak rises with the fourth power of the bore radius and falls sharply as viscosity rises (that is, as temperature falls).

The total leaked volume over a travel move of duration $t$ is approximately $V \approx Q\,t$. A retraction of length $d_r$ on filament of cross-section $A_f = \pi d_f^2/4$ pulls back a volume $A_f d_r$.

#### Contributing Factors

| Factor | Effect on stringing | Notes |
| --- | --- | --- |
| Moisture in the filament | Steam bubbles, low melt strength, pops and hairs | The most common hidden cause; dry before tuning |
| Nozzle temperature too high | Lower viscosity, more ooze | Also causes sag and surface gloss |
| Retraction too small or too slow | Residual pressure persists | Too large causes gaps and grinding |
| Long travels over open space | More time to ooze | Plan paths to stay over printed areas |
| Slow or low-acceleration travel | More ooze time per move | Faster travel reduces strings |
| Over-extrusion | Extra pressure and excess melt | Calibrate flow |
| Partial clog or worn nozzle | Irregular pressure | Clean or replace nozzle |
| Material | PETG and TPU string readily; ABS less so | Grade and moisture dominate |
| Hotend design and tube length | Bowden tubes add compliance (filament springiness) | Needs larger retraction than direct drive |

#### Retraction Refresher

Retraction pulls the filament backward by a short distance just before a travel move to lower nozzle pressure and draw the melt slightly back into the hotend, then pushes it forward again before printing resumes. Its key parameters are distance, speed, extra restart length, wipe, z-hop (lifting the nozzle during travel) and the minimum travel length that triggers retraction.

Typical starting points (community-typical, not guarantees):

| Setup | Distance (mm) | Speed (mm/s) |
| --- | --- | --- |
| Direct drive | 0.4–1.5 | 25–45 |
| Bowden (about 400–700 mm tube) | 3–7 | 30–60 |
| Flexible filament, direct drive | 0–1 | 10–25 |

Use either slicer retraction or firmware retraction (`G10`/`G11`), not both, otherwise the retraction doubles.

#### Tuning Procedure

1. Dry the filament and confirm the printing temperature from a temperature calibration.
2. Disable z-hop and wipe so the effect of distance is isolated.
3. Print a stringing-sensitive model (two thin towers separated by a travel gap, repeated).
4. Sweep retraction distance in small steps at a fixed speed. Choose the smallest distance that removes strings with no gaps after travel.
5. Sweep speed at the chosen distance. Choose the speed just below the point where filament grinding or skipping appears.
6. Lower temperature in 5 °C steps if strings remain, checking layer adhesion.
7. Raise travel speed and acceleration, enable wipe, and use combing / "avoid crossing walls" to shorten open-air travel.
8. Reintroduce z-hop only where collisions occur, with the smallest working height.

```gcode
; Klipper firmware retraction (when the slicer is set to use firmware retraction)
SET_RETRACTION RETRACT_LENGTH=0.8 RETRACT_SPEED=35 UNRETRACT_EXTRA_LENGTH=0 UNRETRACT_SPEED=35
GET_RETRACTION
```

```gcode
; Marlin firmware retraction (requires FWRETRACT)
M207 S0.8 F2100   ; retract length mm, feedrate mm/min
M208 S0 F2100     ; recover extra length, recover feedrate
```

#### Stringing Settings Summary

| Setting | Direction to reduce strings | Trade-off |
| --- | --- | --- |
| Filament dryness | Dry | Equipment and time |
| Nozzle temperature | Lower in 5 °C steps | Weaker layer bonds, under-extrusion at speed |
| Retraction distance | Increase gradually | Gaps, clogs from heat creep, grinding |
| Retraction speed | Increase to just below grinding | Noise, skipping |
| Wipe on retract | Enable | Slight seam artifacts |
| Travel speed / acceleration | Increase | Vibration, ringing |
| Combing / avoid crossing walls | Enable | Longer paths, possible surface marks |
| Minimum travel before retract | Lower | More retractions, filament wear |
| Part cooling | Increase for PLA and PETG | Weaker bonds on structural parts |
| Pressure advance | Calibrate | Needs tuning per filament |

**Example**

The script below includes a small stringing estimate with placeholder values (bore 0.4 mm, land length 1 mm, residual pressure 0.5 MPa, viscosity 500 Pa·s, 0.2 s travel). The full script appears in the section on diagnostic calculations. Output for the ooze command:

```plaintext
Leak flow Q = 0.628 mm^3/s (Hagen-Poiseuille, Newtonian, constant pressure)
Over 0.2 s: 0.126 mm^3 -> about 16.0 mm of 0.1 mm hair
Retraction of 0.8 mm pulls back 1.92 mm^3 of 1.75 mm filament
```

[Inference] Even a small residual pressure can leak enough melt in a short travel to form a visible hair, and a sub-millimeter retraction displaces many times that volume. The placeholder inputs mean these numbers show relative scale, not a prediction for a real hotend.

### Ringing

#### Mechanism

Ringing (also called ghosting or echoing) appears as faint repeated ripples after a sharp corner, hole edge, text or any abrupt direction change. When the toolhead or bed is decelerated and re-accelerated suddenly, the structure behaves like a lightly damped spring-mass system and oscillates at its resonant frequency $f$ for several cycles. The nozzle trajectory carries that oscillation onto the wall.

Because the vibration frequency is fixed by the machine, the spacing of the ripples on the part depends on speed. A ripple pattern spanning $N$ ripples over a distance $D$ at print speed $v$ gives:

$$f = \frac{v\,N}{D}$$

and the spacing between ripples is $\lambda = v/f$.

Two consequences help diagnosis:

- If the ripple spacing scales with print speed, the cause is vibration at a fixed frequency (ringing).
- If the ripple amplitude grows with acceleration, the excitation is the acceleration change at the feature [Inference: amplitude is generally observed to increase with acceleration].

If the pattern does not change with speed or acceleration, look for another cause, such as belt tooth pattern, a bent shaft or a periodic extrusion issue.

#### Contributing Factors

| Factor | Effect | Remedy |
| --- | --- | --- |
| High acceleration and jerk / junction deviation | Larger excitation | Lower the limits, especially for outer walls |
| Loose or uneven belts | Lower stiffness, lower frequency | Tension per manufacturer guidance, replace worn belts |
| Heavy toolhead or heavy moving bed | Lower resonant frequency | Reduce moving mass |
| Frame flex, loose fasteners, wobbly table | Additional modes | Tighten, brace, place printer on a stable base |
| Stepper or driver settings | Excitation and damping differences | Check current and microstepping |
| Fan or cooling-duct resonance | Additional vibration source | Check mounting |
| Bed-moving (bedslinger) designs | Y-axis mass is large | Accept lower Y acceleration or use input shaping |

#### Measuring the Resonance

Input shaping is a firmware technique that shapes the command signal so the induced vibration cancels itself. It needs the resonant frequency of each axis. Two ways to find it:

1. **Accelerometer-based measurement.** With a supported accelerometer mounted on the toolhead and bed, firmware such as Klipper can sweep each axis and recommend a shaper type and frequency:

```ini
# Klipper printer.cfg (accelerometer wiring and [adxl345] section omitted)
[resonance_tester]
accel_chip: adxl345
probe_points: 100, 100, 20
```

```gcode
SHAPER_CALIBRATE
SAVE_CONFIG
```

2. **Ringing tower (manual).** Print a ringing test model while increasing acceleration with height, measure the ripple spacing, and compute $f$ from the formula above. A Klipper-style sequence turns off compensation, then ramps acceleration:

```gcode
SET_VELOCITY_LIMIT ACCEL_TO_DECEL=7000
SET_PRESSURE_ADVANCE ADVANCE=0
SET_INPUT_SHAPER SHAPER_FREQ_X=0 SHAPER_FREQ_Y=0
TUNING_TOWER COMMAND=SET_VELOCITY_LIMIT PARAMETER=ACCEL START=1500 STEP_DELTA=500 STEP_HEIGHT=5
```

Check the firmware documentation for the current command names and recommended test models.

**Example**

Six ripples span 12 mm on a wall printed at 100 mm/s, so $f = 100\times6/12 = 50$ Hz, with a ripple spacing of 2.00 mm. The same wall printed at 200 mm/s should show a spacing near 4 mm if the cause is a fixed-frequency vibration.

Apply the result:

```ini
# Klipper printer.cfg (placeholder frequencies)
[input_shaper]
shaper_freq_x: 50
shaper_type_x: mzv
shaper_freq_y: 40
shaper_type_y: mzv
```

```gcode
; Marlin (requires input shaping support compiled in; verify syntax for your version)
M593 X F50 D0.15
M593 Y F40 D0.15
M500
```

Different shaper types trade vibration suppression against smoothing of corners and loss of sharpness: simpler shapers smooth less but tolerate less error in the frequency estimate, while more elaborate ones suppress more but round corners and may limit acceleration. Choose from the calibration output rather than by default [Unverified: the specific trade-offs and recommended acceleration limits depend on firmware version].

#### Reducing Ringing in the Slicer

- Use separate, lower acceleration and speed for outer walls than for infill (many slicers allow per-feature acceleration).
- Slow the outer wall slightly for cosmetic parts.
- Avoid very small corner radii at high speed.
- Enable a corner-speed or square-corner-velocity limit appropriate to the firmware.

### Z Banding

#### Mechanism

Z banding is a pattern of horizontal stripes repeating at regular heights. There are several independent causes, and the key to identifying them is the stripe period.

| Period | Likely cause | Evidence |
| --- | --- | --- |
| Equal to the screw lead (for example 8 mm for a T8x8 screw) | Bent or eccentric lead screw, misaligned rod, wobble in the Z nut | Lateral displacement of layers in a zig-zag as the screw turns |
| Small fixed fraction of the lead | Uneven thread, coupler error | Fine regular bands |
| Every layer or few layers, irregular | Layer height not matching Z full steps, firmware rounding | Visible step texture that varies with layer height |
| Irregular, correlates with fan or heater cycling | Temperature oscillation (poor PID, fan duty cycling, drafts) | Bands change with cooling or temperature |
| Not periodic in Z, tied to filament consumed | Extrusion variation (extruder gear eccentricity, filament diameter variation, slipping) | Bands in a vase-mode print repeat with the filament length per extruder revolution |
| At layer-time-dependent heights in tapered parts | Slicer slowdown and cooling changes with cross-section | Bands where the geometry changes cross-section |

Z axis resolution follows from the lead screw lead $P$, motor steps per revolution $N$ and microstepping factor $m$:

$$\Delta z_{full} = \frac{P}{N}, \qquad \Delta z_{micro} = \frac{P}{N\,m}$$

The Z steps-per-mm value is $N m / P$. For example, an 8 mm lead screw with a 200-step motor at 16 microsteps gives 400 steps/mm.

Layer heights that are whole numbers of full steps place the nozzle at positions where the motor holds with the highest torque and accuracy:

$$h = k\,\Delta z_{full}, \quad k\in\mathbb{N}$$

Practitioners often follow this rule for visible Z artifacts, although the benefit varies by machine and driver [Unverified: practical benefit depends on motor, driver and mechanics].

#### Diagnostic Calculator

The script below computes Z step sizes, valid layer heights, ringing frequency, squish-driven width and a stringing estimate. The material and pressure inputs in `ooze` are placeholders.

```python
#!/usr/bin/env python3
"""Small calculators for surface-defect diagnosis.

Illustrative: material and pressure values passed to 'ooze' are placeholders, not measured data.
"""
import argparse
import math


def road_area(h, w):
    return h * (w - h) + math.pi * h * h / 4


def cmd_zsteps(a):
    full = a.lead / a.motor_steps
    micro = full / a.microsteps
    print(f"Full step: {full:.4f} mm, microstep: {micro:.5f} mm")
    print(f"Expected wobble/banding period from a bent or eccentric screw: {a.lead:g} mm per revolution")
    heights = []
    k = 1
    while k * full <= 0.40 + 1e-9:
        h = k * full
        if h >= 0.08 - 1e-9:
            heights.append(f"{h:.3f}")
        k += 1
    print("Layer heights that are whole numbers of full steps (0.08 to 0.40 mm):")
    print("  " + ", ".join(heights))
    if a.layer:
        n = a.layer / full
        verdict = "whole number of full steps" if abs(n - round(n)) < 1e-6 else "not a whole number of full steps"
        print(f"Requested layer {a.layer:.3f} mm = {n:.3f} full steps ({verdict})")


def cmd_ringing(a):
    f = a.speed * a.ripples / a.distance
    print(f"Ripple frequency f = v*N/D = {a.speed:g} * {a.ripples:g} / {a.distance:g} = {f:.1f} Hz")
    print(f"Ripple spacing at this speed: {a.speed / f:.2f} mm")


def cmd_squish(a):
    area = road_area(a.h, a.w)
    w_new = area / a.gap + a.gap * (1 - math.pi / 4)
    foot = (w_new - a.w) / 2
    print(f"Planned road: h={a.h:g} mm, w={a.w:g} mm, area {area:.4f} mm^2")
    print(f"Actual gap {a.gap:g} mm -> road width {w_new:.3f} mm ({(w_new / a.w - 1) * 100:+.1f} %)")
    print(f"Outward growth from squish alone: {foot:.3f} mm per side")


def cmd_ooze(a):
    r = a.nozzle / 2 * 1e-3
    length = a.land * 1e-3
    p = a.pressure * 1e6
    q = math.pi * r ** 4 * p / (8 * a.viscosity * length)  # m^3/s
    q_mm3 = q * 1e9
    vol = q_mm3 * a.travel_time
    hair_area = math.pi * a.hair_d ** 2 / 4
    hair_len = vol / hair_area
    af = math.pi * a.filament ** 2 / 4
    retract_vol = af * a.retract
    print(f"Leak flow Q = {q_mm3:.3f} mm^3/s (Hagen-Poiseuille, Newtonian, constant pressure)")
    print(f"Over {a.travel_time:g} s: {vol:.3f} mm^3 -> about {hair_len:.1f} mm of {a.hair_d:g} mm hair")
    print(f"Retraction of {a.retract:g} mm pulls back {retract_vol:.2f} mm^3 of {a.filament:g} mm filament")


def main():
    p = argparse.ArgumentParser()
    sub = p.add_subparsers(dest="cmd", required=True)

    z = sub.add_parser("zsteps")
    z.add_argument("--lead", type=float, default=8.0, help="screw lead, mm per revolution")
    z.add_argument("--motor-steps", type=int, default=200)
    z.add_argument("--microsteps", type=int, default=16)
    z.add_argument("--layer", type=float, default=0.0)
    z.set_defaults(fn=cmd_zsteps)

    r = sub.add_parser("ringing")
    r.add_argument("--speed", type=float, required=True, help="mm/s used for the test")
    r.add_argument("--ripples", type=float, required=True, help="number of ripples counted")
    r.add_argument("--distance", type=float, required=True, help="mm spanned by those ripples")
    r.set_defaults(fn=cmd_ringing)

    s = sub.add_parser("squish")
    s.add_argument("--h", type=float, default=0.2)
    s.add_argument("--w", type=float, default=0.45)
    s.add_argument("--gap", type=float, required=True, help="actual nozzle-to-bed gap, mm")
    s.set_defaults(fn=cmd_squish)

    o = sub.add_parser("ooze")
    o.add_argument("--nozzle", type=float, default=0.4, help="bore diameter, mm")
    o.add_argument("--land", type=float, default=1.0, help="bore length, mm (placeholder)")
    o.add_argument("--pressure", type=float, default=0.5, help="residual pressure, MPa (placeholder)")
    o.add_argument("--viscosity", type=float, default=500.0, help="Pa s (placeholder)")
    o.add_argument("--travel-time", type=float, default=0.2, help="s")
    o.add_argument("--hair-d", type=float, default=0.1, help="string diameter, mm")
    o.add_argument("--retract", type=float, default=0.8, help="mm of filament")
    o.add_argument("--filament", type=float, default=1.75)
    o.set_defaults(fn=cmd_ooze)

    a = p.parse_args()
    a.fn(a)


if __name__ == "__main__":
    main()
```

```bash
python3 defect_calc.py zsteps --lead 8 --motor-steps 200 --microsteps 16 --layer 0.2
python3 defect_calc.py zsteps --lead 8 --motor-steps 200 --microsteps 16 --layer 0.18
python3 defect_calc.py ringing --speed 100 --ripples 6 --distance 12
python3 defect_calc.py squish --h 0.2 --w 0.45 --gap 0.15
python3 defect_calc.py ooze
```

**Output**

```plaintext
Full step: 0.0400 mm, microstep: 0.00250 mm
Expected wobble/banding period from a bent or eccentric screw: 8 mm per revolution
Layer heights that are whole numbers of full steps (0.08 to 0.40 mm):
  0.080, 0.120, 0.160, 0.200, 0.240, 0.280, 0.320, 0.360, 0.400
Requested layer 0.200 mm = 5.000 full steps (whole number of full steps)
---
Full step: 0.0400 mm, microstep: 0.00250 mm
Expected wobble/banding period from a bent or eccentric screw: 8 mm per revolution
Layer heights that are whole numbers of full steps (0.08 to 0.40 mm):
  0.080, 0.120, 0.160, 0.200, 0.240, 0.280, 0.320, 0.360, 0.400
Requested layer 0.180 mm = 4.500 full steps (not a whole number of full steps)
---
Ripple frequency f = v*N/D = 100 * 6 / 12 = 50.0 Hz
Ripple spacing at this speed: 2.00 mm
---
Planned road: h=0.2 mm, w=0.45 mm, area 0.0814 mm^2
Actual gap 0.15 mm -> road width 0.575 mm (+27.8 %)
Outward growth from squish alone: 0.062 mm per side
---
Leak flow Q = 0.628 mm^3/s (Hagen-Poiseuille, Newtonian, constant pressure)
Over 0.2 s: 0.126 mm^3 -> about 16.0 mm of 0.1 mm hair
Retraction of 0.8 mm pulls back 1.92 mm^3 of 1.75 mm filament
```

For a T8x8 screw with a 200-step motor, 0.2 mm layers are exactly 5 full steps, while 0.18 mm layers are 4.5 full steps and fall between full-step positions. If bands are visible at 0.18 mm layers and vanish at 0.20 mm, quantization is the likely cause.

#### Diagnosis Procedure

1. Print a tall vase-mode cylinder (single wall, no infill) at constant speed, temperature and cooling so only Z and extrusion effects remain.
2. Measure the stripe period with calipers over several repeats.
3. Compare the period with the screw lead, the filament consumed per extruder revolution, and fan or heater cycle times.
4. Change one variable (layer height, fan, temperature) and see whether the bands move or vanish.
5. Inspect the Z axis: turn the screw by hand with the motor unpowered, check for tight spots, check the coupler, check the nut mount and rod alignment.

#### Fixes

| Cause | Fix |
| --- | --- |
| Bent or eccentric lead screw | Replace the screw; check with a straightedge while rotating |
| Misaligned Z rods or over-constrained nut | Realign; use a flexible or anti-wobble nut mount; avoid rigid coupling that forces the screw off-axis |
| Binding or poor lubrication | Clean and lubricate screw and rails per manufacturer guidance |
| Layer height not a whole number of full steps | Choose layer heights from the valid list |
| Z steps/mm not an integer or wrong in firmware | Correct the rotation distance or steps/mm |
| Temperature oscillation | Re-tune PID at the printing temperature with the fan running; shield from drafts |
| Fan cycling | Use steady fan values, avoid PWM hunting |
| Extruder eccentricity or slipping | Check tension, gear wear and filament path |
| Filament diameter variation | Use quality filament and enter the measured average diameter |
| Tapered parts with changing layer time | Moderate minimum layer time; keep speed steady where possible |

### Elephant Foot

#### Mechanism

Elephant foot is a bulge at the base of vertical walls. The causes act together:

- **Squish.** If the nozzle is closer to the bed than the layer height, the same volume of plastic is forced into a thinner road, which widens. With a planned road of $h = 0.2$ mm and $w = 0.45$ mm, a real gap of only 0.15 mm gives a road width approximately:

$$w' \approx \frac{A_r}{h'} + h'\left(1-\frac{\pi}{4}\right)$$

where $A_r = h(w-h)+\pi h^2/4$ is the planned road area and $h'$ is the actual gap. The script output gives $w' = 0.575$ mm (about 28% wider), or about 0.062 mm outward growth per side.

- **Thermal softening.** If the bed temperature is at or above the material's glass transition temperature $T_g$, the lower layers stay soft.
- **Weight.** The weight of the layers above presses on soft lower layers and squeezes them outward.
- **Slow cooling.** Lower layers stay warm longer because of the bed heat and no fan.

[Inference] Squish alone gives only about 0.06 mm per side in this example, while observed feet are often 0.1 to 0.3 mm, so thermal softening and weight probably account for the rest.

#### Measuring

1. Print a rectangular block with a vertical wall of at least 10 mm.
2. Measure the width at the second or third layer and again about 5 to 10 mm above the bed.
3. The foot per side is half the difference:

$$e = \frac{W_{base} - W_{wall}}{2}$$

#### Fixes

| Fix | How it works | Trade-off |
| --- | --- | --- |
| Raise the Z offset slightly (0.02–0.04 mm) | Reduces squish | Poorer first-layer adhesion if overdone |
| Lower the bed temperature, especially after the first layers | Keeps lower layers from softening | May reduce adhesion or increase warp |
| Reduce first-layer flow slightly | Less excess plastic | Under-extrusion risk |
| Enable first-layer fan or ramp the fan earlier | Faster cooling | Adhesion and warp risk |
| Slicer elephant foot compensation (typically 0.1–0.3 mm) | Insets the outer edge of the first layers | Needs calibration to the measured foot [Unverified: typical range] |
| Chamfer the base in CAD (0.2–0.4 mm at 45°) | Removes the bulge from the model | Design change |
| Use a textured or lower-adhesion surface | Less squish force needed | Surface-specific |

Slicer names differ: PrusaSlicer and OrcaSlicer list "Elephant foot compensation" (Orca also allows a number of layers over which it is applied in newer versions), and Cura uses a negative value of "Initial Layer Horizontal Expansion". Set the compensation to about the measured $e$, reprint and adjust.

### Related Surface Defects

| Defect | Cause | Fix |
| --- | --- | --- |
| Blobs and zits at the seam | Pressure imbalance at start and stop of extrusion | Calibrate pressure advance, enable wipe, change seam position |
| Corner bulging | Pressure advance too low | Calibrate pressure advance |
| Gaps at top layers or between lines | Under-extrusion, low temperature, wrong flow | Recalibrate temperature and flow |
| Pillowing | Too few top layers, too little cooling | More top layers, stronger cooling for the top |
| Scars from z-hop | Z-hop on every move | Reduce height, apply only when needed |
| Fuzzy or rough walls | Wet filament, vibration, too-high temperature | Dry filament, tune cooling |
| Overhang curl | Poor cooling, too-hot melt | Increase cooling, lower temperature, slow down |
| Layer shifts | Skipped steps or collisions | Check belts, motors, driver current, travel paths |

### Recommended Tuning Order

Surface defects interact, so tune in an order that avoids chasing the wrong cause:

1. Mechanical baseline: tight belts and screws, aligned Z axis, clean smooth motion.
2. Extruder calibration, dry filament, heater PID.
3. Temperature and flow calibration.
4. Pressure advance (corner and seam quality).
5. Retraction and travel strategy (stringing).
6. Input shaping and acceleration (ringing).
7. Layer height choice and Z axis tuning (Z banding).
8. First-layer and elephant foot compensation.
9. Validation prints with a mixed-defect test model.

### Troubleshooting

| Symptom | Likely cause | Adjustment |
| --- | --- | --- |
| Strings only in one filament | Moisture or filament-specific viscosity | Dry the filament, retune temperature and retraction |
| Strings worse after a nozzle change | Different bore or partial clog | Clean or replace, recalibrate |
| Gaps after travel following retraction | Retraction too large or restart too small | Reduce distance, add a small extra restart length |
| Ripples vanish when speed drops | Ringing | Input shaping, lower acceleration |
| Ripples constant regardless of speed | Mechanical pattern (belt tooth, bent rod) or periodic extrusion issue | Inspect belts, pulleys, bearings; check extruder |
| Bands appear only with fan on | Cooling cycle or drafts | Steady fan, enclosure |
| Bands move when layer height changes | Quantization or Z step mismatch | Use whole full-step layer heights |
| Foot returns after compensation | Compensation too small or bed too hot | Increase the value, lower bed temperature |
| Foot gone but first layer detaches | Compensation or Z offset overdone | Back off, use a brim |

### Common Pitfalls

- Tuning retraction on wet filament and treating the compensation as permanent.
- Raising retraction distance beyond what the hotend tolerates, causing heat creep clogs.
- Using both slicer and firmware retraction at once.
- Changing acceleration and input shaping at the same time, so neither effect is clear.
- Assuming all ripples are ringing without checking whether the spacing scales with speed.
- Treating Z banding as one problem when mechanical, quantization and thermal causes need different fixes.
- Choosing layer heights by appearance without checking they are whole numbers of full Z steps.
- Hiding elephant foot with large compensation instead of correcting Z offset and bed temperature.
- Measuring dimensions at the base and misreading the foot as a scale error.
- Running a single tuning print and not repeating it after changing nozzle, filament or temperature.

**Conclusion**

Stringing, ringing, Z banding and elephant foot each leave a signature that identifies their cause: hairs across gaps point to ooze, speed-dependent echoes to vibration, evenly spaced stripes to Z axis or thermal periodicity, and a base-only bulge to squish and bed heat. Diagnose by pattern first, fix mechanics before settings, then tune temperature, pressure advance, retraction, input shaping and layer height in sequence, changing one variable at a time. Record the working values per printer, nozzle and filament so a known-good profile can be restored after any change.

**Related Topics**

- Temperature, flow and retraction calibration
- Pressure advance and linear advance tuning
- Input shaping, resonance measurement and acceleration limits
- First layer adhesion and warping control
- Dimensional accuracy and shrinkage compensation
- Cooling strategy and fan control
- Z axis mechanics: lead screws, couplers and rails
- Filament drying and moisture management
- Seam placement and cosmetic surface finishing