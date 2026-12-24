## Three-Phase Induction Motor Theory


### Overview

The three-phase induction motor (also called an asynchronous motor) is the dominant electromechanical actuator in industrial automation. It converts three-phase AC electrical power into mechanical rotation using electromagnetic induction. There is no electrical connection between the stator and the rotor; the rotor current is *induced* by the stator's rotating magnetic field.

PLCs control these motors through contactors, motor starters, soft starters, and variable frequency drives (VFDs). Understanding motor theory is essential for writing correct start/stop logic, interpreting drive parameters (speed, torque, slip, current), sizing protection, and troubleshooting faults.

**Key Points**

- Three-phase induction motors are rugged, low-maintenance, and inexpensive relative to other motor types.
- Torque is produced only when the rotor speed differs from the synchronous speed; this difference is called slip.
- Speed is set primarily by supply frequency and pole count; torque is set by the flux and rotor current.
- Starting current is typically 5–8 times full-load current (design-dependent), which drives most starting-method and PLC interlock decisions.

---

### Construction

An induction motor has two principal assemblies separated by a small air gap (typically 0.3–2 mm depending on size).

#### Stator

- **Frame**: cast iron, aluminum, or fabricated steel; provides mechanical support and heat dissipation.
- **Laminated core**: thin silicon-steel sheets stacked to reduce eddy-current losses. Slots on the inner bore hold the windings.
- **Three-phase winding**: three sets of coils displaced 120 electrical degrees from one another, connected in wye (star, Y) or delta (Δ). Terminals are brought out to a terminal box, labeled U1/V1/W1 and U2/V2/W2 (IEC) or T1–T6 (NEMA).

#### Rotor

Two types exist:

| Feature | Squirrel-Cage Rotor | Wound-Rotor (Slip-Ring) Rotor |
| --- | --- | --- |
| Rotor conductors | Aluminum or copper bars short-circuited by end rings | Three-phase insulated winding brought out to slip rings |
| External access | None | Via brushes and slip rings (external resistors possible) |
| Cost and maintenance | Low; no brushes | Higher; brush and ring wear |
| Starting torque control | Set by rotor bar design (NEMA/IEC design classes) | Adjustable via external rotor resistance |
| Typical use | Pumps, fans, conveyors, compressors (the vast majority of applications) | Legacy heavy-start loads, cranes, some large mills |

#### Other Components

- Bearings, shaft, and end shields
- Cooling fan (on TEFC motors, shaft-mounted)
- Nameplate (critical data for PLC and drive configuration)

---

### The Rotating Magnetic Field

#### Principle

When three balanced sinusoidal currents, each displaced by 120°, flow through three windings physically displaced by 120° in space, the resultant magnetic field has constant magnitude and rotates at a fixed speed. This is the *rotating magnetic field* (RMF).

For phase currents:

$$i_a = I_m \sin(\omega t)$$



$$i_b = I_m \sin(\omega t - 120^\circ)$$



$$i_c = I_m \sin(\omega t - 240^\circ)$$

the three pulsating fluxes combine into a single flux vector of magnitude $\tfrac{3}{2}\Phi_m$ rotating at angular velocity $\omega$ (electrical rad/s).

#### Synchronous Speed

The RMF rotates at synchronous speed:

$$N_s = \frac{120 f}{P}$$

where:

- $N_s$ = synchronous speed (rpm)
- $f$ = supply frequency (Hz)
- $P$ = number of poles (must be even)

**Reference table (50 Hz and 60 Hz)**

| Poles | Ns at 50 Hz (rpm) | Ns at 60 Hz (rpm) |
| --- | --- | --- |
| 2 | 3000 | 3600 |
| 4 | 1500 | 1800 |
| 6 | 1000 | 1200 |
| 8 | 750 | 900 |

#### Direction of Rotation

The RMF rotates in the direction of the phase sequence (A→B→C is one direction; swapping any two supply leads reverses it). This is the basis of forward/reverse motor control: a PLC reversing starter swaps two phases using two mutually interlocked contactors.

