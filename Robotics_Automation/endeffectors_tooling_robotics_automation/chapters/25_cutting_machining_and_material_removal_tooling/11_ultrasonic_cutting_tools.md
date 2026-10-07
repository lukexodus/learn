## Ultrasonic Cutting Tools


Ultrasonic cutting tools are end-effector tools that superimpose a high-frequency, small-amplitude mechanical vibration (typically 20-60 kHz, tens of micrometres) on a cutting edge or abrasive tool. The vibration is produced by a piezoelectric converter, amplified and shaped by a resonant metal horn, and delivered to a blade or abrasive tip. In robotic cells these tools cut materials that are soft, sticky, layered, fibrous, or brittle, where conventional blades deform the part, drag, smear, or delaminate it.

### Overview and Scope

Two tool families fall under this topic:

| Family | Typical tool | Typical materials | Main benefit |
| --- | --- | --- | --- |
| Ultrasonic knives and cutters | Blades, serrated blades, pointed blades, rotary disc blades | Food, foam, rubber, prepreg, dry fabric, honeycomb, films, textiles, gaskets | Low cutting force, clean edge, reduced sticking and deformation |
| Ultrasonic-assisted machining tools | Diamond core drills, ultrasonic toolholders, elliptical-vibration inserts | Glass, ceramics, CFRP, titanium, hard alloys | Lower axial force, less chipping and delamination, better chip and slurry flushing |

**Key Points**

- The vibration is longitudinal along the tool axis in most designs. Some blades use flexural or combined modes.
- The tool stack is a resonant system tuned to the generator frequency, so geometry, material, and tightening torque directly affect performance.
- The benefit is process-dependent. Gains in force, edge quality, and cycle time vary with material, blade geometry, amplitude, and feed.
- In a robotic cell, the end-effector must integrate mass, cooling, signals, safety, and path strategy, not only the vibrating stack.

### Physical Principles

#### Longitudinal Resonance

A slender bar vibrating along its axis obeys the one-dimensional wave equation:

$$\frac{\partial^2 u}{\partial t^2} = c^2 \frac{\partial^2 u}{\partial x^2}, \qquad c = \sqrt{\frac{E}{\rho}}$$

where $u$ is axial displacement, $E$ is Young's modulus, and $\rho$ is density. A free-free bar resonates when its length is a whole number of half-wavelengths:

$$f_n = \frac{n\,c}{2L}, \qquad L_{\lambda/2} = \frac{c}{2f}$$

Each half-wavelength section has displacement antinodes (maximum motion) at its ends and a displacement node (zero motion, maximum stress) at its centre. The mounting flange is placed at a node so that little vibration energy leaks into the robot.

#### Tip Velocity and Acceleration

For sinusoidal motion with peak amplitude $A$ at frequency $f$:

$$v_{peak} = 2\pi f A, \qquad a_{peak} = (2\pi f)^2 A$$

At 20 kHz and 40 µm peak, the tip reaches roughly 5 m/s and an acceleration on the order of $10^4$ g. Manufacturers often quote peak-to-peak amplitude, so confirm which definition a datasheet uses.

#### Why Vibration Helps

- **Intermittent contact.** If the feed or cutting speed is below $2\pi f A$, the edge can separate from the material during part of each cycle. This lowers friction and average force.
- **Friction reduction.** Fast relative motion between edge and flank reduces drag and adhesion on sticky or elastic materials.
- **Local stress concentration.** High-frequency, high-acceleration contact promotes crack initiation at the edge in brittle or fibrous materials.
- **Reduced deformation.** Lower normal force means less compression of soft materials such as sponge cake, foam, and cheese.
- **Improved debris transport.** In abrasive tools, vibration helps flush swarf and slurry from the cutting zone.

[Inference] The dominant mechanism differs by material. For soft food it is mostly friction and force reduction, and for brittle or fibrous composites it is mostly micro-fracture assistance.

#### Heat

Heat comes from friction, hysteresis in the blade and horn, and viscoelastic loss in the workpiece. Thermoplastic films and textiles can melt and seal along the kerf. This is an advantage for edge sealing and a defect for heat-sensitive parts. Actual temperatures vary with power, contact time, and material.

### System Architecture

