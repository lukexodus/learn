## Laser Cutting Heads

### Overview

A laser cutting head is the end-effector assembly that delivers a laser beam to the workpiece and prepares it for cutting. It receives a beam, usually from a delivery fiber, and carries out four jobs:

1. **Shape the beam.** It collimates the beam, then focuses it to a small spot.
2. **Deliver assist gas.** A coaxial nozzle sends gas through the kerf to eject molten material or support combustion.
3. **Maintain the focal geometry.** It holds a constant gap between nozzle and workpiece, and can move the focal point relative to the surface.
4. **Protect the optics.** A replaceable window, cooling, and sensors keep spatter, fumes, and back-reflection from damaging the lenses.

Laser cutting is a thermal, non-contact process. The focused beam heats the material to melting or vaporization, and the coaxial gas jet removes the molten material from the kerf. The head's design sets how stable the spot size, focal position, and gas flow stay during a cut, and these are the main factors in cut quality.

### Laser Source and Head Design

The wavelength of the source determines the optical materials and the delivery method.

| Source | Typical wavelength | Beam delivery to head | Lens and window material | Notes |
| --- | --- | --- | --- | --- |
| Fiber laser | about 1.06-1.08 µm | Flexible optical fiber | Fused silica | Dominant for sheet metal; absorbed well by many metals |
| Disk or Nd:YAG | about 1.03-1.06 µm | Fiber | Fused silica | Used in some industrial and 3D cells |
| CO2 laser | 10.6 µm | Mirrors (flying optics or beam tube) | ZnSe lenses, copper or molybdenum mirrors | Common for nonmetals and some thick-plate work |
| Direct diode | about 0.9-1.0 µm; blue diodes near 0.45 µm | Fiber | Fused silica | Blue wavelengths are absorbed better by copper [varies by system] |

Fiber-delivered heads can be compact and robot-mountable because only a flexible cable reaches the head. CO2 systems need a mirror-based beam path, which restricts the head to gantry or flying-optics machines.

### Anatomy of a Cutting Head

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 560" width="700" height="560" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Fiber Laser Cutting Head Cross-Section (svg_diagram)</title>
<rect x="0" y="0" width="700" height="560" fill="#ffffff" />
<text x="350" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#263238">Fiber Laser Cutting Head Cross-Section (svg_diagram)</text>
<rect x="285" y="95" width="130" height="295" fill="#eceff1" stroke="#37474f" />
<rect x="315" y="304" width="70" height="86" fill="#c8e6c9" />
<polygon points="305,390 395,390 358,430 342,430" fill="#ffcc80" stroke="#e65100" />
<polygon points="330,390 370,390 356,430 344,430" fill="#c8e6c9" />
<rect x="287" y="240" width="14" height="55" fill="#4fc3f7" />
<line x1="350" y1="36" x2="350" y2="50" stroke="#607d8b" stroke-width="4" />
<rect x="325" y="50" width="50" height="50" fill="#b0bec5" stroke="#37474f" />
<polygon points="348,100 352,100 372,140 328,140" fill="#ef5350" opacity="0.55" />
<rect x="328" y="150" width="44" height="65" fill="#ef5350" opacity="0.55" />
<polygon points="328,229 372,229 350,455" fill="#ef5350" opacity="0.55" />
<ellipse cx="350" cy="145" rx="32" ry="7" fill="#90caf9" stroke="#1565c0" />
<ellipse cx="350" cy="222" rx="32" ry="7" fill="#90caf9" stroke="#1565c0" />
<rect x="318" y="297" width="64" height="7" fill="#81d4fa" stroke="#0277bd" />
<line x1="347" y1="432" x2="344" y2="446" stroke="#2e7d32" stroke-width="2" />
<line x1="353" y1="432" x2="356" y2="446" stroke="#2e7d32" stroke-width="2" />
<rect x="200" y="448" width="300" height="26" fill="#bcaaa4" stroke="#4e342e" />
<rect x="347" y="448" width="6" height="26" fill="#ffffff" />
<circle cx="350" cy="455" r="3" fill="#b71c1c" />
<rect x="415" y="335" width="55" height="16" fill="#a5d6a7" stroke="#2e7d32" />

