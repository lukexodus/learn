## Plasma Cutting Torches

### Overview

A plasma cutting torch is the end-effector assembly that creates, constricts, and directs an electric arc through a flowing gas so the gas becomes a high-temperature, high-velocity plasma jet. The jet melts electrically conductive metal along a programmed path and blows the molten material out of the kerf. It is a thermal, non-contact process. Compared with other cutting end-effectors, a plasma torch is fast on medium-to-thick conductive plate, tolerant of rust and paint, and lower in capital cost. Its edge quality, however, is generally below that of a laser or waterjet, and it can only cut conductive materials.

The torch performs five jobs:

1. **Emit the arc.** The electrode (cathode) carries current into the gas.
2. **Constrict the arc.** The nozzle orifice squeezes the arc to a high current density and narrow column.
3. **Swirl the gas.** The swirl ring spins the plasma gas to stabilize and center the arc.
4. **Shield the process.** A shield cap and optional shield gas protect the nozzle and shape the arc edge.
5. **Cool the hot parts.** Air or liquid coolant carries heat away from the electrode, nozzle, and torch body.

### Plasma Generation in the Torch

#### Arc Modes

- **Non-transferred (pilot) arc:** a low-current arc between the electrode and the nozzle. It ionizes the gas path and does not need the workpiece.
- **Transferred arc:** when the pilot plasma reaches the workpiece, the current path switches to electrode to workpiece (the work clamp returns the current to the power supply). This arc carries the full cutting current and does the cutting.

#### Arc Constriction

An unconstricted arc spreads out and heats the gas only moderately. Forcing the arc through a small copper orifice increases current density, gas temperature, and jet velocity. Core temperatures are commonly cited above 20,000 °C, and jet velocity can approach or exceed the local speed of sound, depending on gas, current, and nozzle design [varies with system]. Because the copper nozzle would melt in contact with such an arc, a cold gas layer and active cooling keep an insulating boundary layer between plasma and nozzle wall.

#### Governing Relationships

Arc electrical power is the product of arc voltage and current:

$$P_{arc} = V_{arc}\,I$$

The gross arc energy delivered per unit of cut length is:

$$E_l = \frac{V_{arc}\,I}{v}$$

where $v$ is the travel speed. Only part of this energy enters the workpiece; the remainder is lost to the jet, radiation, and cooling [Inference; efficiency is process-dependent and not universally fixed].

The mean current density at the nozzle orifice of diameter $d_o$ is:

$$J = \frac{4I}{\pi d_o^2}$$

Within the normal working range, arc voltage rises approximately linearly with the torch-to-work distance $h$:

$$V_{arc} \approx V_0 + k_h\,h$$

where $k_h$ is a local gradient (volts per millimeter) that depends on gas, current, and consumable state. This relationship is the basis of arc-voltage height control.

When the plenum pressure exceeds about 1.89 times ambient for air ($\gamma = 1.4$), cold-gas flow through the orifice is choked, and the ideal mass flow is:

$$\dot{m} = C_d\,A_o\,p_0\sqrt{\frac{\gamma}{R\,T_0}}\left(\frac{2}{\gamma+1}\right)^{\frac{\gamma+1}{2(\gamma-1)}}$$

where $A_o$ is the orifice area, $p_0$ is the absolute plenum pressure, $T_0$ is the gas temperature, and $C_d$ is a discharge coefficient. With an arc running, the gas is heated and its density drops, so real flow differs from this cold-flow estimate [Inference].