```mermaid
flowchart LR
    PLC["Robot / PLC Controller"] -->|"Enable, amplitude setpoint"| GEN["Ultrasonic Generator"]
    GEN -->|"High-frequency AC (e.g. 20 kHz)"| CONV["Piezoelectric Converter"]
    CONV -->|"Longitudinal vibration"| BOOST["Booster"]
    BOOST --> HORN["Horn / Sonotrode"]
    HORN --> BLADE["Blade or Abrasive Tool"]
    BLADE -->|"Cutting interaction"| WORK["Workpiece"]
    GEN -->|"Power, frequency, ready, fault"| PLC
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 310" width="760" height="310" role="img" aria-label="Ultrasonic cutting stack layout">
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Ultrasonic Cutting Stack Layout (svg_diagram)</text>
<rect x="60" y="80" width="150" height="60" fill="#cfd8dc" stroke="#455a64" stroke-width="2" />
<polygon points="210,80 360,90 360,130 210,140" fill="#b0bec5" stroke="#455a64" stroke-width="2" />
<polygon points="360,90 510,98 510,122 360,130" fill="#90a4ae" stroke="#455a64" stroke-width="2" />
<polygon points="510,95 650,95 662,110 650,125 510,125" fill="#eceff1" stroke="#455a64" stroke-width="2" />
<rect x="280" y="66" width="10" height="88" fill="#ffb74d" stroke="#e65100" stroke-width="1.5" />
<text x="135" y="115" text-anchor="middle" font-size="12" fill="#263238">Converter</text>
<text x="285" y="115" text-anchor="middle" font-size="12" fill="#263238">Booster</text>
<text x="435" y="115" text-anchor="middle" font-size="12" fill="#263238">Horn</text>
<text x="580" y="115" text-anchor="middle" font-size="12" fill="#263238">Blade</text>
<text x="285" y="58" text-anchor="middle" font-size="12" fill="currentColor">Nodal mounting flange</text>
<line x1="40" y1="230" x2="680" y2="230" stroke="#888" stroke-dasharray="4 4" />
<path d="M60 190 C 136.6 190 133.4 270 210 270 C 286.6 270 283.4 190 360 190 C 436.6 190 433.4 270 510 270 C 586.6 270 583.4 190 660 190" fill="none" stroke="#d32f2f" stroke-width="2.5" />
<circle cx="135" cy="230" r="4" fill="#1565c0" />
<circle cx="285" cy="230" r="4" fill="#1565c0" />
<circle cx="435" cy="230" r="4" fill="#1565c0" />
<circle cx="585" cy="230" r="4" fill="#1565c0" />
<text x="60" y="180" text-anchor="middle" font-size="11" fill="currentColor">antinode</text>
<text x="660" y="180" text-anchor="middle" font-size="11" fill="currentColor">tip antinode</text>
<text x="285" y="296" text-anchor="middle" font-size="12" fill="currentColor">Blue dots: displacement nodes. Red curve: displacement along the stack (schematic, gain not to scale)</text>
</svg>

#### Subsystem Roles

| Subsystem | Function |
| --- | --- |
| Generator | Produces high-frequency drive, tracks resonance, regulates amplitude, limits power, reports faults |
| Converter | Converts electrical energy to mechanical vibration |
| Booster | Changes amplitude (gain or attenuation) and often provides the nodal mount |
| Horn (sonotrode) | Shapes and concentrates vibration toward the tool interface |
| Blade or abrasive tip | Performs the cut. It is a consumable and part of the resonant length |
| Mount and housing | Isolates vibration from the robot flange, adds cooling and cable management |
| Controller interface | Digital I/O, analog setpoint, or fieldbus link to the robot or PLC |

### Transducers (Converters)

Most industrial ultrasonic cutters use a **Langevin (bolt-clamped) transducer**. It has a stack of piezoelectric ceramic rings (commonly hard PZT such as PZT-4 or PZT-8 types), electrodes between the rings, a front mass, a back mass, and a central pre-stress bolt.

- **Pre-compression.** Ceramics are weak in tension. The bolt keeps them in compression during vibration.
- **Front and back masses.** These set the resonance and direct more energy toward the output end.
- **Magnetostrictive converters** (nickel or ferrite) are older and less common in modern knives.

The converter near resonance is commonly modelled with the Butterworth-Van Dyke equivalent circuit: a static capacitance $C_0$ in parallel with a motional branch ($R_m$, $L_m$, $C_m$) in series.

$$f_s = \frac{1}{2\pi\sqrt{L_m C_m}}, \qquad Q = \frac{2\pi f_s L_m}{R_m}$$

A high $Q$ means a narrow resonance band. The generator must therefore actively track frequency as temperature and load change.

**Key Points**

- Piezoelectric ceramics are damaged by overheating and by overdrive. Observe the datasheet limits for temperature, voltage, and duty cycle.
- Running the stack with a loose bolt, cracked ceramic, or poor horn coupling raises losses and can destroy the converter.

### Boosters and Horns

#### Gain

A stepped (cylindrical) horn or booster amplifies amplitude by the area ratio of its two sections:

$$G_{step} = \frac{S_1}{S_2} = \left(\frac{D_1}{D_2}\right)^2$$

where $S$ is cross-sectional area and $D$ is diameter. Amplitude gain comes with higher stress near the transition, so the fatigue limit of the material caps usable amplitude.

| Profile | Gain behaviour | Stress | Typical use |
| --- | --- | --- | --- |
| Stepped | Highest gain for a given length | High peak stress at the step | High-amplitude blades, short horns |
| Exponential | Moderate | Lower and more evenly distributed | General-purpose horns |
| Catenoidal | Moderate to high | Lower than stepped | Good compromise for high gain |
| Uniform bar | Unity | Lowest | Extension or coupler |
| Slotted block | Unity or modest | Depends on slots | Wide blades |

[Inference] Exact gain and stress for a real horn depend on end conditions and loading. Finite element modal analysis is standard practice for final design.

#### Wide Blades and Lateral Modes

When blade width approaches a significant fraction of a wavelength, Poisson coupling produces uneven amplitude and parasitic lateral modes. Designers use:

- **Slots** along the blade or horn to decouple transverse motion.
- **Modal FEA** to separate the working mode from neighbouring modes.
- **Multi-converter arrays** for very long blades, which require accurate phase synchronisation.

#### Materials

| Material | Strength | Limitation | Typical use |
| --- | --- | --- | --- |
| Titanium alloy (e.g. Ti-6Al-4V) | High fatigue strength, low acoustic loss | Higher cost, poor wear resistance | Horns and blades, common for food |
| Aluminium alloy (e.g. 7075) | Low density, easy to machine, low cost | Lower fatigue life, wears and galls | Boosters, lower-duty horns |
| Hardened steel or tool steel | Good edge hardness | Higher acoustic loss and heating | Blades or tips, often bonded or brazed |
| Carbide or diamond tips | Excellent wear resistance | Brittle, joint quality is critical | Abrasive tools, tough fibres |

### Blade and Tool Geometries

| Geometry | Features | Typical applications |
| --- | --- | --- |
| Straight knife edge | Simple cutting line, cuts through thickness | Cake, bars, foam, insulation |
| Serrated edge | Grips surface, reduces slipping | Crusty bread, tomatoes, layered products |
| Wedge (thicker spine) | Spreads material apart and pushes the cut open | Soft cheeses, sticky products |
| Pointed or pierce blade | Entry into material at a point | Contour cutting, honeycomb, composite plies |
| Rotary disc (ultrasonic circular knife) | Disc blade rolls while being excited | Long straight cuts, tapes, sheet materials |
| Sealing or welding edge | Combines cutting with local melting | Synthetic textiles, nonwovens |
| Diamond core drill (RUM) | Abrasive tool rotating while vibrating axially | Glass, ceramics, composites |

**Design guidance**

- The blade is part of the resonator. Its length must be tuned to the generator frequency, so trimming, regrinding, or swapping blade geometry shifts the resonant frequency.
- Thinner blades reduce cutting force and kerf width. They also reduce stiffness and increase lateral deflection under side load.
- Edge geometry affects how the vibration is coupled into the cut. Sharpness retention drives blade life.

### Ultrasonic-Assisted Machining Tooling

**Rotary ultrasonic machining (RUM)** combines spindle rotation with axial ultrasonic vibration of a diamond-impregnated tool.

- The ultrasonic energy must pass from a stationary generator to a rotating converter. Common solutions are rotary transformers (contactless inductive coupling) or slip-ring based coupling.
- The toolholder includes the converter and horn and is balanced for spindle speed.
- Coolant is fed through the tool to flush debris and control heat.

**Elliptical or ultrasonic-assisted turning and milling** add vibration to the cutting edge in one or two axes. This is more often used on CNC machines than on general-purpose robots.

**Robot-based machining caveat.** Articulated robots have far lower stiffness than machine tools. [Inference] Ultrasonic assistance can reduce process forces, which helps compliance-limited robots, but chatter, deflection, and positioning accuracy remain limiting factors.

### Robot Integration

#### End-Effector Design

- **Mounting.** The converter or horn is held at a nodal flange with isolating elastomer rings. Do not clamp the stack elsewhere, since clamping at an antinode strongly damps the vibration. Tool flange interfaces are typically ISO 9409-1 for the robot side.
- **Mass and moment.** The generator is normally off-board, so the end-effector carries only the converter, horn, and housing. Check the robot payload and centre of gravity.
- **Cooling.** Compressed air through the converter housing is common. Provide clean, dry air at the required flow.
- **Cabling.** High-frequency cable should be flexible, shielded, and strain-relieved. Avoid tight bends and flexing at the connector.
- **Tool changer.** Quick-change systems for the blade or the entire cutter reduce downtime. The mechanical interface must not shift the nodal point or compromise tightening torque.
- **Sensing.** A force/torque sensor or compliant mount helps with contact detection and depth control. A proximity or vision system can locate product edges.

#### Path Strategy

- **Tangential (drag-knife style) orientation.** Keep the blade plane aligned with the path tangent using the robot wrist, so the cut follows the contour.
- **Corners.** Lift and re-orient, or slow down and use a controlled radius, to avoid blade side loading.
- **Entry and exit.** Start vibration before contact and stop after retraction. Ramp amplitude rather than switching abruptly if the generator supports it.
- **Support surface.** Use a sacrificial, compliant, or slotted cutting surface. Hard contact between a vibrating blade tip and an anvil causes rapid blade wear and may stress the stack.
- **Feed.** Feed rate and amplitude are tuned together. Too fast a feed raises force and heating, and too slow a feed can cause melting or burning.

```mermaid
flowchart TD
    A["Move above start point"] --> B["Enable generator and wait for READY"]
    B --> C{"Resonance found and idle power in range?"}
    C -- "No" --> X["Fault: retune, inspect blade and stack"]
    C -- "Yes" --> D["Lower to cutting depth"]
    D --> E["Feed along path with tangential blade orientation"]
    E --> F{"Cutting power within limits?"}
    F -- "Overload" --> G["Reduce feed or pause, then retry"]
    F -- "OK" --> H["Reach end of path"]
    G --> E
    H --> I["Retract blade"]
    I --> J["Disable generator"]
    J --> K["Log process data"]
