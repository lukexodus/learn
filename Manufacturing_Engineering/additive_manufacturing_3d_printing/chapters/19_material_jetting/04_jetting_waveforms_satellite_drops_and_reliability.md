## Jetting Waveforms, Satellite Drops and Reliability


### Scope and Context

This reference covers **drop-on-demand (DOD) piezoelectric jetting** as used in material jetting additive manufacturing. In this process, a voltage pulse deforms a piezoelectric actuator, a pressure wave forms in a fluid channel, and a single drop leaves the nozzle. The deposited material can be a UV-curable photopolymer, a molten wax, a nanoparticle suspension, or a molten metal.

Three coupled topics decide whether this works at production scale:

- **Jetting waveform:** the voltage-versus-time signal that sets drop velocity, volume and shape.
- **Satellite drops:** secondary droplets from the ligament (tail) that degrade placement accuracy and create mist.
- **Reliability:** keeping thousands of nozzles firing consistently for the duration of a build.

> Numerical ranges below (velocities, voltages, frequencies, viscosities) are indicative. Actual behavior depends on the printhead model, fluid formulation, temperature and firing history, and may vary between systems. Confirm against the head manufacturer's datasheet and your own drop-watching data.

---

### 1. Fluid Physics of Drop Ejection

#### 1.1 Dimensionless Numbers

| Number | Definition | Meaning |
| --- | --- | --- |
| Reynolds, $Re$ | $\rho v d/\eta$ | Inertial vs. viscous forces |
| Weber, $We$ | $\rho v^2 d/\sigma$ | Inertial vs. surface-tension forces |
| Capillary, $Ca$ | $\eta v/\sigma = We/Re$ | Viscous vs. surface-tension forces |
| Ohnesorge, $Oh$ | $\eta/\sqrt{\rho\sigma d} = \sqrt{We}/Re$ | Viscous vs. inertial-capillary forces (independent of velocity) |
| Printability, $Z$ | $1/Oh$ | Inverse Ohnesorge, the common "printability" index |

Here $\rho$ is density, $v$ is drop velocity, $d$ is nozzle diameter, $\eta$ is dynamic viscosity, and $\sigma$ is surface tension.

#### 1.2 Printability Window and Ejection Threshold

- **Low $Z$ (high viscosity):** viscous dissipation absorbs the pulse energy and no drop forms, or the drop fails to detach.
- **High $Z$ (low viscosity):** long ligaments, satellites and aerosol become likely.
- **Reported windows:** $1 < Z < 10$ (Reis and Derby) and $4 < Z < 14$ (Jang et al.). These are empirical guides, not sharp boundaries, and head geometry and waveform shift them.
- **Minimum ejection velocity:** a drop detaches only if the kinetic energy exceeds the surface energy of the new surface, which is commonly expressed as $We > 4$:

$$v_{min} \approx \sqrt{\frac{4\sigma}{\rho d}}$$

#### 1.3 Rayleigh–Plateau Instability and Ligament Breakup

A liquid cylinder of radius $r$ is unstable to axisymmetric perturbations. The fastest-growing wavelength and growth rate for an inviscid jet are:

$$\lambda_{max} \approx 9.02\,r \approx 4.51\,d_{jet}, \qquad \omega_{max} \approx 0.343\sqrt{\frac{\sigma}{\rho r^3}}$$

The ligament behind a main drop is a short, stretched liquid cylinder. It breaks into satellites on a timescale of roughly $1/\omega_{max}$ unless viscosity or the velocity field removes the instability first.

#### 1.4 Temperature Dependence of Viscosity

Jetting fluids are usually heated to bring viscosity into the head's window, commonly in the range of roughly 8–20 mPa·s (head-dependent). An Arrhenius form is a common approximation:

$$\eta(T) = \eta_{ref}\exp\left[\frac{E_a}{R}\left(\frac{1}{T}-\frac{1}{T_{ref}}\right)\right], \qquad \frac{d\ln\eta}{dT} = -\frac{E_a}{RT^2}$$

For an assumed $E_a = 40\ \text{kJ/mol}$ at 313 K, the sensitivity is about $-4.9\%$ viscosity per kelvin. A one-degree temperature drift therefore shifts $Oh$, drop velocity and satellite behavior measurably, which is why head temperature control is a reliability requirement and not only a comfort feature.

**Example**

