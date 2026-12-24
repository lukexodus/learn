## Cooling Strategy and Fan Control


### Overview

In material extrusion (FDM/FFF) additive manufacturing, cooling strategy defines how heat is removed from freshly deposited thermoplastic. The slicer encodes cooling instructions in G-code, principally fan speed commands (`M106`/`M107`), and the firmware executes them through PWM-controlled fans. Cooling governs three coupled outcomes:

- **Dimensional accuracy and surface quality**: how quickly a bead solidifies determines whether it holds its shape.
- **Interlayer adhesion**: the bond between layers depends on how long the interface stays above the polymer's glass transition temperature ($T_g$) so that chain interdiffusion can occur.
- **Overhang and bridge capability**: unsupported extrusions must solidify before they sag.

Cooling is a tradeoff. More cooling improves geometric fidelity and bridging, but reduces interlayer strength and increases warping and delamination risk, particularly in high-shrinkage materials.

**Key Points**

- Part cooling (the fan blowing on the deposited layer) is distinct from hotend heat-break cooling (which must always run) and from electronics cooling.
- Optimal fan speed is material-specific, geometry-specific, and often layer-specific.
- Slicers modulate fan speed dynamically using layer time, layer height, feature type (overhang, bridge, perimeter), and layer index.
- Behavior varies by firmware, fan hardware, duct design, and ambient conditions; the values below are starting points, not guarantees.

---

### Thermal Physics of Deposited Filament

A deposited bead leaves the nozzle at print temperature $T_n$ and cools toward ambient (or chamber) temperature $T_a$. A first-order lumped-capacitance approximation is:

$$T(t) = T_a + (T_n - T_a)\,e^{-t/\tau}, \qquad \tau = \frac{\rho\, c_p\, V}{h\, A}$$

where:

- $\rho$ is the polymer density
- $c_p$ is the specific heat capacity
- $V$ is the bead volume
- $A$ is the bead surface area exposed to air
- $h$ is the convective heat transfer coefficient

Forced convection from the part fan raises $h$ substantially compared with natural convection, which shortens $\tau$ and makes the bead solidify faster. This lumped model ignores conduction into the previous layer, radiation, and latent heat of crystallization, so treat it as qualitative [Inference: real cooling curves deviate, especially for semi-crystalline polymers].

Two thresholds matter:

| Threshold | Relevance |
| --- | --- |
| $T_g$ (amorphous polymers, e.g., ABS, PETG, PC) | Below $T_g$ the bead is rigid and chain diffusion across the interface effectively stops |
| Crystallization window (semi-crystalline polymers, e.g., PLA, PA, PP, PEEK) | Cooling rate affects crystallinity, shrinkage, and mechanical properties |

**Interlayer bonding time** is the interval during which the interface between the new bead and the layer below remains above $T_g$. Excessive cooling shortens this window and weakens Z-axis strength.

---

### Cooling Hardware

#### Part Cooling Fans and Ducts

- **Axial fans (e.g., 40 mm)**: high airflow, low static pressure; common on bowden-style and lightweight toolheads.
- **Radial blower fans (e.g., 5015, 4010)**: higher static pressure, suited to ducts with narrow outlets directed at the nozzle tip.
- **Duct design**: ducts can be single-sided, dual-sided, or ring-shaped. Single-sided ducts can cause uneven cooling, producing direction-dependent surface quality. Symmetric ducts give more uniform results.
- **Airflow focus**: the airstream should hit the filament just below the nozzle tip without blowing directly on the heater block, which would cause temperature instability.

#### Hotend Cooling Fan

The heat-break fan keeps the cold zone below the filament softening point to prevent heat creep and clogs. It should run whenever the hotend is hot, independently of part-cooling logic. In Marlin this is typically controlled by `E0_AUTO_FAN_PIN` and `EXTRUDER_AUTO_FAN_TEMPERATURE`, and in Klipper by a `[heater_fan]` section.

#### Auxiliary Cooling

- **Chamber exhaust or circulation fans**: used on enclosed printers. Enclosures raise ambient temperature, which benefits ABS/ASA/PC but can cause heat creep or reduce overhang quality with PLA.
- **Auxiliary part fans**: a second fan (e.g., `M106 P2`) is used on some machines to add airflow for overhangs or bridges.
- **Bed cooling and temperature control**: heated beds maintain the first layers above $T_g$ to prevent warping.

---

### Fan Control Mechanics

#### G-code Commands

| Command | Function |
| --- | --- |
| `M106 S<0-255>` | Set fan speed (PWM duty, 255 = 100%) |
| `M106 P<index> S<value>` | Set speed on a specific fan |
| `M107` | Turn fan off |
| `M106 S0` | Equivalent to turning the fan off |