<text x="15" y="72" font-size="12" fill="`#263238`">Delivery fiber and</text>

<text x="15" y="88" font-size="12" fill="`#263238`">connector (QBH-type)</text>

<line x1="150" y1="80" x2="325" y2="80" stroke="`#546e7a`" />

<text x="15" y="226" font-size="12" fill="`#263238`">Motorized focus axis</text>

<line x1="140" y1="222" x2="318" y2="222" stroke="`#546e7a`" />

<text x="15" y="272" font-size="12" fill="`#263238`">Cooling water channels</text>

<line x1="160" y1="268" x2="287" y2="268" stroke="`#546e7a`" />

<text x="15" y="354" font-size="12" fill="`#263238`">Gas chamber</text>

<line x1="95" y1="350" x2="315" y2="350" stroke="`#546e7a`" />

<text x="15" y="398" font-size="12" fill="`#263238`">Nozzle (copper alloy)</text>

<text x="15" y="413" font-size="12" fill="`#263238`">doubles as capacitive sensor electrode</text>

<line x1="245" y1="408" x2="319" y2="408" stroke="`#546e7a`" />

<text x="432" y="150" font-size="12" fill="`#263238`">Collimating lens (f_c)</text>

<line x1="382" y1="146" x2="427" y2="146" stroke="`#546e7a`" />

<text x="432" y="195" font-size="12" fill="`#263238`">Collimated beam</text>

<line x1="372" y1="191" x2="427" y2="191" stroke="`#546e7a`" />

<text x="432" y="226" font-size="12" fill="`#263238`">Focusing lens (f_f)</text>

<line x1="382" y1="222" x2="427" y2="222" stroke="`#546e7a`" />

<text x="432" y="304" font-size="12" fill="`#263238`">Protective window (cartridge)</text>

<line x1="382" y1="300" x2="427" y2="300" stroke="`#546e7a`" />

<text x="478" y="347" font-size="12" fill="`#263238`">Assist gas inlet</text>

<line x1="400" y1="430" x2="400" y2="448" stroke="#d32f2f" stroke-width="2" />
<line x1="393" y1="430" x2="407" y2="430" stroke="#d32f2f" stroke-width="2" />
<line x1="393" y1="448" x2="407" y2="448" stroke="#d32f2f" stroke-width="2" />
<text x="414" y="443" font-size="12" fill="#d32f2f">Standoff (about 0.5-1.5 mm)</text>

<text x="215" y="466" font-size="12" fill="`#3e2723`">Workpiece (kerf at center)</text>

<text x="350" y="505" text-anchor="middle" font-size="12" fill="`#263238`">Red dot: focal point, set relative to the top surface of the workpiece</text>

<text x="350" y="523" text-anchor="middle" font-size="12" fill="`#263238`">Assist gas leaves coaxially with the beam and ejects melt through the kerf</text>

</svg>

### Optical Train

```mermaid
flowchart LR
    A["Laser source"] --> B["Delivery fiber"]
    B --> C["Fiber connector"]
    C --> D["Collimating lens"]
    D --> E["Focusing lens"]
    E --> F["Protective window"]
    F --> G["Nozzle aperture"]
    G --> H["Workpiece"]
```

#### Fiber Connector

The connector holds the fiber end so that the diverging beam is centered on the collimator axis. Common industrial connector families are QBH and similar designs. High-power connectors include a water-cooled housing and an end-cap that expands the beam before it reaches the glass-air boundary. Contamination on the fiber end face is a leading cause of connector damage, so connectors should be opened only in a clean environment.

#### Collimating Lens

The collimator converts the diverging output of the fiber into a parallel beam. Its focal length $f_c$ sets the collimated beam diameter:

$$D \approx 2\,f_c\,\mathrm{NA}$$

where NA is the numerical aperture of the delivery fiber. A longer $f_c$ produces a larger collimated beam. Typical collimator focal lengths are about 75-150 mm.

#### Focusing Lens

