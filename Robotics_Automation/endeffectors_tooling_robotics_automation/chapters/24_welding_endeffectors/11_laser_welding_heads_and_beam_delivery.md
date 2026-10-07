## Laser Welding Heads and Beam Delivery


### Overview

A **laser welding head** is the end-effector that shapes, focuses, and positions a high-power laser beam on the joint. It also protects its own optics from the process, supplies shielding gas, and often carries sensors. **Beam delivery** is everything that carries laser light from the source to the head: usually a flexible process fiber, sometimes mirrors. Together they set the spot size, intensity, focus position, and path accuracy of the weld.

Laser welding has three characteristics that distinguish it from arc or resistance welding:

- **Very high intensity in a very small spot.** Intensities of the order of MW/cm² produce a vapor capillary (**keyhole**) that gives deep, narrow welds at high speed. Small errors in focus position, spot size, or seam position change the result.
- **The "tool" is light.** Nothing contacts the workpiece, so the robot positions the focal spot rather than an electrode or torch. Optical contamination, thermal lensing, and misalignment degrade the process without any visible mechanical damage.
- **Laser safety dominates cell design.** Even a scattered or reflected beam can cause serious eye or skin injury or ignite materials.

Terms used throughout:

- **TCP (Tool Center Point):** the reference point the robot controller positions. On a laser head it is normally defined at the focal point (or a fixed offset from it) along the optical axis.
- **BPP (Beam Parameter Product):** the product of the beam waist radius and the far-field half-angle divergence, in mm·mrad. It measures how tightly a beam can be focused.
- **NA (Numerical Aperture):** the sine of the maximum half-angle of light leaving a fiber.
- **Keyhole welding (deep-penetration mode):** welding with intensity high enough to vaporize metal and form a vapor capillary. **Conduction welding** melts without a stable keyhole and gives shallower, wider welds.
- **Defocus:** displacement of the focal point from the workpiece surface along the beam axis.
- **Remote laser welding:** welding with a scanner head at a long working distance, where mirrors steer the spot instead of the robot moving the whole head.

### Laser Sources and Wavelength Considerations

| Source | Typical wavelength | Delivery | Notes for robotic welding |
| --- | --- | --- | --- |
| Ytterbium fiber laser | About 1070 nm | Process fiber | The most common source for robotic welding. Output BPP ranges from near diffraction-limited (single-mode) to multimode, depending on the delivery fiber core |
| Disk laser (Yb:YAG) | About 1030 nm | Process fiber | Multimode fiber delivery. Used in automotive and remote welding |
| Direct diode (near-infrared) | About 900 to 980 nm | Process fiber | Generally higher BPP than fiber or disk lasers at equal power. Suited to conduction and wide-seam processes |
| Blue diode / green (frequency-doubled) | About 450 nm / 515 to 532 nm | Process fiber | Copper absorbs much more at these wavelengths than at 1 µm. Used for copper and battery applications |
| CO2 | 10.6 µm | Mirrors or hollow waveguide (silica fiber does not transmit this wavelength) | Legacy in robotic cells. Delivery is more complex, and it is still used in some remote-welding systems |
| Nd:YAG (lamp or diode pumped) | 1064 nm | Process fiber | Legacy. Fiber-delivered |

**Wavelength effects on the process**

- Absorptivity of a solid metal surface varies with wavelength, material, temperature, and surface condition. Once a keyhole forms, multiple reflections inside it raise effective absorption well above the cold-surface value.
- Copper and aluminum reflect a large fraction of near-infrared light before a keyhole forms. This causes unstable process initiation, spatter, and **back-reflection** into the delivery fiber.
- At 10.6 µm, plasma above the keyhole absorbs more of the beam than at about 1 µm, so CO2 processes have historically needed plasma suppression (commonly helium).
- Optical materials depend on wavelength. Fused silica is the standard lens, window, and fiber material near 1 µm. CO2 systems use ZnSe lenses and metal mirrors instead.

Specifications vary by manufacturer and model. Verify against the source datasheet.

### Beam Quality Fundamentals

#### Beam Parameter Product

$$\text{BPP} = w_0 \, \theta = M^2 \frac{\lambda}{\pi}$$

Here $w_0$ is the beam waist radius, $\theta$ is the far-field half-angle divergence, $\lambda$ is the wavelength, and $M^2$ is the beam quality factor ($M^2 = 1$ for an ideal Gaussian beam). BPP is conserved through lossless, aberration-free optics. Focusing trades spot size against convergence angle and cannot reduce BPP.

**Example**

At $\lambda = 1.07\ \mu\text{m}$, an ideal Gaussian beam ($M^2 = 1$) has:

$$\text{BPP} = \frac{1.07 \times 10^{-3}\ \text{mm}}{\pi} \approx 0.34\ \text{mm·mrad}$$

A multimode fiber beam with $\text{BPP} = 6\ \text{mm·mrad}$ corresponds to $M^2 \approx 6/0.34 \approx 18$.

**Conclusion:** a multimode process fiber delivers a beam far from diffraction-limited, so the spot is larger and the depth of focus shorter than an ideal beam of equal size would have. BPP values at different wavelengths are not directly comparable through BPP alone, because the diffraction limit scales with $\lambda$.

#### Fiber Output BPP

A step-index multimode fiber that is fully filled has approximately:

$$\text{BPP}_{fiber} \approx r_{core} \cdot NA$$

Real beams often fill the fiber only partially, so the actual BPP is usually at or below this estimate.

| Core diameter | BPP at NA 0.12 (fully filled estimate) |
| --- | --- |
| 50 µm | 3.0 mm·mrad |
| 100 µm | 6.0 mm·mrad |
| 200 µm | 12 mm·mrad |
| 400 µm | 24 mm·mrad |

#### Imaging the Fiber onto the Workpiece

A welding head images the fiber end face onto the workpiece using a collimating lens (focal length $f_c$) and a focusing lens (focal length $f_f$). The magnification is $m = f_f/f_c$:

$$d_{spot} = d_{core} \cdot \frac{f_f}{f_c}, \qquad NA_{out} = NA \cdot \frac{f_c}{f_f}$$

These relations are geometric. They ignore diffraction, lens aberrations, thermal lensing, and mode filling, which all enlarge the real spot. The collimated beam diameter between the lenses is approximately:

$$D_{col} \approx 2 \, f_c \, NA$$

The collimating and focusing optics must have clear apertures larger than $D_{col}$ with margin.