**Example**

```gcode
; Layer 1: no cooling
M107
; Layer 2: ramp to 50%
M106 S128
; Layer 4 onward: 100%
M106 S255
; End of print
M107
```

Percent-to-PWM conversion:

$$S = \text{round}\left(255 \times \frac{\text{percent}}{100}\right)$$

For example, 40% corresponds to $S = 102$.

#### PWM Considerations

- Fan PWM frequency affects audibility and low-speed behavior. Many 24 V fans will not spin reliably below roughly 20–30% duty, so slicers expose a **minimum fan speed** or a kick-start mechanism [Inference: exact stall thresholds are fan-specific].
- Firmware options such as Marlin's `FAN_KICKSTART_TIME` and Klipper's `kick_start_time` apply full power briefly to overcome static friction before dropping to the commanded speed.
- Klipper's `[fan]` section supports `cycle_time`, `hardware_pwm`, `off_below`, and `max_power`, which let you shape the effective response curve.

---

### Slicer Cooling Parameters

Parameter names differ among slicers (Cura, PrusaSlicer, OrcaSlicer, Bambu Studio, Simplify3D, SuperSlicer), but the concepts are common.

#### Core Parameters

| Parameter | Purpose |
| --- | --- |
| Fan speed (min/max) | Lower and upper bounds for part-cooling PWM |
| Fan off for first N layers | Preserves first-layer adhesion |
| Full fan speed at layer N | Ramp-up point, so cooling increases gradually after the initial layers |
| Regular fan speed threshold | Layer time above which only the minimum fan speed is used |
| Layer time threshold (fan) | Layer time below which fan speed is increased toward maximum |
| Minimum layer time | Layer time below which the slicer slows print speed to give the layer time to cool |
| Minimum print speed | Floor for slowdown during cooling-based speed reduction |
| Bridge fan speed | Fan setting used during bridges |
| Overhang fan speed | Fan setting used on steep overhangs |
| Keep fan always on | Prevents the fan from switching off between layers |

#### Layer-Time-Based Interpolation

Many slicers interpolate fan speed between a minimum and a maximum according to estimated layer time $t_L$. With thresholds $t_{max}$ (above which minimum cooling applies) and $t_{min}$ (below which maximum cooling applies), a linear interpolation is:

$$F(t_L) = F_{min} + (F_{max} - F_{min})\cdot\frac{t_{max} - t_L}{t_{max} - t_{min}}, \quad t_{min} \le t_L \le t_{max}$$

with $F = F_{min}$ for $t_L > t_{max}$ and $F = F_{max}$ for $t_L < t_{min}$.

**Example**

Suppose $F_{min} = 30\%$, $F_{max} = 100\%$, $t_{max} = 30\,\text{s}$, $t_{min} = 10\,\text{s}$, and a layer takes $t_L = 20\,\text{s}$:

$$F = 30 + (100 - 30)\cdot\frac{30 - 20}{30 - 10} = 30 + 70 \cdot 0.5 = 65\%$$

**Output**

The slicer would emit `M106 S166` (since $0.65 \times 255 \approx 166$) for that layer.

#### Minimum Layer Time and Speed Reduction

Small layers (a thin spire, the tip of a cone) deposit so little material that each layer has insufficient time to solidify before the next arrives, resulting in heat accumulation, blobbing, and collapse. The slicer responds in two ways:

1. Increase fan speed.
2. Slow the print speed so layer time reaches the **minimum layer time**, until the **minimum print speed** floor is hit.

If the floor is reached and the layer is still too short, some slicers offer **lift head** or **park/retract** behavior, where the head moves away to let the layer cool. This can leave marks and is generally a last resort.

The effective feed rate under slowdown is approximately:

$$v_{new} = \max\left(v_{min},\ v \cdot \frac{t_L}{t_{L,min}}\right)$$

where $t_{L,min}$ is the configured minimum layer time.

---

### Material-Specific Strategies

Values below are typical starting points. They depend on printer, duct, nozzle temperature, ambient temperature, and filament brand, so tuning is needed.