Take a UV-curable resin at jetting temperature with $\rho = 1100\ \text{kg/m}^3$, $\eta = 10\ \text{mPa·s}$, $\sigma = 30\ \text{mN/m}$, $d = 20\ \mu\text{m}$ and $v = 7\ \text{m/s}$:

- $Re = 15.4$, $We = 35.9$, $Oh = 0.389$, $Z = 2.57$ (inside the reported windows)
- $v_{min} = 2.34\ \text{m/s}$, so 7 m/s gives a comfortable margin
- A drop of diameter equal to the nozzle has volume $\tfrac{\pi}{6}d^3 \approx 4.2\ \text{pL}$
- For $r = 10\ \mu\text{m}$, the capillary time is $\sqrt{\rho r^3/\sigma} \approx 6.1\ \mu\text{s}$ and the Rayleigh growth time is $1/\omega_{max} \approx 17.6\ \mu\text{s}$

---

### 2. Piezoelectric Printhead Acoustics

#### 2.1 Actuation Modes

Common piezo DOD architectures are bend-mode (diaphragm), push-mode ($d_{33}$ stack), shear-mode (channel walls deform in shear) and squeeze-mode (tube). The waveform principles are the same across them. The optimal timing and amplitude differ per geometry.

#### 2.2 Acoustic Length and Effective Sound Speed

The channel is a resonator. The time for a pressure wave to traverse the channel length $L$ is the **acoustic length** (AL):

$$t_{AL} = \frac{L}{c}$$

The relevant speed of sound $c$ is not the bulk value in the fluid. Channel wall compliance slows it. For a thin-walled tube (Korteweg model):

$$c = \frac{\sqrt{K/\rho}}{\sqrt{1 + \dfrac{K}{E}\dfrac{D}{e}}}$$

with fluid bulk modulus $K$, wall Young's modulus $E$, diameter $D$ and wall thickness $e$. Real heads are complex enough that $c$ is usually fitted from experiment, for example from the dwell-time sweep in Section 3.4.

**Example:** $L = 5\ \text{mm}$ and $c = 1200\ \text{m/s}$ give $t_{AL} = 4.17\ \mu\text{s}$. Dwell times in the low-microsecond range are typical for industrial heads, and the exact value is head-specific.

#### 2.3 Lumped-Element Model

A useful first-order model treats the channel and nozzle as acoustic mass $M$, compliance $C$ and resistance $R$:

$$M\dot q + Rq + \frac{1}{C}\int q\,dt = p(t)$$

- Natural (Helmholtz-type) angular frequency: $\omega_0 = 1/\sqrt{MC}$
- Damping ratio: $\zeta = \dfrac{R}{2}\sqrt{\dfrac{C}{M}}$
- After a pulse, the meniscus rings as $e^{-\zeta\omega_0 t}$. This ringing is the **residual oscillation** that the cancellation pulse in Section 3 suppresses.

Higher viscosity raises $R$ and damping, which makes the head less sensitive to timing but needs higher voltage for the same velocity.

#### 2.4 Air Bubbles and Compressibility

A small free-gas fraction makes the fluid dramatically more compressible and absorbs the pressure pulse. Wood's equation gives the mixture sound speed:

$$\frac{1}{\rho_m c_m^2} = \frac{\alpha}{\rho_g c_g^2} + \frac{1-\alpha}{\rho_l c_l^2}, \qquad \rho_m = \alpha\rho_g + (1-\alpha)\rho_l$$

**Example:** with $\alpha = 10^{-3}$ (0.1% gas by volume), $\rho_g c_g^2 \approx \gamma p = 1.4\times10^5\ \text{Pa}$ and a liquid with $c_l = 1400\ \text{m/s}$, the mixture sound speed falls from 1400 m/s to about 346 m/s. The acoustic length lengthens, the optimal dwell shifts, and the drop weakens or stops. This is why a nozzle that was well tuned can fail abruptly when a bubble enters.

---

### 3. Jetting Waveform Design