#### Depth of Focus

Define the depth of focus as $\pm z_R$, the distance over which the beam radius grows by a factor of $\sqrt{2}$:

$$z_R = \frac{w_0}{\theta} = \frac{w_0^2}{\text{BPP}}$$

Because $z_R \propto w_0^2$, a larger spot tolerates more focus-position error. Spot size at a defocus $\Delta z$:

$$w(\Delta z) = \sqrt{w_0^2 + (\theta \, \Delta z)^2}$$

#### Intensity and Keyhole Formation

The average intensity over a circular spot of radius $w_0$ is:

$$I = \frac{P}{\pi w_0^2}$$

A threshold on the order of 1 MW/cm² is commonly cited for the onset of deep-penetration keyhole welding of metals. The real threshold depends on the material, wavelength, travel speed, and shielding [Inference].

Heat input per unit length (line energy) is:

$$E_L = \frac{P}{v}$$

where $P$ is laser power at the workpiece and $v$ is travel speed.

### Beam Delivery

#### Fiber Delivery

A fiber-delivered system carries the beam from the laser to the robot-mounted head through a flexible, armored **process fiber cable**. Fiber delivery is the standard for robotic laser welding with 1 µm class lasers.

```mermaid
flowchart LR
    LS["Laser source: resonator, power supply, chiller"] --> BS["Optional beam switch or coupler"]
    BS --> PF["Process fiber: armored, interlock loop"]
    PF --> DP["Robot dress pack or arm routing"]
    DP --> CN["Head connector"]
    CN --> CO["Collimator"]
    CO --> SC["Optional scanner or oscillation unit"]
    SC --> FO["Focusing optic"]
    FO --> PW["Protective window"]
    PW --> NZ["Nozzle and shielding gas"]
    NZ --> WP["Workpiece"]
    SN["Sensors: coaxial camera, photodiodes, seam tracker"] -.-> RC["Robot controller and PLC"]
    RC -.-> LS
    RC -.-> SC
    WP -.-> SN
```

**Fiber cable construction**

| Element | Function |
| --- | --- |
| Fiber core and cladding | Guides the laser light. The core diameter and NA set the BPP |
| End cap (fused silica block, fused to the fiber end) | Lets the beam expand before reaching a glass-air surface, which lowers intensity at that surface and reduces damage from contamination |
| Cladding light stripper | Removes light that leaked into the cladding so it does not heat the connector or the jacket |
| Connector | Mates to the laser output and the head input. Connector styles are vendor-specific (for example QBH-type or LLK-type families) and must match the rated power |
| Armored jacket | Protects against crush and abrasion, and limits the bending radius |
| Interlock conductors | Form a safety loop through the fiber cable so that a cable break or disconnect shuts off the laser |
| Temperature or light sensors in the connector [Inference: availability varies] | Detect connector overheating or back-reflected light |

**Why end caps matter**

Take a 4 kW beam leaving a 100 µm core, whose radius is 0.005 cm:

$$I_{face} = \frac{4000}{\pi (0.005)^2} \approx 5.1 \times 10^{7}\ \text{W/cm}^2 = 51\ \text{MW/cm}^2$$

This exceeds the intensity at the workpiece focus in the worked example below, because the focal image is larger than the fiber core. A speck of dust or a scratch on a bare glass-air surface at this intensity can absorb enough power to burn. An end cap moves the glass-air interface to a point where the beam has expanded.

**Fiber selection**

| Parameter | Considerations |
| --- | --- |
| Core diameter | A smaller core gives a lower BPP and a tighter or longer-range spot, but higher intensity at the fiber face and less tolerance for launch error. A larger core gives a larger spot and more tolerance |
| NA | Higher NA increases BPP for a given core. Low-NA fibers preserve beam quality but are more sensitive to bending |
| Length | Longer fibers add slack for robot motion and increase the chance of damage. Stimulated Raman scattering can limit length at very high power with small cores [Inference: depends on laser and power] |
| Power rating | The fiber and connector must be rated for the laser power and duty cycle |
| Mechanical rating | Bend radius, torsion, and number of flex cycles |
| Interlock | Must match the laser's safety interface |

#### Fiber Routing on a Robot

- **Bend radius.** Bending couples light into higher-order modes and into the cladding. This degrades beam quality, adds loss, and heats the cable. Keep every bend above the manufacturer's dynamic minimum radius. A few hundred millimeters is common practice for robot-mounted process fibers [Inference: depends on fiber type]. Smaller-core, low-NA fibers are more sensitive to bending.
- **Torsion.** Twisting stresses the fiber, so routing must limit the twist at the wrist axes. Some systems use a fiber loop with slack, or a rotary optical coupler for continuous rotation (vendor-specific).
- **Slack and strain relief.** Provide enough length for the largest robot motion without pulling on the connector, and clamp the cable at defined points.
- **Through-wrist routing.** Hollow-wrist robots protect the fiber from collisions but may impose tighter bends and limited diameter. External routing is easier to service but exposes the fiber to snags and spatter.
- **Shared dress pack.** The fiber travels with shielding gas, cross-jet air, cooling water, sensor cables, and possibly a wire feeder. Plan bend radii and clearances for all of them together.

#### Beam Switches and Tool Changers

- **Beam switches** route one laser to several stations. Each coupling adds connector points that must be kept clean.
- **Head changers** swap laser heads automatically. The changer must include an optical coupling rated for the laser power, an interlock that prevents emission while uncoupled, and a cleanliness strategy for the connector interface.

#### Free-Space Delivery

Free-space delivery sends the beam through mirrors in a protected beam path. It is required for CO2 lasers.

| Approach | Description | Notes |
| --- | --- | --- |
| Articulated mirror arm | Mirrors mounted at each joint of a hollow arm | Needs precise alignment at each joint. Purged tubes keep dust out |
| Gantry / flying optics | Mirrors on linear axes | Path length changes require beam-divergence control |
| Hollow waveguide [Inference] | Hollow tube guiding the infrared beam | Limited flexibility and power |

Free-space delivery is less flexible than fiber, and alignment drift affects every downstream optic.

#### Comparison

| Attribute | Fiber delivery | Free-space (mirror) delivery |
| --- | --- | --- |
| Wavelengths | About 0.4 to 2 µm lasers | Any, including 10.6 µm |
| Flexibility on a robot | High | Low |
| Alignment | Fiber connectors at both ends | Every mirror joint |
| Beam quality | Set by the fiber core and NA | Preserved from the laser |
| Failure modes | Connector contamination, fiber break, bend damage | Mirror contamination and misalignment |
| Typical robot use | Dominant | Rare |

