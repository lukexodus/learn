## Acoustic Levitation Grippers

### Overview

**Acoustic levitation grippers** hold or transport objects without contact by using the **acoustic radiation force** of high-intensity airborne ultrasound. The force is a time-averaged, nonlinear effect of a sound field on an object. It can trap small objects in pressure nodes, or float larger flat objects on a thin squeeze film of air.

Compared with other noncontact methods, acoustic levitation can hold objects without a continuous high-volume air jet, is independent of the object's electrical and magnetic properties, and can be reconfigured electronically. The costs are small payloads, very high sound pressure levels, and sensitivity to temperature and geometry.

**Key Points**

- Standing-wave levitation traps small objects near pressure nodes spaced half a wavelength apart (about 4.3 mm at 40 kHz in air at 20 °C).
- Near-field levitation floats larger flat objects a few tens to hundreds of micrometers below a vibrating plate.
- Phased arrays of transducers can shape the field to trap, move, and rotate objects (acoustic tweezers).
- Trap strength scales with the square of acoustic pressure amplitude, and levitating dense objects needs roughly 155–165 dB SPL.
- Lateral stiffness is low, so disturbances and acceleration limits dominate real handling performance.

### Acoustic Radiation Force Fundamentals

An object in a sound field experiences a steady force from the momentum flux of the wave. For a small compressible sphere (radius $a \ll \lambda$), the force derives from the **Gor'kov potential**:

$$U = V\left[\frac{f_1}{2}\frac{\langle p^2\rangle}{\rho_0 c_0^2} - \frac{3 f_2}{4}\rho_0\langle v^2\rangle\right], \qquad \mathbf{F} = -\nabla U$$

with $V = \tfrac{4}{3}\pi a^3$, and the monopole and dipole coefficients:

$$f_1 = 1 - \frac{\beta_p}{\beta_0}, \qquad f_2 = \frac{2(\rho_p - \rho_0)}{2\rho_p + \rho_0}$$

Here $p$ is acoustic pressure, $v$ is particle velocity, $\rho_0$ and $c_0$ are air density and sound speed, $\rho_p$ is object density, and $\beta$ is compressibility. The **acoustic contrast factor** combines them:

$$\Phi = \frac{f_1}{3} + \frac{f_2}{2}$$

For a particle much denser and stiffer than air, $\Phi \approx 0.83$ and the particle is driven toward pressure nodes.

**Single-axis standing wave.** In a plane standing wave with pressure amplitude $p_0$ and wavenumber $k = 2\pi f/c_0$, the axial force on a small sphere is:

$$F_z = -F_0 \sin(2kz), \qquad F_0 = \frac{\pi\,\Phi\,k\,a^3\,p_0^2}{\rho_0 c_0^2}$$

Near a node the object behaves like a spring with axial stiffness:

$$K_z = 2kF_0$$

The object sits slightly below the node (for gravity pointing down), at a displacement:

$$\Delta z = \frac{1}{2k}\arcsin\!\left(\frac{mg}{F_0}\right)$$

Levitation is stable only when $mg < F_0$. Both $F_0$ and the weight scale as $a^3$ for a small sphere, so the minimum pressure amplitude is size-independent in that limit:

$$p_{0,min}^2 = \frac{4\,\rho_p\, g\,\rho_0 c_0^2}{3\,\Phi\,k}$$

This small-sphere result only holds while $ka$ is small. [Inference] For spheres larger than roughly a quarter wavelength, and for non-spherical objects, the formula is no longer reliable and the real trap must be measured or simulated.

### Levitation Modes Used in Grippers

| Mode | Mechanism | Typical Payload [Inference] | Notes |
| --- | --- | --- | --- |
| Single-axis standing wave | Emitter and opposed reflector (or opposed emitters) form pressure nodes | Small beads, droplets, small parts up to roughly a half wavelength in size | Simple and robust; very low lateral stiffness |
| Near-field acoustic levitation (NFAL) | Vibrating plate squeezes a thin air film, producing a net overpressure | Flat plates, wafers, glass, up to hundreds of grams or more | Needs flat, smooth object and micrometer-scale gaps |
| Phased-array acoustic tweezers | Many transducers with controlled phases shape traps | Small, light objects, typically milligram class | Programmable traps; objects can be moved and rotated |
| Traveling-wave transport | Flexural traveling wave in a plate plus squeeze film | Flat parts | Moves objects along a surface with no contact |