#### 3.1 Anatomy of a Pull–Push Trapezoidal Waveform

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="700" height="330" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect width="700" height="330" fill="#ffffff" stroke="#cccccc" />
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold">Pull-Push Trapezoidal Jetting Waveform (svg_diagram)</text>
<line x1="60" y1="45" x2="60" y2="270" stroke="#333333" stroke-width="1.5" />
<line x1="60" y1="270" x2="680" y2="270" stroke="#333333" stroke-width="1.5" />
<text x="680" y="286" text-anchor="end" font-size="11">time</text>
<text x="66" y="55" font-size="11">drive voltage</text>
<line x1="60" y1="150" x2="680" y2="150" stroke="#999999" stroke-dasharray="4 4" />
<text x="56" y="154" text-anchor="end" font-size="11">V_idle</text>
<text x="56" y="74" text-anchor="end" font-size="11">V_peak</text>
<text x="56" y="224" text-anchor="end" font-size="11">V_low</text>
<polyline fill="none" stroke="#0b5ed7" stroke-width="2.5" points="60,150 100,150 130,220 230,220 260,70 310,70 340,150 400,150 410,150 420,175 450,175 460,150 680,150" />
<text x="140" y="195" font-size="11">Pull (fill)</text>
<text x="238" y="120" text-anchor="end" font-size="11">Push (eject)</text>
<text x="285" y="62" text-anchor="middle" font-size="11">Hold</text>
<text x="345" y="110" font-size="11">Return</text>
<text x="435" y="195" text-anchor="middle" font-size="11">Cancel pulse</text>
<text x="560" y="140" text-anchor="middle" font-size="11" fill="#666666">meniscus settles (idle)</text>
<line x1="130" y1="238" x2="230" y2="238" stroke="#d9480f" stroke-width="1.5" />
<line x1="130" y1="232" x2="130" y2="244" stroke="#d9480f" stroke-width="1.5" />
<line x1="230" y1="232" x2="230" y2="244" stroke="#d9480f" stroke-width="1.5" />
<text x="180" y="256" text-anchor="middle" font-size="11" fill="#d9480f">dwell = L/c</text>
<line x1="100" y1="300" x2="640" y2="300" stroke="#555555" stroke-width="1.5" />
<line x1="100" y1="294" x2="100" y2="306" stroke="#555555" stroke-width="1.5" />
<line x1="640" y1="294" x2="640" y2="306" stroke="#555555" stroke-width="1.5" />
<text x="370" y="320" text-anchor="middle" font-size="11">Firing period 1/f: residual oscillation must settle before the next pulse</text>
</svg>

Polarity conventions differ between heads, so the figure shows relative actuator motion rather than a specific polarity. The logic is the same everywhere:

| Segment | Purpose | Main control parameters |
| --- | --- | --- |
| Pull (fill) edge | Expands the chamber, draws the meniscus inward, creates a rarefaction wave | Rise time $t_r$, amplitude |
| Dwell | Lets the rarefaction wave travel to the channel end and reflect with a compressive sign | Dwell time, ideally near $L/c$ |
| Push (eject) edge | Compresses the chamber just as the reflected wave arrives, so the two pressure contributions add | Fall time $t_f$, amplitude $V_{peak}$ |
| Hold | Maintains the pressure state while the drop leaves | Hold time |
| Return and cancel pulse | Damps residual ringing and shapes the ligament tail | Timing near $2\,t_{AL}$ after the push, amplitude |

Reinforcing the push with the reflected wave is why efficiency peaks near a dwell of $L/c$. Pulse width tuned this way produces the highest velocity per volt.

#### 3.2 Amplitude, Velocity and Volume

Above the ejection threshold, drop velocity is approximately linear in drive amplitude:

$$v \approx k\,(V - V_{th})$$

where $k$ is an experimentally fitted gain (m/s per volt) and $V_{th}$ is the threshold voltage. Drop volume rises with amplitude and also depends on dwell and edge slew. In practice:

- Choose a velocity target that leaves margin above $v_{min}$ but does not drive the tail into satellite breakup. Values of a few m/s up to roughly 10 m/s are common, depending on head and stand-off.
- **Per-nozzle voltage trim** equalizes velocity across a head. With an illustrative $k = 0.2\ \text{m/s per V}$, a nozzle that measures 6.3 m/s against a 7.0 m/s target needs about $\Delta V = 0.7/0.2 = 3.5\ \text{V}$.

#### 3.3 Effect of Edge Slew and Cancellation

- **Fast push edge:** higher velocity and a longer, thinner tail, so satellite risk rises.
- **Slower push edge:** lower velocity per volt and a shorter tail. This is a common satellite lever, at the cost of drive efficiency.
- **Cancellation pulse:** a small opposing pulse about $2\,t_{AL}$ after the main push damps residual oscillation, which allows higher firing frequency, and can also trim the ligament.
- **Sub-threshold meniscus conditioning pulses:** small vibrations that do not eject a drop and keep the meniscus mobile. They are used to prevent drying or skinning at the nozzle, and are common with fast-drying fluids and particle-laden fluids.

