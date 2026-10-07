## Acoustic and Ultrasonic Levitation Handling


Acoustic levitation handling holds, positions, and transports objects using the radiation force of sound waves. No jaws, vacuum cups, or fingers touch the workpiece. The "gripper" is a field of ultrasound, either a standing wave between a transducer and a reflector, a phase-controlled array of many small transducers, or a thin air film squeezed by a vibrating plate. Typical uses are contamination-free handling of small parts, droplets, powders, and fragile or very clean flat items such as wafers, glass, and films.

Numerical values are representative literature or datasheet ranges. They depend on geometry, medium, temperature, and drive level, so treat them as design starting points and verify them against supplier data and your own characterization.

---

### Prerequisite Concepts

Each concept below is needed to read the later sections.

#### Sound as a Pressure Wave

Sound in a fluid is a small oscillation of pressure $p$ and particle velocity $v$ about ambient values. For a frequency $f$ and speed of sound $c_0$:

$$\lambda = \frac{c_0}{f}, \qquad k = \frac{2\pi}{\lambda}, \qquad \omega = 2\pi f$$

In air at about 20 °C, $c_0\approx 343\,\text{m/s}$. The speed varies with temperature roughly as $c_0 \approx 331.3 + 0.606\,T$ (T in °C). At 40 kHz, a common transducer frequency, $\lambda \approx 8.6\,\text{mm}$.

#### Sound Pressure Level and Intensity

Acoustic strength is reported as a **sound pressure level (SPL)** relative to $20\,\mu\text{Pa}$:

$$\text{SPL} = 20\log_{10}\!\left(\frac{p_{rms}}{20\times10^{-6}\,\text{Pa}}\right)\ \text{dB}$$

For a sinusoid, $p_{rms}=P_0/\sqrt{2}$, where $P_0$ is the peak amplitude. Plane-wave intensity is $I = p_{rms}^2/(\rho_0 c_0)$.

#### Acoustic Impedance and Reflection

The characteristic impedance of a medium is $Z=\rho c$. At a boundary between media 1 and 2, the pressure reflection coefficient is:

$$R = \frac{Z_2 - Z_1}{Z_2 + Z_1}$$

Air to a solid or liquid has an enormous impedance mismatch, so $|R|$ is close to 1. A hard surface is therefore an almost perfect acoustic mirror for airborne ultrasound. This is why a simple reflector can produce a strong standing wave in air.

#### Standing Waves, Nodes, and Antinodes

Two counter-propagating waves of equal amplitude form a **standing wave**:

$$p(z,t) = P_0\cos(kz)\cos(\omega t)$$

Points where the pressure amplitude is zero are **pressure nodes**, spaced $\lambda/2$ apart. Points of maximum amplitude are **pressure antinodes**. Where pressure is at a node, particle velocity amplitude is at a maximum (a velocity antinode), and vice versa.

#### Radiation Force

Sound waves carry momentum. When an object scatters or absorbs a wave, it feels a small time-averaged force called the **acoustic radiation force**. A second-order (nonlinear) effect produces this net force even though the pressure oscillates symmetrically, so it scales with the square of the pressure amplitude.

#### Scaling

For a small object of size $L$, weight and acoustic radiation force both scale as $L^3$, provided the object is much smaller than the wavelength. The ratio of the two is then independent of size, which is why one acoustic field can levitate objects of many different sizes.

**Checkpoint**

1. What is the wavelength in air at 40 kHz, and how far apart are the pressure nodes? *Answer: $\lambda=343/40000\approx 8.6\,\text{mm}$, so nodes are about 4.3 mm apart.*
2. A field has $p_{rms}=2\,\text{Pa}$. What is its SPL? *Answer: $20\log_{10}(2/2\times10^{-5})=100\,\text{dB}$.*
3. Why does a hard flat reflector work well for airborne ultrasound? *Answer: the impedance mismatch between air and a solid gives $|R|\approx1$, so nearly all the energy is reflected.*

If these felt unclear, revisit the matching sub-section, because every later formula uses wavelength, SPL, and the node and antinode picture.

---

### Working Principle: Acoustic Radiation Force on a Small Object

For a sphere of radius $a\ll\lambda$ in an ideal fluid, the time-averaged radiation force derives from the **Gor'kov potential** $U$ as $\mathbf{F}=-\nabla U$:

$$U = V\left[\frac{f_1}{2}\,\kappa_0\langle p^2\rangle - \frac{3}{4}f_2\,\rho_0\langle v^2\rangle\right], \qquad V=\tfrac43\pi a^3,\ \ \kappa_0=\frac{1}{\rho_0c_0^2}$$

The angle brackets denote a time average. The two contrast terms are:

$$f_1 = 1-\frac{\rho_0c_0^2}{\rho_pc_p^2}, \qquad f_2=\frac{2(\rho_p-\rho_0)}{2\rho_p+\rho_0}$$