(svg_diagram) The figure below shows a single-axis standing-wave levitator with pressure nodes spaced half a wavelength apart.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img" aria-label="Standing-wave acoustic levitator (svg_diagram)">

<title>Standing-Wave Acoustic Levitator (svg_diagram)</title>

<rect x="0" y="0" width="640" height="380" fill="`#ffffff`" />

<text x="320" y="24" font-family="sans-serif" font-size="15" font-weight="bold" text-anchor="middle" fill="`#222222`">Standing-Wave Acoustic Levitator (svg_diagram)</text>



<rect x="240" y="55" width="160" height="40" fill="`#9aa5b1`" stroke="`#333333`" stroke-width="2" />

<text x="320" y="80" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#222222`">Emitter (piezo, ~40 kHz)</text>



<rect x="240" y="295" width="160" height="35" fill="`#9aa5b1`" stroke="`#333333`" stroke-width="2" />

<text x="320" y="318" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#222222`">Reflector</text>



<line x1="240" y1="120" x2="400" y2="120" stroke="`#777777`" stroke-width="1" stroke-dasharray="4 4" />

<line x1="240" y1="170" x2="400" y2="170" stroke="`#777777`" stroke-width="1" stroke-dasharray="4 4" />

<line x1="240" y1="220" x2="400" y2="220" stroke="`#777777`" stroke-width="1" stroke-dasharray="4 4" />

<line x1="240" y1="270" x2="400" y2="270" stroke="`#777777`" stroke-width="1" stroke-dasharray="4 4" />

<text x="408" y="124" font-family="sans-serif" font-size="11" fill="`#555555`">node</text>

<text x="408" y="174" font-family="sans-serif" font-size="11" fill="`#555555`">node</text>



<circle cx="320" cy="177" r="9" fill="`#e0a458`" stroke="`#333333`" stroke-width="2" />

<text x="250" y="150" font-family="sans-serif" font-size="12" fill="`#222222`">levitated object</text>



<line x1="350" y1="192" x2="350" y2="162" stroke="`#1e6b3a`" stroke-width="3" marker-end="url(#arrAc1g)" />

<text x="358" y="156" font-family="sans-serif" font-size="11" fill="`#1e6b3a`">radiation force</text>



<line x1="520" y1="95" x2="520" y2="295" stroke="`#aaaaaa`" stroke-width="1" stroke-dasharray="3 3" />

<polyline fill="none" stroke="`#c0392b`" stroke-width="2" points="560,95 548.3,107.5 520,120 491.7,132.5 480,145 491.7,157.5 520,170 548.3,182.5 560,195 548.3,207.5 520,220 491.7,232.5 480,245 491.7,257.5 520,270 548.3,282.5 560,295" />

<text x="520" y="340" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#c0392b`">Pressure profile p(z)</text>



<line x1="205" y1="95" x2="205" y2="295" stroke="`#333333`" stroke-width="1.5" marker-start="url(#arrAc1)" marker-end="url(#arrAc1)" />

<text x="195" y="200" font-family="sans-serif" font-size="12" text-anchor="end" fill="`#222222`">L = nλ/2</text>

<text x="320" y="360" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#222222`">Node spacing = λ/2</text>

</svg>

### Standing-Wave Grippers

**Resonant geometry.** The emitter-to-reflector distance is tuned near $L = n\lambda/2$ so that the cavity resonates and builds a strong standing wave. End corrections and the transducer's own mechanical resonance mean the exact tuned distance is found experimentally. Spacing between adjacent nodes is $\lambda/2$.

**Temperature sensitivity.** The speed of sound varies with air temperature:

$$c \approx 331.3\sqrt{1 + \frac{T}{273.15}}\ \text{m/s}\quad (T\ \text{in °C})$$

