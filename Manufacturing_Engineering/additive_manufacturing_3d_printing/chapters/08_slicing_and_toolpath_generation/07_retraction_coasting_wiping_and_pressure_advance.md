## Retraction, Coasting, Wiping and Pressure Advance


### Introduction

In Fused Filament Fabrication (FFF/FDM), the extruder pushes solid filament into a heated nozzle, where it melts and is forced through a small orifice. The system between the extruder gear and the nozzle tip is **not rigid**. The filament compresses, the molten polymer is slightly compressible, and a Bowden tube can flex. The result is a hydraulic lag between what the extruder motor does and what the nozzle actually deposits.

This lag causes four recurring defects:

- **Under-extrusion at line starts**, because pressure has not yet built up.
- **Over-extrusion at line ends and corners**, because residual pressure keeps pushing melt after the toolhead has slowed.
- **Oozing and stringing during travel moves**, because molten polymer drools or is pulled out of the nozzle.
- **Blobs and zits at seams**, where a path starts or stops.

Four techniques manage these defects, each acting at a different level:

| Technique | Where it acts | Primary problem addressed |
| --- | --- | --- |
| Retraction | Travel moves (extruder-only reverse move) | Ooze and stringing between islands |
| Coasting | Final portion of an extrusion path | Residual pressure at path end |
| Wiping | Final portion of the path or a scrubbing motion | Residual melt at the nozzle tip, seam blobs |
| Pressure Advance (PA) / Linear Advance (LA) | Every acceleration and deceleration during extrusion | Corner bulging, line-start and line-end flow error |

**Key Points**

- Retraction handles pressure across travel moves. Pressure Advance handles pressure across velocity changes while printing.
- Coasting and wiping are slicer-level heuristics. Pressure Advance is a firmware-level model-based compensation.
- Calibrated Pressure Advance generally reduces or eliminates the need for coasting.
- All values in this reference are typical starting points. Behavior varies with hotend, extruder, filament, temperature, and firmware version.

---

### Physics of Extrusion Pressure and Oozing

#### The Nozzle as a Compliant Hydraulic System

The pressure required to push a polymer melt through the nozzle depends on flow rate. For a Newtonian fluid in a circular channel, the Hagen–Poiseuille relation gives:

$$\Delta P = \frac{8 \mu L Q}{\pi r^{4}}$$

where $\mu$ is dynamic viscosity, $L$ is channel length, $r$ is channel radius, and $Q$ is volumetric flow rate. Polymer melts are shear-thinning, so a power-law model is more realistic. With consistency index $m$, flow index $n$ ($0<n<1$), and the Rabinowitsch correction for apparent shear rate:

$$\Delta P = \frac{2L}{R}\, m \left(\frac{3n+1}{4n}\cdot\frac{4Q}{\pi R^{3}}\right)^{n}$$

In both models, pressure rises steeply with flow rate and with decreasing nozzle diameter (the $r^4$ and $R^3$ terms). This is why small nozzles, high-viscosity filaments, and fast prints build more pressure and show stronger pressure-related artifacts.

#### Volumetric Flow and Filament Speed

The volumetric flow demanded by the toolpath is the cross-section of the deposited line multiplied by the toolhead speed. A common approximation is:

$$Q = w \cdot h \cdot v_{xy}$$

where $w$ is extrusion width, $h$ is layer height, and $v_{xy}$ is the toolhead speed. The filament feed speed that produces this flow is:

$$v_f = \frac{Q}{A_f}, \qquad A_f = \frac{\pi d_f^{2}}{4}$$

For 1.75 mm filament, $A_f \approx 2.405\ \text{mm}^2$, so each 1 mm of filament length equals about 2.405 mm³ of material.

#### First-Order Lag Model

A simplified, linearized model treats the system as a compliance $C$ (volume stored per unit pressure) feeding a flow resistance $R_{eff}$ (the linearization of the nonlinear resistance above):

$$C\,\dot{P} = Q_{in} - Q_{out}, \qquad Q_{out} = \frac{P}{R_{eff}}$$

Combining these gives a first-order lag:

$$\tau\,\dot{Q}_{out} + Q_{out} = Q_{in}, \qquad \tau = R_{eff}\,C$$

The time constant $\tau$ is the delay between commanded and actual flow. Typical magnitudes are tens of milliseconds for short direct-drive systems and several hundred milliseconds for Bowden systems [Inference: derived from typical Pressure Advance values, which empirically approximate $\tau$].