### Welding Head Optics and Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 560" width="900" height="560" role="img" aria-labelledby="lhT">
<title id="lhT">Fiber-Delivered Laser Welding Head Beam Path (svg_diagram)</title>
<rect width="900" height="560" fill="#ffffff" stroke="#b0bec5" />
<text x="450" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#263238">Fiber-Delivered Laser Welding Head Beam Path (svg_diagram)</text>
<line x1="260" y1="40" x2="260" y2="70" stroke="#37474f" stroke-width="3" />
<rect x="238" y="70" width="44" height="34" fill="#ffe082" stroke="#37474f" />
<rect x="205" y="104" width="110" height="261" fill="#f5f5f5" stroke="#90a4ae" stroke-dasharray="6 4" />
<rect x="205" y="372" width="110" height="26" fill="#e8f5e9" stroke="#2e7d32" stroke-dasharray="4 3" />
<polygon points="215,404 305,404 274,456 246,456" fill="#eceff1" stroke="#37474f" />
<rect x="120" y="470" width="280" height="24" fill="#b0bec5" stroke="#37474f" />
<polygon points="260,104 236,170 284,170" fill="#ffcdd2" stroke="#e53935" />
<polygon points="236,170 284,170 284,300 236,300" fill="#ffcdd2" stroke="#e53935" />
<polygon points="236,300 284,300 260,470" fill="#ffcdd2" stroke="#e53935" />
<ellipse cx="260" cy="170" rx="34" ry="7" fill="#b3e5fc" stroke="#0277bd" />
<ellipse cx="260" cy="300" rx="38" ry="8" fill="#b3e5fc" stroke="#0277bd" />
<rect x="214" y="352" width="92" height="7" fill="#b3e5fc" stroke="#0277bd" />
<line x1="236" y1="252" x2="284" y2="226" stroke="#00838f" stroke-width="4" />
<line x1="260" y1="239" x2="333" y2="239" stroke="#00838f" stroke-width="2" stroke-dasharray="5 3" marker-end="url(#lhC)" />
<rect x="335" y="219" width="95" height="40" fill="#e0f7fa" stroke="#00838f" />
<text x="382" y="236" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">Coaxial</text>
<text x="382" y="251" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">sensors</text>
<circle cx="260" cy="470" r="4" fill="#c62828" />
<line x1="400" y1="385" x2="317" y2="385" stroke="#2e7d32" stroke-width="3" marker-end="url(#lhG)" />
<text x="406" y="389" font-family="Arial, sans-serif" font-size="12" fill="#2e7d32">Cross-jet air</text>
<line x1="400" y1="425" x2="294" y2="425" stroke="#37474f" stroke-width="3" marker-end="url(#lhA)" />
<text x="406" y="429" font-family="Arial, sans-serif" font-size="12" fill="#37474f">Shielding gas</text>
<line x1="170" y1="104" x2="250" y2="104" stroke="#37474f" stroke-width="0.8" stroke-dasharray="3 3" />
<line x1="170" y1="170" x2="226" y2="170" stroke="#37474f" stroke-width="0.8" stroke-dasharray="3 3" />
<line x1="170" y1="104" x2="170" y2="170" stroke="#37474f" marker-start="url(#lhA)" marker-end="url(#lhA)" />
<text x="162" y="142" text-anchor="end" font-family="Arial, sans-serif" font-size="13" fill="#37474f">f_c</text>
<line x1="170" y1="300" x2="222" y2="300" stroke="#37474f" stroke-width="0.8" stroke-dasharray="3 3" />
<line x1="170" y1="300" x2="170" y2="470" stroke="#37474f" marker-start="url(#lhA)" marker-end="url(#lhA)" />
<text x="162" y="390" text-anchor="end" font-family="Arial, sans-serif" font-size="13" fill="#37474f">f_f</text>
<g font-family="Arial, sans-serif" font-size="11" font-weight="bold" text-anchor="middle" fill="#c62828">
<circle cx="305" cy="86" r="9" fill="#fff" stroke="#c62828" /><text x="305" y="90">1</text>
<circle cx="302" cy="170" r="9" fill="#fff" stroke="#c62828" /><text x="302" y="174">2</text>
<circle cx="221" cy="215" r="9" fill="#fff" stroke="#c62828" /><text x="221" y="219">3</text>
<circle cx="300" cy="262" r="9" fill="#fff" stroke="#c62828" /><text x="300" y="266">4</text>
<circle cx="310" cy="300" r="9" fill="#fff" stroke="#c62828" /><text x="310" y="304">5</text>
<circle cx="332" cy="355" r="9" fill="#fff" stroke="#c62828" /><text x="332" y="359">6</text>
<circle cx="188" cy="385" r="9" fill="#fff" stroke="#c62828" /><text x="188" y="389">7</text>
<circle cx="205" cy="432" r="9" fill="#fff" stroke="#c62828" /><text x="205" y="436">8</text>
<circle cx="420" cy="482" r="9" fill="#fff" stroke="#c62828" /><text x="420" y="486">9</text>
</g>

<text x="260" y="516" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#546e7a`">Focal plane set by the TCP and defocus offset along the tool Z axis</text>

<g font-family="Arial, sans-serif" fill="#263238">
<text x="600" y="64" font-size="14" font-weight="bold">Legend</text>
<text x="600" y="92" font-size="13">1 Armored process fiber and connector</text>
<text x="600" y="118" font-size="13">2 Collimating lens (focal length f_c)</text>
<text x="600" y="144" font-size="13">3 Collimated beam, diameter about 2·f_c·NA</text>
<text x="600" y="170" font-size="13">4 Dichroic mirror to coaxial sensors</text>
<text x="600" y="196" font-size="13">5 Focusing lens (focal length f_f)</text>
<text x="600" y="222" font-size="13">6 Protective window (replaceable)</text>
<text x="600" y="248" font-size="13">7 Cross-jet air knife</text>
<text x="600" y="274" font-size="13">8 Shielding-gas nozzle</text>
<text x="600" y="300" font-size="13">9 Workpiece at the focal plane</text>
<text x="600" y="350" font-size="13" font-weight="bold">Imaging relations</text>
<text x="600" y="374" font-size="13">d_spot = d_core × f_f / f_c</text>
<text x="600" y="396" font-size="13">NA_out = NA × f_c / f_f</text>
<text x="600" y="418" font-size="13">BPP is conserved (ideal optics)</text>
<text x="600" y="456" font-size="12" fill="#546e7a">Schematic, not to scale. A galvo scanner or</text>
<text x="600" y="474" font-size="12" fill="#546e7a">oscillation unit may sit between lenses 2 and 5.</text>
</g>
</svg>