### Anatomy of a Plasma Torch

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 505" width="700" height="505" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Mechanized Plasma Cutting Torch Cross-Section (svg_diagram)</title>
<rect x="0" y="0" width="700" height="505" fill="#ffffff" />
<text x="350" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#263238">Mechanized Plasma Cutting Torch Cross-Section (svg_diagram)</text>
<rect x="282" y="60" width="136" height="130" fill="#eceff1" stroke="#37474f" />
<rect x="288" y="76" width="10" height="108" fill="#4fc3f7" />
<rect x="402" y="76" width="10" height="108" fill="#4fc3f7" />
<line x1="350" y1="40" x2="350" y2="100" stroke="#c62828" stroke-width="5" />
<polygon points="318,190 382,190 382,235 354,282 346,282 318,235" fill="#e1bee7" />
<rect x="332" y="100" width="36" height="134" fill="#ffcc80" stroke="#e65100" />
<rect x="345" y="226" width="10" height="8" fill="#7b1fa2" />
<rect x="319" y="196" width="12" height="20" fill="#78909c" stroke="#37474f" />
<rect x="369" y="196" width="12" height="20" fill="#78909c" stroke="#37474f" />
<polygon points="300,190 318,190 318,235 346,282 346,296 330,296 300,250" fill="#ffe0b2" stroke="#bf360c" />
<polygon points="400,190 382,190 382,235 354,282 354,296 370,296 400,250" fill="#ffe0b2" stroke="#bf360c" />
<rect x="294" y="190" width="6" height="58" fill="#a5d6a7" />
<rect x="400" y="190" width="6" height="58" fill="#a5d6a7" />
<polygon points="282,190 294,190 294,252 330,302 338,302 338,312 322,312 282,258" fill="#cfd8dc" stroke="#455a64" />
<polygon points="418,190 406,190 406,252 370,302 362,302 362,312 378,312 418,258" fill="#cfd8dc" stroke="#455a64" />
<polygon points="345,296 355,296 362,350 338,350" fill="#ce93d8" opacity="0.55" />
<line x1="350" y1="234" x2="350" y2="384" stroke="#7e57c2" stroke-width="3" />
<rect x="170" y="350" width="360" height="34" fill="#bcaaa4" stroke="#4e342e" />
<rect x="345" y="350" width="10" height="34" fill="#ffffff" />
<line x1="350" y1="350" x2="350" y2="384" stroke="#7e57c2" stroke-width="3" />
<line x1="350" y1="384" x2="338" y2="412" stroke="#ff7043" stroke-width="2" />
<line x1="350" y1="384" x2="350" y2="416" stroke="#ff7043" stroke-width="2" />
<line x1="350" y1="384" x2="362" y2="412" stroke="#ff7043" stroke-width="2" />
<line x1="170" y1="367" x2="60" y2="367" stroke="#1565c0" stroke-width="4" />

<text x="15" y="96" font-size="12" fill="`#263238`">Torch body with coolant passages</text>

<line x1="220" y1="92" x2="288" y2="92" stroke="`#546e7a`" />

<text x="15" y="206" font-size="12" fill="`#263238`">Swirl ring: tangential gas holes</text>

<line x1="220" y1="202" x2="319" y2="206" stroke="`#546e7a`" />

<text x="15" y="275" font-size="12" fill="`#263238`">Nozzle (copper) with constricting orifice</text>

<line x1="280" y1="268" x2="300" y2="246" stroke="`#546e7a`" />

<text x="15" y="306" font-size="12" fill="`#263238`">Shield cap</text>

<line x1="90" y1="302" x2="306" y2="290" stroke="`#546e7a`" />

<text x="15" y="335" font-size="12" fill="`#263238`">Constricted plasma jet (transferred arc)</text>

<line x1="270" y1="331" x2="342" y2="331" stroke="`#546e7a`" />

<text x="15" y="388" font-size="12" fill="`#263238`">Work clamp lead (+)</text>

<text x="362" y="52" font-size="12" fill="`#263238`">Cathode lead (-)</text>

<text x="432" y="118" font-size="12" fill="`#263238`">Electrode (copper) + hafnium insert</text>

<line x1="428" y1="114" x2="368" y2="114" stroke="`#546e7a`" />

<text x="432" y="204" font-size="12" fill="`#263238`">Plasma chamber (swirled gas)</text>

<line x1="428" y1="200" x2="376" y2="226" stroke="`#546e7a`" />

<text x="432" y="250" font-size="12" fill="`#263238`">Shield gas channel</text>

<line x1="428" y1="246" x2="404" y2="236" stroke="`#546e7a`" />

<line x1="378" y1="312" x2="443" y2="312" stroke="#d32f2f" stroke-dasharray="4 3" />
<line x1="450" y1="312" x2="450" y2="350" stroke="#d32f2f" stroke-width="2" />
<line x1="443" y1="312" x2="457" y2="312" stroke="#d32f2f" stroke-width="2" />
<line x1="443" y1="350" x2="457" y2="350" stroke="#d32f2f" stroke-width="2" />
<text x="462" y="335" font-size="12" fill="#d32f2f">Torch height (about 2-6 mm)</text>

<text x="372" y="372" font-size="12" fill="`#3e2723`">Workpiece (anode)</text>