```

#### Illustrative Control Sequence

The following pseudocode shows the logic only. The object names and I/O signals are hypothetical and depend on the specific robot and generator.

```python
def ultrasonic_cut(robot, gen, path, depth_mm, feed_mm_s, amp_pct=60):
    gen.set_amplitude(amp_pct)
    gen.enable()
    if not gen.wait_ready(timeout_s=0.5):
        raise RuntimeError("Generator not ready: check blade, stack, cables")

    idle_power_w = gen.read_power()          # blade in air baseline
    robot.move_to(path.start_above)
    robot.move_linear(path.start_at_depth(depth_mm), speed=50)

    for segment in path.segments:
        while not segment.done:
            robot.move_along(segment, speed=feed_mm_s, tool_orientation="tangent")
            load_w = gen.read_power() - idle_power_w
            if gen.fault():
                robot.retract()
                gen.disable()
                raise RuntimeError("Generator fault during cut")
            if load_w > path.max_load_w:
                feed_mm_s *= 0.8             # back off the feed
            # Optional: log load_w for process monitoring

    robot.retract(path.clear_height)
    gen.disable()
```

### Generator and Control

#### Frequency Tracking

The generator continuously adjusts drive frequency to remain at the stack's resonance. A common approach is a phase-locked loop (PLL) that keeps voltage and current in a defined phase relationship. Resonance moves with temperature, blade wear, contact load, and clamping.

#### Amplitude Control

Constant-amplitude control maintains tip motion as load changes. The generator estimates amplitude from the electrical signals and adjusts drive level. Many units accept an analog setpoint (for example 0-10 V) or a fieldbus value, and expose the following signals:

| Signal | Typical meaning |
| --- | --- |
| Enable or run | Start and stop ultrasonic output |
| Amplitude setpoint | Requested vibration amplitude |
| Ready or resonance OK | Stack tuned and operating |
| Power or load output | Instantaneous electrical power, usable for process monitoring |
| Overload or fault | Overtemperature, frequency out of range, overcurrent |

#### Process Monitoring

- **Idle power (blade in air)** is a baseline for stack health. A rise suggests a loose joint, cracked blade, or contamination.
- **Cutting power** above idle indicates load. A trend toward higher power at constant feed can signal blade dulling.
- **Frequency drift** beyond the normal window signals blade damage or a change in the mechanical joint.

#### Tuning After Blade Change

A new or re-ground blade shifts the resonant frequency. Run the generator's auto-tune or frequency scan, confirm the resonance lies within its tracking range, and verify idle power. Always tighten blade studs to the specified torque, since an under-tightened joint dissipates energy and heats the interface.

### Process Parameters

| Parameter | Influence | Notes |
| --- | --- | --- |
| Frequency | Blade size, noise, power capacity | 20 kHz suits larger tools and thicker materials, higher frequencies suit finer work |
| Amplitude | Cutting force, heating, blade stress | Higher amplitude reduces force but increases heating and fatigue load |
| Feed rate | Cycle time, force, heat | Tune against amplitude and material |
| Depth and engagement | Load on the stack | Cut in layers if material is thick |
| Contact force | Edge penetration, deflection | Keep low and consistent, use compliance |
| Blade angle and edge geometry | Cut quality, force | Tailor to material |
| Cooling | Converter temperature | Needed for continuous duty |

[Inference] Practical parameter windows are material and product specific and should be established by trials. Behaviour may vary between suppliers and tool designs.

### Applications

| Industry | Typical use |
| --- | --- |
| Food | Portioning cakes, pastries, sandwiches, cheese, frozen products, layered bars |
| Composites | Cutting dry fabric, prepreg plies, honeycomb core, trimming |
| Foam and insulation | Contour and profile cutting |
| Rubber and gaskets | Cutting elastic or sticky sheet |
| Plastics and film | Trimming, slitting, cut-and-seal |
| Textiles and nonwovens | Cutting and edge sealing of synthetic fabrics |
| Automotive interiors | Trimming trim materials and soft laminates |
| Electronics and medical | Cutting thin films, laminates, and soft components |
| Hard materials (RUM) | Drilling and machining glass, ceramics, CFRP |

### Selection Criteria

| Choice | Considerations |
| --- | --- |
| Frequency | Lower frequency gives larger tools and higher power capacity. Higher frequency gives smaller tools and finer edges |
| Power rating | Match to material thickness, blade width, and duty cycle |
| Blade geometry | Edge type, thickness, length, and mounting style |
| Hygiene and sealing | Washdown rating and food-contact compliance where required |
| Robot payload | Converter and housing mass versus allowable payload |
| Interface | Digital I/O, analog, or fieldbus compatibility |
| Maintenance | Blade life, replacement time, tool-changer compatibility |

### Failure Modes, Maintenance, and Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Generator cannot find resonance | Wrong blade length, loose stud, cracked component, bad cable | Inspect and retorque, replace damaged parts, check cable |
| High idle power | Poor joint contact, cracked horn or blade, contamination | Clean mating faces, check for cracks, replace |
| Audible squealing or rattling | Loose joint or parasitic mode | Retighten, verify blade design |
| Overheating of converter | Insufficient cooling, overdrive, long duty | Increase airflow, reduce amplitude or duty |
| Material smears or melts | Excess amplitude or slow feed | Lower amplitude, raise feed, check blade sharpness |
| Rough cut or tearing | Dull blade, wrong geometry | Replace or re-sharpen (and retune) |
| Frequent blade breakage | Anvil contact, side loading, fatigue | Adjust path, add compliance, check blade geometry |
| Unstable amplitude | Contact loading, poor tracking | Verify tracking settings, reduce load |

**Maintenance practice**

- Inspect horns and blades for cracks, and treat the stack as fatigue-limited.
- Clean mating surfaces and use the recommended contact aid at stud joints, if specified by the manufacturer.
- Log idle power and resonant frequency for trend analysis.

### Safety and Compliance

- **Sharp edges.** Blades remain dangerous when not vibrating. Use guarding, blade covers, and safe retraction positions.
- **Collaborative operation.** A bare sharp cutting tool is generally not suited to power-and-force-limited collaborative operation without a documented risk assessment under ISO 10218 and ISO/TS 15066. Use guarding or safeguarded zones as the risk assessment dictates.
- **Noise.** The fundamental frequency is above audible range, but subharmonics and workpiece resonance can produce loud, high-pitched sound. Use enclosures or hearing protection as required.
- **Electrical.** The generator output is high-frequency, high-voltage. Maintain proper isolation and cable rating.
- **Heat and fumes.** Cutting plastics or composites can generate fumes. Provide extraction as appropriate.
- **Hygiene.** Food applications require food-contact-compliant materials and cleanable designs.

### Worked Example: Resonator Sizing

The first script estimates half-wavelength lengths using a bar approximation. The real tool has diameter changes, slots, and thread joints, so final dimensions come from FEA and measurement.

```python
import math