#### Head Anatomy

| Subsystem | Function | Notes |
| --- | --- | --- |
| Fiber receptacle | Mates to the process fiber connector | Keep clean and sealed. A dirty receptacle is a common point of failure |
| Collimator | Converts the diverging fiber output into a parallel beam | Focal length sets the collimated diameter |
| Focusing optic | Focuses the beam to the working spot | Focal length sets spot size, working distance, and depth of focus |
| Zoom / adjustable optics (optional) | Changes the spot size or focus position by moving lenses | Motorized, controlled from the robot or PLC |
| Scanner or oscillation unit (optional) | Steers the beam with galvo mirrors | Covered below |
| Dichroic mirror (optional) | Passes the laser and reflects process light to sensors (or the reverse) | Enables coaxial camera and photodiode monitoring |
| Protective window cartridge | Replaceable glass that shields the focusing lens | The part most likely to be contaminated |
| Cross-jet (air knife) | Blows a stream of air across the beam below the window | Deflects spatter and fumes from the window |
| Nozzle | Directs shielding gas to the weld pool | Coaxial, side, or trailing designs |
| Cooling circuit | Removes absorbed heat from optics holders and housing | Flow and temperature monitoring |
| Sensors | Protective-window contamination, temperature, back-reflection, purge pressure | Interlocked with the laser |
| Mounting flange and collision protection | Interfaces to the robot, protects against crashes | Breakaway sensor recommended |
| Wire feeder mount (optional) | Positions filler wire at the keyhole | Needs accurate wire-to-beam alignment |

#### Worked Optical Design

**Example**

The following Python model evaluates the imaging relations, depth of focus, intensity, defocus effect, scanner field, line energy, and beam oscillation. Geometric approximations apply: diffraction, aberrations, and thermal lensing are ignored. All values are illustrative.

```python
import math
from dataclasses import dataclass

@dataclass
class Fiber:
    core_um: float   # core diameter [µm]
    na: float        # numerical aperture (sine of half-angle)

    def bpp(self):
        """Fully filled estimate: core radius [mm] x NA [mrad]."""
        return (self.core_um / 2000.0) * (self.na * 1000.0)

    def face_intensity_mw_cm2(self, p_w):
        r_cm = self.core_um / 2.0 * 1e-4
        return p_w / (math.pi * r_cm ** 2) / 1e6

@dataclass
class Head:
    f_col_mm: float
    f_foc_mm: float

    def mag(self):
        return self.f_foc_mm / self.f_col_mm

    def collimated_dia_mm(self, fb):
        return 2.0 * self.f_col_mm * fb.na

    def spot_um(self, fb):
        return fb.core_um * self.mag()

    def half_angle_mrad(self, fb):
        return fb.na * 1000.0 / self.mag()

    def z_r_mm(self, fb):
        w0 = self.spot_um(fb) / 2000.0
        return w0 / (self.half_angle_mrad(fb) / 1000.0)

    def intensity_mw_cm2(self, fb, p_w):
        r_cm = self.spot_um(fb) / 2.0 * 1e-4
        return p_w / (math.pi * r_cm ** 2) / 1e6

    def spot_at_defocus_um(self, fb, dz_mm):
        w0 = self.spot_um(fb) / 2000.0
        th = self.half_angle_mrad(fb) / 1000.0
        return 2000.0 * math.hypot(w0, th * dz_mm)

def ftheta_half_field_mm(f_mm, optical_half_angle_deg):
    return f_mm * math.radians(optical_half_angle_deg)

def oscillation(radius_mm, freq_hz, travel_mm_s):
    pitch = travel_mm_s / freq_hz
    v_tan = 2.0 * math.pi * radius_mm * freq_hz
    return pitch, math.hypot(travel_mm_s, v_tan)   # RMS path speed

fiber = Fiber(core_um=100, na=0.12)
head = Head(f_col_mm=100, f_foc_mm=200)
P, v = 4000.0, 60.0          # laser power [W], travel speed [mm/s]

spot0 = head.spot_um(fiber)
spot3 = head.spot_at_defocus_um(fiber, 3.0)
pitch, v_rms = oscillation(0.5, 200.0, v)

print(f"Fiber BPP (fully filled)     : {fiber.bpp():.2f} mm·mrad")
print(f"Bare fiber-face intensity    : {fiber.face_intensity_mw_cm2(P):.2f} MW/cm²")
print(f"Collimated beam diameter     : {head.collimated_dia_mm(fiber):.1f} mm")
print(f"Magnification f_f/f_c        : {head.mag():.2f}")
print(f"Focused spot diameter        : {spot0:.0f} µm")
print(f"Convergence half-angle       : {head.half_angle_mrad(fiber):.1f} mrad")
print(f"Depth of focus (±z_R)        : {head.z_r_mm(fiber):.2f} mm")
print(f"Average focal intensity      : {head.intensity_mw_cm2(fiber, P):.2f} MW/cm²")
print(f"Spot at 3.0 mm defocus       : {spot3:.0f} µm (intensity x{(spot0/spot3)**2:.3f})")
print(f"Line energy at {v:.0f} mm/s       : {P/v:.1f} J/mm")
half = ftheta_half_field_mm(400.0, 10.0)
print(f"Scan half-field (f-theta)    : {half:.1f} mm (mirror ±{10.0/2:.1f}°)")
print(f"Oscillation pitch            : {pitch:.3f} mm")
print(f"RMS path speed               : {v_rms:.1f} mm/s")
```

**Output**



```
Fiber BPP (fully filled)     : 6.00 mm·mrad
Bare fiber-face intensity    : 50.93 MW/cm²
Collimated beam diameter     : 24.0 mm
Magnification f_f/f_c        : 2.00
Focused spot diameter        : 200 µm
Convergence half-angle       : 60.0 mrad
Depth of focus (±z_R)        : 1.67 mm
Average focal intensity      : 12.73 MW/cm²
Spot at 3.0 mm defocus       : 412 µm (intensity x0.236)
Line energy at 60 mm/s       : 66.7 J/mm
Scan half-field (f-theta)    : 69.8 mm (mirror ±5.0°)
Oscillation pitch            : 0.300 mm
RMS path speed               : 631.2 mm/s
```