| Temperature (°C) | Speed of Sound (m/s) | Wavelength at 40 kHz (mm) | Node Spacing (mm) |
| --- | --- | --- | --- |
| 10 | 337.3 | 8.433 | 4.216 |
| 20 | 343.2 | 8.580 | 4.290 |
| 30 | 349.0 | 8.725 | 4.363 |
| 40 | 354.7 | 8.868 | 4.434 |

A 20 K rise shifts node spacing by about 3.4%. A fixed-geometry levitator therefore drifts off resonance as the transducer and air heat, which is why practical systems use frequency tracking or adjustable spacing.

**Required pressure.** Using the small-sphere model at 40 kHz and 20 °C:

| Object | Contrast Factor $\Phi$ | Peak Pressure $p_0$ (Pa) | SPL (dB re 20 µPa rms) |
| --- | --- | --- | --- |
| Water droplet | 0.832 | 1744 | 155.8 |
| Steel bead | 0.833 | 4869 | 164.7 |

Denser objects need more pressure, in proportion to $\sqrt{\rho_p}$. SPL here is computed from the peak amplitude using the rms value $p_0/\sqrt{2}$.

**Lateral confinement.** Axial trapping comes from the standing-wave axial gradient. Lateral confinement comes from the transverse variation of the field, produced by the beam profile and concave reflector or emitter geometry. [Inference] Lateral stiffness is typically weaker than axial stiffness, which makes lateral drift and sway the main handling limitation.

**Object limits.** [Inference] Practical single-axis levitators carry objects from micrometer scale up to a few millimeters, with milligram-class masses. Larger or heavier objects need more acoustic power or different geometry, and are generally better served by near-field levitation.

### Near-Field Acoustic Levitation (NFAL) Grippers

In NFAL, a plate vibrates flexurally (typically in the tens of kHz range) beneath a flat object. Because the gap $h_0$ is much smaller than the wavelength, the air film behaves as a squeeze film. The film cannot escape the gap fast enough during each compression, so the time-averaged pressure in the gap exceeds ambient and lifts the object.

(svg_diagram) The figure below shows the cross-section of a near-field levitation gripper.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img" aria-label="Near-field acoustic levitation gripper (svg_diagram)">

<title>Near-Field Acoustic Levitation Gripper (svg_diagram)</title>

<rect x="0" y="0" width="640" height="300" fill="`#ffffff`" />

<text x="320" y="22" font-family="sans-serif" font-size="15" font-weight="bold" text-anchor="middle" fill="`#222222`">Near-Field Acoustic Levitation Gripper (svg_diagram)</text>



<rect x="140" y="50" width="360" height="30" fill="`#9aa5b1`" stroke="`#333333`" stroke-width="2" />

<text x="320" y="70" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#222222`">Vibrating plate (flexural, ~20 kHz)</text>

<line x1="165" y1="54" x2="165" y2="76" stroke="`#c0392b`" stroke-width="2.5" marker-start="url(#arrAc2)" marker-end="url(#arrAc2)" />

<text x="175" y="96" font-family="sans-serif" font-size="11" fill="`#c0392b`">amplitude ξ</text>



<rect x="170" y="125" width="300" height="16" fill="`#6c7a89`" stroke="`#333333`" stroke-width="2" />

<text x="320" y="160" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#222222`">Levitated flat object</text>



<line x1="480" y1="80" x2="480" y2="125" stroke="`#333333`" stroke-width="1.2" />

<text x="488" y="106" font-family="sans-serif" font-size="12" fill="`#222222`">gap h0</text>



<line x1="315" y1="102" x2="210" y2="102" stroke="`#c0392b`" stroke-width="2" marker-end="url(#arrAc2)" />

<line x1="325" y1="102" x2="430" y2="102" stroke="`#c0392b`" stroke-width="2" marker-end="url(#arrAc2)" />

<text x="320" y="118" font-family="sans-serif" font-size="11" text-anchor="middle" fill="`#c0392b`">squeeze film: mean p &gt; p_atm</text>



<line x1="250" y1="122" x2="250" y2="90" stroke="`#1e6b3a`" stroke-width="3" marker-end="url(#arrAc3)" />