The focusing lens, with focal length $f_f$, converts the collimated beam into a converging cone. The focused spot diameter is the fiber core diameter scaled by the ratio of the two focal lengths:

$$d_{spot} = d_{core}\,\frac{f_f}{f_c}$$

This ratio is the imaging magnification. A ratio of 1:1 images the fiber core onto the workpiece, and a ratio of 2:1 doubles the spot diameter. The equation is geometric and ignores lens aberrations and diffraction, so the real spot is somewhat larger.

#### Beam Quality Quantities

The **beam parameter product (BPP)** is the product of the beam waist radius $w_0$ and the far-field half-angle divergence $\theta$. It is conserved through ideal lossless optics, so it quantifies how tightly a beam can be focused:

$$\mathrm{BPP} = w_0\,\theta$$

For a fiber-delivered beam, BPP is approximately the fiber core radius times its NA. The dimensionless **M²** factor compares the BPP with that of an ideal Gaussian beam of wavelength $\lambda$:

$$M^2 = \frac{\pi\,\mathrm{BPP}}{\lambda}$$

The **Rayleigh length** $z_R$ is the distance from the waist over which the beam stays reasonably focused. For a multimode beam, a practical estimate is:

$$z_R \approx \frac{w_0}{\theta}$$

The spot radius at a distance $z$ from the focal plane follows:

$$w(z) = \sqrt{w_0^2 + (\theta z)^2}$$

The mean intensity inside the $1/e^2$ beam circle is approximately:

$$I \approx \frac{P}{\pi w^2}$$

A smaller spot gives high intensity but a shorter depth of focus. This trade-off drives the choice between spot size and thickness range.

#### Protective Window

The protective window, usually fused silica for fiber lasers, sits between the focusing lens and the nozzle. It is the sacrificial barrier that absorbs spatter, smoke, and back-blown debris, so the expensive lenses stay clean. Windows are normally mounted in a drawer or cartridge for quick replacement. Contamination absorbs laser power and heats the glass, which causes **thermal lensing**: the focal position shifts and the spot degrades. Many heads therefore monitor window temperature or contamination with sensors.

#### Autofocus and Zoom Optics

- **Motorized focus carriage:** a servo or stepper moves the focusing lens (or a lens group) along the beam axis, shifting the focal position relative to the nozzle. This allows automatic focus selection per material and thickness, and per process step such as piercing versus cutting.
- **Zoom or variable-magnification optics:** moving the collimating lens or an intermediate lens group changes the effective magnification, and therefore the spot diameter, from the same fiber. This allows small spots for thin sheet and larger spots for thick sections.
- **Adjustable beam profile:** some laser and head combinations support selectable intensity distributions (for example, a central core plus an outer ring) to tune kerf shape on thick material [vendor-specific feature].

### Nozzle and Assist Gas System

#### Coaxial Nozzle

The nozzle is a hollow cone with a small exit hole, usually made of copper alloy. The beam and gas leave together through this hole. Key properties:

- **Diameter:** commonly about 1.0-3.0 mm. Smaller exit holes give a more concentrated gas jet for thin sheet; larger holes give higher gas flow and more tolerance for beam-to-nozzle misalignment.
- **Standoff:** the gap between the nozzle tip and the workpiece surface, typically a fraction of a millimeter to about 1.5 mm. Gas pressure at the kerf drops quickly as this gap grows.
- **Single versus double nozzles:** a double (two-piece) nozzle adds a second concentric flow path. It is used in some oxygen-cutting setups to improve flow behavior at the kerf [design-dependent].
- **Centering:** the beam must pass through the center of the exit hole. An off-center beam can clip on the nozzle wall, overheating the nozzle and causing asymmetric cuts, with different quality along different travel directions.

#### Gas Mass Flow Through the Nozzle

When the supply pressure is above about 1.89 times ambient (for a gas with specific heat ratio $\gamma=1.4$), the nozzle flow is choked. The ideal mass flow rate is:

$$\dot{m} = C_d\,A\,p_0\sqrt{\frac{\gamma}{R\,T_0}}\left(\frac{2}{\gamma+1}\right)^{\frac{\gamma+1}{2(\gamma-1)}}$$