**Conclusion:** a 100 µm, NA 0.12 fiber imaged 1:2 gives a 200 µm spot with a 60 mrad convergence half-angle and a depth of focus of about ±1.7 mm. Average intensity at the focus is about 12.7 MW/cm², above the commonly cited keyhole threshold. A 3 mm defocus more than doubles the spot diameter and cuts intensity to about a quarter. That sensitivity is why focus position must be controlled to a fraction of a millimeter. The bare fiber face sees four times the focal intensity, which explains why end caps and connector cleanliness matter. The oscillation result is an RMS path speed: the instantaneous speed varies around the circle between roughly $v_{tan} - v$ and $v_{tan} + v$.

#### Focus Position and Defocus

The sign convention for defocus varies by vendor and controller, so confirm whether a positive offset moves the focus above or below the surface. Typical practice:

| Focus position | Effect |
| --- | --- |
| Focus at the surface | Highest surface intensity, common for thin sheet |
| Focus slightly below the surface (into the material) | Often used for deeper penetration on thick sections, because the keyhole forms below the surface |
| Focus above the surface (defocused) | Larger surface spot, lower intensity, wider seam. Used for conduction or heat-treatment-like effects, and for some gap-bridging or brazing |

The best position depends on material, power, speed, and joint, so determine it with test welds [Inference].

### Welding Head Types

| Head type | Principle | Typical use | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Fixed-focus (static) | Collimator and focusing lens in a rigid housing | Continuous seams, lap, butt, and fillet welds near the workpiece | Simple, light, rugged | Fixed spot size and low gap tolerance |
| Adjustable-focus / zoom | Motorized lenses change focus position or magnification | Mixed products or stack-ups, changing spot size in-process | Flexible | More complex, slower adjustment |
| Beam-oscillating (wobble) | Small galvo mirrors sweep the beam across or along the seam | Wider welds, gap bridging, aluminum, copper, reduced porosity | Wider seam, process stabilization | Added mass and cost, frequency limits |
| Scanner (remote) | Two-axis (or three-axis with a focus shifter) galvo mirrors steer the beam over a working field | Many short seams, stitch welds, tab welds | Fast repositioning, high productivity | Line-of-sight, long working distance, larger spot |
| Dual-spot / multi-spot | Two or more spots along or across the seam, from split beams or multiple fibers | Preheat/post-heat, porosity control, gap bridging | Tailored heat field | Alignment sensitivity |
| Adjustable beam profile (core and ring) | A fiber with a central core and an outer ring, each with its own power | Spatter and porosity reduction, especially copper and aluminum [Inference] | Profile tuning without changing optics | Needs a compatible laser and fiber (vendor-specific) |
| Wire-feed / brazing head | Head plus filler wire feeder | Laser brazing, gap bridging | Fills gaps, tailored metallurgy | Wire-to-beam alignment |
| Hybrid laser-arc head | Laser combined with a MIG/MAG or TIG torch | Thicker sections, larger gaps | Gap tolerance, deeper penetration at lower laser power | Large, complex, heavy |
| Integrated seam-tracking head | Laser-line triangulation or coaxial camera in the head | Path correction | Real-time correction | Sensor latency and look-ahead distance |

Head weight and size vary widely by type and vendor. Fixed-focus heads are typically the lightest, while scanner and hybrid heads are the heaviest [Inference].

#### Scanner (Remote) Heads

A galvo scanner rotates mirrors to deflect the beam. Mirror rotation by $\alpha$ deflects the beam by $2\alpha$. With an f-theta lens of focal length $f$, the spot position on the field is:

$$x = f \, \theta_{opt}$$

where $\theta_{opt} = 2\alpha$. A plain (non-f-theta) lens gives $x = f \tan\theta_{opt}$ and a curved focal surface. The spot speed along the field is:

$$v_{spot} = f \, \dot{\theta}_{opt} = 2 f \, \dot{\alpha}$$

**Key scanner concepts**

- **Working field:** set by the focal length and optical scan angle. The worked example above gave a half-field of about 70 mm for $f = 400$ mm and $\pm 10^\circ$ optical angle.
- **Spot size and depth of focus:** long focal lengths enlarge the spot (for a given beam expansion). Larger spots also lengthen depth of focus, which helps across the field.
- **Three-axis scanners:** a dynamic focus shifter (moving lens or mirror) holds the focus on the surface for non-flat parts and large fields.
- **Spot-to-spot jumps:** the beam is off while the mirrors reposition, and mirror speeds are far higher than robot axis speeds.
- **On-the-fly operation:** the robot moves continuously while the scanner compensates, so the robot and scanner controllers must be synchronized (time or position stamps).
- **Limitations:** the seam must be visible from the head along the beam direction. Incidence angle changes across the field and with oblique beams, which affects the weld shape.

#### Beam Oscillation (Wobble)

Oscillating the spot across or along the seam widens the melt pool and smooths the keyhole. Common patterns are a circle, a figure-eight, a transverse line, and a longitudinal line.

For a circular oscillation of radius $a$ and frequency $f_o$ along a seam with travel speed $v$:

$$\text{pitch} = \frac{v}{f_o}, \qquad v_{tan} = 2\pi a f_o, \qquad v_{RMS} = \sqrt{v^2 + v_{tan}^2}$$

The spot follows a looping path, and the loop pitch along the seam must be small relative to the spot size for a continuous weld. Oscillation effects on gap bridging, porosity, and spatter depend on material and parameters, so validate them by testing [Inference]. Attainable oscillation frequency and amplitude are limited by mirror dynamics and field size, and depend on the vendor and model.

### Optics Protection

#### Protective Window

The protective window is a sacrificial glass between the focusing lens and the process. It is held in a replaceable cartridge.

- Spatter, fumes, and condensation deposit on its lower face. Contaminants absorb laser power, heat the glass, and create a **thermal lens** that shifts the focus and can crack the window.
- Even 1% absorption of a 4 kW beam deposits 40 W in a small region of the window. Focus shift from thermal lensing is a typical early symptom of contamination.
- Change the window on a schedule, on a sensor alarm, or when inspection shows damage. Some heads monitor contamination with scattered-light or temperature sensors.

#### Cross-Jet (Air Knife)

A cross-jet blows a high-speed air curtain across the beam path below the window. It carries spatter and fumes away from the optics. Requirements:

- Clean, dry, oil-free compressed air, filtered to the manufacturer's specification.
- Stable pressure and flow. Consumption can be substantial, so check the head datasheet.
- Direction and exhaust: the exhaust side needs extraction or a safe direction away from personnel and hoses.

#### Thermal and Environmental Management

- **Cooling:** water circuits remove heat from optics holders. Monitor flow and temperature, and interlock them with the laser.
- **Condensation:** coolant colder than the ambient dew point causes condensation on optics and in the housing. Keep the coolant temperature above the dew point, and purge the housing with dry air or nitrogen.
- **Purge:** positive pressure inside the housing keeps dust and fumes out.
- **Fume extraction:** welding fumes are a health hazard and contaminate optics. Extraction should capture fumes near the process.
- **Spatter:** fixtures and covers that shield the head from heavy spatter prolong optic life.

### Process Gas and Nozzles

| Function | Description |
| --- | --- |
| Shielding | Protects the weld pool from oxidation and nitriding |
| Plume and plasma control | Gas flow moves the metal vapor plume away from the beam path. Helium historically helps with plasma at 10.6 µm |
| Root protection | Backing gas on the underside for materials sensitive to oxidation, such as titanium and stainless steel |
| Melt-pool influence | Gas flow can alter keyhole stability and spatter |

| Nozzle type | Description | Notes |
| --- | --- | --- |
| Coaxial | Gas flows concentric with the beam | Symmetric, insensitive to travel direction. Needs the beam centered in the nozzle |
| Side jet | Gas delivered from one side | Direction-dependent. Needs rotation or fixed seam orientation |
| Trailing shield | Extended shield behind the weld | Protects the hot solidified seam from oxidation |
| Twin-jet / combined | Coaxial plus side or trailing | Used for demanding materials |

Gas type and flow depend on the material. Argon, nitrogen, helium, and mixtures are all used, and flow rates in the range of ten to a few tens of liters per minute are common [Inference]. Excessive gas velocity can disturb the melt pool and increase porosity. Verify by test welds.

### Process Monitoring and Seam Tracking

| Sensor | Principle | Purpose |
| --- | --- | --- |
| Coaxial camera | Views the process through the head optics, often with a separate illumination laser and a narrow-band filter | Keyhole and melt-pool observation, seam finding |
| Photodiodes (plasma, temperature, back-reflection) | Detect light at selected bands emitted or reflected by the process | Indicators of penetration, spatter, and process instability. Back-reflection monitoring protects the laser |
| Optical coherence tomography (OCT) | Low-coherence interferometry through the head | Measures keyhole depth and seam topography before and after welding |
| Laser-line triangulation seam tracker | Projects a line across the joint ahead of the process and measures its profile | Finds the joint position and gap. The robot path is corrected in real time |
| Acoustic sensors [Inference] | Airborne or structure-borne sound | Indirect indicator of process stability |
| Pyrometer / thermal camera | Measures temperature or thermal radiation | Melt-pool or cooling-rate monitoring |

**Seam tracking considerations**

- **Look-ahead distance** between the sensor measurement and the process point introduces a delay. The controller must buffer measurements and apply corrections when the head reaches that point.
- **Seam width versus spot size:** seams of a few tenths of a millimeter require position accuracy of a fraction of that. Robot path accuracy alone may not achieve it without tracking or accurate fixturing.
- **Sensor protection:** sensors near the process need their own shielding from spatter and stray laser light.

Monitoring signals are indicators that need calibration against destructive or nondestructive testing. They do not measure weld quality directly [Inference].

### Robot Integration

#### Mechanical Interface and Payload

- Enter head mass, center of gravity, and inertia in the robot tool data. Include the fiber, hoses, and cables that move with the head.
- The head's weight and size limit its use: scanner and hybrid heads may require larger robots than fixed-focus heads.
- Install **collision protection** between the robot flange and the head. The optical alignment of a head can be damaged by a crash that would leave a simple torch usable.
- Ensure that the head's cooling, purge, and air lines do not strain at any wrist orientation.

#### Tool Center Point and Focus Offset

Define the TCP on the optical axis at the focal point, or at a reference point with a known offset. The **defocus offset** is then a programmable distance along the tool Z axis. Verify the TCP with a physical gauge or a low-power pilot beam, because a TCP error of 1 mm along the beam axis exceeds the depth of focus in the worked example.

Also verify the **orientation** of the tool axes: a head tilted relative to the workpiece normal (a few to ten-plus degrees) is common practice for reflective materials to keep specular reflections out of the fiber [Inference: angle depends on material and geometry].

#### Laser Control and Synchronization

| Signal | Direction | Purpose |
| --- | --- | --- |
| Laser enable / ready | Laser to robot or PLC | Permission to emit |
| Laser on/off | Robot or PLC to laser | Starts and stops emission |
| Power command | Robot or PLC to laser | Analog or fieldbus power setting |
| Program / recipe select | Robot or PLC to laser | Selects a parameter set |
| Shutter / beam switch position | Laser or switch to PLC | Routing status |
| Fiber interlock and safety chain | Hardwired | Stops emission on fault |
| Head status (window, cooling, purge, temperature) | Head to PLC | Interlocks and alarms |
| Scanner commands (scanner heads) | Robot or scanner controller | Mirror positions, synchronized with robot motion |

Industrial Ethernet and fieldbus interfaces are common. Signal names and protocols depend on the vendor.

**Power-speed coupling.** At corners and starts, the robot slows down. To keep line energy constant:

$$P(t) = P_{nom} \, \frac{v(t)}{v_{nom}}$$

subject to the laser's minimum stable power and response time. **Timing delays** between the command and actual emission (milliseconds) shift the start and end points along the seam at high speed, so teach a compensation offset or use position-triggered switching.

**Example**

The following vendor-neutral pseudocode shows a typical seam program with safety checks, speed-related power, and ramping:



```
PROC LaserSeam1()
    IF NOT (LaserReady AND WindowOK AND CoolingOK AND PurgeOK) THEN
        RaiseFault("LASER_HEAD_NOT_READY")
    ENDIF
    MoveJ  pApproach,  vFast,  zone20, tLaser          // clear of fixtures
    MoveL  pSeamStart, vMed,   fine,   tLaser          // TCP at focal point, defocus offset set in tool data
    ShieldGasOn(flow := 15)                            // pre-flow
    CrossJetOn()
    SeamTrackingOn(lookahead := 25)                    // mm
    LaserOnRamped(power := 4000, ramp_ms := 50)        // power ramp at start
    MoveL  pSeamEnd,   vWeld,  fine,   tLaser          // power follows speed via controller
    LaserOffRamped(ramp_ms := 80)                      // power ramp-down to reduce crater
    SeamTrackingOff()
    ShieldGasOff(postflow := 2.0)
    MoveL  pRetract,   vMed,   zone20, tLaser

ON LaserFaultOrInterlockOpen:
    LaserOff()
    StopMotion()
```