```mermaid
flowchart LR
    A[Three-phase supply] --> B[Stator windings 120 deg apart]
    B --> C[Rotating magnetic field at Ns]
    C --> D[Flux cuts rotor conductors]
    D --> E[Voltage induced in rotor - Faraday's law]
    E --> F[Rotor current flows in closed bars]
    F --> G[Force on conductors - Lorentz force]
    G --> H[Torque - rotor follows field]
    H --> I[Rotor speed Nr < Ns]
    I --> J[Slip persists so induction continues]
```

---

### Operating Principle

1. The stator RMF sweeps past the stationary rotor conductors.
2. By Faraday's law, an EMF is induced in the rotor conductors (relative motion between field and conductors).
3. Because the rotor circuit is closed (shorted bars), rotor current flows.
4. By Lenz's law, the direction of the induced current opposes the cause: the relative motion. The rotor therefore experiences a force that makes it chase the field.
5. The rotor accelerates toward $N_s$ but can never reach it in motoring operation. At $N_r = N_s$ there would be no relative motion, no induced EMF, no rotor current, and no torque.

---

### Slip

Slip is the fractional speed difference between the field and the rotor:

$$s = \frac{N_s - N_r}{N_s}$$

Equivalent forms:

$$N_r = N_s (1 - s)$$



$$f_r = s f$$

where $f_r$ is the rotor current frequency.

| Condition | Slip | Rotor frequency |
| --- | --- | --- |
| Standstill (locked rotor, at start) | $s = 1$ | $f_r = f$ |
| Rated load (typical) | $s \approx 0.02$ to $0.06$ | ~1–3 Hz at 50/60 Hz supply |
| No load | $s \approx 0.001$ to $0.005$ | Very low |
| Synchronous (ideal, unreachable in motoring) | $s = 0$ | $0$ |

**Example: Slip and Rotor Speed**

A 4-pole, 60 Hz motor has a nameplate speed of 1750 rpm.

$$N_s = \frac{120 \times 60}{4} = 1800 \text{ rpm}$$



$$s = \frac{1800 - 1750}{1800} = 0.0278 \;(2.78\%)$$



$$f_r = 0.0278 \times 60 = 1.67 \text{ Hz}$$

**Output**

- Synchronous speed: 1800 rpm
- Slip: 2.78%
- Rotor frequency: about 1.67 Hz

---

### Equivalent Circuit

The per-phase equivalent circuit models the motor like a rotating transformer.

Parameters:

- $R_1$, $X_1$: stator resistance and leakage reactance
- $R_c$, $X_m$: core-loss resistance and magnetizing reactance (shunt branch)
- $R_2'$, $X_2'$: rotor resistance and leakage reactance referred to the stator
- $s$: slip

The rotor branch has an effective resistance $R_2'/s$, which can be split into two parts:

$$\frac{R_2'}{s} = R_2' + R_2'\,\frac{1-s}{s}$$

The second term, $R_2'\,\frac{1-s}{s}$, represents the electrical equivalent of the mechanical load (power converted to shaft power).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" role="img" aria-label="Per-phase equivalent circuit of a three-phase induction motor">
<title>Per-Phase Equivalent Circuit (svg_diagram)</title>
<rect x="0" y="0" width="760" height="300" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold">Per-Phase Equivalent Circuit (svg_diagram)</text>

<line x1="40" y1="90" x2="100" y2="90" stroke="#000" stroke-width="2" />
<rect x="100" y="76" width="60" height="28" fill="#e8f0fe" stroke="#000" />
<text x="130" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">R1</text>
<line x1="160" y1="90" x2="200" y2="90" stroke="#000" stroke-width="2" />
<rect x="200" y="76" width="60" height="28" fill="#fde8e8" stroke="#000" />
<text x="230" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">jX1</text>
<line x1="260" y1="90" x2="320" y2="90" stroke="#000" stroke-width="2" />

<circle cx="320" cy="90" r="4" fill="#000" />

<line x1="320" y1="90" x2="320" y2="130" stroke="#000" stroke-width="2" />
<rect x="290" y="130" width="60" height="28" fill="#fde8e8" stroke="#000" />
<text x="320" y="149" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">jXm</text>
<line x1="320" y1="158" x2="320" y2="230" stroke="#000" stroke-width="2" />

<line x1="320" y1="90" x2="380" y2="90" stroke="#000" stroke-width="2" />
<rect x="380" y="76" width="70" height="28" fill="#fde8e8" stroke="#000" />
<text x="415" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">jX2'</text>
<line x1="450" y1="90" x2="490" y2="90" stroke="#000" stroke-width="2" />
<rect x="490" y="76" width="90" height="28" fill="#e8f0fe" stroke="#000" />
<text x="535" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">R2'/s</text>
<line x1="580" y1="90" x2="620" y2="90" stroke="#000" stroke-width="2" />
<line x1="620" y1="90" x2="620" y2="230" stroke="#000" stroke-width="2" />

<line x1="40" y1="230" x2="620" y2="230" stroke="#000" stroke-width="2" />
<line x1="40" y1="90" x2="40" y2="230" stroke="#000" stroke-width="2" />
<text x="30" y="165" text-anchor="end" font-family="Arial, sans-serif" font-size="13">V1</text>
<text x="335" y="200" font-family="Arial, sans-serif" font-size="12">magnetizing branch</text>
<text x="535" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">rotor branch (referred)</text>
<text x="130" y="60" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">stator branch</text>
<text x="380" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">Core-loss resistance Rc omitted for clarity (in parallel with jXm)</text>
</svg>

---

### Power Flow and Losses

Power flows from the electrical input through the air gap to the shaft:

$$P_{in} = \sqrt{3}\, V_L I_L \cos\phi$$



$$P_{ag} = P_{in} - P_{scl} - P_{core}$$



$$P_{rcl} = s\, P_{ag}$$



$$P_{mech} = (1-s)\, P_{ag}$$



$$P_{out} = P_{mech} - P_{fw}$$

where:

- $P_{scl}$ = stator copper loss ($3 I_1^2 R_1$)
- $P_{core}$ = core (iron) loss
- $P_{ag}$ = air-gap power
- $P_{rcl}$ = rotor copper loss
- $P_{fw}$ = friction and windage loss

A useful ratio follows directly:

$$P_{ag} : P_{rcl} : P_{mech} = 1 : s : (1-s)$$

This shows why high-slip operation (for example, heavily loaded or VFD-limited at low speed without derating) is inefficient: a fraction $s$ of air-gap power is dissipated as heat in the rotor.

$$\eta = \frac{P_{out}}{P_{in}}$$

```mermaid
flowchart LR
    A[P_in electrical input] --> B[Stator copper loss]
    A --> C[Core loss]
    A --> D[P_ag air-gap power]
    D --> E[Rotor copper loss = s x P_ag]
    D --> F[P_mech = 1-s x P_ag]
    F --> G[Friction and windage]
    F --> H[P_out shaft output]
```

---

### Torque

#### Torque–Power Relationship

$$T = \frac{P_{mech}}{\omega_r} = \frac{P_{ag}}{\omega_s}$$

with $\omega_s = \frac{2\pi N_s}{60}$ (mechanical rad/s).

For practical units:

$$T\;[\text{N·m}] = \frac{9550 \times P\;[\text{kW}]}{N\;[\text{rpm}]}$$



$$T\;[\text{lb·ft}] = \frac{5252 \times P\;[\text{hp}]}{N\;[\text{rpm}]}$$

#### Torque Equation from the Equivalent Circuit

Using the Thevenin-equivalent of the stator and magnetizing branches ($V_{th}$, $R_{th}$, $X_{th}$):

$$T = \frac{3}{\omega_s}\cdot\frac{V_{th}^2\,(R_2'/s)}{\left(R_{th} + R_2'/s\right)^2 + \left(X_{th} + X_2'\right)^2}$$

Important consequences:

- **Torque is proportional to the square of the applied voltage** ($T \propto V^2$): a 10% voltage sag reduces available torque by about 19%.
- **Maximum (breakdown or pull-out) torque** occurs at slip:

$$s_{max} = \frac{R_2'}{\sqrt{R_{th}^2 + (X_{th} + X_2')^2}}$$

- The value of $T_{max}$ is independent of rotor resistance; only the slip at which it occurs changes. This is why wound-rotor motors can shift the torque peak to standstill by adding external rotor resistance.

#### Low-Slip Approximation

Near rated operation (small $s$), the torque–speed curve is approximately linear:

$$T \approx k\, s$$

This is why the motor speed is nearly constant over the normal load range ("shunt-like" characteristic).

---

### Torque–Speed Characteristic

The torque–speed curve defines starting, pull-up, breakdown, and rated operating points.

Key points:

| Point | Description |
| --- | --- |
| Locked-rotor torque (LRT) | Torque at zero speed ($s=1$); determines whether the load can be started |
| Pull-up torque | Minimum torque during acceleration (the dip before the peak on some designs) |
| Breakdown torque ($T_{max}$) | Peak torque; exceeding it stalls the motor |
| Full-load torque (FLT) | Torque at rated speed and rated power |
| Synchronous speed | Zero torque, $s = 0$ |

Operating regions:

- **Motoring** ($0 < s < 1$): stable region is between the synchronous speed and the breakdown-torque speed.
- **Plugging / braking** ($s > 1$): rotor rotates opposite to the field (for example, phase-swapped while running).
- **Generating** ($s < 0$): rotor is driven above synchronous speed by the load (overhauling loads, regenerative drives), and power flows back to the supply.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" role="img" aria-label="Torque-speed characteristic of a three-phase induction motor">
<title>Torque-Speed Characteristic (svg_diagram)</title>
<rect x="0" y="0" width="700" height="380" fill="#ffffff" stroke="#cccccc" />
<text x="350" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold">Torque-Speed Characteristic (svg_diagram)</text>

<line x1="80" y1="320" x2="640" y2="320" stroke="#000" stroke-width="2" />
<line x1="80" y1="320" x2="80" y2="50" stroke="#000" stroke-width="2" />
<text x="360" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">Rotor speed (0 to Ns)</text>
<text x="30" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" transform="rotate(-90 30 190)">Torque</text>

<path d="M 80 230 C 130 210, 180 130, 260 90 C 320 65, 380 75, 430 120 C 480 170, 530 260, 600 320" fill="none" stroke="#c0392b" stroke-width="3" />

<path d="M 80 300 C 200 295, 400 260, 560 215" fill="none" stroke="#2c3e50" stroke-width="2" stroke-dasharray="6,4" />

<circle cx="80" cy="230" r="5" fill="#c0392b" />
<text x="90" y="222" font-family="Arial, sans-serif" font-size="12">Locked-rotor torque (s = 1)</text>
<circle cx="345" cy="72" r="5" fill="#c0392b" />
<text x="355" y="62" font-family="Arial, sans-serif" font-size="12">Breakdown torque</text>
<circle cx="500" cy="223" r="5" fill="#27ae60" />
<text x="440" y="250" font-family="Arial, sans-serif" font-size="12">Rated point</text>
<text x="600" y="338" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">Ns (s = 0)</text>
<text x="80" y="338" text-anchor="middle" font-family="Arial, sans-serif" font-size="12">0 (s = 1)</text>
<text x="560" y="205" font-family="Arial, sans-serif" font-size="12" fill="#2c3e50">Example load curve</text>
</svg>

---

### Starting Current and Its Implications

At standstill, $s = 1$ and the rotor branch impedance is low, so the motor draws a large inrush current, the *locked-rotor current* (LRC):

- Typically 5–8 × full-load amps (FLA) for standard designs; a NEMA code letter or IEC $I_a/I_n$ ratio on the nameplate gives the specific value.
- Power factor at start is low (about 0.2–0.4) and improves as the motor accelerates.

Consequences for PLC-based control:

- **Overload relay / thermal protection** must tolerate the start transient (trip class 10, 20, or 30 selection by load inertia).
- **Short-circuit protection** (fuses or MCPCB) must not trip on inrush.
- **Staggered starting**: PLC logic typically sequences large motors to avoid simultaneous inrush and voltage dip.
- **Starting method selection** (see the table below).

| Starting Method | Voltage/Current at Start | Notes |
| --- | --- | --- |
| Direct-on-line (DOL) | Full voltage; ~5–8 × FLA | Simplest; one contactor plus overload; used for small motors or stiff supplies |
| Star-delta (Y-Δ) | About 1/3 line current and torque of DOL | Requires six accessible terminals; open transition causes a brief transient at switchover; timer-controlled by PLC |
| Autotransformer | Tapped reduced voltage (for example, 50/65/80%) | Reduced current scales with square of the tap ratio at line side |
| Soft starter | SCR phase-angle ramp | Adjustable ramp/current limit; bypass contactor common |
| VFD | Ramped voltage and frequency | Starts at low current with high torque per amp; also gives speed control |

**Example: Star-Delta Starting Reduction**

If DOL locked-rotor current is 600 A at line, star connection applies $V_L/\sqrt{3}$ to each winding:

$$I_{line,Y} = \frac{I_{line,\Delta}}{3} = \frac{600}{3} = 200\text{ A}$$

Starting torque falls in proportion to voltage squared, which gives $1/3$ of DOL starting torque. The load must be able to accelerate on this reduced torque.

---

### Nameplate Data

Reading the nameplate is essential for configuring PLC I/O, overload relays, and VFD parameters.

| Field | Meaning | PLC/Control Relevance |
| --- | --- | --- |
| Rated voltage (V) | Line voltage for each connection (for example, 230/460 V Δ/Y) | Determines wiring (wye/delta) and drive setup |
| Full-load amps (FLA) | Current at rated output | Overload relay setting; scaling analog current feedback |
| Rated power (kW/hp) | Shaft output at rated conditions | Drive/starter sizing |
| Rated speed (rpm) | Speed at full load | Slip calculation; drive motor-model parameters |
| Frequency (Hz) | Design supply frequency | Drive base frequency |
| Poles / synchronous speed | Derived from rpm and Hz | Speed reference scaling |
| Power factor | Typical value at rated load | Power monitoring, capacitor sizing |
| Efficiency | Rated efficiency (IE1–IE4 class in IEC; NEMA Premium) | Energy calculations |
| Service factor (SF) | Overload capability, for example 1.15 | Overload relay setting per code |
| Insulation class and temp rise | For example, Class F | Thermal limits |
| Enclosure | For example, TEFC, ODP | Environment suitability |
| Duty | S1 continuous, S2/S3 intermittent | Start-frequency limits |
| NEMA design / IEC design N | Torque–speed profile class | Load suitability |

---

### NEMA Design Classes

| Design | Starting Torque | Starting Current | Slip at Rated Load | Typical Applications |
| --- | --- | --- | --- | --- |
| A | Normal | High | Low (< 5%) | Fans, blowers, machine tools |
| B | Normal | Normal (Standard) | Low (< 5%) | General purpose: pumps, fans, conveyors (most common) |
| C | High | Normal | Low | Compressors, loaded conveyors, crushers |
| D | Very high | Low | High (5–13%) | Punch presses, shears, hoists, high-inertia loads |

IEC uses design N (normal), H (high starting torque), and similar designations; exact equivalence to NEMA classes should not be assumed and varies by manufacturer.

---

### Speed Control Theory

Rearranging the speed equation shows three fundamental ways to change speed:

$$N_r = \frac{120 f}{P}(1-s)$$

| Method | Mechanism | Comments |
| --- | --- | --- |
| Change poles $P$ | Pole-changing (Dahlander) windings | Discrete speeds only; two-speed contactor logic is a PLC application |
| Change slip $s$ | Reduced stator voltage or rotor resistance (wound rotor) | Inefficient; high rotor losses |
| Change frequency $f$ | VFD | Continuous, efficient, dominant method |

#### Constant V/Hz Operation

The stator flux is approximately proportional to voltage divided by frequency:

$$\Phi \propto \frac{V}{f}$$

To maintain rated flux (and thus torque capability) while varying speed, a VFD keeps the ratio $V/f$ constant below base frequency. Consequences:

- **Constant-torque region** (below base speed): $V/f$ constant, flux constant, torque capability roughly constant, power proportional to speed.
- **Constant-power (field-weakening) region** (above base speed): voltage saturates at the rated value, $V/f$ falls, flux weakens, available torque decreases roughly as $1/N$, power roughly constant.
- **Low-frequency boost**: stator resistance drop becomes significant at low $f$, so a voltage boost compensates.

```mermaid
flowchart TD
    A[Speed reference from PLC] --> B[VFD]
    B --> C{Below base frequency?}
    C -- Yes --> D[Constant V/Hz: constant torque region]
    C -- No --> E[V limited: field weakening, constant power region]
    D --> F[Motor speed = 120f/P x 1-s]
    E --> F
```

---

### Motor Types Compared (Context)

| Feature | Induction (Squirrel Cage) | Synchronous | DC (Brushed) |
| --- | --- | --- | --- |
| Speed vs load | Nearly constant (slip) | Exactly synchronous | Adjustable by armature voltage |
| Maintenance | Very low | Moderate (exciter/slip rings on wound-field) | Higher (brushes, commutator) |
| Starting | Self-starting | Needs starting aid | Self-starting |
| Cost | Low | Higher | Higher |
| Drive requirement | Optional (VFD for speed control) | Typically drive-based | DC drive |

---

### Practical Considerations for PLC Control

#### Protection

- **Overload**: thermal or electronic overload relays (trip classes 5, 10, 20, 30) protect against sustained overcurrent; settings are based on FLA and service factor.
- **Short circuit**: fuses or motor-circuit protectors sized per applicable electrical codes.
- **Phase loss / phase unbalance**: single-phasing causes the motor to draw high current on the remaining phases; a phase-monitoring relay or electronic overload input to the PLC helps detect it.
- **Undervoltage**: because torque scales with $V^2$, sags can stall a loaded motor.
- **Thermal sensors**: PTC thermistors or RTDs (for example, PT100) embedded in the windings can be read via PLC analog or dedicated relay inputs.

#### Start Frequency Limits

Each start dissipates significant heat in the rotor (roughly equal to the kinetic energy delivered to the load plus rotor losses). Manufacturers specify maximum starts per hour; PLC logic often implements a *starts-per-hour counter* or minimum off-time timer.

#### Reversing and Interlocking

Reversal swaps two supply phases. The PLC program must ensure forward and reverse contactors are never energized simultaneously (a phase-to-phase short circuit). Best practice combines software interlocks with hardware (mechanical or auxiliary-contact) interlocks, and adds a dwell time so that the rotor decelerates before reversing to limit plugging current.

#### Power Factor and Efficiency

- Lightly loaded induction motors have poor power factor because magnetizing current is largely constant.
- Efficiency typically peaks at 75–100% of rated load [behavior varies by design].

---

### Example: Calculating Key Motor Quantities

**Example**

A 4-pole, 460 V, 60 Hz, 30 kW motor has a nameplate speed of 1770 rpm, efficiency 92%, power factor 0.87.

1. Synchronous speed:

$$N_s = \frac{120 \times 60}{4} = 1800 \text{ rpm}$$

2. Slip:

$$s = \frac{1800 - 1770}{1800} = 0.0167 \;(1.67\%)$$

3. Rated shaft torque:

$$T = \frac{9550 \times 30}{1770} \approx 161.9 \text{ N·m}$$

4. Input power:

$$P_{in} = \frac{30}{0.92} \approx 32.61 \text{ kW}$$

5. Full-load line current:

$$I_L = \frac{P_{in}}{\sqrt{3}\, V_L \cos\phi} = \frac{32{,}610}{1.732 \times 460 \times 0.87} \approx 47.0 \text{ A}$$

6. Air-gap power (neglecting friction/windage for simplicity):

$$P_{ag} \approx \frac{P_{out}}{1-s} = \frac{30}{1 - 0.0167} \approx 30.51 \text{ kW}$$



$$P_{rcl} = s\, P_{ag} \approx 0.0167 \times 30.51 \approx 0.51 \text{ kW}$$

**Output**

| Quantity | Value |
| --- | --- |
| Synchronous speed | 1800 rpm |
| Slip | 1.67% |
| Shaft torque | about 162 N·m |
| Input power | about 32.6 kW |
| Line current | about 47 A |
| Rotor copper loss | about 0.51 kW |

**Conclusion**: these derived values are estimates from nameplate data; the actual nameplate FLA should be used for protection settings.

---

### Example: PLC Monitoring of Slip in Structured Text

A PLC reading motor speed feedback (tachometer or encoder) and the commanded electrical frequency can compute slip for diagnostics.

```iecst
FUNCTION_BLOCK FB_SlipMonitor
VAR_INPUT
    rFreq_Hz       : REAL;   // Supply frequency to motor (from VFD)
    iPoles         : INT;    // Number of poles (nameplate)
    rSpeed_rpm     : REAL;   // Measured rotor speed
    rSlipLimit_pct : REAL;   // Alarm threshold (percent)
END_VAR
VAR_OUTPUT
    rNs_rpm        : REAL;   // Synchronous speed
    rSlip_pct      : REAL;   // Computed slip
    bHighSlip      : BOOL;   // Alarm output
END_VAR

// Guard against invalid inputs
IF (iPoles > 0) AND (rFreq_Hz > 1.0) THEN
    rNs_rpm   := (120.0 * rFreq_Hz) / INT_TO_REAL(iPoles);
    rSlip_pct := ((rNs_rpm - rSpeed_rpm) / rNs_rpm) * 100.0;
    bHighSlip := rSlip_pct > rSlipLimit_pct;
ELSE
    rNs_rpm   := 0.0;
    rSlip_pct := 0.0;
    bHighSlip := FALSE;
END_IF
END_FUNCTION_BLOCK
```

**Key Points**

- Persistently high slip at moderate load can indicate overload, low voltage, broken rotor bars, or a slipping belt/coupling [diagnostic interpretation depends on the application].
- Function and data-type conversion names (for example, `INT_TO_REAL`) may vary by PLC platform and IEC 61131-3 implementation.

---

### Common Faults Related to Motor Theory

| Symptom | Possible Theoretical Cause |
| --- | --- |
| Motor hums but does not start | Single-phasing, very low voltage, locked rotor, or load torque above locked-rotor torque |
| Motor runs slowly, high current | Overload, low voltage (torque ∝ V²), excessive slip |
| Motor runs in wrong direction | Phase sequence reversed |
| High current imbalance | Supply voltage unbalance, winding fault. Even small voltage unbalance produces disproportionately larger current unbalance |
| Overheating at low VFD speed | Reduced shaft-mounted fan cooling; may need derating or forced ventilation |
| Vibration/pulsating torque | Broken rotor bars, air-gap eccentricity, mechanical misalignment |

---

### Summary

The three-phase induction motor operates on a simple but powerful principle: a rotating magnetic field induces currents in the rotor, and the interaction produces torque only when the rotor lags the field. The core relationships to retain are:

- $N_s = 120f/P$ and $s = (N_s - N_r)/N_s$
- $P_{ag} : P_{rcl} : P_{mech} = 1 : s : (1-s)$
- $T \propto V^2$ and breakdown torque is independent of rotor resistance
- Starting current is several times rated current, so starting method matters
- Speed is best controlled by frequency (VFD), keeping $V/f$ constant below base speed

These relationships underpin every PLC-based motor control scheme, from a simple start/stop circuit to a networked VFD with torque and speed feedback.

**Related Topics**

- Motor nameplate interpretation and overload relay sizing
- Direct-on-line (DOL) starter circuits and ladder logic
- Reversing starters and interlocking logic
- Star-delta and reduced-voltage starting sequences
- Soft starters: configuration and PLC integration
- Variable frequency drives (VFD) fundamentals and parameter setup
- Scalar (V/Hz) versus vector and direct torque control
- Motor protection: overload classes, phase-loss, and thermal sensors
- Regenerative braking and dynamic braking
- Motor diagnostics: current signature and vibration analysis