The detailed effect of each lever is head- and fluid-specific, so confirm it with drop-watching.

#### 3.4 Waveform Tuning Procedure

```mermaid
flowchart TD
    A["Characterize fluid: viscosity vs T, surface tension, density, sound speed"] --> B["Select jetting temperature and compute Oh, Z, We"]
    B --> C["Dwell sweep: find maximum velocity per volt"]
    C --> D["Set amplitude for target velocity"]
    D --> E["Tune edge slew rates for tail control"]
    E --> F{"Satellites or mist present?"}
    F -- "Yes" --> G["Adjust fall slope, cancel pulse, temperature or viscosity"]
    G --> E
    F -- "No" --> H["Add cancellation pulse and verify residual damping"]
    H --> I["Frequency sweep: velocity, volume, directionality vs f"]
    I --> J["Multi-drop grayscale merge check"]
    J --> K["Per-nozzle trim and long-run stability test"]
    K --> L["Release waveform with monitoring limits"]
```

#### 3.5 Multi-Pulse Waveforms and Grayscale

Several sub-pulses per pixel produce several sub-drops that merge in flight into one larger drop, giving variable volume per pixel (grayscale). For merging, each following sub-drop must be faster than the one before. If sub-drop 1 has velocity $v_1$ and sub-drop 2 (launched $\Delta t$ later) has velocity $v_2 > v_1$:

$$t_c = \frac{v_1\,\Delta t}{v_2 - v_1}, \qquad d_c = v_2\,t_c = \frac{v_1 v_2\,\Delta t}{v_2 - v_1}$$

where $t_c$ is the catch-up time after sub-drop 2 launches and $d_c$ is the distance travelled to merge.

**Example:** $v_1 = 5\ \text{m/s}$, $v_2 = 8\ \text{m/s}$, $\Delta t = 15\ \mu\text{s}$ give $t_c = 25\ \mu\text{s}$ and $d_c = 200\ \mu\text{m}$. Merging completes well inside a 1 mm print gap. If $d_c$ exceeded the gap, the sub-drops would land separately.

#### 3.6 Frequency, Print Speed and Electrical Load

- **Maximum firing frequency** is limited by pulse duration plus the time for ringing and meniscus refill to settle: $f_{max} \approx 1/(T_{pulse} + T_{settle})$.
- **Print speed** follows from firing frequency and dot pitch: $v_{stage} = f\,p$.

**Example:** $T_{pulse} = 12\ \mu\text{s}$ and $T_{settle} = 18\ \mu\text{s}$ give $f_{max} = 33.3\ \text{kHz}$. At 600 dpi ($p = 42.3\ \mu\text{m}$), $v_{stage} = 1.41\ \text{m/s}$.

The actuator is mainly a capacitive load. Dissipated driver power scales roughly as $P \approx n f C V^2$ for $n$ simultaneously firing nozzles. With $n = 1000$, $f = 30\ \text{kHz}$, $C = 300\ \text{pF}$ and $V = 25\ \text{V}$ (illustrative), $P \approx 5.6\ \text{W}$. Heat from drivers and actuators shifts fluid temperature, and with it viscosity, so the head needs temperature control and the drive electronics need adequate current capacity to avoid voltage sag when many nozzles fire at once.

---

### 4. Drop Formation and Satellite Drops

#### 4.1 Formation Sequence

1. **Meniscus retraction** during the pull edge.
2. **Meniscus advance and jet emergence** during the push edge.
3. **Ligament elongation:** the leading mass travels faster than the fluid still feeding from the nozzle.
4. **Tail pinch-off at the nozzle** as capillary forces cut the tail from the nozzle meniscus.
5. **Ligament breakup:** Rayleigh–Plateau-type necking and end-pinching can detach one or more satellites.
6. **Satellite fate:** the satellite merges with the main drop, lands separately, or becomes airborne mist.

Satellite formation is promoted by high $Z$ (low viscosity), high velocity, a fast push edge and a long ligament. Fluids with viscoelastic additives, such as high-molecular-weight polymers, can suppress satellites by stabilizing the filament. That change also affects rheology and cure, so it is a formulation decision.