<text x="372" y="432" font-size="12" fill="`#263238`">Molten metal blown out through the kerf</text>

<text x="350" y="468" text-anchor="middle" font-size="12" fill="`#263238`">Swirled plasma gas is constricted by the nozzle; shield gas flows between nozzle and shield cap</text>

<text x="350" y="486" text-anchor="middle" font-size="12" fill="`#263238`">A pilot arc (electrode to nozzle) ionizes the path, then the arc transfers to the workpiece</text>

</svg>

### System Architecture

```mermaid
flowchart LR
    A["CNC or robot controller"] -- "Start, Arc OK, divided arc voltage" --> B["Plasma power supply (constant-current DC)"]
    B --> C["Gas console (plasma and shield gas)"]
    B --> D["Coolant system"]
    C --> E["Lead set (power, gas, coolant)"]
    D --> E
    B --> E
    E --> F["Torch (electrode, nozzle, shield)"]
    F -- "Transferred arc" --> G["Workpiece"]
    G -- "Work clamp return" --> B
    B -- "Arc voltage signal" --> H["Torch height controller"]
    H --> I["Z-axis drive"]
    I --> F
```

The power supply is a constant-current DC source, so the arc voltage is set by the arc length and gas conditions while the current stays at the setpoint. The gas console meters plasma and shield gas, and the lead set carries power, gas, and coolant to the torch.

### Core Components

#### Electrode

The electrode is the cathode. It consists of a copper body with a small emitter insert at the tip that releases electrons into the arc.

| Emitter material | Compatible gases | Notes |
| --- | --- | --- |
| Hafnium | Oxygen, air (oxidizing gases) | Forms a stable oxide layer that survives in oxidizing atmospheres; the standard choice for air and oxygen plasma |
| Zirconium | Air (lower-cost option) | Typically shorter life than hafnium |
| Tungsten (thoriated or other doped alloys) | Nitrogen, argon-hydrogen mixtures (non-oxidizing gases) | Used for inert and reducing plasma gases because oxidizing gases would destroy it |

As the emitter erodes, a pit forms at the tip and arc stability worsens. A commonly used replacement guide is a pit depth of about 1.5 mm (1/16 in), but the correct limit is set by the torch manufacturer.

#### Nozzle

The copper nozzle constricts the arc. Orifice size is matched to the rated current: a larger orifice carries more current, and an orifice that is too small for the current causes erosion and double arcing. Approximate orifice sizes by current class are given in the table below. They are order-of-magnitude values and vendor-specific.

| Class | Typical current | Typical cooling | Approximate orifice |
| --- | --- | --- | --- |
| Fine or low-current | 20-45 A | Air | about 0.5-1.1 mm |
| Handheld and light mechanized | 45-125 A | Air or liquid | about 1.0-1.7 mm |
| Mechanized | 130-260 A | Liquid | about 1.7-3.0 mm |
| Heavy-duty mechanized | 300-600 A or more | Liquid | about 3-5 mm |

Nozzle wear enlarges and distorts the orifice, which widens the kerf, increases bevel, and degrades edge quality.

#### Swirl Ring

The swirl ring has angled holes that inject plasma gas tangentially, creating a vortex around the electrode. The vortex centers and stabilizes the arc and keeps a cool gas layer against the nozzle wall. Clogged or damaged swirl holes cause an off-center arc and asymmetric cuts. The swirl direction also determines which side of the cut is squarer (see Cut Quality).

#### Shield Cap and Shield Gas

The shield cap surrounds the nozzle tip. It protects the nozzle from molten spatter and, in dual-gas torches, forms a channel for shield gas. The shield gas flows around the nozzle and can improve edge quality, protect against oxidation or nitriding, and cool the nozzle. Shield caps also serve as the electrical contact surface in ohmic height sensing on many systems.

#### Torch Body, Cooling, and Leads

- **Air-cooled torches:** the plasma gas flow also cools the consumables. They are lighter and simpler but limited to lower currents.
- **Liquid-cooled torches:** a closed coolant loop, commonly a water and glycol mix, circulates through the torch body and consumables. This permits higher currents and a longer duty cycle. A flow switch normally prevents arc start when coolant flow is inadequate.
- **Lead set:** a bundle that carries the DC power cable, gas hoses, and coolant lines. It has minimum bend radius and flex-life limits.

#### Mounting and Collision Protection

