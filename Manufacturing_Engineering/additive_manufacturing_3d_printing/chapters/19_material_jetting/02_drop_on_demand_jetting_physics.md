## Drop on Demand Jetting Physics


### Overview

**Material jetting** is an additive manufacturing process category in which droplets of liquid feedstock (photopolymer, wax-like hot-melt, binder, or functional ink) are deposited selectively onto a build surface and then solidified. **Drop-on-demand (DoD) jetting** is the printhead mode used by almost all material jetting systems. A droplet is ejected from a nozzle only when a control signal commands it, in contrast to continuous jetting, where a steady stream is broken into droplets and unused drops are deflected and recycled.

The **meniscus** is the curved liquid surface held at the nozzle opening by surface tension. A DoD cycle perturbs the meniscus with a pressure pulse, ejects a droplet, and then lets the meniscus settle and refill. Every stage obeys a few families of physics:

- **Actuation and acoustics:** how electrical energy becomes a pressure pulse in the printhead channel
- **Free-surface hydrodynamics:** how that pulse pushes liquid out, forms a ligament, and pinches off a drop
- **Fluid rheology:** how viscosity, surface tension, density, elasticity, and suspended particles set the printable window
- **Flight and impact:** how the drop travels, lands, spreads, and wets the surface
- **Solidification coupling:** how spreading competes with curing, cooling, or absorption

This topic covers each of these, with equations, a worked numerical example, metrology, and troubleshooting.

### Continuous versus Drop-on-Demand Jetting

| Attribute | Continuous inkjet | Drop on demand |
| --- | --- | --- |
| Drop generation | Rayleigh–Plateau breakup of a pressurized stream | Pressure pulse per drop |
| Unused fluid | Deflected and recirculated | None ejected |
| Drop frequency | Very high (hundreds of kHz) | Typically 1–50 kHz per nozzle |
| Fluid contamination | Recirculation can contaminate or evaporate fluid | Fluid stays in the head |
| Typical fit | High-speed marking and coding | Precision deposition, additive manufacturing |

DoD is preferred in additive manufacturing because material utilization is high, there is no recirculation of reactive resins, and each voxel can be addressed independently.

### Actuation Mechanisms

| Mechanism | How the drop is driven | Typical fluids | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Piezoelectric | Voltage deforms a piezo element, changing chamber volume and launching an acoustic pulse | Photopolymers, hot-melts, solvent and aqueous inks, particle-laden fluids | Wide fluid compatibility, tunable waveform, no heating of fluid by actuation | Higher head cost; waveform tuning required |
| Thermal (bubble) | A resistive heater vaporizes a thin liquid layer; bubble expansion ejects a drop | Aqueous, low-viscosity fluids | Dense nozzles and low cost per nozzle | Fluid must tolerate rapid heating; limited to volatile-carrier fluids; deposits on heater (kogation) |
| Valve-based (solenoid or piezo valve) | A pressurized reservoir is gated by a fast valve | High-viscosity fluids, adhesives, pastes | Handles viscous fluids, large volumes | Drop volume in the nanoliter range or more, lower resolution |
| Electrohydrodynamic (EHD) | An electric field pulls the meniscus into a cone and jet | Research inks | Drops smaller than the nozzle | Low throughput, sensitive to field and conductivity |
| Acoustic droplet ejection | Focused ultrasound at a free liquid surface ejects drops without a nozzle | Laboratory liquid handling | Nozzle-free, no clogging | Mostly laboratory use |

Piezoelectric heads dominate material jetting of photopolymers and hot-melt materials, so the rest of this topic emphasizes them. Piezo head geometries include squeeze-mode, bend-mode, push-mode, and shear-mode designs. They differ in how the piezo element couples to the chamber, but all convert a voltage waveform into a pressure wave in a channel that terminates at the nozzle.