where subscript $p$ denotes the particle and subscript 0 the surrounding fluid. Objects are pushed toward minima of $U$.

#### Standing-Wave Force

For the plane standing wave $p=P_0\cos(kz)\cos(\omega t)$, the potential and force become:

$$F_z = 4\pi\Phi\,k\,a^3\,E_{ac}\,\sin(2kz), \qquad E_{ac}=\frac{P_0^2}{4\rho_0c_0^2}, \qquad \Phi=\frac{f_1}{3}+\frac{f_2}{2}$$

Here $\Phi$ is the **acoustic contrast factor** and $E_{ac}$ is the acoustic energy density. If $\Phi>0$, the object moves to the pressure nodes. If $\Phi<0$, it moves to the antinodes.

| Object in medium | Approx. $\Phi$ | Resting position |
| --- | --- | --- |
| Any dense liquid or solid in air (water droplet, plastic bead, metal part) | about 0.83 (tends to 5/6) | Pressure node |
| Polystyrene bead in water (nominal properties) | about 0.2 | Pressure node |
| Air bubble in water | strongly negative | Pressure antinode |

For dense objects in air, $f_1\to1$ and $f_2\to1$, so $\Phi\to 1/3+1/2=5/6$. Air is so light and compressible compared with any solid or liquid that the exact material hardly matters to first order.

#### Levitation Condition

The maximum upward acoustic force must exceed the object's net weight $\tfrac43\pi a^3(\rho_p-\rho_0)g$. The radius cancels:

$$E_{ac} \ge \frac{(\rho_p-\rho_0)\,g}{3\,\Phi\,k}$$

The same cancellation gives the available acceleration capacity at the trap:

$$\frac{F_{max}}{m} = \frac{3\Phi k E_{ac}}{\rho_p}$$

At the levitation threshold this equals $g(\rho_p-\rho_0)/\rho_p\approx g$. Doubling the pressure amplitude quadruples $E_{ac}$, so the transport acceleration margin grows with the square of drive amplitude.

**Validity limits**

- The Gor'kov result assumes $a\ll\lambda$. As a rule of thumb, stable single-axis levitation works for object diameters up to roughly $\lambda/2$. [Inference: practical limit depends on shape and trap geometry.]
- The model assumes an ideal, inviscid fluid and neglects acoustic streaming, thermal effects, and strong nonlinearity.
- Lateral (radial) trapping in a single-axis levitator is substantially weaker than the axial trap. [Inference: typically several times weaker, depending on geometry.]

---

### Taxonomy of Acoustic Levitation Handling

```mermaid
flowchart TD
    ROOT["Acoustic levitation handling"]
    ROOT --> SW["Standing-wave levitation"]
    ROOT --> PA["Phased-array holographic traps"]
    ROOT --> NF["Near-field squeeze-film levitation"]
    ROOT --> TR["Acoustic transport and conveying"]
    ROOT --> LQ["Liquid-medium acoustophoresis"]
    SW --> SW1["Single-axis: transducer plus reflector"]
    SW --> SW2["Opposed transducers"]
    SW --> SW3["Moving-node transport"]
    PA --> PA1["Focus and twin traps"]
    PA --> PA2["Vortex and bottle traps"]
    PA --> PA3["Multi-object dynamic arrays"]
    NF --> NF1["Vibrating plate below workpiece"]
    NF --> NF2["Vibrating gripper face above workpiece"]
    TR --> TR1["Traveling flexural waves in plates"]
    TR --> TR2["Phase-shifted node translation"]
    LQ --> LQ1["Bulk acoustic wave resonators"]
    LQ --> LQ2["Surface acoustic wave tweezers"]
```

---

### Single-Axis Standing-Wave Levitators

#### Architecture

A vibrating source (a bolt-clamped Langevin transducer with a horn, or a bank of small 40 kHz piezo transducers) faces a reflector (flat or concave). When the gap is a multiple of $\lambda/2$, the cavity resonates and a high-amplitude standing wave forms.

$$L = n\frac{\lambda}{2}, \qquad f_n=\frac{n\,c_0}{2L}$$