materials = {
    "Ti-6Al-4V":  (114e9, 4430.0),
    "Al 7075-T6": (71.7e9, 2810.0),
    "Tool steel": (210e9, 7850.0),
}

print("Half-wavelength resonator length (bar approximation)")
for name, (E, rho) in materials.items():
    c = math.sqrt(E / rho)
    row = [f"{name:<11}", f"c={c:5.0f} m/s"]
    for f in (20e3, 30e3, 40e3):
        row.append(f"{f/1e3:.0f} kHz: {c/(2*f)*1e3:3.0f} mm")
    print("  ".join(row))
```

**Output**



```
Half-wavelength resonator length (bar approximation)
Ti-6Al-4V    c= 5073 m/s  20 kHz: 127 mm  30 kHz:  85 mm  40 kHz:  63 mm
Al 7075-T6   c= 5051 m/s  20 kHz: 126 mm  30 kHz:  84 mm  40 kHz:  63 mm
Tool steel   c= 5172 m/s  20 kHz: 129 mm  30 kHz:  86 mm  40 kHz:  65 mm
```

The second script computes tip velocity and acceleration for a peak amplitude of 40 µm at 20 kHz.

```python
import math

f = 20e3        # Hz
A = 40e-6       # m, peak amplitude
w = 2 * math.pi * f
v = w * A
a = w * w * A
print(f"v_peak = {v:.2f} m/s")
print(f"a_peak = {a:.3g} m/s^2 ({a/9.80665:.3g} g)")
```

**Output**



```
v_peak = 5.03 m/s
a_peak = 6.32e+05 m/s^2 (6.44e+04 g)
```

**Interpretation.** Because the tip speed is about 5 m/s, a robot feed of, for example, 0.2 m/s is far below the tip's peak velocity. The edge therefore separates from the material during each cycle, which is consistent with the intermittent-contact mechanism described earlier.

### Comparison with Alternative Cutting Methods

| Method | Strengths | Limitations |
| --- | --- | --- |
| Ultrasonic knife | Clean cut on soft or sticky materials, low force, no dust | Contact process, blade wear, limited thickness for some materials |
| Low-frequency oscillating knife | Simple, lower cost | Higher force, less effective on sticky products |
| Static or rotary blade | Simple, inexpensive | Drags, deforms, or smears soft materials |
| Waterjet | Cuts thick and varied materials | Wet process, slower, higher infrastructure cost |
| Laser | Non-contact, precise | Heat-affected zone, fumes, material-dependent |
| Die cutting | Fast for repeat shapes | Tooling cost, inflexible for varied shapes |

**Conclusion**

Ultrasonic cutting tools combine a resonant electro-mechanical stack with a carefully designed blade or abrasive tool to cut materials that resist conventional edges. Reliable robotic use depends on understanding the physics (half-wave resonance, tip velocity), choosing materials and geometries that survive fatigue, tuning the generator and blade as a system, and designing the end-effector for mounting, cooling, path control, and safety. Actual performance varies with material, geometry, and supplier, so validate parameters through trials.

**Related Topics**

- Piezoelectric transducer design and equivalent-circuit modelling
- Finite element modal analysis of horns and blades
- Rotary ultrasonic machining spindles and contactless power transfer
- Vibration-assisted and elliptical vibration cutting
- Tangential knife control and path planning for flexible-material cutting
- Process monitoring using generator power and frequency signals
- Ultrasonic welding and sealing end-effectors
- Collaborative-robot safety for cutting tools (ISO 10218, ISO/TS 15066)
- Robot end-of-arm tool changers and utility interfaces