### Drop Formation Sequence

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 310" width="760" height="310" font-family="Arial, sans-serif" font-size="12">
<rect width="760" height="310" fill="#ffffff" />
<text x="380" y="20" text-anchor="middle" font-weight="bold" font-size="14">Drop-on-Demand Formation Sequence (svg_diagram)</text>
<g>
<text x="85" y="34" text-anchor="middle" font-size="10">Chamber + actuator</text>
<rect x="50" y="40" width="70" height="30" fill="#7da7d9" stroke="#222" />
<rect x="75" y="70" width="20" height="30" fill="#7da7d9" stroke="#222" />
<rect x="40" y="100" width="35" height="10" fill="#888888" stroke="#222" />
<rect x="95" y="100" width="35" height="10" fill="#888888" stroke="#222" />
<path d="M75,102 Q85,98 95,102" fill="none" stroke="#1f4e8c" stroke-width="2" />
<text x="85" y="268" text-anchor="middle">1. Rest and refill</text>
</g>
<g>
<text x="230" y="34" text-anchor="middle" font-size="10">Chamber + actuator</text>
<rect x="195" y="40" width="70" height="30" fill="#7da7d9" stroke="#222" />
<rect x="220" y="70" width="20" height="30" fill="#7da7d9" stroke="#222" />
<rect x="185" y="100" width="35" height="10" fill="#888888" stroke="#222" />
<rect x="240" y="100" width="35" height="10" fill="#888888" stroke="#222" />
<ellipse cx="230" cy="112" rx="10" ry="10" fill="#7da7d9" stroke="#222" />
<text x="230" y="268" text-anchor="middle">2. Push: meniscus bulges</text>
</g>
<g>
<text x="375" y="34" text-anchor="middle" font-size="10">Chamber + actuator</text>
<rect x="340" y="40" width="70" height="30" fill="#7da7d9" stroke="#222" />
<rect x="365" y="70" width="20" height="30" fill="#7da7d9" stroke="#222" />
<rect x="330" y="100" width="35" height="10" fill="#888888" stroke="#222" />
<rect x="385" y="100" width="35" height="10" fill="#888888" stroke="#222" />
<rect x="371" y="110" width="8" height="45" fill="#7da7d9" stroke="#222" />
<circle cx="375" cy="166" r="11" fill="#7da7d9" stroke="#222" />
<text x="375" y="268" text-anchor="middle">3. Ligament elongates</text>
</g>
<g>
<text x="520" y="34" text-anchor="middle" font-size="10">Chamber + actuator</text>
<rect x="485" y="40" width="70" height="30" fill="#7da7d9" stroke="#222" />
<rect x="510" y="70" width="20" height="30" fill="#7da7d9" stroke="#222" />
<rect x="475" y="100" width="35" height="10" fill="#888888" stroke="#222" />
<rect x="530" y="100" width="35" height="10" fill="#888888" stroke="#222" />
<ellipse cx="520" cy="122" rx="5" ry="12" fill="#7da7d9" stroke="#222" />
<ellipse cx="520" cy="158" rx="4" ry="9" fill="#7da7d9" stroke="#222" />
<circle cx="520" cy="190" r="12" fill="#7da7d9" stroke="#222" />
<text x="520" y="268" text-anchor="middle">4. Pinch-off</text>
</g>
<g>
<text x="665" y="34" text-anchor="middle" font-size="10">Chamber + actuator</text>
<rect x="630" y="40" width="70" height="30" fill="#7da7d9" stroke="#222" />
<rect x="655" y="70" width="20" height="30" fill="#7da7d9" stroke="#222" />
<rect x="620" y="100" width="35" height="10" fill="#888888" stroke="#222" />
<rect x="675" y="100" width="35" height="10" fill="#888888" stroke="#222" />
<path d="M655,102 Q665,98 675,102" fill="none" stroke="#1f4e8c" stroke-width="2" />
<circle cx="665" cy="205" r="4" fill="#7da7d9" stroke="#222" />
<circle cx="665" cy="238" r="12" fill="#7da7d9" stroke="#222" />
<text x="665" y="268" text-anchor="middle">5. Flight: drop + satellite</text>
</g>
<text x="380" y="295" text-anchor="middle" font-size="11">Time increases left to right; nozzle exit at top, drops travel downward</text>
</svg>

```mermaid
flowchart TD
    A["Voltage waveform to actuator"] --> B["Chamber volume change"]
    B --> C["Acoustic pressure wave in channel"]
    C --> D["Pressure pulse reaches nozzle"]
    D --> E["Meniscus accelerates outward"]
    E --> F["Liquid column or ligament forms"]
    F --> G["Capillary pinch-off (Rayleigh-Plateau)"]
    G --> H["Main drop plus possible satellites"]
    H --> I["Flight, deceleration, impact, spreading"]
    D --> J["Residual oscillation and meniscus refill"]
    J --> K["Sets the timing limit for the next drop"]
```

The stages in order are:

1. **Rest and refill.** The meniscus sits slightly retracted or flat inside the nozzle, held by a small negative back-pressure.
2. **Push.** The pressure pulse accelerates liquid outward, and the meniscus bulges beyond the nozzle plate.
3. **Ligament formation.** The leading liquid keeps moving while liquid at the nozzle decelerates, forming a long thread with a bulbous head.
4. **Pinch-off.** Surface tension necks the thread at the nozzle end and often at the head, detaching a main drop and possibly a tail.
5. **Flight.** The tail either retracts into the main drop, merges with it, or breaks into **satellite droplets**, small secondary drops that can land displaced from the main drop and degrade print quality.

### Dimensionless Groups and the Printable Window

Dimensionless numbers collapse many fluid and geometry parameters into a few that predict regime. With density $\rho$, characteristic velocity $v$, characteristic length $d$ (usually nozzle or drop diameter), dynamic viscosity $\eta$, and surface tension $\gamma$:

$$Re = \frac{\rho v d}{\eta} \qquad We = \frac{\rho v^{2} d}{\gamma} \qquad Ca = \frac{\eta v}{\gamma}$$



$$Oh = \frac{\eta}{\sqrt{\gamma\rho d}} = \frac{\sqrt{We}}{Re} \qquad Z = \frac{1}{Oh} \qquad Bo = \frac{\rho g d^{2}}{\gamma}$$

| Group | Meaning | Relevance to DoD |
| --- | --- | --- |
| Reynolds number $Re$ | Inertia vs viscous force | Low $Re$ means viscous damping dominates ejection and impact |
| Weber number $We$ | Inertia vs surface tension | Sets ejection threshold, splashing risk, and spreading |
| Capillary number $Ca$ | Viscous force vs surface tension | Controls contact-line dynamics during spreading |
| Ohnesorge number $Oh$ | Viscous force vs surface tension and inertia (independent of velocity) | Screens fluids for jettability |
| $Z = 1/Oh$ | Inverse of $Oh$ | The common jettability parameter |
| Bond number $Bo$ | Gravity vs surface tension | Negligible at micrometer scale, typically far below 1 |