Mechanized torches mount in a clamp or a quick-disconnect holder with a breakaway (magnetic or spring-loaded) mount. On impact with a tipped-up part, the torch releases and signals the controller to stop, which protects the torch and the positioning axes.

### Arc Starting Methods

| Method | Mechanism | Advantages | Drawbacks |
| --- | --- | --- | --- |
| High-frequency (HF) start | A high-voltage, high-frequency spark across the electrode-nozzle gap ionizes the gas and creates the pilot arc | Reliable and well established; no moving parts | Generates strong electromagnetic noise that can disturb nearby electronics and CNC or robot controllers; needs careful grounding and shielding |
| Contact (blowback) start | The electrode rests against the nozzle under spring force; current flows, then gas pressure pushes the electrode back and draws the pilot arc | No HF noise; suited to electronics-dense cells | Moving parts wear; more sensitive to contamination and gas pressure |
| Pilot arc relay | After ignition, a relay maintains a low-current arc between electrode and nozzle until the arc transfers | Supports cutting over gaps and expanded metal | Pilot current adds wear to the nozzle orifice |

The pilot arc is normally kept as short as possible because it wears the nozzle. Systems with a continuous pilot mode are used for expanded metal or grating, at the cost of faster nozzle wear.

### Gas Systems

#### Plasma Gas and Shield Gas

The **plasma gas** passes through the swirl ring and becomes the plasma. The **shield gas** flows outside the nozzle. Single-gas torches may use only the plasma gas, while dual-gas torches use both. A **preflow** period purges the torch before ignition, and a **postflow** period after arc-off cools the consumables and clears the nozzle.

#### Gas Selection

| Material | Typical plasma gas | Typical shield gas | Result |
| --- | --- | --- | --- |
| Mild steel (quality cuts) | Oxygen | Air or nitrogen | Clean edge with low nitrogen content, fast cutting |
| Mild steel (economy) | Air | Air | Lower cost; the edge may be nitrided, which can cause porosity in later welds |
| Stainless steel | Nitrogen or argon-hydrogen mixtures | Nitrogen, or water-based shielding | Bright edge; hydrogen mixtures improve cutting of thick sections |
| Aluminum | Air, nitrogen, or argon-hydrogen mixtures | Air or nitrogen | Hydrogen mixtures favored for thick plate |
| Copper and brass | Nitrogen or air | Nitrogen or air | Higher current often required because of the thermal conductivity |
| Marking | Argon at low current | None or low flow | Fine surface line used for layout marking |

Gas pressures and flow rates are set by the manufacturer's cut chart, because they interact with orifice size, current, and consumable type. Compressed air must be dry, oil-free, and filtered to the manufacturer's specification, because moisture and oil shorten consumable life and cause unstable arcs.

### Torch Types and Configurations

| Type | Description | Typical use |
| --- | --- | --- |
| Handheld air plasma | Air-cooled, lower current, drag or standoff cutting | Fabrication shops, repair, field work |
| Mechanized conventional | Liquid-cooled, 100-400 A, mounted on a gantry or robot | General plate cutting |
| High-definition (high-tolerance) | Tightly constricted arc, high current density, precisely machined consumables, tight height control | Parts needing narrower kerf, smaller bevel, and cleaner edges |
| Fine plasma | Low current, small orifice | Thin sheet and small holes |
| Water-injection | Radial water injection constricts the arc further, often with nitrogen | Stainless and aluminum |
| Underwater or water-muffler | Cutting submerged or with a water shroud | Noise, fume, and distortion reduction |
| Bevel head | Tilting torch with tilt axes and kerf-angle compensation | Weld-prep edges, chamfers |
| Robot-mounted | Compact torch on a 6-axis arm | Structural steel, 3D profiles, pipe |
| Marking torch | Low-current argon arc | Layout lines, part identification |

Performance categories such as severance capacity, quality-cut capacity, and rated pierce capacity differ. Quality-cut thickness is normally lower than severance capacity, and pierce capacity is often lower than either [vendor-specific].

### Torch Height Control and CNC Interface

#### Initial Height Sensing

Before firing, the controller finds the plate surface. A common method is **ohmic sensing**: a small voltage is applied to the shield cap, and contact with the workpiece closes a circuit. Mechanical touch probes, floating heads, and capacitive sensors are alternatives. The controller then raises the torch to the programmed pierce height.

#### Arc-Voltage Height Control