| Material | Typical Fan Strategy | Rationale |
| --- | --- | --- |
| PLA | 80–100% after the first layers | Low $T_g$ (about 55–60 °C) and good tolerance for aggressive cooling; improves overhangs and detail |
| PETG | 30–60% | Strong cooling weakens layer bonds and can cause stringing/brittleness; moderate cooling balances bridging and strength |
| ABS / ASA | 0–30%, often off | High shrinkage; cooling causes warping and delamination; an enclosure is usually preferred |
| PC / PC blends | 0–20% | High print temperatures and high warping risk |
| Nylon (PA) | 0–40% | Hygroscopic, semi-crystalline, warps; low cooling favors adhesion |
| TPU / TPE | 0–50% | Flexible and slow; moderate cooling can help bridging but may reduce adhesion |
| PP | Low to moderate | High shrinkage; adhesion to bed is the main issue |
| PVA / support materials | Moderate | Often follows the base material's settings |
| High-performance (PEEK, PEI) | Typically minimal or none, with heated chamber | Needs controlled high-temperature environment [Inference: specifics depend on machine] |

**Key Points**

- Amorphous high-temperature materials (ABS, ASA, PC) favor low cooling and elevated chamber temperatures.
- Low-$T_g$ materials (PLA) tolerate and benefit from high cooling.
- PETG sits between them and is sensitive to over-cooling.

---

### Feature-Specific Cooling

Slicers apply different fan speeds depending on the type of feature being printed.

#### Overhangs

Overhang angles beyond roughly 45° from vertical tend to droop without sufficient cooling [Inference: threshold varies with material and layer height]. Strategies:

- Raise fan speed on overhang perimeters (PrusaSlicer, OrcaSlicer, and Bambu Studio support dedicated overhang fan speeds, and PrusaSlicer's "dynamic overhang" settings can scale speed and cooling by overhang degree).
- Reduce print speed on overhang segments.
- Use thinner layers so each layer's overhang offset is smaller.

#### Bridges

A bridge is a horizontal extrusion spanning unsupported space. Because the filament is suspended, it must solidify while stretched across the gap.

- Use maximum or near-maximum fan speed on bridges, even for materials otherwise printed with low cooling (e.g., short bridges in ABS may still benefit from a brief fan burst).
- Reduce bridge speed and bridge flow so the strand is thinner and cools faster; many slicers expose a **bridge flow ratio** and **bridge speed**.
- Ensure the fan ramps up before the bridge begins, since fan spin-up has latency. Some slicers support a **bridge fan-speed lead** or apply the setting at the start of the bridge.

#### Perimeters vs. Infill

- **Outer perimeters**: cooling strongly affects surface finish and dimensional accuracy.
- **Internal infill and solid infill**: cooling is less important for appearance; lower fan speed here can improve interlayer strength when the part is functional.
- **Top surface layers**: moderate cooling reduces pillowing and improves top-surface quality.

#### First Layers

- Fan off (0%) for the first layer or first few layers to maintain bed adhesion and prevent warping.
- Ramp up smoothly across the next few layers rather than switching abruptly, which can cause a visible banding artifact or a sudden thermal shift.

---

### Print Defects Related to Cooling

| Symptom | Likely Cause | Cooling Adjustment |
| --- | --- | --- |
| Drooping overhangs, sagging bridges | Insufficient cooling | Raise fan speed; slow print; use thinner layers |
| Curling edges on overhangs | Edge lifts as it cools unevenly | Increase cooling; reduce temperature or speed |
| Delamination, weak layer bonds | Excessive cooling | Reduce fan speed; raise nozzle temperature |
| Warping or corner lift | Excess cooling or drafts, low bed/chamber temperature | Lower fan; use an enclosure; raise bed temperature |
| Layer shifting from curling | Warped edges striking the nozzle | Improve cooling balance and adhesion |
| Blobs/zits on small features | Poor cooling on short layers | Raise fan; increase minimum layer time |
| Stringing | Filament oozing in travel moves; high temperature | Adjust temperature and retraction; fan helps but is not the primary fix |
| Surface banding tied to fan transitions | Abrupt fan changes | Smooth ramps; avoid frequent fan toggling |
| Under-extrusion or temperature dips | Fan blowing on the heater block | Reposition duct; shield the block (silicone sock) |
| Visible directional quality difference | Single-sided airflow | Use a symmetric duct |

---

### Strategy and Tuning Workflow

1. **Establish a baseline**: use manufacturer-recommended temperature and a mid-range fan speed.
2. **Print a cooling test**: an overhang test (progressively steeper angles) and a bridging test (varying spans) reveal how the current settings perform.
3. **Print a temperature tower or fan-speed tower**: some slicers or post-processing scripts can change fan speed by height to find the best compromise.
4. **Evaluate strength**: for functional parts, print a Z-direction tensile or snap test to measure the interlayer strength cost of higher fan speeds.
5. **Tune feature-specific settings**: set bridge and overhang fan overrides, leaving the general fan lower for strength.
6. **Check small-layer behavior**: print a tall thin tower or small cone and adjust minimum layer time and speed.
7. **Document the profile** per material and printer, because ambient conditions change the result.

#### Mermaid Decision Flow

```mermaid
flowchart TD
    A[Start Layer] --> B{Layer index < fan-off layers?}
    B -- Yes --> C[Fan = 0%]
    B -- No --> D{Feature is bridge?}
    D -- Yes --> E[Fan = Bridge fan speed]
    D -- No --> F{Feature is overhang?}
    F -- Yes --> G[Fan = Overhang fan speed]
    F -- No --> H[Estimate layer time]
    H --> I{Layer time < threshold?}
    I -- Yes --> J[Interpolate fan toward max and apply slowdown]
    I -- No --> K[Fan = Min / regular fan speed]
    C --> L[Emit M106 and continue]
    E --> L
    G --> L
    J --> L
    K --> L
```

---

### Firmware-Side Configuration Examples

#### Marlin (Configuration.h / Configuration_adv.h)

```cpp
// Kick-start fan from standstill
#define FAN_KICKSTART_TIME 100  // ms

// Minimum PWM below which the fan is stopped
#define FAN_MIN_PWM 50

// Hotend auto-fan
#define E0_AUTO_FAN_PIN FAN1_PIN
#define EXTRUDER_AUTO_FAN_TEMPERATURE 50
#define EXTRUDER_AUTO_FAN_SPEED 255
```

#### Klipper (printer.cfg)

```ini
[fan]
pin: PA8
kick_start_time: 0.100
off_below: 0.10
cycle_time: 0.010
max_power: 1.0

[heater_fan hotend_fan]
pin: PA7
heater: extruder
heater_temp: 50.0
fan_speed: 1.0
```

Klipper's `M106` is interpreted as a percentage of `max_power`, and `off_below` prevents the fan from running at speeds too low to spin. Option names and defaults can differ across firmware versions, so verify against the documentation for your release.

#### Slicer Start/End G-code Interaction

Make sure start G-code does not leave a fan running from a previous job, and end G-code turns it off:

```gcode
; Start G-code
M107            ; fan off at job start

; End G-code
M107            ; fan off
M104 S0         ; hotend off (keep hotend fan running until cool)
```

---

### Advanced Topics

- **Variable cooling by height (G-code post-processing)**: scripts or slicer features can insert `M106` changes at specified layers, useful for fan-speed towers or for parts whose lower section needs strength and upper section needs fine detail.
- **Closed-loop or sensor-assisted cooling** [Inference: largely experimental on consumer machines]: some research and industrial systems use thermal imaging to adjust cooling in real time.
- **Chamber temperature management**: heated chambers combine with reduced part cooling to equalize thermal gradients for high-temperature engineering polymers.
- **Large-format and pellet extrusion**: much higher flow rates mean deposited volume and heat load are large, requiring dedicated cooling strategies, often with air knives or heavy ducting.
- **Annealing and post-processing**: when cooling is minimized for adhesion, post-print annealing can be used to increase crystallinity in some materials such as PLA, but may cause dimensional change.
- **Aerodynamic effects**: airflow from the part fan can disturb enclosure temperature and cool the heater block or bed unevenly; shrouds, silicone socks, and bed-edge baffles mitigate this.

---

### Common Pitfalls

- Running the part fan at 100% for all materials and features, which sacrifices layer adhesion.
- Switching fans on and off frequently, causing audible cycling and uneven surface texture.
- Forgetting that minimum layer time slowdown is a thermal control and can silently alter print time.
- Ignoring duct alignment, so airflow misses the nozzle tip or hits the heater block.
- Using the same profile in an open room and in a closed enclosure without adjustment.
- Assuming a displayed percentage maps linearly to actual airflow; fan response curves are nonlinear [Inference: depends on fan and driver].

---

### Conclusion

Effective cooling strategy treats the fan as a process variable tied to material, geometry, and layer time rather than a single global setting. The best results usually come from low-to-moderate baseline cooling to preserve interlayer strength, with targeted increases on overhangs, bridges, and short layers where geometric fidelity matters most. Systematic test prints and per-material profiles turn this from guesswork into a repeatable procedure.

**Related Topics**

- Minimum layer time and speed/acceleration limits
- Overhang detection and dynamic speed control in slicers
- Bridge flow, bridge angle, and bridge infill settings
- Heat creep, hotend thermal management, and silicone sock insulation
- Enclosure and chamber temperature control for engineering polymers
- Interlayer adhesion and polymer chain interdiffusion
- Temperature towers and calibration print workflows
- G-code post-processing scripts for variable fan speed
- Firmware PWM configuration (Marlin, Klipper, RepRapFirmware)
- Warping, shrinkage, and bed adhesion strategies