**Printable window.** A frequently cited screening range is $1 < Z < 10$ for stable drop formation. Other studies report narrower or shifted windows (for example about $4 < Z < 14$). The window depends on nozzle geometry, waveform, and the definition of the characteristic length, because some authors use nozzle diameter and others use radius, which changes $Z$ by a factor of $\sqrt{2}$. Always state the convention used. At low $Z$, viscous dissipation prevents ejection or produces long, slow tails. At high $Z$, ligaments are long and satellite formation is common.

**Ejection threshold.** For a drop to leave the nozzle, kinetic energy must overcome the surface energy needed to create the new surface. A commonly used criterion is $We > 4$, based on the nozzle diameter $d_n$ and the exit speed $v$, which gives a minimum speed:

$$v_{min} = \sqrt{\frac{4\gamma}{\rho d_n}}$$

In practice, heads run well above this minimum so that drop speed tolerates fluid and temperature variation. Upper limits come from excessive satellites and, on impact, from splashing.

### Pressure Budget at the Nozzle

The pressure pulse must supply the drop's kinetic energy, the capillary pressure of the curved meniscus, and viscous losses in the nozzle. For a nozzle of length $L_n$ with fully developed laminar flow at speed $u \approx v$:

$$\Delta P \approx \tfrac{1}{2}\rho v^{2} + \frac{4\gamma}{d_n} + \frac{32\,\eta L_n v}{d_n^{2}}$$

For viscous fluids and small nozzles, the last term often dominates, which is why raising head temperature to cut viscosity is the first lever for fluid that will not eject. This estimate neglects unsteady and entrance effects, so treat it as an order-of-magnitude guide [Inference].

The pressure in a fluid-filled channel is generated by a rapid velocity change. In the acoustic (water-hammer) limit, with sound speed $c$ and flow velocity step $\Delta u$:

$$\Delta P = \rho\,c\,\Delta u$$

### Rayleigh–Plateau Instability, Ligaments, and Satellites

A liquid cylinder of radius $R_j$ is unstable to perturbations longer than its circumference. For an inviscid jet, the fastest-growing wavelength is approximately:

$$\lambda_{opt} \approx 9.02\,R_j$$

Conserving volume in one wavelength gives a drop diameter of about $1.89$ times the jet diameter. Viscosity lengthens the breakup, and in DoD the jet is short and still being driven, so the actual drop size also depends on how much liquid the pulse delivers.

The capillary time scale and the lowest oscillation mode of a drop of radius $R$ are:

$$\tau_R = \sqrt{\frac{\rho R^{3}}{\gamma}} \qquad \omega_2 = \sqrt{\frac{8\gamma}{\rho R^{3}}}$$

$\tau_R$ is the natural time for surface tension to reshape a drop, which governs how fast a ligament contracts. Pinch-off at the nozzle end and at the head end produces a free thread that either collapses into the main drop or fragments.

**Satellite behavior** depends on:

- **Fluid number $Z$:** higher $Z$ gives longer threads and more breakup
- **Drive amplitude:** a larger pulse gives a faster, longer ligament
- **Speed gradient along the thread:** if the tail travels faster than the head, it merges with the head in flight (satellite absorption). If it is slower, the satellite lags and may land displaced from the main drop
- **Viscoelasticity:** trace amounts of high-molecular-weight polymer slow pinch-off and shorten or eliminate satellites but can raise extensional viscosity enough to hinder ejection. Compare the polymer relaxation time $\lambda_p$ with the capillary time through a Deborah number $De = \lambda_p/\tau_R$

### Acoustics of the Print Channel and Waveform Design

#### Channel Acoustics

A piezo head is an acoustic cavity. The wave travels at an effective speed $c$ that is lower than the bulk sound speed of the fluid because the channel walls flex. For a thin-walled tube (Korteweg model), with fluid bulk modulus $K$, tube diameter $D$, wall modulus $E$, and wall thickness $e$:

$$c = \sqrt{\frac{K/\rho}{1 + \dfrac{K D}{E e}}}$$

Compliant walls and trapped air bubbles reduce $c$ and absorb pressure, which is why degassing and bubble purging matter.

For a channel of acoustic length $L$, the classic result (Bogy and Talke) is that a rectangular pulse of width equal to the one-way transit time maximizes the pressure at the nozzle:

$$t_p \approx \frac{L}{c}$$

The wave launched by the leading edge travels to the supply end, reflects, and returns just as the trailing edge launches a second wave, so the two superpose. The channel's quarter-wave resonance frequency under an open-closed idealization is:

$$f_{res} \approx \frac{c}{4L}$$

#### Lumped-Element View

At frequencies where the channel is short compared with the wavelength, an electrical analogy applies, with fluid inertance $M = \rho l/A$, compliance $C = V/(\rho c^{2})$, and hydraulic resistance for a circular passage $R_h = 128\,\eta l/(\pi d^{4})$. The natural (Helmholtz-type) frequency is:

$$f_H = \frac{1}{2\pi\sqrt{M C}}$$

Lumped models let engineers estimate trends such as how temperature changes damping, but real heads have distributed acoustics and need measurement-based tuning.

#### Waveform Segments

| Segment | Purpose | Effect |
| --- | --- | --- |
| Pre-pulse or pull (expand) | Draws liquid into the chamber and retracts the meniscus | Loads the channel and sets up a larger subsequent push |
| Push (compress) | Main ejection pulse | Sets drop speed and volume |
| Cancel pulse | Out-of-phase pulse after ejection | Damps residual oscillation so high frequency firing stays stable |
| Multi-pulse sequences | Several pulses per pixel | Produces several sub-drops that merge in flight, giving **grey-level** drop volume |
| Meniscus control pulses | Small non-ejecting pulses | Mixes fluid at the nozzle and prevents drying or particle settling |

Above the ejection threshold, drop velocity rises roughly linearly with drive amplitude, and volume rises with pulse width and amplitude. Both vary between head designs and fluids. Waveforms are tuned for each fluid and temperature, and every change in viscosity (for example a few degrees of head temperature) shifts the optimum.

### Meniscus Dynamics, Refill, and Frequency Limits

After ejection, the meniscus oscillates, retracts, and refills through the supply channel. A new drop fired too soon, while the meniscus is still moving, will have a different speed and volume.

- **Meniscus holding window.** Back-pressure must keep the meniscus inside the nozzle. The Laplace pressure sets a hold window of roughly:

$$\Delta P_{hold} \approx \frac{4\gamma\cos\theta}{d_n}$$

Overpressure beyond this weeps fluid onto the nozzle plate, and underpressure beyond it ingests air. For $\gamma = 0.030$ N/m and $d_n = 30\,\mu m$ with perfect wetting ($\theta = 0$), the window is about $\pm 4$ kPa.

- **Frequency limit.** The firing period must exceed the pulse width plus meniscus refill time plus the time for residual oscillation to decay below tolerance. Refill is dominated by inertia and compliance in the supply path rather than by capillary suction through the nozzle alone, so it is typically measured rather than calculated.
- **Pattern dependence.** At high frequency, residual waves from earlier drops change the speed of later drops, so drop speed depends on firing history. Cancel pulses and conservative frequency limits reduce this.
- **Idle nozzles.** A nozzle that does not fire for a while can dry or gel at the meniscus, causing a weak or missing first drop. Periodic spitting, purging, and meniscus-mixing pulses prevent this.

### Fluid Properties

| Property | Typical printable range for piezo heads | Notes |
| --- | --- | --- |
| Viscosity at jetting temperature | Roughly 2–30 mPa·s, with many heads designed for the 8–15 mPa·s range | Head specific; heating widens the usable formulation range |
| Surface tension | Roughly 20–50 mN/m | Surfactants lower it; dynamic surface tension matters at millisecond scales |
| Density | Around 800–1500 kg/m³ for most inks and resins | Weak effect compared with viscosity and surface tension |
| Particle size (suspensions) | Well below the nozzle diameter | A common rule of thumb is at most one fiftieth of the nozzle diameter |

**Temperature dependence of viscosity.** For many liquids over a limited range, viscosity follows an Arrhenius form with activation energy $E_a$ and gas constant $R$:

$$\eta = \eta_{ref}\exp\left[\frac{E_a}{R}\left(\frac{1}{T} - \frac{1}{T_{ref}}\right)\right]$$

Near the glass transition, the Vogel–Fulcher–Tammann form $\eta = A\exp[B/(T - T_0)]$ fits better.

**Non-Newtonian behavior.** Shear rates in nozzles reach very high values, so shear-thinning or shear-thickening fluids behave differently from their low-shear viscosity. Measure viscosity at high shear where possible.

**Dynamic surface tension.** A surfactant lowers surface tension only after molecules reach the new surface. Fresh drop surfaces form in microseconds, so effective surface tension during ejection can be higher than the equilibrium value measured by slow methods.

**Particle-laden fluids.** Solid loading raises viscosity. The Krieger–Dougherty relation, with maximum packing fraction $\phi_m$ and intrinsic viscosity $[\eta]$ (about 2.5 for hard spheres), is:

$$\eta = \eta_0\left(1 - \frac{\phi}{\phi_m}\right)^{-[\eta]\phi_m}$$

For $\phi = 0.20$ and $\phi_m = 0.64$, viscosity rises by roughly a factor of 1.8. Particles also sediment in reservoirs and nozzles, abrade nozzles, and can bridge the orifice, so agitation, recirculation, and filtration are common.

**Dissolved gas.** Gas can nucleate bubbles in the channel, which are compressible and absorb pressure. Degassing the fluid is standard practice.

### Drop Flight

Ejected drops travel a short standoff distance $h$, typically on the order of a millimeter or two, before landing. Four effects matter:

- **Aerodynamic drag.** In the Stokes regime, the velocity relaxation time is $\tau_d = \rho d^{2}/(18\mu_{air})$ and speed decays as $v(t) = v_0 e^{-t/\tau_d}$. At the flight times in inkjet, the loss is a few percent, though Stokes drag underestimates the true drag at air Reynolds numbers of order 10 [Inference].
- **Head motion.** The drop retains the head's lateral velocity $v_s$, so it lands ahead of the nozzle by $\Delta x = v_s h/v$. In bidirectional printing, the two directions differ by $2\Delta x$ unless firing delay is calibrated.
- **Trajectory angle.** A nozzle with an angular error $\alpha$ (from wetting asymmetry, debris, or manufacturing) causes a lateral landing error $\Delta y = h\tan\alpha$.
- **Satellite behavior.** Satellites slower than the main drop land later and farther back along the scan direction.

### Impact, Spreading, and Wetting

On landing, kinetic energy converts into spreading, viscous dissipation, and surface energy. The key quantities are:

- **Splashing.** For smooth dry surfaces, an empirical criterion uses $K = Oh\,Re^{1.25}$, with splashing predicted for $K$ above about 58. Inkjet drops are almost always below this threshold, but on liquid, rough, or powder surfaces, craters and ejecta can still occur.
- **Maximum inertial spreading.** An energy-balance estimate (Pasandideh-Fard and coworkers), with advancing contact angle $\theta_a$, gives the ratio of maximum spread diameter to drop diameter:

$$\frac{D_{max}}{d} = \sqrt{\frac{We + 12}{3(1-\cos\theta_a) + 4\,We/\sqrt{Re}}}$$

This was developed for larger drops and higher $Re$ than most inkjet conditions, so use it as an order-of-magnitude guide [Inference].

- **Equilibrium footprint.** Once inertia dissipates, capillarity drives the drop toward a spherical cap with contact angle $\theta$. Volume conservation gives the equilibrium base diameter:

$$\frac{D_{eq}}{d} = \left[\frac{8}{\tan(\theta/2)\,\left(3+\tan^{2}(\theta/2)\right)}\right]^{1/3}$$

Lower contact angle gives a wider, thinner dot. At $\theta = 90^{\circ}$, the ratio is $2^{1/3} \approx 1.26$.

- **Contact-line dynamics.** Spreading toward equilibrium is slower than the inertial phase because it is limited by contact-line friction and viscosity. Time to reach the equilibrium footprint can run from milliseconds to much longer.
- **Contact-line pinning.** Surface roughness and chemistry can pin the contact line before equilibrium, leaving a footprint smaller than $D_{eq}$.

### Coupling to Solidification

What happens between impact and solidification fixes the final feature.

| Fluid class | Solidification mechanism | Governing competition |
| --- | --- | --- |
| Photopolymer | UV-initiated polymerization after lamp pass | Lamp delay versus spreading time: short delay gives sharp edges, long delay gives smoothing and leveling |
| Hot-melt (wax-like) | Cooling below the melting point on the substrate | Heat conduction into the substrate versus spreading |
| Binder on powder | Capillary absorption into the powder bed | Penetration depth and lateral wicking set resolution and saturation |
| Solvent or aqueous ink | Evaporation of carrier | Evaporation rate versus spreading, with coffee-ring effects in suspensions |

For a hot-melt drop in flight, convective cooling is slow. A lumped time constant with density $\rho$, specific heat $c_p$, diameter $d$, and convective coefficient $h_c$ is:

$$\tau_{th} = \frac{\rho\,c_p\,d}{6\,h_c}$$

For a 30 µm wax drop with $\rho = 900$ kg/m³, $c_p = 2100$ J/kg·K, and $h_c \approx 1700$ W/m²·K (from a sphere Nusselt number of about 2 in still air), $\tau_{th} \approx 5.5$ ms, much longer than a flight of a few hundred microseconds. The drop therefore arrives near the head temperature and solidifies mainly by conduction into the substrate [Inference].

### Array Behavior

Real printheads contain hundreds to thousands of nozzles, so uniformity across the array decides print quality.

- **Speed and volume uniformity.** Small variations in nozzle geometry, wetting, and local acoustics give nozzle-to-nozzle differences. Systems compensate with per-nozzle waveform trims or voltage offsets.
- **Crosstalk.** Firing adjacent nozzles launches pressure waves through shared walls and manifolds, changing neighbor drop speed. Firing patterns and drive compensation reduce it.
- **Trajectory scatter.** Angle errors translate into placement error $h\tan\alpha$. For $\alpha = 5$ mrad and $h = 1.5$ mm, the error is 7.5 µm.
- **Failed nozzles.** A clogged or weak nozzle leaves a missing line in a single-pass layer. Nozzle redundancy, multi-pass printing, and **interlacing** (distributing each pixel line among different nozzles across passes) spread errors so they appear as low-contrast noise instead of visible banding.
- **Thermal drift.** Heating from the actuators and the heater raises fluid temperature during long builds, so many systems control head temperature actively.

### Drop Volume, Layer Thickness, and Line Formation

Drop volume follows from the drop diameter, $V = \pi d^{3}/6$. The volume error from an image-based diameter measurement scales as $\Delta V/V = 3\,\Delta d/d$, so a 1 µm uncertainty on a 30 µm drop gives about 10% volume uncertainty, which is why weighing many drops is preferred for volume calibration.

**Deposited layer thickness.** For $n_d$ drops of volume $V_d$ per pixel of pitch $p_x \times p_y$ (ignoring shrinkage and planarization loss):