This model underlies both Pressure Advance and the other techniques in this reference. It is a simplification; real systems are nonlinear, and the effective $\tau$ changes with temperature, material, and flow rate.

#### Mechanisms of Ooze

When the extruder stops, the nozzle can still release material through several mechanisms:

| Mechanism | Description | Mitigation |
| --- | --- | --- |
| Residual pressure | Compressed filament and melt continue to push after the extruder stops | Retraction, coasting, Pressure Advance |
| Gravity drool | Low-viscosity melt flows out of a downward-facing nozzle | Lower temperature, retraction |
| Thermal expansion | Melt expands as the nozzle sits hot at high temperature | Lower temperature, shorter dwell |
| Moisture vaporization | Steam in wet filament forces melt out and causes bubbles | Dry filament |
| Capillary and adhesion pull | Melt adheres to the part and is stretched into strings during travel | Wiping, faster travel, correct temperature |

**Key Points**

- Many "retraction problems" are actually temperature or moisture problems. Verify those first.
- Material matters: PETG is prone to stringing because of its adhesive, stringy melt, while PLA is usually forgiving. TPU is compliant and often needs little or no retraction.

---

### Retraction

#### Concept

Retraction is a reverse extruder move executed just before a travel move, followed by an equal (or slightly larger) forward move, the prime or deretraction, before extrusion resumes. It does two things:

1. It relieves pressure in the melt zone so the nozzle stops depositing material.
2. It pulls the melt meniscus slightly back into the nozzle so there is little material at the tip to string.

The volume of material removed by a retraction of length $L_r$ is:

$$V_r = A_f \cdot L_r$$

For 1.75 mm filament, a 1 mm retraction withdraws about 2.4 mm³.

#### Link Between Retraction Distance and Pressure

Under the first-order model above, the steady-state volume stored by compression at flow $Q$ is $\tau Q$. In filament-length terms, this equals $\tau v_f$. A retraction must therefore remove at least this much filament-equivalent length before it starts pulling the meniscus back. This explains why Bowden systems, which have a larger $\tau$, need much longer retraction distances than direct-drive systems [Inference: simplified model; real requirements are determined empirically].

#### Parameters

| Parameter | Description | Effect when too low | Effect when too high |
| --- | --- | --- | --- |
| Retraction distance | Length of filament pulled back | Stringing, oozing | Air gap, heat creep, clogs, filament grinding |
| Retraction speed | Feed rate of the reverse move | Ooze continues during the slow retract | Filament grinding, skipped steps, snapped filament |
| Deretraction (prime) speed | Feed rate of the forward move | Slow recovery, under-extrusion at start | Pressure spike, blobs |
| Extra prime amount | Additional length pushed on deretraction | Gaps at line start | Blobs at line start |
| Minimum travel | Travel length below which no retraction occurs | Needless retractions on short hops | Stringing on moderate hops |
| Maximum retraction count | Retractions allowed within a distance window | Filament-grinding risk | Under-extrusion where retractions are suppressed |
| Z-hop | Nozzle lift during travel | Nozzle drags across printed surface | Slower prints, more strings, Z-axis wear |
| Retract at layer change | Retract when moving to the next layer | Visible seam blob | Slight time cost |

#### Typical Starting Values

| Configuration | Distance | Speed |
| --- | --- | --- |
| Direct drive, PLA | 0.4–1.5 mm | 25–45 mm/s |
| Direct drive, PETG | 0.6–2.0 mm | 25–40 mm/s |
| Direct drive, TPU | 0–1.0 mm (often disabled) | 15–30 mm/s |
| Bowden, PLA | 3–6 mm | 30–60 mm/s |
| Bowden, PETG | 4–7 mm | 30–45 mm/s |

These ranges are approximate and hardware-dependent; treat them as starting points for calibration, not guarantees.

#### Retraction Sequence

```text
[Extrusion end] -> [Retract E-L at F_r] -> [(optional) Z-hop up] -> [Travel XY]
                -> [(optional) Z-hop down] -> [Deretract E+L(+extra) at F_p] -> [Extrusion start]
```

**Example**

Slicer-generated retraction in raw G-code (relative extrusion mode, `M83`):