<line x1="320" y1="170" x2="320" y2="225" stroke="`#1e6b3a`" stroke-width="3" marker-end="url(#arrAc3)" />

<text x="332" y="205" font-family="sans-serif" font-size="12" fill="`#1e6b3a`">weight m·g</text>

<text x="258" y="88" font-family="sans-serif" font-size="11" fill="`#1e6b3a`">lift</text>

</svg>

**Squeeze number.** The dimensionless **squeeze number** characterizes how trapped the gas is:

$$\sigma = \frac{12\,\mu\,\omega\,R^2}{p_a\,h_0^2}$$

with $\mu$ the air viscosity, $\omega$ the angular vibration frequency, $R$ the object radius, $p_a$ ambient pressure, and $h_0$ the mean gap. Large $\sigma$ means the gas cannot leak out during a cycle, so the film acts as a gas spring.

**Idealized estimate.** If the gas is isothermal and trapped uniformly ($\sigma \to \infty$), with plate vibration amplitude $\xi$ and gap ratio $\varepsilon = \xi/h_0 < 1$, the mean gap pressure is:

$$\frac{\bar p}{p_a} = \frac{1}{\sqrt{1-\varepsilon^2}}\quad\Rightarrow\quad \Delta \bar p \approx \frac{p_a\varepsilon^2}{2}\ \ (\varepsilon \ll 1)$$

Lift is $\Delta \bar p\,\pi R^2$, and the object floats at the gap where lift equals weight. This is an **idealized upper bound** [Inference]. Edge leakage at finite $\sigma$, non-uniform vibration shape, and surface flatness reduce the real force, so real gaps are smaller than the estimate for a given load.

For a 50 mm diameter object ($R = 25$ mm), $\xi = 5\ \mu$m, and 20 kHz vibration, the model gives:

| Object Mass | Pressure Rise (Pa) | $\varepsilon$ | Gap $h_0$ (µm) | Squeeze Number $\sigma$ |
| --- | --- | --- | --- | --- |
| 10 g | 49.9 | 0.031 | 159.3 | 7 |
| 50 g | 249.7 | 0.070 | 71.3 | 33 |
| 200 g | 998.9 | 0.139 | 35.9 | 131 |
| 1000 g | 4994.5 | 0.303 | 16.5 | 618 |

Heavier loads require smaller gaps. At the lowest mass the squeeze number is small, so the infinite-$\sigma$ assumption is weak and the real behavior differs from the table. At micrometer gaps, object flatness and surface roughness must be well below the gap, and the vibration amplitude must stay smaller than the gap ($\varepsilon < 1$) to avoid contact.

### Phased-Array Acoustic Tweezers

An array of ultrasonic transducers (commonly around 40 kHz) with individually controlled phases can synthesize focal points, twin traps, vortex traps, and bottle traps. Phases are chosen by optimization, for example by minimizing the Gor'kov potential at the desired trap location, and updating phases moves the trap. Published open-source designs such as TinyLev and research acoustic-tweezers systems use this approach.

Capabilities in published systems include:

- Moving a trapped object by sweeping phases, without moving any hardware.
- Holding multiple objects at once with several traps.
- Rotating non-spherical objects through the trap geometry.
- Reconfiguring the trap in software for different object sizes.

[Inference] Arrays generally handle lighter objects than single high-power resonant levitators, because each transducer contributes limited amplitude and the field is spread over multiple traps.

### Transducers and Drive Electronics

- **Langevin (bolt-clamped) transducers.** A piezoelectric stack with a horn, typically operating at roughly 20–40 kHz, delivers high vibration amplitude and is the usual source for large standing-wave levitators and NFAL plates.
- **Small piezo transmitters.** Compact 40 kHz piezoelectric elements are used in arrays and small single-axis levitators.
- **Resonance tracking.** Because resonance shifts with temperature and load, drive electronics typically use a phase-locked loop or frequency sweep to stay at resonance.
- **Amplifier.** A resonant half- or full-bridge driver, sometimes with a matching inductor, supplies the required voltage. Output amplitude sets $p_0$, and trap strength follows $p_0^2$.
- **Thermal management.** Piezo and mechanical losses heat the transducer, shifting resonance and reducing output. Duty-cycle limits and cooling may be needed.