A rigid reflector is a pressure antinode, so pressure nodes sit at distances $\lambda/4,\ 3\lambda/4,\ \dots$ from it. With $L=n\lambda/2$ there are $n$ stable levitation positions along the axis.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 470" width="100%" role="img" font-family="sans-serif" font-size="12">
<title>Single-axis standing-wave levitator (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Single-Axis Standing-Wave Levitator (svg_diagram)</text>
<rect x="250" y="58" width="220" height="22" fill="currentColor" fill-opacity="0.25" stroke="currentColor" />
<text x="480" y="74" fill="currentColor">Reflector (pressure antinode)</text>
<rect x="250" y="380" width="220" height="30" fill="#3b82f6" fill-opacity="0.35" stroke="#3b82f6" />
<text x="480" y="400" fill="currentColor">Transducer face (source)</text>
<g stroke="currentColor" stroke-opacity="0.45" stroke-dasharray="5 4">
<line x1="250" y1="117.5" x2="640" y2="117.5" />
<line x1="250" y1="192.5" x2="640" y2="192.5" />
<line x1="250" y1="267.5" x2="640" y2="267.5" />
<line x1="250" y1="342.5" x2="640" y2="342.5" />
</g>
<g fill="#ef4444" fill-opacity="0.6" stroke="#ef4444">
<circle cx="360" cy="117.5" r="9" />
<circle cx="360" cy="192.5" r="9" />
<circle cx="360" cy="267.5" r="9" />
<circle cx="360" cy="342.5" r="9" />
</g>
<polyline fill="none" stroke="#22c55e" stroke-width="2" points="600,80 594,89.4 577,98.8 551,108.1 520,117.5 551,126.9 577,136.3 594,145.6 600,155 594,164.4 577,173.8 551,183.1 520,192.5 551,201.9 577,211.3 594,220.6 600,230 594,239.4 577,248.8 551,258.1 520,267.5 551,276.9 577,286.3 594,295.6 600,305 594,314.4 577,323.8 551,333.1 520,342.5 551,351.9 577,361.3 594,370.6 600,380" />
<line x1="520" y1="80" x2="520" y2="380" stroke="currentColor" stroke-opacity="0.35" />
<text x="560" y="450" text-anchor="middle" fill="currentColor">Pressure amplitude envelope</text>
<text x="200" y="121" text-anchor="end" fill="currentColor">Node 4</text>
<text x="200" y="196" text-anchor="end" fill="currentColor">Node 3</text>
<text x="200" y="271" text-anchor="end" fill="currentColor">Node 2</text>
<text x="200" y="346" text-anchor="end" fill="currentColor">Node 1</text>
<line x1="230" y1="155" x2="230" y2="230" stroke="currentColor" />
<line x1="225" y1="155" x2="235" y2="155" stroke="currentColor" />
<line x1="225" y1="230" x2="235" y2="230" stroke="currentColor" />
<text x="222" y="196" text-anchor="end" fill="currentColor" font-size="11"> </text>
<text x="238" y="194" fill="currentColor" font-size="11">λ/2</text>
<text x="360" y="450" text-anchor="middle" fill="currentColor">Levitated objects at pressure nodes</text>
<text x="360" y="466" text-anchor="middle" font-size="10" fill="currentColor" fill-opacity="0.7">Schematic: gap L = 4 × λ/2, four stable nodes</text>
</svg>

#### Design Parameters

| Parameter | Typical practice | Notes |
| --- | --- | --- |
| Frequency | 20–40 kHz common | Higher frequency means smaller nodes, smaller objects, and more air absorption |
| Gap | $n\lambda/2$ | Must track resonance as temperature changes |
| Reflector shape | Flat, or concave to focus and improve lateral trapping | Concave reflectors raise radial trap strength |
| Object size | Up to about $\lambda/2$ in diameter | [Inference: depends on shape and density] |
| SPL at node region | About 150–165 dB (in air) | Needs enclosure and hearing protection |
| Power per transducer | Watts to tens of watts | Heating limits duty cycle |

#### Temperature and Resonance

Because $c_0$ drifts with temperature, a fixed-length cavity needs its drive frequency adjusted. From $f_n=nc_0/(2L)$, the fractional shift is $\Delta f/f=\Delta c_0/c_0$. With $dc_0/dT\approx0.6\,\text{m/s/K}$ at about 343 m/s, the resonance drifts about $0.175\,\%$ per kelvin, or roughly 70 Hz per kelvin at 40 kHz. Narrow-band transducers tolerate only a fraction of this, so practical levitators track resonance with a phase-locked loop (PLL) or adjust the gap mechanically.

#### Acoustic Streaming and Heat

Strong ultrasound drives steady flows near the object (**acoustic streaming**) that cool, heat, or deform it. Liquid droplets flatten or oscillate, evaporate faster, and can spin. Very high SPL also heats the gas and transducer faces. [Inference: the direction and magnitude of these effects depend on object geometry and drive level, so test on the real workpiece.]

---

### Phased-Array Acoustic Manipulation

#### Principle

Instead of one resonant cavity, an array of many small transducers is driven with independently set phases (and sometimes amplitudes). Each transducer's field is approximated as a directional piston radiator. At a point $\mathbf{r}$, with distance $d_i$ and off-axis angle $\theta_i$ from transducer $i$:

$$p(\mathbf{r}) = \sum_i P_{ref}\,\frac{d_{ref}}{d_i}\,D(\theta_i)\,e^{\,j(k d_i + \varphi_i)}, \qquad D(\theta)=\frac{2J_1(ka_t\sin\theta)}{ka_t\sin\theta}$$

Here $a_t$ is the transducer radius, $\varphi_i$ the commanded phase, and $J_1$ the Bessel function of the first kind. Choosing $\{\varphi_i\}$ shapes the pressure field, and with it the Gor'kov potential and trap positions.

#### Trap Types

| Trap | Phase pattern | Effect |
| --- | --- | --- |
| Focus trap | $\varphi_i=-kd_i$ | Pressure maximum at focus. Suits $\Phi<0$ objects; for $\Phi>0$ objects, it is generally not a stable trap |
| Twin trap | Add $\pi$ to one half of the array | Pressure null flanked by high-pressure regions; traps $\Phi>0$ objects at the null |
| Vortex trap | Add a helical phase $m\vartheta_i$ | Ring of pressure around a null core; stable for larger objects |
| Bottle trap | Combination of vortex and offset phases | Closed pressure shell; also used for tractor-beam pull |

Moving the trap means smoothly changing the phase pattern, so the object follows without mechanical motion.

```mermaid
flowchart LR
    GOAL["Target trap positions and types"] --> OPT["Hologram solver: IBP, GS-PAT, or gradient optimization"]
    OPT --> PH["Phase and amplitude per transducer"]
    PH --> QUANT["Phase quantization and timing"]
    QUANT --> DRV["Driver stage: FPGA or MCU timers plus H-bridges"]
    DRV --> ARR["Transducer array"]
    ARR --> FLD["Acoustic field in workspace"]
    FLD --> OBJ["Levitated objects"]
    OBJ --> CAM["Vision tracking"]
    CAM --> GOAL
```

#### Practical Notes

- **Solvers**: iterative back-propagation (IBP), Gerchberg–Saxton-style phase-only algorithms (GS-PAT), and direct optimization of the Gor'kov potential are used in the literature to compute phases for many simultaneous traps.
- **Array geometry**: planar, curved (hemispherical), and opposed-array layouts are used. Opposed arrays form standing waves between two arrays, giving stronger traps than a single array.
- **Phase quantization**: coarse phase steps distort the trap. Phase resolution is commonly 16 or more steps per cycle in driver designs. [Inference: verify required resolution by simulating the trap.]
- **Transducer bandwidth**: 40 kHz piezo transducers are narrow-band, so frequency must stay close to the transducer resonance. Phase update rate is set by driver logic, not by the transducer.
- **Multi-object handling**: independent control of several objects needs trap separation of at least one wavelength and a solver that handles interference between traps.
- **Tractor-beam pull**: bottle-type patterns can pull an object toward the array against the propagation direction.

---

### Near-Field Acoustic Levitation (Squeeze-Film Grippers)

#### Principle

A flat object placed within a fraction of a millimeter of a rapidly vibrating flat surface is levitated by the thin air film between them. The vibrating surface squeezes the gas faster than it can leak out the edges, so the time-averaged film pressure exceeds ambient. This is **near-field acoustic levitation (NFAL)**, and it does not need a standing wave. Object size is not limited by the wavelength, and objects much larger than $\lambda$ can be levitated.

For an isothermal ideal gas film of local gap $h$ and pressure $p$ (no sliding), the compressible Reynolds equation is:

$$\nabla\cdot\left(p\,h^3\,\nabla p\right) = 12\,\mu\,\frac{\partial (p\,h)}{\partial t}$$

The dimensionless **squeeze number** governs the behavior:

$$\sigma = \frac{12\,\mu\,\omega\,R^2}{p_0\,h_0^2}$$

with gas viscosity $\mu$, angular frequency $\omega$, disc radius $R$, ambient pressure $p_0$, and mean gap $h_0$. Large $\sigma$ means the gas cannot escape during a cycle, so the film behaves like a compressible spring and the levitation pressure rises toward its upper limit. Small $\sigma$ means the gas leaks out and little levitation force remains.

Let $\varepsilon$ be the ratio of vibration amplitude to mean gap. In the idealized limit $\sigma\to\infty$ with uniform vibration, mass conservation gives $p\,h=\text{const}$, and the time-averaged pressure ratio is:

$$\frac{\bar p}{p_0}=\frac{1}{\sqrt{1-\varepsilon^2}}$$

This is an upper bound. Real plates vibrate with mode shapes whose amplitude varies across the surface, and finite $\sigma$ lowers the pressure further.

#### Design Characteristics

| Feature | Typical practice | Notes |
| --- | --- | --- |
| Gap | Tens to a few hundred micrometers | Very sensitive to flatness and vibration amplitude |
| Frequency | About 20–40 kHz | Plate flexural mode, driven by piezo disc or Langevin transducer |
| Load capacity | Pressure on the order of kPa | Scales with disc area and $\varepsilon$ |
| Lateral stability | Weak | Needs guides, edge features, or air-bearing-style restraints |
| Typical payloads | Wafers, glass, PCBs, foils, flat packaging | Flat, smooth, non-porous objects work best |

#### Gripper Layouts

- **Levitating transport table**: a flexural plate lifts the workpiece, and traveling flexural waves or tilt move it.
- **Non-contact pick-up gripper**: a vibrating face above the workpiece lifts it by net pressure reduction and edge effects, with lateral restraint from a rim or fixture pins. [Inference: pick-up mechanisms combine squeeze-film and Bernoulli-like effects, and the dominant one depends on gap and geometry.]
- **Contactless pallets for clean handling**: no particulate generation from contact.

---

### Acoustic Transport and Conveying

| Method | Mechanism | Strength | Limitation |
| --- | --- | --- | --- |
| Phase-shift node translation | Change relative phase of two sources, or of array elements, so nodes slide | Smooth, no mechanical motion | Limited travel range per array |
| Mechanical movement of transducer and reflector | Move the entire levitator on a gantry or robot | Large range | Moving mass, vibration |
| Frequency sweep | Shifting frequency moves nodes slightly in a fixed cavity | Fine adjustment | Very small range [Inference] |
| Traveling flexural wave in a plate | A wave running along the plate drags the levitated object | Flat transport lines | Needs long plate with absorbing end |
| Array trap trajectories | Moving a holographic trap | Arbitrary 3D paths | Throughput limited by trap strength and solver rate |

---

### Method Comparison

| Method | Object size | Payload | Precision | Typical strength | Typical limitation |
| --- | --- | --- | --- | --- | --- |
| Single-axis standing wave | Up to about $\lambda/2$ | Milligram scale | Node-limited (sub-mm) | Strong, simple, high SPL | Few positions, low lateral stiffness |
| Phased array | Up to about $\lambda/2$ to $\lambda$ | Milligram scale | Sub-mm with vision | Arbitrary trap placement | Complex electronics, lower trap strength than resonant cavity |
| Near-field squeeze film | Larger than $\lambda$ | Up to many grams or more on large plates | Gap-limited | Handles large flat objects | Weak lateral hold, needs flatness |
| Liquid-medium acoustophoresis | Micrometer scale | Pico- to nano-gram | Micrometer | Cells, particles in microfluidics | Operates in liquid, small scale |

---

### Transducers and Drive Electronics

#### Transducer Types

| Type | Description | Typical use |
| --- | --- | --- |
| Bolt-clamped Langevin transducer with horn | Piezo ring stack clamped between metal masses, amplitude boosted by a horn | Single-axis levitators, NFAL plates |
| Small piezo disc transducers (about 10 mm, 40 kHz) | Low-cost ultrasonic ranging type | Arrays, small levitators |
| Piezo disc bonded to a plate | Excites a flexural mode | NFAL tables and grippers |

#### Driving

- Piezo transducers are capacitive near resonance, so drive stages commonly use a resonant circuit (series or parallel inductor) or a transformer to match impedance and recover reactive energy.
- A square-wave drive from an H-bridge is efficient and common. The transducer's narrow bandwidth filters the harmonics. [Inference: verify harmonic content and EMI in the final design.]
- A **phase-locked loop (PLL)** tracking the current–voltage phase keeps the transducer at resonance as temperature changes.
- Array drivers need synchronized outputs with per-channel phase control, typically from an FPGA or a microcontroller with high-resolution timers, plus per-channel gate drivers.
- Limit drive voltage and current to the transducer's rating, and add temperature monitoring. Overdriving can depole or crack piezo ceramics.

---

### Sensing, Control, and the Handling Cycle

```mermaid
flowchart LR
    A["Approach: bring levitator or array near the part"] --> B["Capture: raise drive amplitude or shift trap onto part"]
    B --> C["Verify: camera and impedance feedback confirm stable levitation"]
    C --> D["Transport: move trap or levitator along planned path"]
    D --> E["Settle: reduce motion near target"]
    E --> F["Release: ramp amplitude down or shift trap to place"]
    F --> G["Confirm placement by vision"]
```

**Key Points**

- **Open-loop traps are inherently stable** in a well-designed field, because the object sits in a potential minimum. Feedback is still needed to detect loss, drift, and collisions.
- **Vision tracking** (one or more cameras, with strong lighting that does not disturb the object) gives position and detects escape.
- **Electrical sensing**: transducer drive current, impedance, or phase indicates resonance shift and the presence of a load. [Inference: sensitivity depends on how strongly the load couples to the cavity.]
- **Release control**: ramping amplitude down slowly avoids ejecting the object. Placement onto a surface should account for the squeeze film that persists briefly near a surface.
- **Safety interlocks**: drive-off on enclosure open, over-temperature on transducers, and watchdog timers.

---

### Worked Examples

**Example A: Minimum pressure to levitate a water droplet at 40 kHz**

Assumed properties: $\rho_0=1.204\,\text{kg/m}^3$, $c_0=343\,\text{m/s}$, $\rho_p=1000\,\text{kg/m}^3$, $c_p=1480\,\text{m/s}$, $g=9.81\,\text{m/s}^2$.

- Wavenumber: $k=2\pi f/c_0\approx 732.7\,\text{rad/m}$
- Contrast terms: $f_1\approx 0.99994$, $f_2\approx 0.9982$, so $\Phi\approx 0.832$
- Required energy density: $E_{ac}\ge (\rho_p-\rho_0)g/(3\Phi k)\approx 5.35\,\text{J/m}^3$
- Required peak pressure: $P_0=\sqrt{4\rho_0c_0^2E_{ac}}\approx 1742\,\text{Pa}$
- Equivalent SPL (rms): about $155.8\,\text{dB}$

This is the theoretical threshold at the point of maximum axial force. Practical levitators run well above it for stability and transport margin. [Inference: for a 1 mm droplet at 40 kHz the size ratio $a/\lambda\approx 0.06$ for radius, so the small-particle model is reasonable. Larger droplets will deviate.]

**Example B: Standing-wave cavity geometry**

At 40 kHz and $c_0=343\,\text{m/s}$, $\lambda=8.575\,\text{mm}$, so the node spacing is about 4.29 mm. A four-node cavity has $L=4\lambda/2=17.15\,\text{mm}$. If the air warms by 10 K, $c_0$ rises by about 6 m/s, so the resonance for the fixed gap shifts by about 700 Hz. A fixed-frequency drive would fall off resonance, which is why resonance tracking matters.

**Example C: Near-field squeeze number and ideal levitation force**

A disc of radius $R=25\,\text{mm}$ vibrates at 20 kHz, with mean gap $h_0=100\,\mu\text{m}$, air viscosity $\mu=1.81\times10^{-5}\,\text{Pa·s}$, and $p_0=101{,}325\,\text{Pa}$.

- Squeeze number: $\sigma\approx16.8$
- With $\varepsilon=0.3$ (30 µm amplitude over a 100 µm gap), the idealized pressure ratio is $1/\sqrt{1-0.09}\approx1.048$, so $\Delta p\approx 4893\,\text{Pa}$
- Disc area: $A=\pi R^2\approx 1.96\times10^{-3}\,\text{m}^2$, giving an ideal force of about $9.6\,\text{N}$, equivalent to about 0.98 kg

[Inference: this is an upper bound. At $\sigma\approx17$ the infinite-squeeze limit is not fully reached, and real plate mode shapes have lower average amplitude than the peak, so real payloads are a fraction of this value.]

**Code: Design calculator**

```python
import math

P_REF = 20e-6  # Pa

def wavelength(c0, f):
    return c0 / f

def contrast_factor(rho_p, c_p, rho0, c0):
    f1 = 1 - (rho0 * c0**2) / (rho_p * c_p**2)
    f2 = 2 * (rho_p - rho0) / (2 * rho_p + rho0)
    return f1 / 3 + f2 / 2

def min_levitation_pressure(rho_p, c_p, rho0, c0, f, g=9.81):
    """Peak pressure and energy density at the levitation threshold (small sphere)."""
    k = 2 * math.pi * f / c0
    phi = contrast_factor(rho_p, c_p, rho0, c0)
    e_ac = (rho_p - rho0) * g / (3 * phi * k)
    p0 = math.sqrt(4 * rho0 * c0**2 * e_ac)
    return phi, e_ac, p0

def spl_rms(p_peak):
    return 20 * math.log10((p_peak / math.sqrt(2)) / P_REF)

def squeeze_number(mu, f, R, p0, h0):
    return 12 * mu * (2 * math.pi * f) * R**2 / (p0 * h0**2)

def ideal_squeeze_pressure(eps, p0):
    """Infinite-squeeze-number upper bound on mean over-pressure."""
    return p0 * (1 / math.sqrt(1 - eps**2) - 1)

c0, rho0, f = 343.0, 1.204, 40e3
lam = wavelength(c0, f)
drift = f * 0.6 / c0
print(f"lambda={lam*1e3:.3f} mm, node spacing={lam/2*1e3:.2f} mm, "
      f"4-node gap={4*lam/2*1e3:.2f} mm")
print(f"Resonance drift: {drift:.1f} Hz per K")

phi, e_ac, p0_min = min_levitation_pressure(1000, 1480, rho0, c0, f)
print(f"Water droplet: Phi={phi:.3f}, E_ac_min={e_ac:.2f} J/m^3, "
      f"P0_min={p0_min:.0f} Pa peak, SPL_rms={spl_rms(p0_min):.1f} dB")

sigma = squeeze_number(1.81e-5, 20e3, 25e-3, 101325, 100e-6)
dp = ideal_squeeze_pressure(0.3, 101325)
force = dp * math.pi * (25e-3) ** 2
print(f"Near-field: squeeze number={sigma:.1f}, ideal dp={dp:.0f} Pa, "
      f"ideal force={force:.2f} N (~{force/9.81:.2f} kg)")
```

**Output**

```text
lambda=8.575 mm, node spacing=4.29 mm, 4-node gap=17.15 mm
Resonance drift: 70.0 Hz per K
Water droplet: Phi=0.832, E_ac_min=5.35 J/m^3, P0_min=1742 Pa peak, SPL_rms=155.8 dB
Near-field: squeeze number=16.8, ideal dp=4893 Pa, ideal force=9.61 N (~0.98 kg)
```

**Code: Phased-array twin-trap phases (illustrative pseudocode)**

```python
import numpy as np

def twin_trap_phases(positions, focus, k):
    """
    positions: (N, 3) transducer centers in meters
    focus: (3,) desired trap center
    k: wavenumber (rad/m)
    Returns phases (rad) giving a pressure null at the focus
    (focusing phases, plus pi on one half of the array).
    Behavior depends on array geometry and transducer directivity; verify by simulation.
    """
    d = np.linalg.norm(positions - focus, axis=1)
    phases = -k * d
    upper = positions[:, 1] > np.median(positions[:, 1])  # split array into halves
    phases = phases + np.pi * upper
    return np.mod(phases, 2 * np.pi)

def field_at(point, positions, phases, k, p_ref=1.0, d_ref=1.0, a_t=5e-3):
    """Sum piston-model contributions (normals assumed along +z)."""
    r = point - positions
    d = np.linalg.norm(r, axis=1)
    cos_t = np.clip(r[:, 2] / d, -1, 1)
    sin_t = np.sqrt(1 - cos_t**2)
    x = k * a_t * sin_t
    D = np.where(x < 1e-9, 1.0, 2 * np.vectorize(_j1)(x) / np.where(x == 0, 1, x))
    return np.sum(p_ref * d_ref / d * D * np.exp(1j * (k * d + phases)))

def _j1(x):
    from scipy.special import j1
    return j1(x)
```

---

### Integration Patterns for End-Effectors and Tooling

| Task | Method | Rationale |
| --- | --- | --- |
| Contact-free handling of small electronic parts or beads | Phased-array trap on a robot flange | Arbitrary trap placement, no contact |
| Containerless processing of droplets and powders | Single-axis levitator in an enclosure | Strong, stable trap, sample accessible to lasers and X-rays |
| Handling of wafers, glass, thin films | Near-field squeeze-film pad | Large flat object, no particles shed |
| Non-contact transport of flat parts on a line | Traveling-wave plate or NFAL table | Continuous contactless conveying |
| Handling of items that cannot touch surfaces (powder drops, wet samples) | Standing-wave or array trap | Avoids sticking and contamination |
| Pick-and-place near sensitive surfaces | Array trap with release near substrate | Gentle placement |

**Design patterns**

- **Hybrid handling**: use mechanical or vacuum handling for coarse motion and acoustic traps for the final contact-free approach and placement.
- **Enclosed workspace**: house the high-SPL region in a sound-absorbing enclosure to protect operators.
- **Tune to the workpiece**: choose frequency so the object is below about $\lambda/2$ in size for traps, or flat and smooth for near-field levitation.
- **Resonance tracking**: always include PLL or frequency adjustment for resonant devices.
- **Monitor the load**: use transducer electrical signature plus vision for loss detection.

---

### Reliability, Safety, and Standards

**Key Points**

- **Hearing and exposure**: levitators operate at about 150 dB SPL or higher near the node region. Although 40 kHz is above the audible range, airborne ultrasound exposure guidelines exist and nonlinear effects can generate audible subharmonics. Enclose the workspace, shield or absorb leakage, and measure SPL at operator positions. [Unverified: airborne ultrasound exposure limits (for example from ACGIH and national regulators) are given as one-third-octave band levels that depend on frequency. Confirm the current values for your region before setting up an installation.]
- **Skin and tissue heating**: intense ultrasound can heat tissue. Keep body parts out of focus regions.
- **Thermal management**: transducers and drivers heat during continuous operation, so monitor temperature and limit duty cycle.
- **Electrical safety**: piezo drivers can use tens to hundreds of volts and resonant circuits can ring above the supply voltage. Insulate and fuse accordingly.
- **Machine and robot safety**: when an acoustic end-effector is mounted on an industrial robot, the applicable robot safety standard (ISO 10218) and cell risk assessment apply. [Unverified: confirm the current edition.]
- **Sample compatibility**: hazardous or biological samples need containment appropriate to the material.

**Failure Modes**

| Failure mode | Cause | Mitigation |
| --- | --- | --- |
| Object drops | Resonance drift, amplitude loss, air draft | PLL tracking, amplitude margin, still-air enclosure |
| Object ejected laterally | Weak radial trap, streaming, vibration | Concave reflector, array traps, reduced airflow, damping |
| Droplet distortion or breakup | Excess amplitude, streaming | Limit drive level, adjust position within trap |
| Evaporation or heating of sample | Acoustic heating, streaming | Lower drive, temperature control, humidity control |
| Transducer degradation | Overheating, overdrive, humidity | Current and temperature limits, sealed or coated transducers |
| Loss of near-field levitation | Warped plate, contamination, off-resonance | Flatness inspection, cleaning, resonance tracking |
| Contact with plate in squeeze-film gripper | Insufficient amplitude, overload, tilt | Amplitude monitoring, load limits, edge guides |
| Array trap collapse | Phase quantization error, thermal drift, clock jitter | Finer phase steps, recalibration, synchronized clocking |

**Characterization checklist**: measure pressure field with a calibrated microphone or hydrophone (scan the node region), identify the resonance and temperature drift, measure threshold drive level for each object type, test lateral stability under disturbance and acceleration, measure maximum transport acceleration, verify SPL at operator positions, and run endurance tests with thermal logging.

---

### Research Frontiers

- **Holographic acoustic tweezers** for multi-object, 3D dynamic manipulation, with real-time hologram solvers.
- **Acoustic tractor beams** and bottle traps for pulling objects toward the source.
- **Acoustic-robot hybrids**: array end-effectors that hold objects during robot motion, with trap stiffness optimized for acceleration.
- **Higher-frequency and miniaturized arrays** for smaller objects. [Inference: air absorption rises with frequency, limiting working distance.]
- **Metamaterial and 3D-printed acoustic lenses and holograms** that shape the field passively, reducing driver complexity.
- **Contactless assembly** of micro-components using acoustic traps with vision feedback.
- **In-liquid acoustic manipulation**: bulk-acoustic and surface-acoustic-wave tweezers for cells and particles in microfluidics.
- **Combined acoustic and magnetic or optical manipulation** for scale-bridging handling.
- **Learning-based control** of trap trajectories under disturbance. [Speculation: how much benefit this brings over model-based control is still unclear.]

**Representative literature (names for orientation only)**: Gor'kov (radiation force potential, 1962), Ueha and co-workers (near-field levitation transport, around 2000), Foresti et al. (contactless transport in air, 2013), Ochiai et al. (3D mid-air manipulation with phased arrays, 2014), Marzo et al. (holographic acoustic elements, 2015, and the multi-emitter single-axis levitator, 2017). [Unverified: confirm bibliographic details before citing.]

---

### Conclusion

Acoustic levitation handling replaces mechanical contact with a shaped sound field. For small objects (up to about half a wavelength), a standing-wave or phased-array trap holds them at pressure nodes. The key relations are the Gor'kov potential, the contrast factor $\Phi\approx5/6$ for dense objects in air, and the size-independent levitation threshold $E_{ac}\ge(\rho_p-\rho_0)g/(3\Phi k)$. For large flat objects, near-field squeeze-film levitation works on a different principle and is governed by the squeeze number and amplitude-to-gap ratio. Practical systems need resonance tracking, adequate SPL margin, vision or electrical feedback, and an enclosure that protects people from high-level ultrasound. Choose the method from the workpiece (size, shape, density, flatness), the required motion, and the environment, and validate on the real part.

---

### Related Topics

- Acoustic radiation force theory and the Gor'kov potential
- Ultrasonic transducer design (Langevin, piezo disc, flexural plate)
- Holographic phase-array synthesis algorithms
- Squeeze-film and aerostatic air-bearing grippers
- Bernoulli and vortex non-contact grippers
- Vacuum and electroadhesive wafer handling
- Surface acoustic wave and bulk acoustic wave microfluidic manipulation
- Magnetic and optical micro-manipulation
- Piezoelectric drive electronics and resonance tracking
- Cleanroom and contamination-free material handling
- Airborne ultrasound exposure and acoustic enclosure design

**Next Steps**

1. Reproduce the three worked examples with your own object and medium properties, and compare against a measured pressure field.
2. Build or buy a small single-axis levitator, map its pressure field with a calibrated microphone, and find the levitation threshold for your objects.
3. Add resonance tracking and vision feedback, then measure transport acceleration limits.
4. Evaluate exposure, thermal, and enclosure requirements for your installation before operating at full power.