#### Robot Accuracy and Fit-Up

Robot repeatability in a typical industrial arm is of the order of a few hundredths of a millimeter, but absolute accuracy and path accuracy at speed are worse [Inference: varies by robot]. Laser seams have little tolerance: a small joint gap or misalignment relative to the spot leads to lack of fusion or burn-through. Rely on precise fixtures, clamping close to the seam, part-quality control, and seam tracking where needed.

### Selecting a Head

```mermaid
flowchart TD
    S["Start: material, thickness, joint, seam layout, production rate"] --> Q1{"Many short seams, line-of-sight at long working distance?"}
    Q1 -- "Yes" --> SC["Scanner (remote) head"]
    Q1 -- "No" --> Q2{"Large or variable gaps, reflective material, or porosity problems?"}
    Q2 -- "Yes" --> Q3{"Filler material or arc support needed?"}
    Q2 -- "No" --> FX["Fixed-focus head, add zoom if the spot must change"]
    Q3 -- "Yes" --> WF["Wire-feed, brazing, or hybrid laser-arc head"]
    Q3 -- "No" --> OS["Beam-oscillating head, consider core-and-ring fiber"]
    SC --> V["Verify spot size, depth of focus, power rating, payload, dress pack"]
    FX --> V
    OS --> V
    WF --> V
    V --> T{"Seam position accuracy within a fraction of the seam width?"}
    T -- "No" --> ST["Add seam tracking or improve fixturing"]
    T -- "Yes" --> Z["Finalize with safety review and test welds"]
    ST --> Z
```

| Selection parameter | Consideration |
| --- | --- |
| Laser power and wavelength | Head optics and coatings must be rated for both |
| Fiber core, NA, and connector type | Must match the laser and the head receptacle |
| Collimating and focusing focal lengths | Set spot size, working distance, depth of focus, and aperture |
| Working distance | Must clear fixtures and allow sensors and gas delivery |
| Gap tolerance | Decide between fixed spot, oscillation, dual-spot, or wire |
| Material | Reflective metals need oscillation, tilt, shorter wavelengths, or special beam profiles |
| Mass and dimensions | Within the robot payload and access constraints |
| Dress pack | Fiber, gas, air, water, sensor, and wire-feed lines |
| Sensors | Seam tracking, coaxial monitoring, window monitoring |
| Protection | Collision breakaway, spatter shielding, IP rating |
| Interlocks and safety | Compatible with the laser and cell safety design |
| Maintenance | Window cartridge access, nozzle change time |
| Controller interface | Fieldbus, scanner synchronization, recipe handling |

### Commissioning Procedure

1. **Safety validation first:** verify the laser enclosure, interlocks, door switches, warning lights, key control, and beam dumps against the risk assessment. Verify that the fiber interlock opens the laser safety chain.
2. **Mechanical installation:** mount the head with the collision protection, torque to specification, route the fiber within its bend-radius and torsion limits, and route gas, air, and water lines.
3. **Connector cleaning and inspection:** inspect and clean the fiber connector and head receptacle in a clean, controlled manner, following the manufacturer's procedure.
4. **Utilities:** check cooling flow and temperature, dew point, purge pressure, cross-jet air quality, and shielding-gas flow.
5. **Pilot beam check:** confirm the visible pilot beam is coaxial with the process beam and centered in the nozzle.
6. **Power at the head:** measure output with a calibrated power meter at reduced then full power to verify transmission loss through the fiber and optics.
7. **Focus and spot measurement:** use a focus finder or beam profiler (at low power or with attenuation) to measure focus position, spot size, and profile. Compare with the predicted values.
8. **Robot tool data and TCP:** define mass, center of gravity, and TCP at the focal point. Verify the TCP along the beam axis, and set the defocus offset.
9. **Window and sensor calibration:** verify window contamination detection and back-reflection alarms.
10. **Dry run:** run the program without emission, checking timing, paths, sensor behavior, and dress-pack motion.
11. **Test welds:** make test welds with parameter sweeps (power, speed, defocus, gas), and inspect by cross-section, radiography, or ultrasonic methods as required.
12. **Seam tracking setup:** calibrate the sensor-to-TCP transformation and look-ahead, and verify tracking on offset parts.
13. **Documentation:** record parameters, calibration, acceptance results, and safety validation.

### Maintenance

| Interval | Task |
| --- | --- |
| Every shift | Inspect the protective window, nozzle, and cross-jet. Check gas and air pressure, and check for spatter on the head |
| Window change | On schedule, on an alarm, or at visible damage. Handle only in a clean area, with clean gloves and lint-free materials |
| Periodic (for example weekly) | Verify cooling flow and temperature, check hoses and cables for wear, inspect fiber armor and strain relief |
| Periodic | Inspect connectors and fiber end faces with the approved tool, verify power at the head, and check focus position |
| Periodic | Check the pilot beam alignment and nozzle centering |
| Per manufacturer schedule | Replace seals, filters, and cooling fluid, and service scanner mirrors |
| After any crash | Re-verify optical alignment, TCP, collision sensor, and leak-tightness before welding |

Log window lifetime, power-at-head trend, and contamination alarms. A downward trend in measured power at the head is an early signal of a dirty connector, dirty optics, or fiber damage. Intervals depend on duty, material, and spatter level.

### Troubleshooting