### Holding Force Dependencies

**Pressure amplitude.** Force scales with $p_0^2$. Doubling amplitude quadruples trap force.

**Frequency and wavelength.** Higher frequency raises $k$, which increases force for a given pressure and size, but shrinks node spacing and the maximum object size. Lower frequency suits larger objects.

**Object size ($ka$).** Force scales with $a^3$ in the small-sphere limit, and the model breaks down as $ka$ approaches order one.

**Density and compressibility.** The contrast factor $\Phi$ determines force direction and strength. Dense, stiff objects are trapped at pressure nodes, while very low-density objects can behave differently.

**Resonance and alignment.** Detuning the cavity or misaligning the reflector reduces amplitude and shifts node positions.

**Temperature and humidity.** Both change the speed of sound and the resonance condition.

**Object shape and orientation.** Non-spherical objects experience torques and can rotate or tilt in the trap.

**Gap (NFAL).** Lift rises steeply as the gap shrinks relative to the vibration amplitude.

**Acoustic streaming.** At high intensity, nonlinear streaming flows develop and exert drag on the object, which can add disturbance, spin, or heating.

**Disturbances.** Air drafts, vibration, and object acceleration perturb the trap, and the trap has limited stiffness.

### Worked Example: Trap Strength and Sag

**Example**

The script below estimates the required pressure and the trap parameters for a 0.5 mm water droplet at 40 kHz, and an idealized NFAL gap for several loads.

```python
import math

RHO0, G, PA = 1.204, 9.80665, 101325.0
MU_AIR = 1.81e-5

def speed_of_sound(t_c):
    return 331.3 * math.sqrt(1 + t_c / 273.15)

def contrast_factor(rho_p, beta_ratio):
    # Phi = f1/3 + f2/2 ; beta_ratio = beta_particle / beta_air
    return (1 - beta_ratio) / 3 + (rho_p - RHO0) / (2 * rho_p + RHO0)

def pressure_to_levitate(rho_p, f, c, phi):
    k = 2 * math.pi * f / c
    return math.sqrt((4 / 3) * rho_p * G * RHO0 * c**2 / (phi * k))

def spl_db(p_amp):
    return 20 * math.log10(p_amp / math.sqrt(2) / 20e-6)

f = 40e3
print("Wavelength / node spacing at 40 kHz vs temperature")
for t in (10, 20, 30, 40):
    c = speed_of_sound(t)
    lam = c / f
    print(f"  {t:2d} C  c={c:6.1f} m/s  lambda={lam*1e3:5.3f} mm  half-wave={lam*5e2:5.3f} mm")

c = speed_of_sound(20)
print("\nPressure amplitude to levitate a small sphere (standing wave, a << lambda)")
for name, rho_p, c_p in (("water droplet", 1000, 1481), ("steel bead", 7800, 5900)):
    beta_ratio = (RHO0 * c**2) / (rho_p * c_p**2)
    phi = contrast_factor(rho_p, beta_ratio)
    p0 = pressure_to_levitate(rho_p, f, c, phi)
    print(f"  {name:13s} Phi={phi:.3f}  p0={p0:6.0f} Pa  SPL={spl_db(p0):5.1f} dB")

# trap stiffness / sag for a 0.5 mm water droplet at p0 = 3000 Pa
a, p0 = 0.5e-3, 3000.0
phi = contrast_factor(1000, (RHO0 * c**2) / (1000 * 1481**2))
k = 2 * math.pi * f / c
m = 4 / 3 * math.pi * a**3 * 1000
F0 = math.pi * phi * k * a**3 * p0**2 / (RHO0 * c**2)
K = 2 * k * F0
sag = math.asin(m * G / F0) / (2 * k)
print(f"\n0.5 mm water droplet, p0=3000 Pa ({spl_db(p0):.1f} dB): ka={k*a:.2f}")
print(f"  mass={m*1e6:.3f} mg  F0={F0*1e6:.1f} uN  weight={m*G*1e6:.1f} uN")
print(f"  axial stiffness={K:.3f} N/m  sag below node={sag*1e6:.0f} um  f_osc={math.sqrt(K/m)/(2*math.pi):.0f} Hz")

print("\nNear-field levitation, idealized high-squeeze-number upper bound (R=25 mm, xi=5 um, 20 kHz)")
R, xi, fn = 25e-3, 5e-6, 20e3
A = math.pi * R**2
for mass in (0.010, 0.050, 0.200, 1.000):
    dp = mass * G / A
    ratio = 1 + dp / PA
    eps = math.sqrt(1 - 1 / ratio**2)
    h0 = xi / eps
    sigma = 12 * MU_AIR * 2 * math.pi * fn * R**2 / (PA * h0**2)
    print(f"  m={mass*1e3:6.0f} g  dp={dp:7.1f} Pa  eps={eps:5.3f}  h0={h0*1e6:6.1f} um  sigma={sigma:6.0f}")
```