#### 4.2 Satellite Fates

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" width="700" height="340" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect width="700" height="340" fill="#ffffff" stroke="#cccccc" />
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold">Drop Flight Morphologies and Satellite Fate (svg_diagram)</text>
<line x1="40" y1="45" x2="40" y2="305" stroke="#333333" stroke-width="3" />
<text x="40" y="324" text-anchor="middle" font-size="11">Nozzle plate</text>
<line x1="660" y1="45" x2="660" y2="305" stroke="#333333" stroke-width="3" />
<text x="660" y="324" text-anchor="middle" font-size="11">Substrate</text>
<text x="60" y="58" font-size="12" font-weight="bold">A. Satellite faster than main drop: merges in flight</text>
<line x1="455" y1="105" x2="500" y2="105" stroke="#0b5ed7" stroke-width="3" />
<circle cx="512" cy="105" r="11" fill="#0b5ed7" />
<circle cx="440" cy="105" r="4" fill="#0b5ed7" />
<line x1="505" y1="80" x2="555" y2="80" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowhead)" />
<text x="530" y="74" text-anchor="middle" font-size="11">v_m</text>
<line x1="435" y1="88" x2="500" y2="88" stroke="#d9480f" stroke-width="1.5" marker-end="url(#arrowhead)" />
<text x="440" y="82" font-size="11" fill="#d9480f">v_s &gt; v_m</text>
<text x="60" y="143" font-size="12" font-weight="bold">B. Satellite slower than main drop: trails and lands late (placement error)</text>
<line x1="455" y1="190" x2="500" y2="190" stroke="#0b5ed7" stroke-width="3" />
<circle cx="512" cy="190" r="11" fill="#0b5ed7" />
<circle cx="440" cy="190" r="4" fill="#0b5ed7" />
<line x1="505" y1="165" x2="555" y2="165" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowhead)" />
<text x="530" y="159" text-anchor="middle" font-size="11">v_m</text>
<line x1="435" y1="173" x2="470" y2="173" stroke="#d9480f" stroke-width="1.5" marker-end="url(#arrowhead)" />
<text x="440" y="167" font-size="11" fill="#d9480f">v_s &lt; v_m</text>
<text x="60" y="228" font-size="12" font-weight="bold">C. Satellite-free: tail retracts into main drop (higher Oh or tuned push edge)</text>
<line x1="490" y1="275" x2="501" y2="275" stroke="#0b5ed7" stroke-width="3" />
<circle cx="512" cy="275" r="11" fill="#0b5ed7" />
<line x1="505" y1="250" x2="555" y2="250" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowhead)" />
<text x="530" y="244" text-anchor="middle" font-size="11">v_m</text>
</svg>

#### 4.3 Quantifying Merging and Landing Lag

**Merging condition.** Suppose a satellite forms a gap $g$ behind the main drop, with velocities $v_s$ and $v_m$:

- If $v_s > v_m$, the catch-up time is $t_c = g/(v_s - v_m)$ and the satellite travels $v_s t_c$ to merge. Merging helps only if this distance is less than the remaining flight path.
- If $v_s \le v_m$, the satellite never catches the main drop.

**Example:** $g = 60\ \mu\text{m}$, $v_m = 7\ \text{m/s}$, $v_s = 9\ \text{m/s}$ give $t_c = 30\ \mu\text{s}$ and the satellite travels 270 µm, merging well inside a 1 mm gap.

**Landing lag and misregistration.** Drops inherit the head's lateral motion, so a drop that flies longer lands farther along the print direction relative to its launch point. For stand-off $h$ and stage speed $v_{stage}$, the landing offset between the main drop and a slower satellite is:

$$\Delta x = v_{stage}\left(\frac{h}{v_s} - \frac{h}{v_m}\right)$$

**Example:** $h = 1\ \text{mm}$, $v_m = 7\ \text{m/s}$, $v_s = 5\ \text{m/s}$ and $v_{stage} = 1\ \text{m/s}$ give flight times of 142.9 µs and 200 µs. The offset is 57.1 µm, about 1.35 pixels at 600 dpi. A satellite like this produces a visible ghost dot in the print direction.

#### 4.4 Mist

Very small satellites lose momentum quickly through air drag and may never land. The resulting aerosol:

- deposits on the nozzle plate, where it causes wetting and deflection
- coats optics, sensors and UV lamps
- can be charged by triboelectric or field effects, so it can be steered by stray fields (details are system-specific)

