## Electrostatic and Electrowetting Handling


Electrostatic and electrowetting handling use electric fields to grip, hold, move, and release objects. **Electrostatic handling** attracts solids to a surface (electroadhesion pads, electrostatic chucks, electrostatic clutches, MEMS comb-drive grippers) through Coulomb attraction or field-gradient (polarization) forces. **Electrowetting handling** moves liquid droplets by using voltage to change how strongly a liquid wets a solid surface, so the liquid is pulled across an electrode array. Both approaches have no moving parts in the force path, hold with very low power, work at scales from micrometers to wafers, and can be patterned and addressed electronically. In end-effector terms, the gripping surface is a patterned electrode sheet and the "grasp" is an applied voltage.

Numerical values are representative literature or datasheet ranges. They depend on materials, humidity, surface roughness, temperature, and drive waveform, so treat them as design starting points and verify against supplier data and your own characterization.

---

### Prerequisite Concepts

Each concept below is used in the later sections. Work through the checkpoint before moving on.

#### Electric Field, Capacitance, and Stored Energy

Between two parallel conductors separated by a distance $d$ with voltage $V$, the field is $E=V/d$. If a dielectric of relative permittivity $\varepsilon_r$ fills the gap, the capacitance and stored energy are:

$$C=\frac{\varepsilon_0\varepsilon_r A}{d},\qquad U=\tfrac12 CV^2$$

where $\varepsilon_0=8.854\times10^{-12}\,\text{F/m}$ and $A$ is the plate area.

#### Dielectrics, Polarization, and Breakdown

A **dielectric** (insulator) does not conduct, but its molecules polarize in a field, which raises capacitance by the factor $\varepsilon_r$. Every dielectric has a **breakdown field** above which it conducts destructively. Air has a minimum breakdown voltage near 330 V (the Paschen minimum) for gaps of about 7 µm at atmospheric pressure. This shapes which voltage and gap combinations are safe in micrometer-scale air gaps.

#### Dielectric Relaxation Time

A real insulator conducts slightly. Charge placed on it decays with the time constant:

$$\tau=\varepsilon_0\varepsilon_r\rho$$

where $\rho$ is the resistivity. A good polymer insulator ($\rho\sim10^{16}\,\Omega\cdot\text{m}$) holds charge for hours to days. A leaky ceramic ($\rho\sim10^{10}\,\Omega\cdot\text{m}$) relaxes in about a second. This one number decides how fast an electrostatic grip releases.

#### Force from Energy

If a movable part changes capacitance with position $x$, the force at constant voltage is:

$$F=\tfrac12V^2\frac{dC}{dx}$$

The force always acts in the direction that increases capacitance. At the surface of a conductor in a field $E$ (in the medium next to it), the electrostatic (Maxwell) pressure is:

$$p=\tfrac12\varepsilon_0\varepsilon_r E^2$$

Because $p\propto E^2$, doubling the field quadruples the pressure.

#### Surface Tension, Contact Angle, and Hysteresis