```gcode
M83                 ; relative extruder mode
G1 X80 Y60 E0.35 F6000   ; last extrusion segment
G1 E-1.0 F2400      ; retract 1.0 mm at 40 mm/s
G1 Z0.6 F1200       ; z-hop 0.4 mm (layer at Z=0.2)
G0 X140 Y120 F12000 ; travel at 200 mm/s
G1 Z0.2 F1200       ; lower back to layer height
G1 E1.0 F1800       ; deretract 1.0 mm at 30 mm/s
G1 X150 Y120 E0.4 F3000 ; resume extrusion
```

**Output**

The nozzle finishes the path, withdraws 1.0 mm of filament (about 2.4 mm³ for 1.75 mm filament) in $1.0 / 40 = 0.025\ \text{s}$, lifts, travels, lowers, and re-primes before printing resumes.

#### Firmware Retraction

Firmware retraction moves the retract/deretract logic into the printer firmware. The slicer emits `G10` (retract) and `G11` (deretract), and parameters can be changed at runtime without re-slicing.

Marlin and Duet (RepRapFirmware):

```gcode
M207 S1.0 F2400 Z0.4   ; retract length, feed rate, z-hop
M208 S0.0 F1800        ; recover extra length, recover feed rate
```

Klipper:

```ini
[firmware_retraction]
retract_length: 0.8
retract_speed: 35
unretract_extra_length: 0
unretract_speed: 35
```

Klipper can also adjust values at runtime with `SET_RETRACTION RETRACT_LENGTH=...`. Support for individual parameters (such as Z-hop) differs across firmware and versions.

#### Reducing the Need for Retraction

Fewer retractions means fewer opportunities for grinding and clogging:

- **Combing / avoid crossing perimeters:** route travel moves inside already-printed regions so strings are hidden in infill and not visible on surfaces.
- **Minimum travel threshold:** skip retraction for hops under roughly 1–2 mm, where ooze is negligible.
- **Print ordering:** print features in an order that shortens travel (for example, nearest-neighbor or "print by object" ordering).
- **Fast travel:** higher travel speed and acceleration give oozing melt less time to string.
- **Temperature and drying:** lower nozzle temperature by 5–10 °C and dry the filament.

#### Retraction Failure Modes

| Symptom | Likely cause |
| --- | --- |
| Ground or flattened filament at the extruder gear | Too many retractions in a short window, speed too high, distance too large |
| Clog after long prints with repeated retraction | Heat creep from excessive retraction distance pulling melt into the cold zone |
| Gaps right after travel moves | Retraction too long or deretraction too slow; extra prime needed |
| Blobs at the start of lines | Extra prime too large or deretraction speed too high |
| Strings only on specific travel paths | Long travel over open air; use combing or reroute |

#### Retraction Tuning Procedure

1. Dry the filament and set the nozzle temperature for the material.
2. Print a retraction tower or stringing test (two thin towers with open-air travel between them).
3. Start with a conservative distance (for example, 0.8 mm direct drive or 4 mm Bowden) and adjust in 0.2 mm (direct drive) or 0.5 mm (Bowden) steps.
4. Adjust speed only after distance is roughly right.
5. Fine-tune extra prime and minimum travel.

Klipper users who use firmware retraction can automate this with the `TUNING_TOWER` command, for example `TUNING_TOWER COMMAND=SET_RETRACTION PARAMETER=RETRACT_LENGTH START=0 FACTOR=0.1`. The slicer must emit `G10`/`G11` for this to work.

---

### Coasting

#### Concept

Coasting stops feeding filament shortly before the end of an extrusion path. The toolhead keeps moving, and the residual pressure in the nozzle supplies the remaining material. The aim is for pressure to reach zero at the same moment the path ends, reducing blobs at seams and line ends.

#### Geometry

The path length that is coasted, for a chosen coasting volume $V_c$, is approximately:

$$L_{coast} = \frac{V_c}{w \cdot h}$$

For $w = 0.45$ mm, $h = 0.2$ mm (cross-section about 0.09 mm²) and $V_c = 0.064$ mm³:

$$L_{coast} \approx \frac{0.064}{0.09} \approx 0.71\ \text{mm}$$

#### Model-Based Interpretation

Under the first-order lag model, the filament-equivalent length stored at steady state is $K \cdot v_f$ (with $K \approx \tau$), so the stored volume is $\tau Q$. Because $Q = w h v_{xy}$, the coasting length that would fully use the stored pressure is:

$$L_{coast} \approx \tau \cdot v_{xy}$$