where $A$ is the exit area, $p_0$ is the absolute pressure in the nozzle chamber, $T_0$ is the gas temperature, $R$ is the specific gas constant, and $C_d$ is a discharge coefficient. This shows that gas consumption scales with the exit area (the square of diameter) and linearly with pressure. Real flow is lower than this ideal estimate because of internal losses and line pressure drops.

#### Assist Gas Selection

| Gas | Typical role | Typical materials | Edge result | Typical pressure range |
| --- | --- | --- | --- | --- |
| Oxygen | Reactive: oxidation of iron adds heat to the process | Carbon and mild steel | Oxide layer on the edge; allows faster cutting of thick plate | Low, often below a few bar |
| Nitrogen | Inert: purely mechanical melt ejection | Stainless steel, aluminum, brass | Bright, oxide-free edge | High, commonly 10-25 bar or more |
| Compressed air | Mixed: partly reactive | Thin steel, aluminum, nonmetals | Slight oxidation; economical | Medium to high |
| Argon or other inert | Inert, special cases | Titanium and reactive alloys | Contamination-free edge | Application-specific |

Pressure ranges are typical starting points. Actual values depend on material, thickness, nozzle diameter, and vendor cutting tables.

### Height Sensing and Motion Control

#### Capacitive Height Sensing

In capacitive height control, the nozzle (electrically insulated from the head body by a ceramic ring) acts as one electrode of a capacitor and the conductive workpiece acts as the other. Capacitance rises as the gap shrinks, so the sensor electronics convert the signal to a distance. The CNC then drives the Z axis to hold the programmed standoff while the head follows a warped or tilted sheet. Considerations:

- It works on conductive workpieces; non-conductive or very thin and flexible materials may need other sensors or fixed-height cutting.
- Plasma plumes, spatter on the nozzle, wet surfaces, and nearby clamps or sheet edges can disturb the signal.
- The sensor typically needs calibration on the actual material, and the response can change with nozzle shape and wear.

#### Collision Protection

A breakaway mount, magnetic or spring-loaded, lets the lower part of the head detach on contact (for example, with a tipped-up part) and signals the controller to stop. Because the nozzle sits very close to the sheet, collision protection is standard on production heads.

#### Cut Cycle

```mermaid
flowchart TD
    A["Move to pierce position at safe height"] --> B["Find surface with height sensor"]
    B --> C["Set pierce focus and standoff"]
    C --> D["Open assist gas"]
    D --> E["Laser on with ramped power"]
    E --> F["Pierce dwell or pierce-through detection"]
    F --> G["Lower to cutting standoff, set cutting focus"]
    G --> H["Contour motion with height control"]
    H --> I["Corner and small-feature power or speed modulation"]
    I --> J["Laser off"]
    J --> K["Gas off and retract"]
```

### Head Types and Configurations

| Type | Description | Typical use |
| --- | --- | --- |
| Fixed-focus 2D head | Manual or fixed focal position; fixed vertical beam | Basic sheet cutting, lower-cost machines |
| Autofocus 2D head | Motorized focus (and sometimes zoom), capacitive height control | Production flatbed fiber laser cutting |
| High-power head | Water-cooled optics, window temperature sensing, robust protection | Thick plate and high-throughput sheet cutting [power ratings vary by vendor] |
| 3D / 5-axis head | Compact, slender nozzle, designed for tilted orientations; often integrated into a 5-axis machine or robot | Formed parts, hydroformed or stamped components, trimming |
| Bevel / tilting head | Adds one or two tilt axes to cut chamfers or weld-prep edges | Plate preparation, structural fabrication |
| Tube-cutting head | Optimized for cutting round and profile tubes, often with tilt for beveled joints | Tube and profile processing |
| Low-power or micro head | Short focal lengths, small spots | Thin foils, medical devices, fine features |
| Ultrashort-pulse head | Delivers picosecond or femtosecond pulses, often with scanner optics | Precision micro-cutting with minimal thermal damage |

### Process Parameters and Cut Quality

#### Parameter Effects