A **torch height controller (THC)** holds the nozzle-to-work distance constant while cutting. It uses the relationship between arc voltage and torch height: if the plate warps and the gap grows, arc voltage rises, and the controller lowers the torch to restore the setpoint voltage.

The power supply usually outputs a **divided arc voltage** signal (a scaled-down copy, commonly in ratios such as 20:1 or 50:1) for the CNC to read safely. The CNC and power supply exchange a small set of signals:

- **Start:** the CNC commands the arc to fire.
- **Arc OK (transfer):** the power supply confirms the arc has transferred to the workpiece.
- **Divided arc voltage:** analog feedback for height control.
- **Gas, coolant, and fault status:** interlocks and diagnostics.

#### Anti-Dive and Voltage Lock

During slowdowns for corners and small holes, arc voltage changes for reasons unrelated to torch height, so a THC acting on the signal would drive the torch into the plate. Controllers therefore **lock** THC correction when speed falls below a set fraction of the cutting speed, and resume correction when speed recovers.

### Cut Sequence

```mermaid
flowchart TD
    A["Move to pierce point at travel height"] --> B["Initial height sense on plate surface"]
    B --> C["Raise to pierce height"]
    C --> D["Gas preflow"]
    D --> E["Fire pilot arc"]
    E --> F["Arc transfers to workpiece, Arc OK received"]
    F --> G["Pierce delay"]
    G --> H["Lower to cut height"]
    H --> I["Enable height control, start contour motion"]
    I --> J["Slow in corners, lock height control at low speed"]
    J --> K["End of cut: current and gas ramp-down"]
    K --> L["Arc off, gas postflow"]
    L --> M["Retract to travel height"]
```

The ramp-down at the end of the cut, where current and gas decrease gradually, reduces emitter erosion compared with an abrupt arc stop. Minimizing the number of arc starts also extends electrode life, because each start is a high-wear event.

### Piercing

Piercing is the hardest event for the torch, because molten metal blows back toward the nozzle and shield.