#### 4.5 Satellite Mitigation Levers

| Lever | Typical effect | Trade-off |
| --- | --- | --- |
| Lower drive amplitude (velocity) | Shorter tail, fewer satellites | Lower velocity, worse directionality margin |
| Slower push-edge slew | Reduces tail stretching | Lower efficiency per volt |
| Tuned cancellation or tail-cutting pulse | Truncates or retracts the ligament | Needs fine timing, fluid-dependent |
| Higher viscosity (lower jetting temperature or formulation change) | Lower $Z$, damped ligament | Higher drive voltage, narrower frequency window |
| Viscoelastic or surfactant formulation tuning | Stabilizes filament or changes breakup | Changes rheology, cure and wetting |
| Shorter print gap | Less flight time for satellites to diverge | Closer to substrate or part surface, collision risk |
| Waveform-matched merging (satellite faster than main) | Satellites merge in flight | Needs precise velocity control |

#### 4.6 Measuring Drop Behavior

- **Stroboscopic drop imaging** (a drop-watcher): a camera and a light source flashed with variable delay after the firing trigger give velocity, volume, tail length, satellite count and angle.
- **Gravimetric calibration:** weigh a large number of drops to get mean volume.
- **Printed test patterns:** line and dot patterns reveal misdirection, satellites and missing nozzles at the substrate.

---

### 5. Reliability

#### 5.1 Failure Modes

| Failure mode | Symptom | Typical root causes | Detection | Mitigation |
| --- | --- | --- | --- | --- |
| Nozzle clogging | Missing or weak nozzle | Particles, agglomerates, dried or cured material | Nozzle check pattern, drop-watching | Filtration, purge, wipe, spit, storage capping |
| Air ingestion or bubbles | Sudden weak or dead nozzle, velocity change | Dissolved gas, cavitation, meniscus ingestion | Self-sensing (where available), drop-watching | Degassing, controlled meniscus pressure, recirculation |
| Nozzle plate wetting or flooding | Misdirected or blocked jets | Fluid accumulation, aerosol deposition | Visual inspection, test patterns | Anti-wetting coating, wiping, mist control |
| Misdirection | Placement error | Asymmetric wetting, partial blockage | Drop-watching, test pattern | Cleaning, nozzle plate maintenance |
| Meniscus drying | First-drop failure after idle | Evaporation or skinning at nozzle | Test pattern after idle | Sub-threshold conditioning pulses, pre-print spitting |
| Thermal drift | Velocity and volume drift | Viscosity change, driver heating | Temperature logging, velocity monitoring | Temperature control, voltage compensation |
| Crosstalk | Pattern-dependent velocity and volume | Fluidic and structural coupling, voltage sag | Pattern tests | Compensated waveforms, timing offsets, adequate drive current |
| Stray UV curing (photopolymers) | Nozzle blockage by cured material | Reflected or leaked UV | Inspect nozzle, blockage trend | Shielding, low-reflection geometry, UV-blocking baffles |
| Actuator degradation | Weak actuators, electrical faults | Fatigue, depolarization, electrode damage | Impedance and capacitance monitoring | Operate within rated voltage and temperature |
| Particle sedimentation (suspensions) | Density and nozzle blockage | Settling, agglomeration | Concentration checks | Recirculation, agitation, particle size control |

Piezo materials can depolarize if exposed to temperatures approaching their Curie temperature or to excessive reverse voltage, so thermal and electrical limits matter for actuator life. Particle size in suspensions is commonly kept well below the nozzle diameter (often more than an order of magnitude smaller, as a rule of thumb) to limit clogging.

For a suspension particle of radius $r$, Stokes settling velocity is:

$$v_s = \frac{2\,(\rho_p - \rho_f)\,g\,r^2}{9\,\eta}$$

**Example:** a 100 nm radius ceramic particle ($\rho_p = 6000\ \text{kg/m}^3$) in a fluid with $\rho_f = 1000\ \text{kg/m}^3$ and $\eta = 10\ \text{mPa·s}$ settles at about $1.1\times10^{-8}\ \text{m/s}$ (about 39 µm per hour). Slow, but over hours of idle time it produces gradient and local concentration change, so recirculating heads are common for such fluids.

#### 5.2 Consequences for Part Quality