| Parameter | Effect of increasing it | Notes |
| --- | --- | --- |
| Laser power | Higher speed or thickness capacity | Raises thermal load on window and optics |
| Cutting speed | Lower cost per part, but eventually incomplete cuts, dross, and heavy striation | There is an optimal window for each thickness |
| Focal position | Moves the spot relative to the surface; affects kerf width and edge quality | Setting depends on gas and material |
| Spot size | Larger spot widens the kerf and lowers intensity | Smaller spots favor thin sheet, larger spots help thick sections |
| Gas pressure | Better melt ejection and edge quality for inert cutting | Increases gas consumption; too high can disturb the melt |
| Nozzle diameter | Larger nozzles allow higher flow and are less sensitive to misalignment | Needs a higher flow capacity from the gas supply |
| Standoff | Larger gap reduces effective gas pressure at the kerf and lowers quality | Keep small and constant |
| Pulse frequency and duty (when pulsed) | Controls heat input per unit length | Used on corners, fine features, and piercing |

#### Focal Position Rules of Thumb

For oxygen cutting of carbon steel, the focus is commonly set near or slightly above the top surface. For nitrogen cutting of thick stainless steel or aluminum, the focus is commonly set below the top surface, so the beam is narrower deeper in the cut and melt is ejected cleanly [rule of thumb; optimal value varies with thickness, nozzle, and head, so use the manufacturer's cutting tables as a starting point].

#### Defects and Their Typical Causes

- **Dross or burr on the bottom edge:** speed too high or low, insufficient gas pressure, worn or contaminated nozzle, wrong focus.
- **Striations:** lines on the cut face from melt-flow instability; worse with thick sections and high speed.
- **Kerf taper:** the cut is narrower at the bottom, caused by beam divergence and energy loss in thick material.
- **Heat-affected zone and burn marks:** excess energy per unit length, especially in corners and small holes.
- **Oxidation or discoloration (inert gas):** low gas purity, leaks, or too low a pressure.

### Piercing

Piercing is the initial penetration. It generates the most spatter and is the main source of window and nozzle contamination.

- **Static pierce:** laser on at full power with the head stationary until the material is penetrated. This is simple but creates a large spatter plume on thick material.
- **Ramped or staged pierce:** power and gas pressure increase gradually, sometimes with the focus and standoff raised during the pierce. This reduces spatter and nozzle fouling.
- **Pulsed pierce:** short high-power pulses limit heat input.
- **Pierce detection:** some controllers use optical or process sensors to detect penetration, which saves time and lowers the chance of leaving a partially pierced hole.
- **Pierce position:** place pierce points in waste material, with a lead-in to the contour.

### Robot Integration

#### Tool Center Point

A **tool center point (TCP)** is the reference point on the tool whose position the robot controller tracks. For a laser cutting head, a typical setup defines the TCP on the beam axis, with tool Z aligned to the beam. Two common choices:

- **Nozzle tip TCP:** useful for standoff, collision checking, and height-sensor logic.
- **Focus TCP:** the nozzle tip offset along the beam axis by the standoff plus the focal offset, so programmed points correspond to the focal position.

The TCP must be calibrated, and the beam axis alignment relative to the robot flange verified, because a small angular error translates into positional error at the workpiece.

#### Mechanical and Utility Considerations

- **Fiber routing:** the delivery fiber has a minimum bend radius and limited tolerance to twisting or tension. Use a dress pack or hollow-wrist routing that respects the manufacturer's dynamic bend radius and rotation limits. Damage can be sudden and costly.
- **Weight and balance:** the head, sensors, and cables load the robot wrist and reduce dynamic accuracy, so use a lightweight head.
- **Utilities:** the head needs gas, cooling water (for high-power heads), sensor and drive cabling, and often compressed air for cross-jet or window protection.
- **Path accuracy:** articulated robots generally have lower absolute accuracy than rigid gantries. Compensate with robot calibration, offline program correction with touch-up, or on-part referencing, and verify tolerance requirements before choosing a robot cell for fine cuts.
- **Accessibility:** slender nozzles and compact heads help reach into formed parts. Check for collision between the head body and the part geometry during offline programming.
- **Height control:** capacitive sensing can follow part deviations, but for tilted orientations and curved parts the sensor signal and nozzle geometry affect behavior, so validate on the real part.

**Example**

The following pseudocode uses a hypothetical API to show the control logic for one contour in a robot cell:

```python
def cut_contour(robot, head, path, p):
    # Approach pierce point at safe height
    robot.move_to(path.start, offset_z=p.safe_height)

    # Find surface and set pierce conditions
    head.height_control_enable(False)
    surface_z = head.find_surface(p.search_speed)
    robot.move_to(path.start, offset_z=surface_z + p.pierce_standoff)
    head.set_focus(p.pierce_focus)
    head.gas_on(p.pierce_gas, p.pierce_pressure)

    # Ramped pierce
    head.laser_on(power=p.pierce_power_start)
    head.ramp_power(p.pierce_power_end, duration=p.pierce_ramp_s)
    head.wait_pierce_complete(timeout=p.pierce_timeout_s)

    # Transition to cutting conditions
    head.set_focus(p.cut_focus)
    head.gas_set_pressure(p.cut_pressure)
    head.height_control_enable(True, setpoint=p.cut_standoff)

    for segment in path.segments:
        speed = p.speed_for(segment.curvature)
        power = p.power_for(segment.curvature)   # reduce heat input in corners
        head.set_power(power)
        robot.move_along(segment, speed=speed)

    head.laser_off()
    head.gas_off()
    robot.retract(p.safe_height)
```

### Worked Calculation

The script below estimates the key optical and gas quantities for a 6 kW fiber-laser head with a 100 µm core, NA of 0.12, a 100 mm collimator, and a 200 mm focusing lens. It also evaluates the window loading and the nozzle gas flow for a 2 mm nozzle at 15 bar gauge with nitrogen. The values are illustrative.

```python
import math

# Inputs (illustrative fiber-laser head)
P_laser  = 6000.0     # W
core_d   = 100e-6     # m, delivery fiber core diameter
NA       = 0.12       # fiber numerical aperture
f_col    = 100e-3     # m, collimating lens focal length
f_foc    = 200e-3     # m, focusing lens focal length
lam      = 1.07e-6    # m, wavelength
z_win    = 60e-3      # m, window distance before the focal plane
absorb   = 0.005      # fraction of power absorbed by a contaminated window
d_nozzle = 2.0e-3     # m, nozzle exit diameter
p_gauge  = 15e5       # Pa, gauge pressure in nozzle chamber
p_atm    = 1.013e5    # Pa
Cd       = 0.9        # assumed discharge coefficient
gamma, R, T0 = 1.4, 296.8, 293.15   # nitrogen

# Optics
BPP    = (core_d / 2) * NA
M2     = BPP * math.pi / lam
D_col  = 2 * f_col * NA
mag    = f_foc / f_col
d_spot = core_d * mag
w0     = d_spot / 2
theta  = (D_col / 2) / f_foc
z_R    = w0 / theta
I_foc  = P_laser / (math.pi * (w0 * 100) ** 2)       # W/cm^2
w_win  = math.sqrt(w0 ** 2 + (theta * z_win) ** 2)
I_win  = P_laser / (math.pi * (w_win * 100) ** 2)    # W/cm^2

# Assist gas (choked flow)
p0      = p_gauge + p_atm
A       = math.pi / 4 * d_nozzle ** 2
choked  = math.sqrt(gamma / (R * T0)) * (2 / (gamma + 1)) ** ((gamma + 1) / (2 * (gamma - 1)))
m_dot   = Cd * A * p0 * choked
rho_std = p_atm / (R * T0)
Q_std   = m_dot / rho_std

print(f"Beam parameter product:      {BPP*1e6:.2f} mm*mrad")
print(f"Equivalent M^2:              {M2:.2f}")
print(f"Collimated beam diameter:    {D_col*1e3:.1f} mm")
print(f"Magnification:               {mag:.2f}")
print(f"Focused spot diameter:       {d_spot*1e6:.1f} um")
print(f"Focusing half-angle:         {theta*1e3:.1f} mrad")
print(f"Rayleigh length (w0/theta):  {z_R*1e3:.2f} mm")
print(f"Depth of focus (2 z_R):      {2*z_R*1e3:.2f} mm")
print(f"Mean intensity at focus:     {I_foc/1e6:.2f} MW/cm^2")
print(f"Beam diameter at window:     {2*w_win*1e3:.2f} mm")
print(f"Mean intensity at window:    {I_win/1e3:.2f} kW/cm^2")
print(f"Power absorbed in window:    {P_laser*absorb:.1f} W")
print(f"N2 mass flow (choked):       {m_dot*1e3:.2f} g/s")
print(f"N2 volume flow (standard):   {Q_std*3600:.1f} m^3/h")
```

**Output**

```plaintext
Beam parameter product:      6.00 mm*mrad
Equivalent M^2:              17.62
Collimated beam diameter:    24.0 mm
Magnification:               2.00
Focused spot diameter:       200.0 um
Focusing half-angle:         60.0 mrad
Rayleigh length (w0/theta):  1.67 mm
Depth of focus (2 z_R):      3.33 mm
Mean intensity at focus:     19.10 MW/cm^2
Beam diameter at window:     7.20 mm
Mean intensity at window:    14.73 kW/cm^2
Power absorbed in window:    30.0 W
N2 mass flow (choked):       10.51 g/s
N2 volume flow (standard):   32.5 m^3/h
```

Interpretation:

- The intensity at the focus is more than a thousand times the intensity at the window, which is why a clean window can tolerate high power but a contaminated one can fail.
- Even 0.5 % absorption in the window deposits tens of watts in a small piece of glass. This is enough to cause thermal lensing and focal shift [Inference; the exact effect depends on window thickness, cooling, and coating].
- The depth of focus of only a few millimeters shows why the focal position and the standoff matter for thick material.
- The gas flow is an ideal estimate. Actual consumption depends on nozzle internal geometry, line losses, and regulator behavior, so verify against the supplier's data.

### Consumables and Maintenance

Lifetimes below are indicative only. Actual life depends on material, piercing frequency, power, gas quality, and operator practice.

| Part | Function | Typical replacement trigger | Failure signs |
| --- | --- | --- | --- |
| Nozzle | Gas delivery and beam aperture | Deformation, spatter buildup, damaged exit hole | Asymmetric cut, dross, unstable height signal |
| Protective window | Shields the lenses | Visible contamination, temperature alarm, cut-quality drift | Focus shift, reduced cutting speed, window burn marks |
| Ceramic insulator ring | Isolates the nozzle for capacitive sensing | Cracks, contamination | Erratic height sensing, collisions |
| Seals and O-rings | Gas and water sealing | Leaks, hardening | Gas loss, water seepage |
| Focusing and collimating lenses | Beam shaping | Coating damage or contamination that cleaning does not remove | Lower power at the workpiece, hot spots |
| Fiber end-cap and connector | Beam input | Contamination, damage | Local heating of connector, power loss alarms |

Maintenance practices:

- Inspect the protective window at the start of each shift, and replace or clean it per the manufacturer's procedure. Handle optics only with approved gloves and tools.
- Use the manufacturer-approved cleaning materials. Avoid abrasive wipes and unapproved solvents.
- Perform a beam centering check when changing nozzles: fire a brief low-power shot onto tape covering the nozzle and verify that the mark is centered, then adjust the nozzle centering screws as needed.
- Keep assist gas dry and filtered. Oil or moisture in compressed air contaminates the window and degrades cuts.
- Check cooling-water temperature, flow, and quality, and confirm that interlocks function.
- Run the height-sensor calibration after a nozzle change.

### Troubleshooting

| Symptom | Likely causes | Typical response |
| --- | --- | --- |
| Dross on the bottom edge | Wrong speed, low gas pressure, worn nozzle, focus off | Adjust parameters, replace nozzle, recheck focus |
| Cut quality differs by travel direction | Beam not centered in the nozzle | Re-center the nozzle |
| Declining cutting speed over a shift | Contaminated window, thermal lensing | Replace or clean window, check temperature sensor |
| Erratic height following | Dirty or damaged nozzle, damaged ceramic ring, sensor calibration drift | Clean or replace, recalibrate |
| Nozzle overheating or burning | Beam clipping the nozzle, poor centering | Re-center, check collimation and focus |
| Back-reflection alarm on reflective metals | Specular reflection during pierce, wrong parameters | Use a ramped pierce, adjust angle or parameters, follow vendor guidance |
| Gas consumption higher than expected | Oversize nozzle, leaks, regulator issue | Check nozzle diameter and fittings |
| Incomplete cut on thick material | Speed too high, focus too high or low, insufficient power or gas | Recheck cutting table and optics condition |
| Water or gas leak at head | Damaged seals or fittings | Shut down, depressurize, replace seals |

### Safety

- **Laser radiation:** industrial cutting lasers are Class 4. Direct and diffusely reflected beams can cause permanent eye and skin injury, and a beam can ignite materials. Operate only in enclosures with interlocks and use wavelength-rated protective eyewear where required.
- **Invisible radiation:** fiber laser wavelengths near 1 µm and CO2 radiation at 10.6 µm are not visible. Visible pilot beams do not indicate when the cutting laser is active.
- **Fumes and particulates:** cutting generates fumes and particles, some hazardous depending on the material (coatings, plastics, composites). Use extraction and filtration, and avoid materials that release toxic gases such as PVC.
- **Fire and explosion:** assist oxygen and combustible materials increase fire risk. Keep the area clear and have suitable fire protection.
- **Compressed gases:** high-pressure gas lines and cylinders need proper handling and rated equipment.
- **Standards:** relevant frameworks include IEC 60825-1 (laser product safety), ISO 11553-1 (safety of laser processing machines), and ISO 10218 for industrial robot cells. Check the currently applicable editions and local regulations.

### Selection Guidance

| Application | Suggested head approach |
| --- | --- |
| High-volume thin sheet metal | Autofocus 2D head with capacitive height control and a small spot |
| Thick plate | High-power head with water-cooled optics and larger spot or zoom capability |
| Mixed materials and thicknesses | Zoom or variable-spot head |
| Formed or 3D parts | Compact 3D head on a 5-axis machine or robot |
| Tubes and profiles | Tube-cutting head with tilt capability |
| Beveled edges and weld prep | Bevel/tilting head |
| Fine features, thin foils | Low-power head with short focal lengths or ultrashort-pulse optics |
| Reflective metals | Head with back-reflection monitoring and appropriate pierce strategy |

**Key Points**

- A laser cutting head collimates and focuses the beam, supplies coaxial assist gas, controls the nozzle-to-workpiece gap, and protects the optics.
- The focused spot size follows the ratio of focusing to collimating focal lengths times the fiber core diameter; beam parameter product sets how small and how long-focused the spot can be.
- The protective window is the most important consumable for optics protection; contamination causes thermal lensing and power loss.
- Assist gas choice sets the process type: oxygen for reactive cutting of carbon steel, nitrogen for oxide-free edges on stainless steel and aluminum.
- Capacitive height sensing and collision protection keep the standoff constant and protect the head, but they depend on a clean, correctly centered nozzle.
- Robot-mounted heads add challenges such as fiber routing, TCP calibration, and reduced absolute accuracy compared with rigid gantries.
- Parameter values, lifetimes, and pressures vary with vendor, material, and process, so treat the figures in this reference as starting points and follow the manufacturer's documentation.

**Related Topics**

- Fiber laser sources and beam delivery fibers
- Beam quality, M², and focusing optics design
- Assist gas systems and nozzle fluid dynamics
- Capacitive and optical height sensing for thermal cutting
- Thermal lensing and optical protection
- Laser piercing strategies and spatter control
- 3D laser cutting with robots and 5-axis machines
- Laser safety systems and enclosure design
- Plasma, waterjet, and EDM cutting end-effectors
- Ultrashort-pulse laser micromachining heads