- **Pierce height:** a commonly used rule of thumb is about 1.5 to 2.5 times the cutting height, so molten material is less likely to hit the consumables [rule of thumb; use the manufacturer's cut chart].
- **Pierce delay:** a dwell at the pierce point lets the arc fully penetrate before motion begins. The delay grows with thickness.
- **Pierce in scrap:** place the pierce point in waste material and lead into the contour.
- **Running (flying) pierce:** on thin material the torch may begin moving during the pierce to reduce blowback.
- **Edge start:** starting from a plate edge avoids the pierce entirely, which is the standard approach for thickness near or above the rated pierce capacity.
- **Ramped current and gas:** staged increase reduces shock and wear.

### Cut Quality

#### Swirl Direction and the "Good Side"

Because the plasma gas spins, one side of the cut is squarer and the other side is more beveled. For a clockwise-swirl torch, the squarer side is the right side in the direction of travel, though this depends on the torch [torch-specific; check the manual]. To put the better edge on the finished part with a clockwise-swirl torch, program outside contours to be cut clockwise and internal contours (holes) counter-clockwise. A counter-clockwise-swirl torch reverses this.

#### Process Parameter Effects

| Parameter | Effect of increasing it | Notes |
| --- | --- | --- |
| Current | Thicker cutting capacity, higher speed, wider kerf | Requires a matched nozzle and raises consumable wear |
| Travel speed | Lower cost per part; too high causes lag, incomplete cuts, and high-speed dross | Too low causes low-speed dross and a wider kerf |
| Torch height | Wider kerf, more top-edge rounding, more bevel | Hold it constant with height control |
| Plasma gas flow and pressure | Affects arc constriction and melt ejection | Set from the cut chart |
| Shield gas | Alters edge squareness and nozzle protection | Gas type depends on material |
| Consumable condition | Worn parts increase bevel, dross, and kerf variation | Replace on measured quality |

#### Typical Defects

- **Bevel (cut angle):** non-vertical edge face. Conventional plasma typically produces a few degrees of bevel, and high-definition systems reduce it [vendor-specific].
- **Top-edge rounding:** results from excess heat at the top surface, often from excessive torch height or worn consumables.
- **High-speed dross:** a thin, hard-to-remove bead on the bottom edge when speed is too high.
- **Low-speed dross:** heavy, bubbly dross when speed is too low.
- **Top spatter:** molten droplets deposited on the top surface, usually a speed or height problem.
- **Kerf taper and wide kerf:** caused by torch height errors and consumable wear. Kerf width ranges from roughly 1.5 mm for fine plasma to several millimeters at high current.

Quality is commonly characterized against ISO 9013 quality classes for thermal cutting [check the current edition].

### Consumable Life and Maintenance

| Part | Function | Replacement trigger | Failure signs |
| --- | --- | --- | --- |
| Electrode | Arc emission | Emitter pit depth near the manufacturer limit | Hard starts, unstable arc, poor cut |
| Nozzle | Arc constriction | Enlarged, out-of-round, or damaged orifice | Wide kerf, bevel, double arcing |
| Swirl ring | Gas vortex | Blocked or damaged holes | Off-center arc, asymmetric cut |
| Shield cap | Protection and shield gas path | Spatter buildup, damaged tip | Poor ohmic sensing, uneven shield flow |
| O-rings | Gas and coolant sealing | Wear, hardening, leaks | Gas or coolant leaks, hard starts |

Maintenance practices:

- Use only the consumable set specified for the current, gas, and process.
- Apply the manufacturer-specified lubricant to O-rings in a thin film.
- Keep the plasma gas dry and filtered, and drain moisture traps regularly.
- Check coolant level, flow, and quality in liquid-cooled systems.
- Run the torch squareness check periodically, because a tilted torch causes a tapered edge.
- Replace consumables as a set when practical to avoid mismatched wear.

### Robot Integration

#### Tool Center Point

A **tool center point (TCP)** is the reference point on the tool whose position the controller tracks. For a plasma torch, the TCP is usually on the jet axis at the nozzle or shield tip, with tool Z aligned to the jet direction. Offsetting the TCP by the cutting height places programmed points on the workpiece. The TCP must be calibrated, and torch squareness to the robot flange verified, because a small angular error produces a cut-angle error.

#### Practical Considerations

- **HF noise:** HF arc starting can cause faults in robot controllers, encoders, and sensors. Contact-start torches avoid this; otherwise use shielded cabling, separation of power and signal routing, and proper grounding.
- **Cable management:** the lead set has a minimum bend radius and a limited flex life, so use a dress pack or a wrist-routing scheme that respects the manufacturer's limits.
- **Weight:** the torch, holder, and leads load the wrist. A lighter, compact torch preserves path accuracy and dynamics.
- **Height control:** gantry systems typically use a dedicated Z-axis THC. Robot cells may use fixed-height cutting with an initial height sense, or an arc-voltage interface to the robot controller if available. Validate on the real part.
- **Path accuracy:** articulated robots generally have lower absolute accuracy than rigid gantries. Calibrate the robot and verify the tolerance requirement for the cut.
- **Fixturing and distortion:** heat input can warp thin sheet, so clamp securely and plan cutting sequence.
- **Fault handling:** if Arc OK is lost mid-cut, the program should stop motion and follow a defined recovery routine.

**Example**

The following pseudocode uses a hypothetical API to show the control logic for one contour:

```python
def cut_contour(robot, torch, path, p):
    robot.move_to(path.pierce_point, offset_z=p.travel_height)
    surface_z = torch.find_surface(method="ohmic", speed=p.ihs_speed)
    robot.move_to(path.pierce_point, offset_z=surface_z + p.pierce_height)

    torch.preflow(p.preflow_s)
    torch.fire()
    if not torch.wait_arc_ok(timeout=p.transfer_timeout_s):
        torch.arc_off()
        raise RuntimeError("Arc failed to transfer")

    robot.dwell(p.pierce_delay_s)
    robot.move_to(path.pierce_point, offset_z=surface_z + p.cut_height,
                  speed=p.lower_speed)

    torch.thc_enable(setpoint=p.arc_voltage_v)
    for segment in path.segments:
        speed = p.speed_for(segment.curvature)
        torch.thc_hold(speed < p.thc_lock_fraction * p.cut_speed)
        if not torch.arc_ok():
            robot.stop()
            torch.arc_off()
            raise RuntimeError("Arc lost during cut")
        robot.move_along(segment, speed=speed)

    torch.thc_enable(False)
    torch.arc_off()            # ramp-down handled by the power supply
    torch.postflow(p.postflow_s)
    robot.retract(p.travel_height)
```

### Worked Calculation

The following script estimates key torch quantities for an illustrative mechanized air-plasma torch at 130 A with a 1.8 mm nozzle orifice. The arc-voltage gradient and discharge coefficient are assumed values and differ for real torches.

```python
import math

# Inputs (illustrative; not a vendor rating)
I        = 130.0      # A, set current
V_arc    = 140.0      # V, arc voltage at the set torch height
v_cut    = 1.2        # m/min, travel speed
d_o      = 1.8e-3     # m, nozzle orifice diameter
p_gauge  = 4.0e5      # Pa, gauge pressure in the plenum
p_atm    = 1.013e5    # Pa
Cd       = 0.8        # assumed discharge coefficient
gamma, R, T0 = 1.4, 287.0, 293.15   # air
k_h      = 6.0        # V/mm, assumed local arc-voltage gradient
V_meas   = 143.0      # V, measured during the cut

# Electrical and thermal quantities
P_arc = I * V_arc
v_s   = v_cut / 60.0                       # m/s
E_l   = P_arc / (v_s * 1000.0)             # J/mm, gross arc energy per length
A_o   = math.pi / 4 * d_o**2               # m^2
J     = I / (A_o * 1e6)                    # A/mm^2

# Cold-flow choked gas estimate
p0      = p_gauge + p_atm
ratio   = p0 / p_atm
choked  = (math.sqrt(gamma / (R * T0))
           * (2 / (gamma + 1)) ** ((gamma + 1) / (2 * (gamma - 1))))
m_dot   = Cd * A_o * p0 * choked
rho_std = p_atm / (R * T0)
Q_std   = m_dot / rho_std

# Height error from arc voltage
dh = (V_meas - V_arc) / k_h

print(f"Arc power:                     {P_arc/1000:.2f} kW")
print(f"Travel speed:                  {v_s*1000:.1f} mm/s")
print(f"Gross arc energy per length:   {E_l:.0f} J/mm")
print(f"Nozzle orifice area:           {A_o*1e6:.3f} mm^2")
print(f"Current density at orifice:    {J:.1f} A/mm^2")
print(f"Pressure ratio (p0/p_atm):     {ratio:.2f} (choked if > 1.89)")
print(f"Cold-flow mass flow:           {m_dot*1e3:.2f} g/s")
print(f"Cold-flow volume (standard):   {Q_std*3600:.2f} m^3/h")
print(f"Height error from arc voltage: {dh:+.2f} mm (torch too high)")
print(f"Z correction:                  {-dh:+.2f} mm")
```

**Output**

```plaintext
Arc power:                     18.20 kW
Travel speed:                  20.0 mm/s
Gross arc energy per length:   910 J/mm
Nozzle orifice area:           2.545 mm^2
Current density at orifice:    51.1 A/mm^2
Pressure ratio (p0/p_atm):     4.95 (choked if > 1.89)
Cold-flow mass flow:           2.41 g/s
Cold-flow volume (standard):   7.20 m^3/h
Height error from arc voltage: +0.50 mm (torch too high)
Z correction:                  -0.50 mm
```

Interpretation:

- The gross energy per unit length is an upper bound on the heat available to the cut. Much of it is carried away by the jet or lost to radiation and cooling [Inference].
- The current density of about 51 A/mm² shows how constriction concentrates the arc. High-definition designs typically push current density higher through smaller orifices [Inference].
- The gas flow is a cold-flow ideal estimate. Arc heating lowers gas density and changes the plenum pressure, so actual flow differs and the cut chart takes priority.
- A 3 V rise above the setpoint corresponds to a 0.5 mm height error under the assumed gradient, which is why accurate gradient calibration matters for the THC.

### Troubleshooting

| Symptom | Likely causes | Typical response |
| --- | --- | --- |
| No pilot arc | Worn electrode or nozzle, wrong gas pressure, coolant flow fault, HF or contact-start failure | Replace consumables, check gas and coolant interlocks, inspect leads |
| Arc fails to transfer | Poor work clamp connection, torch too high, dirty or painted contact area | Clean the clamp point, lower pierce height, check ground |
| Arc extinguishes mid-cut | Torch too high, speed too high, worn consumables, voltage dropout | Lower height, reduce speed, replace consumables |
| Double arcing (nozzle damage) | Worn electrode, torch too low, wrong gas, damaged swirl ring | Replace the full consumable set, check height and gas |
| Short consumable life | Wet or oily gas, frequent arc starts, wrong consumables, low coolant flow | Fix gas quality, reduce starts, verify parts and coolant |
| Heavy bottom dross | Speed wrong, worn nozzle, incorrect gas pressure, torch height off | Adjust to cut chart, replace nozzle |
| Excess bevel | Worn nozzle, torch not square, height too high, wrong cut direction | Replace consumables, square the torch, check swirl direction |
| Torch dives into the plate | Height control active at low speed, wrong voltage setpoint | Enable anti-dive and voltage lock, verify setpoint |
| Electronics faults at arc start | HF noise, poor grounding | Use contact start, improve shielding and grounding |
| Torch overheats | Coolant loss, blocked flow, excessive duty cycle | Stop, check coolant system, reduce duty cycle |

### Safety

- **Electrical shock:** mechanized plasma supplies often have open-circuit voltages in the hundreds of volts DC, which can be lethal [system-dependent]. Disconnect and lock out power before touching consumables.
- **Arc radiation:** the arc emits intense UV and visible light. Use filter lenses of the shade appropriate to the current as specified by the applicable standard, and protect exposed skin.
- **Fumes and gases:** cutting generates metal fumes (including hexavalent chromium from stainless steel and zinc fume from galvanized steel), ozone, and nitrogen oxides. Provide extraction and filtration.
- **Hydrogen hazard:** when cutting aluminum or other reactive metals on a water table, hydrogen can accumulate under the plate. Follow ventilation and water-agitation guidance, because hydrogen is explosive. Argon-hydrogen plasma gases are also flammable.
- **Noise:** plasma cutting is loud. Use hearing protection, or consider underwater or water-muffler configurations.
- **Fire and spatter:** sparks and molten metal ignite combustibles, so keep the area clear.
- **Compressed gas and coolant:** use rated hoses and fittings, and secure cylinders.
- **Standards:** relevant frameworks include ANSI Z49.1 (safety in welding, cutting, and allied processes), the IEC 60974 series (arc welding and cutting equipment, including power sources and torches), and ISO 10218 for robot cells. Check the current editions and local regulations.

### Selection Guidance

| Application | Suggested torch approach |
| --- | --- |
| General plate fabrication | Mechanized liquid-cooled torch with oxygen plasma on mild steel |
| Lower-cost cutting where edge chemistry is not critical | Air plasma |
| Stainless and aluminum | Nitrogen or argon-hydrogen plasma, water injection or dual-gas where available |
| Narrow kerf, small bevel, small holes | High-definition (high-tolerance) torch with tight height control |
| Thin sheet | Fine plasma at low current |
| Weld-prep bevels | Bevel head with kerf compensation |
| Structural steel, pipe, 3D profiles | Compact robot-mounted torch, contact start preferred |
| Noise and fume reduction | Underwater or water-muffler cutting |
| Layout and part marking | Low-current argon marking torch |

**Key Points**

- A plasma cutting torch constricts an electric arc through a swirling gas to form a jet that melts and ejects conductive metal. The process is a transferred arc from electrode to workpiece after a pilot arc ionizes the path.
- Electrode, nozzle, swirl ring, and shield cap are matched wear items. Electrode emitter material depends on the plasma gas: hafnium for oxygen and air, tungsten for non-oxidizing gases.
- Arc voltage rises with torch height, so the torch height controller uses it to hold a constant gap. The controller must lock out correction during slow motion to avoid diving.
- Gas selection sets edge chemistry and quality. Oxygen gives clean mild steel edges, while air is economical but can nitride the edge.
- Swirl direction makes one side of the cut squarer than the other, so contour direction must be programmed accordingly.
- Piercing and arc starts drive consumable wear. Pierce height, pierce delay, ramp-down, and minimizing starts extend life.
- Robot integration requires attention to HF noise, TCP calibration, cable management, and the lower absolute accuracy of articulated arms.
- Values such as pressures, orifice sizes, heights, and consumable life vary by vendor and process, so treat the figures here as starting points and follow the manufacturer's cut charts.

**Related Topics**

- Plasma power supplies and constant-current control
- Consumable design and wear mechanisms
- Torch height control and arc-voltage sensing
- Gas console design and plasma gas chemistry
- High-definition and water-injection plasma
- Bevel cutting and kerf compensation
- Robotic 3D plasma cutting and path programming
- Plasma marking and layout
- Fume extraction and water table safety
- Laser, waterjet, and oxy-fuel cutting end-effectors