- **Placement error:** velocity error $\epsilon$ at stand-off $h$ gives $\Delta x \approx v_{stage}\,h\,\epsilon / v$. With 5% velocity error, $h = 1\ \text{mm}$, $v = 7\ \text{m/s}$ and $v_{stage} = 1\ \text{m/s}$, $\Delta x \approx 7.1\ \mu\text{m}$.
- **Directionality error:** a jet angle $\theta$ at stand-off $h$ gives $\Delta x = h\tan\theta \approx h\theta$. With $\theta = 10\ \text{mrad}$ and $h = 1\ \text{mm}$, the error is 10 µm.
- **Missing nozzles:** a void line along the print direction creates a weak or defective layer region that can propagate through layers and cause anisotropic defects or delamination.
- **Volume error:** accumulates as layer thickness error unless corrected, for example by a planarizing roller or blade that removes excess material in some material jetting systems.

**Probability of at least one missing nozzle.** If each of $N$ nozzles has independent failure probability $p$ per pass:

$$P_{\ge 1} = 1 - (1-p)^N$$

With $N = 1000$ and $p = 0.1\%$, $P_{\ge 1} = 0.632$. At production nozzle counts, a missing nozzle is routine, so detection and compensation are design requirements.

**Interlaced multi-pass printing.** If a line is printed over $k$ passes by different nozzles, one dead nozzle removes only about $1/k$ of that line's dots. For $k = 4$ that is a 25% loss instead of 100%, and neighbor nozzles in later passes can be assigned to fill the gap.

#### 5.3 Nozzle Health Management Loop

```mermaid
flowchart TD
    A["Print layer"] --> B["Monitor: nozzle check pattern, drop-watch, self-sensing"]
    B --> C{"All nozzles healthy?"}
    C -- "Yes" --> A
    C -- "No" --> D["Spit and purge"]
    D --> E["Wipe nozzle plate"]
    E --> F["Recheck"]
    F --> G{"Recovered?"}
    G -- "Yes" --> A
    G -- "No" --> H["Compensate: neighbor nozzles, multi-pass reassignment"]
    H --> I{"Within quality limits?"}
    I -- "Yes" --> A
    I -- "No" --> J["Pause build, service or replace head"]
```

Some heads provide piezo self-sensing, which reads the actuator's electrical response to the residual oscillation and can flag air, blockage or an abnormal meniscus. Availability and sensitivity depend on the head and drive electronics.

#### 5.4 Fluid Handling

- **Filtration:** inline filters with pore size well below the nozzle diameter protect against particles. The filter must be matched to any suspended solids.
- **Degassing:** removes dissolved gas that would form bubbles under cavitation or temperature rise.
- **Meniscus pressure control:** a slight negative gauge pressure (head-dependent) holds the meniscus at the nozzle and prevents weeping.
- **Temperature control:** keeps viscosity within the waveform's design window, since per-kelvin sensitivity is several percent as shown in Section 1.4.
- **Recirculation:** flows fluid past the nozzles to remove bubbles and keep particles suspended.
- **UV control (photopolymers):** keeps light off the nozzle plate and fluid path.

#### 5.5 Qualification Test Plan

| Test | Measured quantities | Purpose |
| --- | --- | --- |
| Dwell sweep | Velocity and volume vs. dwell | Find optimum dwell and effective $c$ |
| Voltage sweep | Velocity, volume, satellite count vs. $V$ | Find operating window |
| Frequency sweep | Velocity, volume, directionality vs. $f$ | Find stable frequency limit |
| Temperature sweep | Velocity vs. $T$ | Quantify viscosity sensitivity |
| Idle recovery | First-drop velocity vs. idle time | Check meniscus drying |
| Pattern dependence | Velocity vs. number of firing neighbors | Check crosstalk and voltage sag |
| Long-run test | Nozzle-out count, velocity drift, mist | Estimate production reliability |
| Cure and contamination check | Nozzle clogging events with UV on | Verify UV shielding |

---

### 6. Worked Calculation