This shows a key limitation. The ideal coasting length scales with speed, but slicer coasting uses a fixed volume. A coasting volume tuned at one speed will be wrong at another. In practice, slicer defaults are much smaller than the theoretical value [Inference: empirical tuning rarely reaches the model-based upper bound because the lag is not purely linear].

#### Typical Slicer Settings (Cura as Reference)

| Setting | Meaning | Common default (version-dependent) |
| --- | --- | --- |
| Enable Coasting | Turns the feature on | Off |
| Coasting Volume | Volume of material not extruded at the path end | about 0.064 mm³ |
| Minimum Volume Before Coasting | Smallest path volume that may coast | about 0.8 mm³ |
| Coasting Speed | Speed during coasting relative to the path speed | about 90% |

A coasting speed slightly below 100% is advised because nozzle pressure falls as the coast progresses. Defaults and setting names vary by slicer version.

#### Limitations

- The coasting volume must be retuned when speed, temperature, material, or nozzle changes.
- It does nothing for pressure deficits at line starts.
- Coasting at seams can leave small gaps in the outer wall.
- It overlaps in function with Pressure Advance. Using both can cause double compensation and under-extruded line ends.
- It works only on paths long enough to exceed the minimum coasting volume.

**Key Points**

- Use coasting only when the firmware has no Pressure Advance or Linear Advance support.
- If both are active, disable coasting first and calibrate Pressure Advance on its own.

---

### Wiping

#### Concept

Wiping drags the nozzle across material to remove residual melt at the tip so it does not ooze, string, or leave a blob at the end of the path. Several distinct mechanisms share this name.

| Type | Description | Typical settings |
| --- | --- | --- |
| Wipe while retracting | The nozzle moves back along the path it just printed while retraction occurs | PrusaSlicer "Wipe while retracting"; OrcaSlicer "Wipe on retract" with a wipe distance |
| Outer wall wipe | A short move along or into the wall at the end of the outer loop | Cura "Outer Wall Wipe Distance" (commonly about 0.2 mm) |
| Wipe on loops | The loop closes by moving slightly inward so the seam does not bulge | OrcaSlicer "Wipe on loops" |
| Nozzle cleaning | The nozzle is scrubbed on a brush, silicone pad, or purge bucket, typically between layers or at tool changes | Cura "Wipe Nozzle Between Layers"; hardware wipers on some printers |
| Wipe tower | A sacrificial tower used in multi-material printing to purge the nozzle | Slicer wipe tower settings |

A wipe tower is a purge structure, not a nozzle wipe on the part. It is mentioned here only to avoid confusion.

#### Wipe While Retracting

During retraction there is a brief period where material is withdrawn but the nozzle is still stationary over the last extruded line. Moving along the reverse path while retracting does three things:

- It uses the retraction time for useful motion instead of waiting.
- It removes melt accumulated at the tip by dragging it onto the already printed line.
- It hides the retraction point inside the print.

PrusaSlicer exposes this with a `Wipe while retracting` option and a `Retract amount before wipe` percentage. The wipe length is derived from the retraction speed and amount, so a slower or longer retraction wipes a longer distance [Inference: exact distance behavior may vary by slicer version].

#### Seam Blob Reduction

A typical problem is a small bulge where a closed loop starts and ends. Combining the following reduces it:

1. Calibrated Pressure Advance to equalize flow at the start and end.
2. A short wipe (0.1–0.3 mm) into the print.
3. Optionally a small coasting volume, if there is no Pressure Advance.
4. A scarf-style seam where the slicer supports it.

#### Hardware Wiping

Some printers include a silicone or brass-brush wiper and a purge chute. These are used at the start of a print and between color changes. The slicer emits a G-code macro that positions the nozzle over the wiper and executes a series of moves. The exact macro is printer-specific, so follow the manufacturer's start G-code.

**Key Points**

- Wipe distances are short, usually well under a millimeter to a few millimeters.
- Wiping a long distance can cause visible dragging or extrusion marks on the surface.
- Wipe settings interact with retraction settings. Retune retraction after enabling wiping.

---

### Pressure Advance

#### Concept

Pressure Advance (Klipper, RepRapFirmware) and Linear Advance (Marlin, Prusa firmware) are firmware features. They modify the extruder motion to account for the pressure lag, so the extruder runs slightly ahead of the toolhead when it speeds up and slightly behind when it slows down.

Using the first-order model, the compensation is a lead filter. If the desired extrusion position is $E_{des}(t)$, the commanded position is:

$$E_{cmd}(t) = E_{des}(t) + K\,\dot{E}_{des}(t)$$

where $K \approx \tau$ is the Pressure Advance factor in seconds. When $\dot{E}_{des}$ is positive (accelerating), the extruder gets extra push. When it is negative (decelerating), the extruder is pulled back, which can include a net negative flow right at the end of a path.

#### Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" role="img" aria-label="Pressure Advance flow compensation">
<title>Pressure Advance Flow Compensation (svg_diagram)</title>
<rect x="0" y="0" width="640" height="300" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#222222">Pressure Advance Flow Compensation (svg_diagram)</text>
<line x1="60" y1="200" x2="600" y2="200" stroke="#444444" stroke-width="1.5" />
<line x1="60" y1="40" x2="60" y2="250" stroke="#444444" stroke-width="1.5" />
<text x="330" y="272" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Time (svg_diagram: x-axis)</text>
<text x="20" y="130" font-family="sans-serif" font-size="12" fill="#222222" transform="rotate(-90 20 130)" text-anchor="middle">Filament feed rate</text>
<text x="66" y="196" font-family="sans-serif" font-size="10" fill="#666666">zero flow</text>
<path d="M 100 200 L 200 90 L 400 90 L 500 200" fill="none" stroke="#888888" stroke-width="2" stroke-dasharray="6 4" />
<path d="M 100 200 L 100 165 L 200 55 L 200 90 L 400 90 L 400 125 L 500 235 L 500 200" fill="none" stroke="#1f6fd1" stroke-width="2.5" />
<path d="M 100 200 C 160 198, 210 125, 270 93 L 400 91 C 470 92, 520 185, 580 200" fill="none" stroke="#d1341f" stroke-width="2.5" />
<line x1="90" y1="283" x2="120" y2="283" stroke="#888888" stroke-width="2" stroke-dasharray="6 4" />
<text x="126" y="287" font-family="sans-serif" font-size="11" fill="#222222">Desired flow</text>
<line x1="230" y1="283" x2="260" y2="283" stroke="#1f6fd1" stroke-width="2.5" />
<text x="266" y="287" font-family="sans-serif" font-size="11" fill="#222222">Commanded feed with PA</text>
<line x1="430" y1="283" x2="460" y2="283" stroke="#d1341f" stroke-width="2.5" />
<text x="466" y="287" font-family="sans-serif" font-size="11" fill="#222222">Actual flow without PA</text>
</svg>

The red curve shows the lagging flow without compensation. It under-extrudes while accelerating and keeps extruding after deceleration begins. The blue curve shows the commanded feed with Pressure Advance, which overshoots during acceleration and dips below zero during deceleration so the actual flow tracks the desired (gray) profile.

#### Worked Example

Assume 1.75 mm filament, $w = 0.45$ mm, $h = 0.2$ mm, and $v_{xy} = 150$ mm/s.

$$Q = 0.45 \times 0.2 \times 150 = 13.5\ \text{mm}^3/\text{s}$$



$$v_f = \frac{13.5}{2.405} \approx 5.61\ \text{mm/s}$$

With $K = 0.05$ s, the extra filament position offset at steady state is:

$$\Delta E = K \cdot v_f = 0.05 \times 5.61 \approx 0.28\ \text{mm}$$

So at this speed, the extruder runs about 0.28 mm of filament ahead of the nominal position during acceleration and the same amount behind during deceleration. The retraction distances used on direct-drive systems (0.5–1 mm) are larger than this offset, which is consistent with retraction needing to remove stored pressure and also pull the meniscus back.

#### Klipper

Configuration (`printer.cfg`):

```ini
[extruder]
pressure_advance: 0.05
pressure_advance_smooth_time: 0.040
```

Runtime (for per-filament values):

```gcode
SET_PRESSURE_ADVANCE ADVANCE=0.05 SMOOTH_TIME=0.040
```

- `pressure_advance` is in seconds.
- `pressure_advance_smooth_time` is the window over which the extruder velocity is averaged to avoid sudden changes in extruder step rate. The default is 0.040 s and the allowed range is 0 to 0.200 s. Larger values soften the compensation and may reduce its sharpness.
- Klipper applies Pressure Advance only to moves that combine toolhead motion with positive extrusion, so extruder-only moves such as retractions are not modified [behavior may vary by Klipper version; check the current documentation].

Calibration with the tuning tower:

```gcode
SET_VELOCITY_LIMIT SQUARE_CORNER_VELOCITY=1 ACCEL=500
SET_PRESSURE_ADVANCE ADVANCE=0
TUNING_TOWER COMMAND=SET_PRESSURE_ADVANCE PARAMETER=ADVANCE START=0 FACTOR=.005
```

A factor of `.005` is suggested for direct-drive extruders and `.020` for Bowden. After printing a tall object with sharp corners, find the height $z$ (in mm) at which the corners look best:

$$K = \text{START} + \text{FACTOR} \times z$$

For example, if the best corners occur at 12 mm with `FACTOR=.005`, then $K = 0 + 0.005 \times 12 = 0.06$.

#### Marlin

Enable in `Configuration_adv.h`:

```c
#define LIN_ADVANCE
#define ADVANCE_K { 0.22 }   // older 2.0.x versions use LIN_ADVANCE_K
```

Runtime:

```gcode
M900 K0.05   ; set K factor
M900         ; report current value
M900 K0      ; disable
```

Marlin's K scaling differs from Klipper's in older Linear Advance versions, so a K value from one firmware does not necessarily transfer directly to the other [verify against your Marlin version]. The Marlin documentation provides a K-factor pattern generator that prints a series of lines with increasing K.

#### Other Firmware and Slicers

| Platform | Mechanism |
| --- | --- |
| Klipper | `SET_PRESSURE_ADVANCE` or `[extruder]` configuration |
| Marlin / Prusa firmware | `M900 K<value>` (Linear Advance) |
| RepRapFirmware (Duet) | `M572 D<extruder> S<seconds>` |
| Bambu Lab printers | Flow Dynamics calibration producing a K value, commonly applied through `M900` in generated G-code [version-dependent] |
| OrcaSlicer | Filament setting "Enable pressure advance" plus a built-in calibration menu (line, pattern, tower); adaptive pressure advance is available in some recent builds [version-dependent] |
| PrusaSlicer | Set through filament start G-code, for example `M900 K0.05` or `SET_PRESSURE_ADVANCE ADVANCE=0.05` |

#### Calibration Workflow

1. Print a pattern that varies K along the model (tower with sharp corners, or line pattern with alternating slow and fast segments).
2. Inspect for the K value where corners are sharp, line widths are uniform between slow and fast sections, and there are no gaps after corners.
3. Record the K value per filament profile and nozzle.

Reading the result:

| Observation | Meaning |
| --- | --- |
| Bulging corners, thick line ends, thin line starts | K too low |
| Gaps or thin lines right after corners, rounded corners | K too high |
| Uniform width across speed changes | K approximately correct |

#### Factors That Change the Optimal K

| Factor | Effect |
| --- | --- |
| Direct drive vs. Bowden | Bowden has a much larger K (commonly several tenths of a second) than direct drive (commonly around 0.01–0.10 s) |
| Material | Stiffer or more viscous melts and flexible filaments shift K |
| Nozzle temperature | Higher temperature lowers viscosity and usually lowers K |
| Nozzle diameter | Smaller nozzles raise resistance, which can raise K |
| Hotend design | Long melt zones (for example, some high-flow hotends) add compliance |
| Filament moisture | Wet filament makes behavior inconsistent |

Because of this, store K per filament profile and re-verify it after changing material, nozzle, or temperature.

#### Interaction With Other Settings

- **Flow ratio (extrusion multiplier):** calibrate it before Pressure Advance. Pressure Advance corrects the dynamic lag, not the steady-state flow error.
- **Acceleration and input shaping:** higher accelerations expose Pressure Advance error more strongly. Retest K after large changes to acceleration limits.
- **Variable-width extrusion (such as Arachne):** flow changes constantly, so a well-tuned K matters more.
- **Retraction:** retraction still handles travel moves. Pressure Advance does not replace it.
- **Coasting:** disable it when using Pressure Advance, to avoid compensating twice.

---

### Combined Strategy

#### Responsibility Matrix

| Defect | Primary tool | Secondary tools |
| --- | --- | --- |
| Strings across open travel | Retraction | Temperature, drying, combing, travel speed |
| Corner bulging | Pressure Advance | Lower acceleration, lower speed |
| Line-start gaps | Pressure Advance | Extra prime, deretraction speed |
| Seam blob | Pressure Advance | Wiping, scarf seam, seam position |
| Blobs on surfaces from oozing | Retraction, wiping | Z-hop, lower temperature |
| Long travel drool | Retraction | Reroute travel |