$$t \approx \frac{n_d V_d}{p_x p_y}$$

**Line formation.** For drops placed with spacing $p$, volume per unit length is $V_d/p$. Assuming a smooth ridge with a circular-cap cross-section, contact angle $\theta$, and width $w$:

$$A_c = \frac{w^{2}}{4}\left(\frac{\theta}{\sin^{2}\theta} - \cot\theta\right) = \frac{V_d}{p}$$

- Spacing larger than the spread diameter gives isolated dots
- Spacing somewhat smaller gives a scalloped line
- Spacing small enough for continuous overlap gives a smooth line
- Very small spacing deposits excess volume that can bulge or pool, especially at line ends and corners

### Worked Example

The following script evaluates the physics for an assumed fluid and head. All values are illustrative assumptions, not data for any specific product.

```python
import math

def dimensionless(rho, v, d, eta, gamma):
    re = rho * v * d / eta
    we = rho * v ** 2 * d / gamma
    oh = math.sqrt(we) / re
    return re, we, oh

def min_ejection_speed(gamma, rho, d_n):
    return math.sqrt(4.0 * gamma / (rho * d_n))

def rayleigh(rho, radius, gamma):
    tau = math.sqrt(rho * radius ** 3 / gamma)
    f2 = math.sqrt(8.0 * gamma / (rho * radius ** 3)) / (2.0 * math.pi)
    return tau, f2

def stokes_loss(rho, d, mu_air, v0, t):
    tau = rho * d ** 2 / (18.0 * mu_air)
    return tau, v0 * (1.0 - math.exp(-t / tau))

def max_spread_ratio(we, re, theta_deg):
    c = math.cos(math.radians(theta_deg))
    return math.sqrt((we + 12.0) / (3.0 * (1.0 - c) + 4.0 * we / math.sqrt(re)))

def equilibrium_ratio(theta_deg):
    t = math.tan(math.radians(theta_deg) / 2.0)
    return (8.0 / (t * (3.0 + t * t))) ** (1.0 / 3.0)

def arrhenius_fit(t1_c, eta1, t2_c, eta2):
    r = 8.314
    t1, t2 = t1_c + 273.15, t2_c + 273.15
    return r * math.log(eta1 / eta2) / (1.0 / t1 - 1.0 / t2)

def arrhenius_eval(ea, t_ref_c, eta_ref, t_c):
    r = 8.314
    return eta_ref * math.exp(
        ea / r * (1.0 / (t_c + 273.15) - 1.0 / (t_ref_c + 273.15)))

def line_width_um(drop_um3, spacing_um, theta_deg):
    th = math.radians(theta_deg)
    area = drop_um3 / spacing_um
    return math.sqrt(4.0 * area / (th / math.sin(th) ** 2 - 1.0 / math.tan(th)))

# Assumed fluid and head parameters
gamma, rho, eta = 0.030, 1100.0, 0.011   # N/m, kg/m3, Pa.s at jetting temperature
d_n, v = 30e-6, 7.0                      # nozzle (and drop) diameter, drop speed
v_scan, standoff = 0.5, 1.5e-3           # head speed, nozzle-to-surface distance
mu_air = 1.8e-5

re, we, oh = dimensionless(rho, v, d_n, eta, gamma)
k_splash = oh * re ** 1.25
dp = 0.5 * rho * v ** 2 + 4 * gamma / d_n + 32 * eta * v / d_n  # L_n = d_n
vol_um3 = math.pi / 6.0 * (d_n * 1e6) ** 3
vol_pl = vol_um3 / 1000.0
mass_pg = vol_pl * 1e-18 * rho * 1e15
tau_r, f2 = rayleigh(rho, d_n / 2.0, gamma)
flight = standoff / v
dx_um = v_scan * flight * 1e6
tau_d, dv = stokes_loss(rho, d_n, mu_air, v, flight)
re_air = 1.2 * v * d_n / mu_air
ea = arrhenius_fit(25.0, 0.040, 65.0, 0.011)
pitch_um = 25400.0 / 600.0

print(f"Re:                              {re:.1f}")
print(f"We:                              {we:.1f}")
print(f"Oh:                              {oh:.3f}")
print(f"Z = 1/Oh (a = diameter):         {1.0 / oh:.2f}")
print(f"Ca:                              {eta * v / gamma:.2f}")
print(f"Bo:                              {rho * 9.81 * d_n ** 2 / gamma:.1e}")
print(f"Min ejection speed (m/s):        {min_ejection_speed(gamma, rho, d_n):.2f}")
print(f"Pressure budget (kPa):           {dp / 1000.0:.1f}")
print(f"Splash parameter K:              {k_splash:.1f}")
print(f"Drop volume (pL):                {vol_pl:.2f}")
print(f"Drop mass (pg):                  {mass_pg:.1f}")
print(f"Rayleigh time (us):              {tau_r * 1e6:.1f}")
print(f"n=2 drop oscillation (kHz):      {f2 / 1e3:.1f}")
print(f"Flight time (us):                {flight * 1e6:.1f}")
print(f"Placement offset (um):           {dx_um:.1f}")
print(f"Bidirectional gap (um):          {2 * dx_um:.1f}")
print(f"Trajectory error, 5 mrad (um):   {standoff * 5e-3 * 1e6:.1f}")
print(f"Stokes stopping time (ms):       {tau_d * 1e3:.2f}")
print(f"Air Reynolds number:             {re_air:.1f}")
print(f"Stokes speed loss (m/s):         {dv:.2f}")
print(f"Max inertial spread (um):        {max_spread_ratio(we, re, 60.0) * d_n * 1e6:.1f}")
print(f"Equilibrium dot, 30 deg (um):    {equilibrium_ratio(30.0) * d_n * 1e6:.1f}")
print(f"Arrhenius Ea (kJ/mol):           {ea / 1000.0:.1f}")
print(f"Viscosity at 45 C (mPa.s):       {arrhenius_eval(ea, 25.0, 40.0, 45.0):.1f}")
print(f"Optimal pulse width (us):        {4e-3 / 800.0 * 1e6:.2f}")
print(f"Quarter-wave resonance (kHz):    {800.0 / (4 * 4e-3) / 1e3:.1f}")
print(f"Layer thickness, 2 drops (um):   {2 * vol_um3 / pitch_um ** 2:.1f}")
print(f"Line width, 20 um spacing (um):  {line_width_um(vol_um3, 20.0, 30.0):.1f}")
```