**Output**



```
Wavelength / node spacing at 40 kHz vs temperature
  10 C  c= 337.3 m/s  lambda=8.433 mm  half-wave=4.216 mm
  20 C  c= 343.2 m/s  lambda=8.580 mm  half-wave=4.290 mm
  30 C  c= 349.0 m/s  lambda=8.725 mm  half-wave=4.363 mm
  40 C  c= 354.7 m/s  lambda=8.868 mm  half-wave=4.434 mm

Pressure amplitude to levitate a small sphere (standing wave, a << lambda)
  water droplet Phi=0.832  p0=  1744 Pa  SPL=155.8 dB
  steel bead    Phi=0.833  p0=  4869 Pa  SPL=164.7 dB

0.5 mm water droplet, p0=3000 Pa (160.5 dB): ka=0.37
  mass=0.524 mg  F0=15.2 uN  weight=5.1 uN
  axial stiffness=0.022 N/m  sag below node=235 um  f_osc=33 Hz

Near-field levitation, idealized high-squeeze-number upper bound (R=25 mm, xi=5 um, 20 kHz)
  m=    10 g  dp=   49.9 Pa  eps=0.031  h0= 159.3 um  sigma=     7
  m=    50 g  dp=  249.7 Pa  eps=0.070  h0=  71.3 um  sigma=    33
  m=   200 g  dp=  998.9 Pa  eps=0.139  h0=  35.9 um  sigma=   131
  m=  1000 g  dp= 4994.5 Pa  eps=0.303  h0= 16.5 um  sigma=   618
```

Interpretation of the droplet case:

- At 3000 Pa the peak force $F_0$ is about 3 times the droplet's weight, which leaves limited margin.
- The sag of about 235 µm below the node is a noticeable fraction of the 4.29 mm node spacing.
- The axial stiffness is only 0.022 N/m (about 33 Hz natural frequency), so the trap is very soft against drafts.
- The maximum vertical acceleration the trap can support is roughly $F_0/m - g \approx 19$ m/s² (about 2 g) before the object escapes, and [Inference] the lateral limit is typically lower.

These are model estimates. The small-sphere formulas, the isothermal NFAL bound, and uniform-field assumptions all neglect effects that matter in real hardware, so measure the trap on the actual device.

### Control, Placement, and Release

- **Pick.** Bring the object into the node region with the field on, or place it into a trap. For arrays, move the trap to the object.
- **Transport.** Move the object by shifting node positions (changing phases, frequency, or emitter distance), or by moving the whole levitator slowly. Respect the acceleration limit set by $F_0$ and the lateral stiffness.
- **Place and release.** Lower the object to a surface and ramp the amplitude down gradually, or shift the trap so the object settles on a pad.
- **Closed-loop feedback.** Cameras, laser sensors, or capacitive sensors track object position. [Inference] Transducer impedance or phase can also act as an indirect signal for the object's presence.
- **Resonance control.** A phase-locked loop or frequency sweep compensates for thermal drift.