#### Tuning Order

```mermaid
flowchart TD
    A["Dry filament and verify mechanical extrusion"] --> B["Tune nozzle temperature"]
    B --> C["Calibrate flow ratio and max volumetric speed"]
    C --> D["Calibrate Pressure Advance"]
    D --> E{"Corners and line ends clean?"}
    E -- "No" --> D
    E -- "Yes" --> F["Tune retraction distance and speed"]
    F --> G{"Stringing or blobs on travel?"}
    G -- "Yes" --> H["Adjust wiping, travel, combing, temperature, z-hop"]
    H --> F
    G -- "No" --> I{"Firmware has Pressure Advance?"}
    I -- "No" --> J["Optional: tune coasting volume"]
    I -- "Yes" --> K["Leave coasting disabled"]
    J --> L["Save per-filament profile"]
    K --> L
```

#### Recommended Practices

- Tune one parameter at a time and change in small increments.
- Keep per-filament profiles with temperature, flow ratio, K value, and retraction settings.
- Re-verify after hardware changes (nozzle, hotend, extruder gears, PTFE tube length).
- Log the printer and firmware version alongside values, since behavior varies across versions.

---

### Slicer Setting Reference

Setting names vary between versions.

| Function | Cura | PrusaSlicer | OrcaSlicer / Bambu Studio |
| --- | --- | --- | --- |
| Retraction distance | Retraction Distance | Retraction Length | Length |
| Retraction speed | Retraction Speed | Retraction Speed | Retraction speed |
| Deretraction speed | Retraction Prime Speed | Deretraction Speed | Deretraction speed |
| Extra prime | Retraction Extra Prime Amount | Extra length on restart | Extra length on restart |
| Min. travel | Retraction Minimum Travel | Minimum travel after retraction | Travel distance threshold |
| Z-hop | Z Hop When Retracted | Lift Z | Z hop when retracting |
| Wiping | Outer Wall Wipe Distance | Wipe while retracting | Wipe on retract, Wipe distance |
| Coasting | Enable Coasting and related | Not available as a native feature | Not typically available |
| Pressure Advance | Via start G-code or plugin | Via filament start G-code | Filament setting plus calibration menu |
| Travel routing | Combing Mode | Avoid crossing perimeters | Avoid crossing walls |

---

### Troubleshooting

| Symptom | Possible causes | Actions |
| --- | --- | --- |
| Fine hairs between towers | Retraction too short, temperature too high, wet filament | Dry filament, lower temperature 5 °C, increase retraction in small steps |
| Large blobs at layer start | Extra prime too high, seam not wiped | Reduce extra prime, enable wipe, check Pressure Advance |
| Rounded or bulged corners | K too low or too high, acceleration too aggressive | Recalibrate Pressure Advance, reduce acceleration |
| Gaps after retraction | Retraction too long, deretraction speed too slow | Reduce distance, raise deretraction speed, add small extra prime |
| Extruder clicking after many retractions | Excessive distance or speed, grinding | Reduce retraction distance and speed, limit retraction count |
| Seam gap with coasting | Coasting volume too large | Reduce coasting volume or disable it and use Pressure Advance |
| Pressure Advance values do not carry between filaments | K depends on material and temperature | Calibrate per filament profile |
| Z-hop produces more strings | Hop adds travel time over open air | Use Z-hop only over printed surfaces, or disable it |

---

### Conclusion

Retraction, coasting, wiping, and Pressure Advance are complementary ways of managing the same underlying problem: the compliance and lag of the melt path. Retraction controls oozing during non-printing travel. Coasting and wiping are slicer-level heuristics that tidy line ends and seams. Pressure Advance models the lag directly and corrects it dynamically in firmware, which makes it the most effective and most general of the four. A practical workflow is to dry the filament, tune temperature and flow, calibrate Pressure Advance, tune retraction, and apply wiping or coasting only where a residual defect remains.

---

### Related Topics

- Linear Advance versus Pressure Advance implementation differences across firmware
- Input shaping and resonance compensation
- Flow ratio and maximum volumetric flow calibration
- Combing, travel optimization, and print ordering
- Seam placement and scarf seams
- Multi-material tool changes, purge volumes, and wipe towers
- Heat creep, hotend design, and thermal management
- Filament drying and moisture effects on extrusion
- Adaptive and per-feature Pressure Advance
- Calibration test prints (retraction tower, PA pattern, temperature tower)