**Output**

```text
Re:                              21.0
We:                              53.9
Oh:                              0.350
Z = 1/Oh (a = diameter):         2.86
Ca:                              2.57
Bo:                              3.2e-04
Min ejection speed (m/s):        1.91
Pressure budget (kPa):           113.1
Splash parameter K:              15.7
Drop volume (pL):                14.14
Drop mass (pg):                  15.6
Rayleigh time (us):              11.1
n=2 drop oscillation (kHz):      40.5
Flight time (us):                214.3
Placement offset (um):           107.1
Bidirectional gap (um):          214.3
Trajectory error, 5 mrad (um):   7.5
Stokes stopping time (ms):       3.06
Air Reynolds number:             14.0
Stokes speed loss (m/s):         0.47
Max inertial spread (um):        35.0
Equilibrium dot, 30 deg (um):    64.0
Arrhenius Ea (kJ/mol):           27.1
Viscosity at 45 C (mPa.s):       20.1
Optimal pulse width (us):        5.00
Quarter-wave resonance (kHz):    50.0
Layer thickness, 2 drops (um):   15.8
Line width, 20 um spacing (um):  88.3
```

Interpretation:

- $Z \approx 2.86$ lies inside the commonly cited printable window, and a speed of 7 m/s is well above the minimum ejection speed of 1.9 m/s, so there is margin against fluid variation.
- The pressure budget of about 113 kPa is dominated by the viscous term (about 82 kPa), consistent with viscosity being the main lever for ejection difficulty.
- $K \approx 15.7$ is far below the splashing threshold for dry smooth surfaces, so splashing is not expected.
- The Arrhenius fit gives 20.1 mPa·s at 45 °C, between the 40 mPa·s and 11 mPa·s endpoints and equal to their value on a logarithmic scale of $1/T$. A few degrees of head temperature changes viscosity by tens of percent, which is why temperature control directly controls drop speed and volume.
- The bidirectional placement gap of 214 µm is about five pixel pitches at 600 dpi (42.3 µm), so bidirectional firing delay must be calibrated.
- The inertial spread (35 µm) is much smaller than the equilibrium dot diameter at a 30° contact angle (64 µm). In this regime the final footprint is set by slower capillary spreading, so the delay before solidification determines dot size [Inference].
- Layer thickness and line width follow directly from drop volume and spacing, which is why drop volume stability sets dimensional stability.

### Metrology

| Measurement | Method | Notes |
| --- | --- | --- |
| Drop speed, shape, satellites, angle | Stroboscopic imaging: an LED flash delayed relative to the fire signal freezes the drop at a series of delays | Speed from position change between two delays |
| Drop volume | Image diameter (assuming a sphere) or mass of many drops on a microbalance | Weighing averages out the 3x amplification of diameter error |
| Per-nozzle health | Optical or drop-detection sensors, test patterns | Used to build nozzle-substitution maps |
| Meniscus behavior | High-speed imaging of the nozzle | Reveals refill time and residual oscillation |
| Fluid properties | Rheometer, tensiometer, density meter | Measure at jetting temperature and, for viscosity, at high shear |
| Landed dot size and shape | Microscopy on the target substrate | Reveals wetting and spreading |

### Modeling Approaches

| Approach | Captures | Limits |
| --- | --- | --- |
| Lumped-element (equivalent circuit) | Resonance, damping, trends with temperature | No free-surface detail |
| 1D acoustic and wave models | Pressure wave timing and reflection | Simplified geometry |
| CFD with free-surface tracking (volume of fluid, level set, phase field) | Ligament and pinch-off dynamics, satellites | Mesh and time-step demands, contact-angle models, high compute |
| Lattice Boltzmann and smoothed-particle methods | Complex interfaces, wetting | Calibration and resolution limits |
| Fluid-structure interaction | Wall compliance and actuator coupling | Complex and expensive |