```mermaid
flowchart TD
    A["Define object: size, mass, shape, material"] --> B{"Flat plate or wafer, larger than a few mm?"}
    B -- "Yes" --> C["Near-field acoustic levitation plate"]
    B -- "No, small compact object" --> D{"Need to move or rotate the object?"}
    D -- "Yes, programmable" --> E["Phased-array acoustic tweezers"]
    D -- "No, hold at fixed spot" --> F["Single-axis standing-wave levitator"]
    C --> G["Check flatness, gap, vibration amplitude"]
    E --> H["Check payload mass and acceleration limits"]
    F --> I["Tune L = n lambda / 2 and track resonance"]
    G --> J["Add lateral guides and power-loss protection"]
    H --> J
    I --> J
    J --> K["Measure trap strength and drift on real hardware"]
```

### Typical Applications

- Containerless handling of droplets and small samples in laboratory automation.
- Contact-free handling of small electronic components and microassembly parts.
- Clean handling of wafers, thin glass, and flat substrates by near-field levitation.
- Noncontact transport of flat parts on traveling-wave plates.
- Research and demonstration of programmable object manipulation with acoustic tweezers.

### Limitations and Failure Modes

- **Small payload.** Standing-wave and array systems carry mainly small, light objects. NFAL carries larger flat objects but requires tight geometry.
- **Power loss drops the object.** There is no passive holding force. Provide a catch surface or soft landing.
- **High sound pressure.** Levitation requires roughly 155–165 dB SPL near the object. Airborne ultrasound at these levels can be hazardous or uncomfortable, so use enclosures or shielding and follow applicable exposure guidelines.
- **Resonance drift.** Temperature, humidity, and transducer heating detune the cavity.
- **Low lateral stiffness.** Drafts, vibration, and acceleration displace the object.
- **Object-dependent behavior.** Shape, density, and surface properties change trap strength and stability, so each part type needs validation.
- **Acoustic streaming and heating.** At high amplitude, streaming and heating can affect sensitive objects such as droplets.
- **Safety factors.** [Inference] Use generous margins on payload and acceleration, and test for loss-of-power behavior.

### Selection Checklist

1. Define object mass, size relative to wavelength, shape, and material.
2. Choose the mode: standing wave, near-field plate, or phased array.
3. Estimate the required pressure amplitude and SPL, and confirm the transducer can supply it.
4. Check that object size is within the model's validity ($ka$ and flatness), or plan to measure.
5. Design the resonance geometry and add frequency tracking or adjustable spacing.
6. Plan lateral guidance, enclosure, and catch features.
7. Estimate allowable acceleration from trap force and stiffness.
8. Evaluate sound exposure and shielding.
9. Add sensing for object presence and position.
10. Validate trap strength, drift, and release behavior on the actual hardware.

### Common Pitfalls

- Applying the small-sphere force formula to objects that are a significant fraction of a wavelength.
- Ignoring temperature drift of the resonance condition.
- Expecting high lateral stiffness from a single-axis trap.
- Using the idealized NFAL bound without accounting for edge leakage and surface flatness.
- Underestimating the sound pressure and exposure hazard.
- Handling objects with no plan for loss of drive power.

**Conclusion**

Acoustic levitation grippers hold objects through the acoustic radiation force or squeeze-film pressure of ultrasound. Standing-wave and phased-array designs trap small objects at pressure nodes, with force scaling as the square of pressure amplitude and the object size limited by wavelength. Near-field designs float flat objects on micrometer-scale air films, with lift rising steeply as the gap shrinks. All of these designs depend on tuned resonance, high sound pressure, and continuous drive, and all have low lateral stiffness. Robust systems track resonance against temperature drift, limit acceleration, shield operators from high-intensity ultrasound, and verify trap strength experimentally rather than relying on the idealized models alone.

**Related Topics**

- Vortex and Coanda effect grippers (airflow-based noncontact holding)
- Electroadhesion and electrostatic grippers
- Gor'kov potential and acoustic radiation force theory
- Squeeze-film gas bearings and flexural plate vibration
- Langevin transducer design and piezoelectric drive electronics
- Phased-array hologram optimization for acoustic traps
- Acoustic streaming and nonlinear acoustics
- Airborne ultrasound exposure limits and safety
- Contact-free transport using traveling-wave plates