A liquid droplet on a solid surface forms a **contact angle** $\theta$ set by the balance of three interfacial tensions (Young's equation):

$$\cos\theta_0=\frac{\gamma_{sv}-\gamma_{sl}}{\gamma_{lv}}$$

Here $\gamma_{sv}$, $\gamma_{sl}$, and $\gamma_{lv}$ are the solid–vapor, solid–liquid, and liquid–vapor surface tensions. A water droplet on a hydrophobic surface has $\theta_0>90^\circ$. Real surfaces show **contact angle hysteresis**: a droplet can only start moving once its front reaches an **advancing angle** $\theta_a$ and its rear drops to a **receding angle** $\theta_r$, with $\theta_r<\theta_a$. Hysteresis acts like a friction that must be overcome.

#### Scaling

For an object of size $L$:

- Electrostatic force at a fixed field scales as $L^2$ (pressure times area).
- Weight scales as $L^3$.
- Capillary force scales as $L$.

Electrostatic and capillary forces therefore become more favorable than weight as objects get smaller. A pad that supports a thin wafer easily may be unable to support a thick metal block of the same footprint.

**Checkpoint**

1. If the voltage across a fixed air gap doubles, by what factor does the electrostatic pressure change? *Answer: by a factor of 4, since $p\propto E^2\propto V^2$.*
2. A dielectric has $\varepsilon_r=9$ and $\rho=10^{10}\,\Omega\cdot\text{m}$. What is its relaxation time? *Answer: $\tau=8.854\times10^{-12}\times9\times10^{10}\approx0.8\,\text{s}$.*
3. Why does hysteresis matter for moving a droplet? *Answer: it acts like friction, so the driving force must exceed a pinning threshold before the contact line moves.*

If any of these felt unclear, revisit the matching sub-section before continuing, because every later formula uses these five ideas.

---

### Why Electrostatic and Electrowetting Handling

**Key Points**

- **Thin and light**: the gripping element is a film a fraction of a millimeter thick, so it fits on robot flanges, conveyor surfaces, and inside vacuum chambers.
- **Works in vacuum**: unlike vacuum cups, electrostatic grips do not need an atmosphere.
- **Low holding power**: the grip is a capacitor, so steady-state current is micro-amperes or less.
- **Distributed, gentle grip**: pressure is spread over the full pad, which helps with films, fabrics, glass, and wafers.
- **No moving parts and no contamination from contact surfaces** beyond the dielectric itself.
- **Addressable**: electrode patterns allow zoned grip, droplet routing, and electronic reconfiguration.
- **Trade-offs**: high voltage for gripping (hundreds of volts to kilovolts), modest pressures (kilopascal scale), release problems from residual charge, sensitivity to humidity and surface roughness, and a bias toward flat, smooth workpieces.
- **Electrowetting trade-offs**: needs a hydrophobic dielectric stack, contact angle saturation limits the effect, surface fouling degrades performance, and handled volumes are nanoliters to microliters.

---

### Taxonomy

```mermaid
flowchart TD
    ROOT["Electrostatic and electrowetting handling"]
    ROOT --> ES["Electrostatic gripping of solids"]
    ROOT --> EW["Electrowetting handling of liquids"]
    ROOT --> DEP["Dielectrophoresis"]
    ES --> ES1["Coulomb electroadhesion and chucks"]
    ES --> ES2["Johnsen-Rahbek chucks"]
    ES --> ES3["Gradient-force interdigitated pads"]
    ES --> ES4["Electrostatic clutches"]
    ES --> ES5["Electrostatic MEMS grippers"]
    EW --> EW1["EWOD digital microfluidics"]
    EW --> EW2["Continuous electrowetting"]
    EW --> EW3["Optoelectrowetting"]
    EW --> EW4["Electrowetting-tuned capillary tools"]
    DEP --> D1["Particle dielectrophoresis"]
    DEP --> D2["Liquid dielectrophoresis"]
```

---

### Electrostatic Gripping of Solids

#### Coulomb Electroadhesion

A pad with embedded electrodes under a thin dielectric layer is placed near a workpiece. Voltage on the electrodes induces opposite charge in the workpiece, and the two attract.

For a **conductive workpiece** separated from an electrode by a dielectric of thickness $d$ and permittivity $\varepsilon_r$, plus a thin air gap $g$ (from surface roughness or imperfect contact), field continuity ($\varepsilon_r E_d=E_g$ with no free charge at the interface) gives the air-gap field:

$$E_g=\frac{V}{g+d/\varepsilon_r}$$

The attractive pressure on the workpiece surface is:

$$p=\tfrac12\varepsilon_0E_g^2=\frac{\varepsilon_0V^2}{2\,(g+d/\varepsilon_r)^2}$$

and the force is $F=pA$.

Here $V$ is the voltage between each electrode and the workpiece. In a **bipolar** pad, electrodes at $+V$ and $-V$ leave a floating workpiece near zero potential, so each electrode region sees voltage $V$ across it while the electrode-to-electrode voltage is $2V$.

**Key Points**

- The **effective gap** $g+d/\varepsilon_r$ controls the force. Roughness-limited air gap $g$ often dominates, so surface finish matters as much as dielectric thickness.
- Force scales with $V^2$ and with $1/(g+d/\varepsilon_r)^2$, so halving the effective gap quadruples the pressure.
- The air-gap voltage $E_g g$ should stay below air breakdown. For micrometer gaps this is usually the limiting constraint. [Inference: stay well below the Paschen minimum with margin, and verify by measurement.]
- **Monopolar** designs (one electrode, workpiece grounded) need a ground return through the workpiece. **Bipolar** designs need no ground return and suit floating or insulating workpieces.

#### Johnsen–Rahbek (JR) Chucks

When the dielectric has finite conductivity (resistivity roughly $10^9$–$10^{12}\,\Omega\cdot\text{m}$ for typical semiconducting ceramics), current flows through the bulk and charge accumulates at the interface with the workpiece. In steady state most of the applied voltage drops across the tiny contact gap rather than across the bulk. The gap field approaches:

$$E_g\rightarrow \frac{V}{g}\quad\text{(upper limit when nearly all voltage falls across the gap)}$$

giving $p\approx\tfrac12\varepsilon_0(V/g)^2$, which can be much larger than a Coulomb chuck at the same voltage. [Inference: the achievable fraction of this limit depends on the bulk-to-contact resistance ratio and on temperature.]

**Key Points**

- JR chucks reach high pressure at lower voltage, but force builds over a relaxation time (about $\tau=\varepsilon_0\varepsilon_r\rho$) and decays similarly on release.
- A leakage current of micro-amperes flows continuously and heats the chuck slightly.
- The resistivity of ceramics falls with temperature, so JR behavior is temperature-dependent.

#### Gradient (Polarization) Force on Insulating Workpieces

For insulating workpieces such as paper, plastic film, textiles, and glass, attraction comes from polarization in a **non-uniform field**. The field gradient pulls polarizable material toward the stronger field. For a small sphere of radius $a$ and permittivity $\varepsilon_p$ in a medium of permittivity $\varepsilon_m$:

$$F=2\pi\varepsilon_m a^3K\,\nabla E^2,\qquad K=\frac{\varepsilon_p-\varepsilon_m}{\varepsilon_p+2\varepsilon_m}$$

Here $K$ is the Clausius–Mossotti factor. This is the same form as the dielectrophoretic force described later. **Interdigitated electrodes** with fine pitch create strong gradients near the surface.

**Key Points**

- The electrode **pitch** sets how deep the fringe field reaches into the workpiece. Coarse pitch reaches deeper, and fine pitch gives higher near-surface field. [Inference: this is a design heuristic, so confirm by field simulation.]
- Forces on insulators are generally lower than on conductors for the same voltage.
- Slightly conductive surfaces (humid paper, textiles) can behave partly like a JR chuck, because charge migrates and raises the holding force. [Inference: depends strongly on humidity and material.]
- Direct current gradually polarizes dielectric workpieces and can lock charge in. Alternating or periodically reversed drive reduces this.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 270" width="100%" role="img" font-family="sans-serif" font-size="12">
<title>Bipolar electroadhesive pad cross-section (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Bipolar Electroadhesive Pad (svg_diagram)</text>
<rect x="40" y="50" width="480" height="18" fill="currentColor" fill-opacity="0.15" stroke="currentColor" />
<text x="535" y="63" fill="currentColor">Backing</text>
<rect x="60" y="68" width="50" height="14" fill="#ef4444" fill-opacity="0.6" stroke="#ef4444" />
<rect x="130" y="68" width="50" height="14" fill="#3b82f6" fill-opacity="0.6" stroke="#3b82f6" />
<rect x="200" y="68" width="50" height="14" fill="#ef4444" fill-opacity="0.6" stroke="#ef4444" />
<rect x="270" y="68" width="50" height="14" fill="#3b82f6" fill-opacity="0.6" stroke="#3b82f6" />
<rect x="340" y="68" width="50" height="14" fill="#ef4444" fill-opacity="0.6" stroke="#ef4444" />
<rect x="410" y="68" width="50" height="14" fill="#3b82f6" fill-opacity="0.6" stroke="#3b82f6" />
<g fill="currentColor" text-anchor="middle" font-size="11">
<text x="85" y="79">+V</text>
<text x="155" y="79">-V</text>
<text x="225" y="79">+V</text>
<text x="295" y="79">-V</text>
<text x="365" y="79">+V</text>
<text x="435" y="79">-V</text>
</g>
<text x="535" y="79" fill="currentColor">Electrodes (alternating)</text>
<rect x="40" y="82" width="480" height="24" fill="#f59e0b" fill-opacity="0.3" stroke="#f59e0b" />
<text x="535" y="98" fill="currentColor">Dielectric (d, εr)</text>
<rect x="40" y="106" width="480" height="6" fill="none" stroke="currentColor" stroke-dasharray="4 3" />
<text x="535" y="113" fill="currentColor">Air gap g</text>
<rect x="40" y="112" width="480" height="40" fill="currentColor" fill-opacity="0.25" stroke="currentColor" />
<text x="535" y="136" fill="currentColor">Workpiece</text>
<g fill="none" stroke="#22c55e" stroke-width="1.5" stroke-dasharray="4 3">
<path d="M 85 106 C 85 150, 155 150, 155 106" />
<path d="M 155 106 C 155 150, 225 150, 225 106" />
<path d="M 225 106 C 225 150, 295 150, 295 106" />
<path d="M 295 106 C 295 150, 365 150, 365 106" />
<path d="M 365 106 C 365 150, 435 150, 435 106" />
</g>
<g fill="currentColor" text-anchor="middle" font-size="11">
<text x="85" y="126">-</text>
<text x="155" y="126">+</text>
<text x="225" y="126">-</text>
<text x="295" y="126">+</text>
<text x="365" y="126">-</text>
<text x="435" y="126">+</text>
</g>
<line x1="150" y1="200" x2="150" y2="160" stroke="currentColor" stroke-width="2" marker-end="url(#arrEA)" />
<text x="160" y="190" fill="currentColor">F_adh (electrostatic)</text>
<line x1="400" y1="160" x2="400" y2="200" stroke="currentColor" stroke-width="2" marker-end="url(#arrEA)" />
<text x="410" y="190" fill="currentColor">W (weight)</text>
<text x="280" y="232" text-anchor="middle" fill="currentColor">Fringe fields induce opposite charge in the workpiece</text>
<text x="280" y="252" text-anchor="middle" font-size="10" fill="currentColor" fill-opacity="0.7">Schematic, not to scale (g is micrometers, d is tens of micrometers)</text>
</svg>

#### Shear Holding and Electrostatic Clutches

Electroadhesion normal pressure also produces friction-based shear holding:

$$F_{shear}\approx\mu\,p\,A$$

where $\mu$ is the friction coefficient at the contact. An **electrostatic clutch** stacks dielectric-coated electrode films that clamp together under voltage, giving a switchable lock for tendons, variable-stiffness fingers, and wrist joints. Response time is in the millisecond to tens-of-milliseconds range for thin films. [Inference: depends on film thickness and drive electronics.]

#### Release, Residual Charge, and Drive Waveforms

Release is the hardest part of electrostatic handling. After the voltage is removed, charge trapped in the dielectric and on the workpiece keeps attracting. Typical countermeasures:

| Technique | How it works | Note |
| --- | --- | --- |
| Short electrodes to ground | Removes electrode charge | Does not remove charge trapped in the dielectric or workpiece |
| Reverse-polarity pulse | Cancels trapped charge | Needs tuning in amplitude and duration |
| AC or alternating-polarity drive | Prevents net charge build-up | Frequency choice trades off holding force ripple against charge trapping |
| Decaying AC waveform at release | Gradually neutralizes charge | Common in wafer chuck dechucking |
| Plasma or ionized-air neutralization | Supplies free charge carriers | Used in wafer processing and some handling cells |
| Mechanical peel or vibration assist | Overcomes residual adhesion | Backup for thin films and fabrics |

For a low-conductivity polymer dielectric, passive discharge can take hours, so active release is essential.

#### Electrode and Dielectric Design

| Parameter | Typical practice | Effect |
| --- | --- | --- |
| Dielectric material | Polyimide ($\varepsilon_r\approx3.4$), Parylene, PET, silicone, alumina or aluminum nitride ceramics, high-$k$ composites | Higher $\varepsilon_r$ raises force at fixed thickness; mechanical wear and breakdown field set the limit |
| Dielectric thickness | Tens of micrometers (films) to a fraction of a millimeter (ceramics) | Thinner raises force and breakdown risk |
| Electrode pattern | Interdigitated, concentric, or checkerboard | Sets field depth and force on different workpiece types |
| Electrode pitch | Sub-millimeter to millimeters | Fine pitch for thin or small workpieces, coarse for thick or rough ones |
| Surface finish | Smooth, wear-resistant, possibly slightly conductive coating | Reduces $g$ and controls charge dissipation |
| Drive voltage | About 0.5–5 kV for film pads, hundreds of volts for JR ceramics | Limited by dielectric and air breakdown |

---

### Electrostatic Chucks for Wafers and Flat Parts

An **electrostatic chuck (ESC)** holds semiconductor wafers, glass panels, and thin films flat during processing or transport. Its structure is a ceramic or polymer dielectric layer over embedded electrodes. Both Coulomb and JR types are used.

**Key Points**

- **Bipolar chucks** use two electrodes at opposite polarity and hold floating or insulating wafers without a ground path. **Monopolar chucks** need a ground return, often from plasma.
- **Backside gas cooling** (for example helium at a few to tens of torr) improves thermal contact between wafer and chuck. The electrostatic clamp pressure must exceed the backside gas pressure plus any weight, with margin.
- **Materials** commonly include alumina and aluminum nitride for ceramic chucks, and polyimide for lower-temperature or flexible chucks.
- **Dechucking** uses reverse polarity, decaying AC, or plasma, because residual charge can hold the wafer after power-off and risk wafer breakage on lift-pin ejection.
- **Particle control**: contact between wafer and chuck can shed particles, so surface texture (for example mesa or dimple patterns) reduces contact area. [Inference: specific patterns vary by supplier and process.]
- **Thermal limits**: clamp performance depends on temperature through the dielectric's resistivity and permittivity, so verify operating windows against chuck specifications.

---

### Electrostatic MEMS and Micro-Grippers

At the micrometer scale, electrostatic actuation becomes very effective, because electrodes can be separated by a few micrometers and the surface-to-volume ratio is large.

#### Comb-Drive Actuators

A comb drive has interleaved fixed and movable fingers. With $n$ movable fingers, structural thickness $t$, and finger gap $g$, the force along the finger direction is nearly independent of displacement:

$$F=\frac{n\,\varepsilon_0\,t\,V^2}{g}$$

Force scales with $V^2$ and with the number of fingers, so comb drives are stacked in arrays to reach micro-newton to tens-of-micro-newton forces. Strokes are typically a few to tens of micrometers, and lever or flexure amplifiers enlarge jaw travel at the expense of force.

#### Parallel-Plate Actuators and Pull-In

For a parallel-plate actuator with spring stiffness $k$, initial gap $g_0$, and area $A$, the electrostatic force grows as the gap closes, while the spring force grows only linearly. Beyond one third of the gap ($x=g_0/3$) the system becomes unstable and snaps shut ("pull-in"):

$$V_{PI}=\sqrt{\frac{8\,k\,g_0^3}{27\,\varepsilon_0A}}$$

Designs either stay below pull-in or use it deliberately as a latching mechanism.

**Key Points**

- **Stiction and adhesion**: at micro-scale, van der Waals, capillary, and electrostatic forces can exceed gravity and hold released parts to the gripper. Release strategies include vibration, rolling, surface texturing, and active ejection.
- **Voltage and gap**: small gaps limit the safe voltage because of air breakdown. Stay clear of the Paschen minimum region for the actual gap and gas, and verify experimentally.
- **Self-sensing**: capacitance between electrodes reports jaw position.
- **Charging**: dielectric layers can trap charge and shift the behavior over time, so periodic polarity reversal or conductive coatings help.

---

### Dielectrophoresis (DEP)

**Dielectrophoresis** is the force on a polarizable particle in a non-uniform electric field. For a small sphere of radius $a$ in a medium of permittivity $\varepsilon_m$, the time-averaged force is:

$$\mathbf{F}_{DEP}=2\pi\varepsilon_m a^3\,\text{Re}\!\left[K(\omega)\right]\nabla E_{rms}^2,\qquad K=\frac{\varepsilon_p^*-\varepsilon_m^*}{\varepsilon_p^*+2\varepsilon_m^*},\qquad \varepsilon^*=\varepsilon-\frac{j\sigma}{\omega}$$

Here $\sigma$ is conductivity and $\omega$ the angular frequency.

- If $\text{Re}[K]>0$ (**positive DEP**), the particle moves toward high field.
- If $\text{Re}[K]<0$ (**negative DEP**), it moves away from high field.
- The force scales with $a^3$, so DEP becomes weak for particles below about a micrometer unless fields are strong.

DEP is used to trap, sort, and position cells and microparticles in fluid, and to hold dry micro-parts on electrode arrays. **Liquid DEP (LDEP)** pulls dielectric liquids into high-field regions and complements electrowetting: electrowetting dominates for conductive liquids at low drive frequency, while LDEP dominates for poorly conducting liquids or at high frequency.

**Key Points**

- In aqueous media, high fields cause Joule heating and electrolysis, so frequency and conductivity must be chosen with care.
- DEP forces are typically piconewtons to nanonewtons, so DEP handling suits microparticles and cells rather than parts of millimeter size.

---

### Electrowetting Physics

#### The Young–Lippmann Equation

In **electrowetting-on-dielectric (EWOD)**, a conductive liquid droplet sits on a thin dielectric layer (thickness $d$, permittivity $\varepsilon_d$) with a hydrophobic top coating, over a buried electrode. Applying voltage $V$ between the liquid and the electrode stores energy in the dielectric capacitor under the droplet. That energy per area, $\tfrac12(\varepsilon_0\varepsilon_d/d)V^2$, effectively lowers the solid–liquid interfacial tension, and Young's equation yields the **Young–Lippmann equation**:

$$\cos\theta(V)=\cos\theta_0+\frac{\varepsilon_0\varepsilon_dV^2}{2\gamma_{lv}d}$$

Define the dimensionless **electrowetting number**:

$$\eta=\frac{\varepsilon_0\varepsilon_dV^2}{2\gamma_{lv}d}$$

Then $\cos\theta=\cos\theta_0+\eta$. The contact angle decreases with $V^2$, and a hydrophobic surface becomes progressively more wetting.

#### Driving Force on a Droplet

Consider a droplet whose edge lies over an activated electrode. The electrostatic force per unit length of contact line pulling the liquid onto the activated electrode is:

$$\frac{F}{w}=\frac{\varepsilon_0\varepsilon_dV^2}{2d}=\gamma_{lv}\,\eta$$

where $w$ is the width of the contact line over the activated electrode. The force acts at the contact line and pulls the droplet toward the powered electrode.

#### Threshold Voltage and Contact Angle Hysteresis

The droplet moves only when this driving force exceeds the pinning force from contact angle hysteresis, $\gamma_{lv}\Delta\cos_H$ with $\Delta\cos_H=\cos\theta_r-\cos\theta_a$. Setting $\eta=\Delta\cos_H$ gives the threshold:

$$V_{th}=\sqrt{\frac{2\gamma_{lv}d\,\Delta\cos_H}{\varepsilon_0\varepsilon_d}}$$

Operating voltages are chosen well above $V_{th}$ to move droplets reliably, but below the saturation and breakdown limits.

#### Contact Angle Saturation

At large voltage the measured contact angle stops decreasing and the Young–Lippmann prediction fails. For water on fluoropolymer-coated dielectrics, saturation is commonly reported in the 60–80° range. The physical mechanism is still debated in the literature (charge trapping, air ionization near the contact line, and interfacial effects have all been proposed), so use measured $\theta(V)$ curves for design.

#### Design Levers

| Parameter | Effect on electrowetting | Note |
| --- | --- | --- |
| Dielectric thickness $d$ | Thinner lowers required voltage ($\eta\propto1/d$) | Risks pinholes and breakdown |
| Dielectric permittivity $\varepsilon_d$ | Higher lowers required voltage | High-$k$ films (for example $\text{Ta}_2\text{O}_5$, $\varepsilon_r\sim25$) trade voltage for charging and reliability concerns |
| Liquid–ambient tension $\gamma$ | Lower lowers required voltage | Oil filler lowers the interfacial tension relative to air |
| Hydrophobic coating | Sets $\theta_0$ and hysteresis | Fluoropolymer coatings (for example Teflon AF or CYTOP types) are common |
| Filler fluid (oil) | Reduces hysteresis and evaporation, lowers threshold | Interfacial tension with oil is typically lower than with air. [Inference: depends on oil and surfactants] |
| Drive waveform | AC (about 1–10 kHz) reduces dielectric charging | DC accelerates charge trapping |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="100%" role="img" font-family="sans-serif" font-size="12">
<title>EWOD droplet transport cross-section (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">EWOD Droplet Transport Cross-Section (svg_diagram)</text>
<rect x="60" y="280" width="600" height="24" fill="currentColor" fill-opacity="0.15" stroke="currentColor" />
<text x="360" y="296" text-anchor="middle" fill="currentColor">Substrate (glass or PCB)</text>
<rect x="70" y="262" width="125" height="18" fill="currentColor" fill-opacity="0.35" stroke="currentColor" />
<rect x="205" y="262" width="125" height="18" fill="#22c55e" fill-opacity="0.55" stroke="#22c55e" />
<rect x="340" y="262" width="125" height="18" fill="currentColor" fill-opacity="0.35" stroke="currentColor" />
<rect x="475" y="262" width="125" height="18" fill="currentColor" fill-opacity="0.35" stroke="currentColor" />
<g fill="currentColor" text-anchor="middle" font-size="11">
<text x="132" y="275">E1 (off)</text>
<text x="267" y="275">E2 (ON)</text>
<text x="402" y="275">E3 (off)</text>
<text x="537" y="275">E4 (off)</text>
</g>
<rect x="60" y="244" width="590" height="18" fill="#f59e0b" fill-opacity="0.3" stroke="#f59e0b" />
<text x="500" y="257" text-anchor="middle" font-size="11" fill="currentColor">Dielectric + hydrophobic layer</text>
<path d="M 120 244 C 120 190, 150 168, 185 168 C 225 168, 250 205, 262 244 Z" fill="#3b82f6" fill-opacity="0.35" stroke="#3b82f6" stroke-width="1.5" />
<text x="165" y="215" text-anchor="middle" fill="currentColor">Droplet</text>
<line x1="185" y1="120" x2="185" y2="168" stroke="currentColor" stroke-width="2" />
<circle cx="185" cy="168" r="3" fill="currentColor" />
<text x="195" y="128" fill="currentColor">Ground electrode (wire or top plate)</text>
<text x="75" y="236" fill="currentColor">θ0</text>
<text x="272" y="236" fill="currentColor">θ(V), reduced</text>
<line x1="300" y1="205" x2="390" y2="205" stroke="currentColor" stroke-width="2" marker-end="url(#arrEW)" />
<text x="300" y="196" fill="currentColor">Droplet motion</text>
<text x="360" y="326" text-anchor="middle" fill="currentColor">Voltage on E2 lowers the contact angle at the right edge and pulls the droplet over it</text>
</svg>

#### Related Electrowetting Modes

| Mode | Principle | Typical use |
| --- | --- | --- |
| EWOD (open or closed) | Voltage across a dielectric layer under a droplet; droplets sit on a patterned electrode array | Digital microfluidics, lab-on-a-chip droplet handling |
| Continuous electrowetting | Voltage changes the interfacial tension of a liquid metal or electrolyte in a channel, driving it along the channel | Liquid-metal pumps, switches |
| Optoelectrowetting (OEW) | Light-activated photoconductor under the dielectric creates virtual electrodes | Reconfigurable droplet paths without pre-patterned electrodes |
| Electrowetting-tuned capillary tools | A liquid bridge or meniscus whose angle (and capillary force) is tuned by voltage | Research-stage micro-gripping and self-alignment |

---

### Digital Microfluidic Droplet Handling

In **digital microfluidics**, discrete droplets are manipulated individually on a grid of electrodes by sequencing which electrode is powered.

#### Basic Operations

| Operation | Electrode actuation | Comment |
| --- | --- | --- |
| Transport | Power the neighbor electrode, then release the original | Droplet footprint should span the electrode pitch plus a bit of overlap |
| Dispensing | Draw liquid out of a reservoir electrode by sequential neighbors, then cut off a droplet | Volume is set by electrode geometry and gap height |
| Splitting | Power electrodes on both sides of a droplet while turning off the center | Needs sufficient voltage and a geometry that necks the droplet |
| Merging | Move two droplets onto the same electrode | Rapid mixing begins by internal flows |
| Mixing | Shuttle a merged droplet back and forth or in a loop | Improves homogeneity |
| Heating, sensing, detection | Integrated heaters, optical windows, or capacitive electrodes | Used in assays and PCR-style protocols |

**Geometry note**: in a two-plate configuration, a 1 µL droplet in a 300 µm gap occupies an area of $1\times10^{-9}/3\times10^{-4}\approx3.3\,\text{mm}^2$, so its diameter is about 2 mm. This matches common electrode pitches of 1–2 mm. [Inference: typical value, set by design.]

```mermaid
flowchart LR
    GOAL["Assay protocol: droplet routes and operations"] --> PLAN["Scheduler and router: electrode sequences"]
    PLAN --> SW["High-voltage switch matrix"]
    SW --> CHIP["EWOD electrode array"]
    CHIP --> DROP["Droplet motion"]
    DROP --> SENSE["Sensing: capacitance or optical detection"]
    SENSE --> CHECK["Position and volume check"]
    CHECK -->|"OK"| PLAN
    CHECK -->|"Stuck or lost"| RECOVER["Recovery: re-actuate, raise voltage, or re-route"]
    RECOVER --> PLAN
```

**Key Points**

- **Closed-loop sensing** (capacitance of each electrode, or optical sensing) confirms that a droplet actually moved. Stuck droplets are the most common failure.
- **Biofouling**: proteins and other biomolecules adsorb on hydrophobic surfaces, raising hysteresis and stopping droplets. Oil filler fluids and surfactants reduce this. [Inference: effectiveness depends on the reagent and surfactant.]
- **Evaporation**: small droplets evaporate quickly in air, so oil filler or humidity control is common.
- **Cross-contamination**: droplets can leave residue along their path, so routing and wash steps are part of protocol design.
- **Throughput scaling**: passive electrode addressing limits array size, and **active-matrix** arrays (transistor per electrode) permit larger arrays. [Inference: this is an area of ongoing development.]

---

### Electrowetting in Grippers and Handling Tools

Electrowetting does not directly grip solids. It can, however, tune the liquid that does. Typical research-level concepts:

- **Capillary grippers**: a small liquid droplet or meniscus creates a capillary force that holds micro-parts, and varying the contact angle by electrowetting can alter the holding or release behavior. [Unverified: confirm specific publications and performance figures before relying on this.]
- **Droplet pick-up and placement**: a droplet moved by EWOD can carry or deposit small objects, including cells, beads, and tiny components.
- **Self-alignment**: a liquid droplet between a part and a substrate pulls the part into alignment by surface tension, and electrowetting can switch the effect on and off. [Inference: shown mainly at laboratory scale.]
- **Liquid-metal electrowetting**: continuous electrowetting of liquid metals can drive flexible tool elements. [Speculation: practical end-effector use is still limited.]

---

### Comparison of Handling Methods

| Method | Typical drive | Holding level (typical) | Works on | Hold power | Release behavior | Key limitation |
| --- | --- | --- | --- | --- | --- | --- |
| Coulomb electroadhesion (bipolar pad or chuck) | 0.5–5 kV | Kilopascal scale on conductors. [Inference] | Conductors strongest; insulators weaker | Microwatts to milliwatts | Needs active charge management | Residual charge, roughness, humidity |
| JR chuck | Hundreds of volts to kV | Higher pressure at lower voltage. [Inference] | Wafers, semiconductors, conductive workpieces | Milliwatts (leakage) | Seconds-scale relaxation | Leakage heating, temperature dependence |
| Gradient-force interdigitated pad | 1–5 kV | Kilopascal scale or lower. [Inference] | Fabrics, paper, films, glass | Microwatts | AC drive helps | Material and humidity dependence |
| Electrostatic clutch | Hundreds of volts to kV | Shear = $\mu pA$ | Self-contained films in variable-stiffness tools | Microwatts | Fast with film clutch | Wear, voltage |
| Comb-drive micro-gripper | 10–100 V | Micro-newtons | Micro-parts, cells | Negligible | Stiction at release | Small force and stroke |
| DEP | Volts to tens of volts (AC) | Piconewtons to nanonewtons | Cells, microparticles | Small | Switch off field | Weak at larger size |
| EWOD | About 15–100 V (oil-filled) or higher in air. [Inference] | Nanoliter to microliter droplets | Conductive liquids | Negligible | Instant, but hysteresis can pin | Fouling, saturation, dielectric charging |
| Vacuum cup (reference) | Pump | Up to about 100 kPa differential | Non-porous surfaces | Pump power | Instant | Needs atmosphere, cannot work in vacuum |

---

### Drive Electronics and Power

| Application | Typical drive | Notes |
| --- | --- | --- |
| Electroadhesion pad | High-voltage DC-DC converter, with output polarity switching | Limit output current and add a series resistor and discharge path for safety |
| ESC (Coulomb) | Several hundred volts to kV DC, with controlled ramp and dechuck sequence | Interlocks with wafer presence and gas pressure |
| ESC (JR) | Hundreds of volts DC, with leakage-current monitoring | Current reading doubles as grip-state sensing |
| Comb drive | Tens of volts, low-current amplifier | Capacitive load, self-sensing possible |
| EWOD | Low-frequency AC, tens of volts, through HV switches or shift-register-driven drivers per electrode | Waveform shape, frequency, and rise time affect charging and droplet speed |
| DEP | Function generator and small amplifier | Frequency selection sets the sign of the force |

**Key Points**

- All of these loads are capacitive, so steady-state current is tiny, but peak current during switching is $I=C\,dV/dt$.
- Measuring the **electrode capacitance** (small AC probe signal) detects workpiece presence, droplet position, and grip quality without extra sensors.
- Hold **current monitoring** (for JR chucks) or **leakage current monitoring** (for film pads) detects dielectric degradation early.

```mermaid
flowchart LR
    A["Approach: bring pad near workpiece"] --> B["Contact or near-contact"]
    B --> C["Energize: ramp voltage to setpoint"]
    C --> D["Verify: capacitance and leakage check"]
    D --> E["Transport: move with margin on force"]
    E --> F["Place on target"]
    F --> G["Release: reverse polarity or decaying AC"]
    G --> H["Verify release: force or capacitance returns to baseline"]
    H --> I["Retract"]
```

---

### Worked Examples

**Example A: Electroadhesive pad on a conductive sheet**

A pad has a polyimide dielectric with $d=100\,\mu\text{m}$ and $\varepsilon_r=3.4$. Roughness gives an effective air gap $g=5\,\mu\text{m}$. Electrodes are at $\pm1\,\text{kV}$ relative to a floating conductive workpiece, and the pad area is $50\times50\,\text{mm}$.

- Effective gap: $g+d/\varepsilon_r=5+29.41=34.41\,\mu\text{m}$
- Air-gap field: $E_g=1000/34.41\times10^{-6}\approx2.91\times10^7\,\text{V/m}=29.06\,\text{V}/\mu\text{m}$
- Voltage across the air gap: $E_gg\approx145\,\text{V}$, below the roughly 330 V Paschen minimum
- Pressure: $p=\tfrac12\varepsilon_0E_g^2\approx3.74\,\text{kPa}$
- Force over $25\,\text{cm}^2$: about $9.35\,\text{N}$

The pressure can support an areal mass of $p/g_{grav}\approx381\,\text{kg/m}^2$, or about $38\,\text{g/cm}^2$, in the ideal case. [Inference: real pads on rough or partly insulating workpieces deliver a fraction of this ideal value, so measure on the actual workpiece.]

**Example B: Wafer chuck margin**

A 300 mm silicon wafer ($\rho=2329\,\text{kg/m}^3$, thickness 775 µm) is held by a chuck with the ideal Coulomb pressure from Example A, against 10 torr (1333 Pa) of backside helium.

- Weight pressure: $2329\times775\times10^{-6}\times9.81\approx17.7\,\text{Pa}$
- Load to resist: $1333+17.7\approx1351\,\text{Pa}$
- Margin: $3738/1351\approx2.77$

A margin of 2.77 on the ideal pressure is thin. [Inference: practical chucks need a design margin set by the roughness and charge-leakage data of the real chuck, so this ideal calculation is a feasibility screen only.]

**Example C: Comb drive and pull-in**

A comb drive has $n=50$ movable fingers, structural thickness $t=25\,\mu\text{m}$, finger gap $g=3\,\mu\text{m}$, and $V=50\,\text{V}$:

$$F=\frac{50\times8.854\times10^{-12}\times25\times10^{-6}\times50^2}{3\times10^{-6}}\approx9.2\,\mu\text{N}$$

For a parallel-plate section with $k=5\,\text{N/m}$, $g_0=3\,\mu\text{m}$, and $A=(200\,\mu\text{m})^2=4\times10^{-8}\,\text{m}^2$, the pull-in voltage is about $10.6\,\text{V}$.

**Example D: EWOD contact angle and driving force**

Water ($\gamma=72\,\text{mN/m}$, $\theta_0=110^\circ$) on a 1 µm parylene layer ($\varepsilon_r=3.1$) in air:

| Voltage | $\eta$ | Young–Lippmann angle |
| --- | --- | --- |
| 0 V | 0.000 | 110.0° |
| 30 V | 0.172 | 99.8° |
| 50 V | 0.477 | 82.3° |
| 70 V | 0.934 | 53.7° |

- Edge force per unit width at 50 V: $\tfrac12\varepsilon_0\varepsilon_dV^2/d\approx34.3\,\text{mN/m}$ (equal to $\gamma\eta$). On a 1 mm contact width this is about $34\,\mu\text{N}$.
- With an assumed hysteresis $\Delta\cos_H=0.1$, the threshold voltage is $V_{th}\approx22.9\,\text{V}$.

[Inference: for real devices, measured saturation (commonly 60–80° for water on fluoropolymer) will cap the angle change at the high-voltage end of the table, and charge trapping will shift the behavior with use. Treat the table as an unsaturated ideal.]

**Code: Design calculator**

```python
import math

EPS0 = 8.854e-12  # F/m

def esc_pressure(V, d, eps_d, g):
    """Coulomb pressure on a conductive workpiece, V = electrode-to-workpiece voltage."""
    eff = g + d / eps_d
    E_air = V / eff
    p = 0.5 * EPS0 * E_air**2
    return eff, E_air, p

def comb_drive_force(n, t, g, V):
    return n * EPS0 * t * V**2 / g

def pull_in_voltage(k, g0, area):
    return math.sqrt(8 * k * g0**3 / (27 * EPS0 * area))

def electrowetting_number(V, d, eps_d, gamma):
    return EPS0 * eps_d * V**2 / (2 * gamma * d)

def young_lippmann_angle(theta0_deg, eta):
    c = math.cos(math.radians(theta0_deg)) + eta
    c = max(-1.0, min(1.0, c))          # ideal, unsaturated model
    return math.degrees(math.acos(c))

def ewod_edge_force_per_length(V, d, eps_d):
    return 0.5 * EPS0 * eps_d * V**2 / d

def threshold_voltage(gamma, d, eps_d, dcos):
    return math.sqrt(2 * gamma * d * dcos / (EPS0 * eps_d))

# Example A
eff, E_air, p = esc_pressure(1000, 100e-6, 3.4, 5e-6)
area = 50e-3 * 50e-3
print(f"ESC: effective gap={eff*1e6:.2f} um, E_air={E_air*1e-6:.2f} V/um, "
      f"V_air={E_air*5e-6:.1f} V, p={p/1e3:.2f} kPa, F={p*area:.2f} N "
      f"(area {area*1e4:.1f} cm^2)")

# Example B
p_weight = 2329.0 * 775e-6 * 9.81
p_gas = 10 * 133.322
margin = p / (p_weight + p_gas)
print(f"Wafer: weight pressure={p_weight:.1f} Pa, backside gas={p_gas:.0f} Pa, "
      f"margin={margin:.2f}x")

# Example C
print(f"Comb drive force={comb_drive_force(50, 25e-6, 3e-6, 50)*1e6:.2f} uN")
print(f"Pull-in voltage={pull_in_voltage(5.0, 3e-6, (200e-6)**2):.1f} V")

# Example D
for V in (0, 30, 50, 70):
    eta = electrowetting_number(V, 1e-6, 3.1, 0.072)
    th = young_lippmann_angle(110.0, eta)
    print(f"V={V:3d} V: eta={eta:.3f}, theta={th:.1f} deg")
f = ewod_edge_force_per_length(50, 1e-6, 3.1)
print(f"Edge force: {f*1e3:.1f} mN/m, on 1 mm contact width: {f*1e-3*1e6:.1f} uN")
print(f"EWOD threshold voltage (assumed dcos=0.1): "
      f"{threshold_voltage(0.072, 1e-6, 3.1, 0.1):.1f} V")
```

**Output**

```text
ESC: effective gap=34.41 um, E_air=29.06 V/um, V_air=145.3 V, p=3.74 kPa, F=9.35 N (area 25.0 cm^2)
Wafer: weight pressure=17.7 Pa, backside gas=1333 Pa, margin=2.77x
Comb drive force=9.22 uN
Pull-in voltage=10.6 V
V=  0 V: eta=0.000, theta=110.0 deg
V= 30 V: eta=0.172, theta=99.8 deg
V= 50 V: eta=0.477, theta=82.3 deg
V= 70 V: eta=0.934, theta=53.7 deg
Edge force: 34.3 mN/m, on 1 mm contact width: 34.3 uN
EWOD threshold voltage (assumed dcos=0.1): 22.9 V
```

**Code: Electroadhesive grip sequencing (illustrative pseudocode)**

```python
def grip_cycle(hv, sensor, target_v=1000, ramp_s=0.5, c_min_ratio=1.15,
               leak_max_ua=5.0, release_cycles=6, release_period_s=0.05):
    """
    hv: high-voltage driver with set_voltage(v) and read_current_ua()
    sensor: provides electrode capacitance in pF
    Behavior depends on pad, workpiece, and humidity. Calibrate on real parts.
    """
    c0 = sensor.capacitance_pf()                 # baseline with no workpiece
    for step in range(10):                       # ramp to avoid inrush
        hv.set_voltage(target_v * (step + 1) / 10)
        sleep(ramp_s / 10)
    c_loaded = sensor.capacitance_pf()
    if c_loaded < c0 * c_min_ratio:              # no sign of workpiece contact
        hv.set_voltage(0)
        return "NO_PART"
    if hv.read_current_ua() > leak_max_ua:       # leakage fault, possible breakdown
        hv.set_voltage(0)
        return "FAULT"
    return "GRIPPED"

def release(hv, target_v=1000, cycles=6, period_s=0.05):
    """Decaying alternating-polarity release to cancel trapped charge."""
    for i in range(cycles):
        amp = target_v * (1 - i / cycles)
        hv.set_voltage(+amp if i % 2 == 0 else -amp)
        sleep(period_s)
    hv.set_voltage(0)
```

---

### Integration Patterns for End-Effectors and Tooling

| Task | Method | Rationale |
| --- | --- | --- |
| Handling films, foils, and fabrics | Interdigitated electroadhesive pad | Light, distributed grip, no vacuum supply |
| Glass sheet or flat panel transport | Bipolar electroadhesive plate or electrostatic chuck | Even pressure over the whole sheet |
| Wafer handling in vacuum or plasma tools | ESC (Coulomb or JR), with backside gas where cooling is needed | Works without atmosphere and holds flat |
| Gripping flat objects in space or vacuum | Electroadhesive pad (possibly hybrid with dry adhesives) | No pump required |
| Variable-stiffness joints | Electrostatic clutch | Low power, fast switching |
| Micro-parts, cells | Comb-drive gripper or DEP tweezers | Micrometer precision |
| Liquid sample handling and assays | EWOD digital microfluidics | Programmable droplet routing, no pumps or valves |

**Design patterns**

- **Zoned pads**: split the electrode pattern into independently driven zones so that only zones covered by the workpiece are energized, and use capacitance to detect coverage.
- **Combine with mechanical backups**: use electrostatic grip for gentle holding and add mechanical stops or edge rails for acceleration loads.
- **Sense and verify**: monitor capacitance and leakage current before lifting.
- **Charge-managed release**: include a release waveform in every grip cycle, and verify release before retracting.
- **Environmental control**: humidity affects both force (on insulators) and charge decay, so control or sense it in sensitive applications.
- **Filler fluid for EWOD**: use oil filler and surfactants for assays with proteins or long run times.

---

### Reliability, Safety, and Standards

**Key Points**

- **High-voltage hazard**: kilovolt drive can deliver a painful or dangerous shock even at low current. Use current-limited supplies, series resistors, insulated enclosures, discharge paths, and interlocks. [Unverified: confirm applicable limits in the relevant electrical safety standards (for example IEC 61010-1 for equipment and IEC 60479 for effects of current on the body) for your product and market.]
- **Electrostatic discharge (ESD)**: electrostatic handling can leave charge on workpieces that damages sensitive electronics. Include neutralization steps and follow ESD control practice. [Unverified: confirm current editions of ESD control standards such as ANSI/ESD S20.20 and IEC 61340-5-1.]
- **Dielectric aging**: repeated high-field cycling, humidity, and abrasion degrade the dielectric, so monitor leakage current and capacitance for drift.
- **Particle generation**: contact between pad and workpiece can shed particles, so cleanroom applications need compatible materials and surface textures.
- **Biocompatibility and contamination** (EWOD): wetted surfaces must be compatible with the reagents and cleaned or replaced between runs.
- **Robot safety**: when an electroadhesive end-effector is mounted on an industrial robot, the cell risk assessment and applicable robot safety standards (ISO 10218) apply. [Unverified: confirm the current edition.]

**Failure Modes**

| Failure mode | Cause | Mitigation |
| --- | --- | --- |
| Part drops during transport | Insufficient margin, humidity change, dielectric degradation | Force margin, capacitance and leakage monitoring, mechanical backup |
| Part sticks after power-off | Residual charge in dielectric or workpiece | Reverse-polarity or decaying AC release, neutralization |
| Dielectric breakdown | Excess field, pinholes, contamination, wear | Derate voltage, current limiting, inspection |
| Air-gap discharge | High voltage across micrometer air gaps | Stay clear of the Paschen minimum region, check by test |
| Wafer breakage on dechuck | Residual force during pin lift | Verified dechuck sequence, force sensing on lift pins |
| Droplet stuck (EWOD) | Fouling, hysteresis, dielectric charging | Oil filler, surfactants, AC drive, higher voltage within limits, re-route |
| Dielectric charging (EWOD) | DC bias or high field | AC drive, polarity alternation, thinner or better dielectric |
| Contact angle saturation | Physical limit of the electrowetting effect | Design for operating voltage below saturation |
| Evaporation or loss of droplet | Open air, small volume | Oil filler, humidity control |
| MEMS stiction | Surface forces at micro-scale | Textured surfaces, vibration, dynamic release |

**Characterization checklist**: measure holding force versus voltage on real workpieces, humidity, and surface finish; measure release time and residual force after the release waveform; log leakage current and capacitance over cycling; measure contact angle versus voltage (advancing and receding) for each liquid and filler; measure droplet speed and threshold voltage; run endurance tests until a defined failure criterion.

---

### Research Frontiers

- **Soft and stretchable electroadhesives** with conformable electrodes and dielectrics for curved or deformable workpieces.
- **Hybrid electroadhesion and dry (gecko-style) adhesion** for grasping in space and on rough surfaces. [Inference: combined designs aim to reduce voltage while increasing holding force.]
- **Electrostatic clutches for muscle-like and wearable devices**, with thinner, higher-permittivity films.
- **Active-matrix EWOD** for large droplet arrays with per-electrode addressing, and integration with sensors.
- **Low-voltage electrowetting** using high-permittivity dielectrics or electric-double-layer (ionic) dielectrics. [Unverified: reported voltage reductions depend heavily on materials and stability, so confirm with the original papers.]
- **Optoelectrowetting** for reconfigurable droplet paths without fixed electrode patterns.
- **Self-sensing and closed-loop control**: using capacitance and leakage current to estimate grip force, droplet position, and dielectric health.
- **Machine-learning-based droplet routing and fault recovery** in digital microfluidics. [Speculation: the benefit over deterministic schedulers is still being established.]
- **Electrowetting-tuned capillary micro-grippers and self-assembly tools** at laboratory scale.

**Representative literature (names for orientation only)**: Lippmann (electrocapillarity, 1875), Johnsen and Rahbek (JR effect, 1920s), Tang, Nguyen and Howe (comb drive, 1989), Berge (electrowetting on dielectric, 1993), Pollack, Fair and co-workers (EWOD droplet actuation, around 2000), Cho, Moon and Kim (EWOD droplet operations, 2003), Prahlad et al. (electroadhesive robots, 2008). [Unverified: confirm bibliographic details before citing.]

---

### Conclusion

Electrostatic handling holds objects with the pressure of an electric field. For a conductive workpiece the ideal pressure is $p=\varepsilon_0V^2/\big(2(g+d/\varepsilon_r)^2\big)$, so effective gap and surface finish matter as much as voltage. Johnsen–Rahbek chucks push most of the voltage across the micro-gap using a slightly conductive dielectric, and polarization (gradient-force) pads extend the approach to insulating workpieces. Electrowetting moves liquids using the Young–Lippmann relation $\cos\theta=\cos\theta_0+\varepsilon_0\varepsilon_dV^2/(2\gamma d)$, with a driving force per unit contact-line width of $\varepsilon_0\varepsilon_dV^2/(2d)$ that must exceed contact angle hysteresis. Both families offer thin, quiet, low-power, vacuum-compatible, electronically addressable handling. Both also depend on dielectric quality, charge management, and environmental control. Choose the method from the workpiece (conductive, insulating, liquid), its size and mass, the environment (air, vacuum, liquid), and the release requirement, then validate on the real workpiece.

---

### Related Topics

- Electroadhesive and gecko-inspired adhesive grippers
- Electrostatic chuck design and wafer dechucking
- Johnsen–Rahbek effect and leaky-dielectric modeling
- Dielectrophoresis and cell manipulation
- Digital microfluidics and lab-on-a-chip automation
- Contact angle hysteresis and hydrophobic coatings
- Electrostatic MEMS actuators and pull-in dynamics
- Electrostatic clutches and variable-stiffness structures
- High-voltage drive electronics and safety design
- Capacitive sensing and self-sensing grippers
- Capillary and surface-tension micro-grippers
- Vacuum and Bernoulli non-contact grippers

**Next Steps**

1. Reproduce the worked examples with your own dielectric, gap, and liquid parameters and compare against datasheet values.
2. Build a small electroadhesive pad test bench to measure holding force versus voltage, humidity, and workpiece surface, including release time.
3. Characterize contact angle versus voltage (advancing and receding) for your liquid and coating, then determine threshold and saturation.
4. Add capacitance and leakage-current monitoring, then validate safety, charge-management, and life limits against your application.