Surface tension introduces a stability constraint on explicit time steps, roughly $\Delta t < \sqrt{\rho\,\Delta x^{3}/(2\pi\gamma)}$ for cell size $\Delta x$, and resolving a nozzle typically takes at least tens of cells across its diameter. Models should be validated against strobe imaging, because predicted satellites and ligament length are sensitive to fluid and contact-angle assumptions.

### Waveform and Fluid Development Workflow

```mermaid
flowchart LR
    A["Measure fluid: viscosity vs T, surface tension, density"] --> B["Compute Z, We, Oh and check window"]
    B --> C["Select head and set temperature"]
    C --> D["Sweep pulse width and amplitude"]
    D --> E["Strobe imaging: speed, volume, angle, satellites"]
    E --> F{"Meets targets?"}
    F -- "No" --> G["Adjust waveform, temperature, or formulation"]
    G --> D
    F -- "Yes" --> H["Add cancel pulse and test firing frequency"]
    H --> I["Test long-term stability and array uniformity"]
    I --> J["Lock recipe and monitor with nozzle checks"]
```

### Troubleshooting

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| No ejection or weak drops | Viscosity too high; insufficient amplitude; air in channel | Raise head temperature, increase amplitude, purge and degas |
| Satellites | $Z$ too high; amplitude too large; fast tail | Reduce amplitude, adjust pulse shape, raise viscosity slightly, add trace polymer |
| Drop speed varies with frequency | Residual oscillation | Add cancel pulse, lower frequency, retune pulse width |
| Weak or missing first drop | Meniscus drying or particle settling | Spit and mix cycles, humectants, recirculation |
| Missing nozzle | Clog, bubble, debris, wetted nozzle plate | Purge, wipe, ultrasonic cleaning, nozzle substitution |
| Angled or deflected drops | Asymmetric wetting, nozzle contamination | Clean plate, restore anti-wetting coating |
| Weeping or flooding of nozzle plate | Overpressure beyond hold window; plate wets | Reduce back-pressure, replace plate coating |
| Air ingestion | Underpressure beyond hold window | Adjust meniscus pressure |
| Placement offset between scan directions | Missing firing-delay compensation | Calibrate bidirectional delay |
| Nozzle-to-nozzle volume variation | Manufacturing and wetting differences, crosstalk | Per-nozzle drive trim, firing-pattern compensation |
| Drift over a long build | Head and fluid temperature rise | Active thermal control, drive monitoring |
| Rapid clogging with suspensions | Particles too large; sedimentation | Smaller particles, dispersant, agitation, filtration |

### Practical Safety and Handling

- Heated fluids and heads cause burns, and drive electronics for piezo heads use elevated voltages, so keep covers and interlocks in place.
- Uncured photopolymer resins can irritate skin and eyes and can sensitize with repeated contact, so use gloves and eye protection.
- Hot-melt materials can cause burns, and solvents add flammability and ventilation requirements.
- Consult the safety data sheet for each fluid and follow local rules for waste fluid and cleaning agents.

Behavior varies with head design, fluid, temperature, and environment, so treat every number in this reference as a starting point to be verified by measurement.

**Key Points**

- DoD jetting turns a voltage waveform into a pressure pulse that ejects one drop per command, with the meniscus, channel acoustics, and fluid properties setting drop speed, volume, and stability.
- The dimensionless numbers $Re$, $We$, $Oh$, and $Z = 1/Oh$ define the printable window. A typical screening range is $1 < Z < 10$, though the definition of length scale must be stated.
- Ejection needs $We$ above about 4, and the required pressure is often dominated by viscous loss in the nozzle, which is why head temperature is the primary tuning lever.
- Optimal piezo pulse width is about the channel's acoustic transit time $L/c$, and cancel pulses damp residual oscillation to allow stable high frequency firing.
- Satellites arise from ligament breakup (Rayleigh–Plateau). They are controlled by fluid $Z$, drive amplitude, and elasticity.
- Placement depends on standoff, head speed, drop speed, and trajectory angle, so bidirectional firing delay calibration is mandatory.
- Footprint and edge definition depend on spreading versus solidification timing, and drop volume stability sets dimensional stability.
- Metrology (strobe imaging, drop weighing, nozzle checks) closes the loop between model and machine.

**Conclusion**

Drop-on-demand jetting is a tightly coupled system: electrical waveform, channel acoustics, free-surface hydrodynamics, fluid rheology, drop flight, and impact all determine whether a drop lands where intended with the intended volume. The governing relationships are simple enough to screen fluids and size waveforms, but real heads and formulations always need measurement-based tuning. Reliable material jetting rests on controlling temperature, keeping fluids inside the printable window, calibrating placement, and monitoring nozzle health during production.

**Related Topics**

- Piezoelectric printhead design and actuator modes
- Thermal inkjet bubble dynamics and kogation
- Waveform optimization and grey-level drop volume control
- Viscoelastic inks, extensional rheology, and satellite suppression
- Dynamic wetting, contact-line pinning, and substrate surface energy
- Photopolymer jetting cure kinetics and lamp timing
- Hot-melt jetting thermal solidification
- Particle-laden ink formulation and sedimentation control
- Multi-nozzle array calibration, interlacing, and nozzle redundancy
- Computational fluid dynamics of free-surface flows
- Drop metrology: stroboscopic imaging and time-of-flight sensing
- Print quality defects and in-line process monitoring in material jetting