```python
import math

# Illustrative fluid and head parameters
rho, eta, sigma = 1100.0, 0.010, 0.030   # kg/m^3, Pa*s, N/m
d, v = 20e-6, 7.0                        # nozzle diameter (m), drop velocity (m/s)

Re = rho * v * d / eta
We = rho * v**2 * d / sigma
Oh = eta / math.sqrt(rho * sigma * d)
Z = 1.0 / Oh
v_min = math.sqrt(4 * sigma / (rho * d))
vol_pl = math.pi / 6 * d**3 / 1e-15      # picolitres

r = d / 2
omega = 0.343 * math.sqrt(sigma / (rho * r**3))
t_cap = math.sqrt(rho * r**3 / sigma)

# Acoustic length
L, c = 5e-3, 1200.0
t_al = L / c

# Multi-drop merging
v1, v2, dt = 5.0, 8.0, 15e-6
t_c = v1 * dt / (v2 - v1)
d_c = v2 * t_c

# Satellite landing lag
h, v_m, v_s, v_stage = 1e-3, 7.0, 5.0, 1.0
dx_sat = v_stage * (h / v_s - h / v_m)
pitch = 25.4e-3 / 600

# Frequency and speed
f_max = 1.0 / (12e-6 + 18e-6)
v_print = f_max * pitch

# Bubble sound speed (Wood's equation)
alpha, gp, rho_l, c_l = 1e-3, 1.4e5, 1100.0, 1400.0
comp = alpha / gp + (1 - alpha) / (rho_l * c_l**2)
rho_m = (1 - alpha) * rho_l + alpha * 1.2
c_m = 1.0 / math.sqrt(rho_m * comp)

print(f"Re={Re:.1f} We={We:.1f} Oh={Oh:.3f} Z={Z:.2f}")
print(f"v_min={v_min:.2f} m/s, drop volume={vol_pl:.1f} pL")
print(f"capillary time={t_cap*1e6:.1f} us, Rayleigh time={1e6/omega:.1f} us")
print(f"acoustic length={t_al*1e6:.2f} us")
print(f"merge: t_c={t_c*1e6:.0f} us, d_c={d_c*1e6:.0f} um")
print(f"satellite landing offset={dx_sat*1e6:.1f} um ({dx_sat/pitch:.2f} pixels)")
print(f"f_max={f_max/1e3:.1f} kHz, print speed={v_print:.2f} m/s")
print(f"bubble mixture sound speed={c_m:.0f} m/s")
```

**Output**

```plaintext
Re=15.4 We=35.9 Oh=0.389 Z=2.57
v_min=2.34 m/s, drop volume=4.2 pL
capillary time=6.1 us, Rayleigh time=17.6 us
acoustic length=4.17 us
merge: t_c=25 us, d_c=200 um
satellite landing offset=57.1 um (1.35 pixels)
f_max=33.3 kHz, print speed=1.41 m/s
bubble mixture sound speed=346 m/s
```

---

**Key Points**

- Drop ejection is governed by $Re$, $We$ and $Oh$ (or $Z = 1/Oh$). Reported printable windows are roughly $1 < Z < 10$ to $4 < Z < 14$, and ejection needs $We > 4$.
- The waveform exploits channel acoustics: dwell near $L/c$ reinforces the push, and a cancellation pulse damps ringing so higher frequencies are possible.
- Velocity is approximately linear in amplitude above threshold, so per-nozzle voltage trim equalizes a head.
- Satellites arise from ligament breakup. They help only if they are faster than the main drop and merge before landing. Slower satellites cause misregistration and mist.
- Placement error scales with stand-off, stage speed and velocity or direction error.
- Bubbles, clogging, wetting, thermal drift and stray UV are the dominant reliability threats, and a monitor, recover, compensate loop manages them.
- At production nozzle counts, a missing nozzle is statistically routine, so interlaced multi-pass printing and nozzle compensation are required.

**Conclusion**

Jetting quality comes from three layers working together. The fluid sets the physical window ($Oh$, viscosity, surface tension). The waveform uses the head's acoustics to hit target velocity and volume while controlling the ligament. Reliability engineering (fluid conditioning, temperature control, monitoring and compensation) keeps that tuned state stable over a build. A waveform that looks perfect on a drop-watcher can still fail in production if temperature drifts, bubbles form or a nozzle degrades, so qualification and in-process monitoring are part of the waveform design.

**Related Topics**

- Piezoelectric actuator physics and head architectures (bend, shear, push, squeeze)
- Lumped-element and CFD modeling of drop formation (volume-of-fluid, level-set)
- Printhead drive electronics and waveform generation hardware
- Grayscale and multi-material drop placement strategies
- Photopolymer rheology and cure kinetics in jetted layers
- Nanoparticle and molten-metal jetting physics
- Nozzle health monitoring and self-sensing methods
- Defect compensation in print path planning (interlacing, nozzle substitution)
- Planarization and layer-height control in material jetting