| Symptom | Likely causes | Corrective actions |
| --- | --- | --- |
| Shallow penetration or inconsistent weld depth | Low power at the workpiece, dirty optics, defocus error, worn window, poor gas coverage | Measure power at the head, verify focus and TCP, clean or replace the window, check the gas |
| Sudden loss of power or focus drift | Thermal lens from a contaminated window, loose or dirty fiber connector | Replace the window, inspect the connector, check the cooling |
| Excessive spatter | Focus or power wrong, unstable keyhole, contaminated or oxidized surface, poor fit-up | Adjust focus and power, use oscillation or power ramps, clean the parts |
| Porosity | Gas flow wrong, coating vaporization (for example zinc), keyhole instability, contamination | Adjust shielding, use gap spacing for coated sheet, try oscillation or dual spot |
| Undercut or humping | Speed and power imbalance, focus position, gas flow | Adjust parameters, use wire filler, or adjust the joint |
| Lack of fusion or missed seam | Seam position error, TCP error, fixture inaccuracy, robot path error | Verify TCP and fixtures, add seam tracking, check the gap |
| Window contaminates quickly | Weak cross-jet, blocked extraction, high spatter | Increase or repair cross-jet, improve extraction, shield the head |
| Back-reflection alarm | Reflective material, perpendicular beam, focus above the surface | Tilt the head, adjust focus, use shorter wavelength or oscillation, check the source protection |
| Fiber connector overheating | Contamination, damage, misalignment, loose connector | Stop, inspect, and clean or replace. Do not continue welding |
| Laser shuts down unexpectedly | Interlock opened (fiber break, door, coolant), back-reflection trip | Read the laser's fault history, check the fiber armor, check interlocks |
| Condensation in the head | Coolant below the dew point, humid purge gas | Raise the coolant temperature, dry the purge |
| Weld offset after a collision | TCP or optical alignment change | Re-verify the TCP and pilot beam alignment |
| Scanner not following the path | Synchronization error, latency, mirror fault | Check timing, calibration, and field correction |
| Seam tracker jitter | Reflective surface, sensor contamination, tracking filter settings | Clean the sensor, adjust filtering, check the look-ahead |

### Safety and Standards

**Hazards**

- **Laser radiation:** industrial welding lasers are Class 4. At 1 µm the beam is invisible and can cause permanent retinal damage from the direct beam or specular and diffuse reflections. Skin burns and fire are also hazards.
- **Fiber or connector failure:** a broken or disconnected fiber can release laser energy at unexpected locations.
- **Fumes and gases:** welding fumes (metal oxides, coating products) and shielding gases require extraction and ventilation.
- **Electrical:** high-power laser sources and their cooling systems.
- **Mechanical:** robot motion and head crashes.
- **Noise and UV/visible light from the process:** eye protection rated for the process radiation may also be required.

**Relevant standards (verify current editions and applicability)**

- IEC 60825-1: safety of laser products, including classification.
- ISO 11553-1: safety of machinery, laser processing machines, general requirements.
- IEC 60825-4: laser guards.
- ISO 10218-1 and ISO 10218-2: safety for industrial robots and robot systems.
- ISO 13849-1: safety-related parts of control systems, including interlocks.
- ANSI Z136.1 and ANSI Z136.9: safe use of lasers, and safe use of lasers in manufacturing environments.
- EN 207 and EN 208: laser eye protection, and eye protection for laser adjustment work.
- ISO 13919-1 and ISO 13919-2: quality levels for imperfections in laser-beam welded joints (steel, and aluminum and alloys).
- ISO 15609-4 and ISO 15614-11: laser-beam welding procedure specification and qualification.

Use an enclosed, interlocked cell with laser-rated guarding and a laser safety officer where required. Lock out the laser and apply a beam stop during maintenance. Use eye protection rated for the specific wavelength and power when personnel may be exposed. Base the design on a documented risk assessment. Requirements depend on jurisdiction and application, so confirm them with a qualified laser safety assessor.

Behavior, connectors, parameters, and interfaces vary by laser and head manufacturer. Consult vendor documentation for exact implementations.

### Common Pitfalls

- Ignoring the depth-of-focus limits and leaving the TCP uncalibrated along the beam axis.
- Using a fiber or connector with a lower power rating than the laser.
- Bending or twisting the fiber beyond its limits on a robot axis.
- Touching, or leaving dirt on, connectors and optics during changes.
- Running with a contaminated window until it cracks or the focus shifts.
- Underestimating back-reflection from copper, aluminum, or polished surfaces and welding at normal incidence.
- Expecting the robot alone to hold seam position within a fraction of the seam width.
- Relying on a fixed-focus head for wide or variable gaps without oscillation, wire, or fit-up control.
- Setting a cooling temperature below the dew point, which causes condensation on the optics.
- Compressed air for the cross-jet that is wet or oily.
- Not compensating for laser on/off delays or power-speed coupling at corners and seam ends.
- Treating monitoring signals as direct quality measurements without validation against test welds.
- Neglecting the dress-pack mass, stiffness, and bend radii of all lines together.
- Skipping a pilot-beam and power check after a crash or head change.

**Key Points**

- A laser welding head collimates, focuses, and positions the beam, protects its optics, delivers shielding gas, and often hosts sensors. A process fiber usually carries the beam from the source.
- The spot is an image of the fiber core: $d_{spot} = d_{core} f_f / f_c$. BPP is conserved by ideal optics, so a smaller spot gives a larger convergence angle and a shorter depth of focus.
- Depth of focus $z_R = w_0^2/\text{BPP}$ is often only a few millimeters. A focus error of that size changes the spot and intensity substantially, so the TCP and defocus offset must be calibrated.
- Keyhole welding needs intensity on the order of MW/cm². End caps, clean connectors, and sound fibers are essential because intensity at the fiber face can exceed that at the workpiece.
- Fiber routing must respect bend radius, torsion, and slack. Fiber interlocks stop emission on a break.
- Head types (fixed-focus, zoom, oscillating, scanner, dual-spot, wire-feed, hybrid, seam-tracking) trade simplicity against gap tolerance, speed, and access.
- Protective windows, cross-jets, cooling, and purge keep the optics clean and thermally stable. Contamination causes thermal lensing and focus drift.
- Seam position accuracy, fit-up, and seam tracking usually limit weld quality as much as laser parameters.
- Laser safety (Class 4 radiation, fiber failure, fumes) governs cell design. Interlocks, enclosures, and wavelength-rated eye protection are required where exposure is possible.

**Related Topics**

- Laser sources for welding: fiber, disk, diode, and blue/green lasers
- Laser welding process physics: keyhole dynamics and melt-pool behavior
- Remote laser welding and scanner calibration
- Beam oscillation strategies and parameter design
- Laser-arc hybrid welding heads
- Laser brazing and wire-feed systems
- Seam tracking and adaptive path correction
- Process monitoring: OCT, photodiodes, and coaxial imaging
- Fiber optic connectors, tool changers, and beam switches
- Laser cell safety design and risk assessment
- Welding of copper, aluminum, and battery components
- Quality standards and inspection for laser welds