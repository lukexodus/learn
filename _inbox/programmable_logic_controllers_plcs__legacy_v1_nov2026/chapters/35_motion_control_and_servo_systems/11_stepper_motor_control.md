## Stepper Motor Control


### Overview

Stepper motor control is the set of techniques used to command a stepper motor, a brushless synchronous motor that divides a full rotation into a fixed number of discrete angular steps, so that it moves to precise positions or runs at controlled speeds. In PLC-based systems, steppers are commonly used for indexing tables, feeders, pick-and-place axes, labeling, dosing pumps, valve positioning, and other low-to-medium power positioning tasks where cost, simplicity, and holding torque matter more than peak dynamic performance.

A stepper axis is built from four cooperating parts:

- **Motor**: Typically a hybrid stepper with 200 full steps per revolution (1.8° per step). 400 steps per revolution (0.9° per step) motors are also common.
- **Driver (power stage)**: Converts low-level step and direction pulses into regulated phase currents. It performs microstepping, current regulation, and protection.
- **Controller**: A PLC pulse-train output (PTO), a dedicated motion module, a fieldbus-connected drive, or a built-in indexer that generates the motion profile.
- **Mechanics**: Couplings, leadscrews, belts, and gearboxes that convert rotation into the required linear or rotary motion.

Steppers can be run in open loop (the controller assumes every commanded step is executed) or in closed loop (an encoder verifies position and corrects lost steps). Open-loop simplicity is the main attraction, but it demands careful sizing, acceleration limits, and resonance management to avoid lost steps and stalls.

**Key Points**

- A stepper moves a fixed angle per pulse, so position is set by pulse count and speed by pulse frequency.
- Open-loop operation has no inherent position feedback. A stall or lost step is invisible to the controller unless an encoder or stall detection is added.
- Torque falls as speed rises, so the motor must be sized from the torque-speed curve, not just the holding torque.
- Acceleration ramps are mandatory. Commanding a step change in speed above the start-stop (pull-in) frequency stalls the motor.
- Microstepping improves smoothness and resolution, but does not proportionally improve accuracy or torque.
- Resonance in the low-to-mid speed range is a common source of noise, vibration, and lost steps.

---

### Stepper Motor Fundamentals

#### Construction and Types

| Type | Description | Typical Use |
| --- | --- | --- |
| Hybrid stepper | Permanent magnet rotor with toothed iron poles; 1.8° or 0.9° full step | Most industrial applications |
| Permanent magnet (PM) | Magnetized rotor, coarse steps (for example 7.5° to 15°) | Low-cost, light-duty devices |
| Variable reluctance (VR) | Toothed soft-iron rotor, no permanent magnet; no detent torque | Rare in modern industrial use |

Hybrid steppers dominate industrial automation, so the rest of this topic focuses on them.

#### Key Parameters

- **Step angle**: $\theta_{step} = 360^\circ / N_{steps}$ (1.8° for 200 steps/rev).
- **Holding torque**: Maximum torque the energized motor resists at standstill without rotating.
- **Detent torque**: Small residual torque with windings de-energized, from the permanent magnet.
- **Rated current per phase**: Phase current at which the rated holding torque is specified.
- **Phase resistance and inductance**: Determine current rise time and therefore high-speed performance.
- **Rotor inertia**: Important for acceleration and for resonance behavior.
- **Detent and positioning accuracy**: Typically specified as about ±5% of a full step (non-accumulating) for standard hybrid motors; check the manufacturer's data.

#### Winding Configurations

| Configuration | Leads | Characteristics |
| --- | --- | --- |
| Unipolar | 5, 6 | Simple drive, uses half of each winding at a time; lower torque for a given frame |
| Bipolar series | 8 (wired in series) | Higher inductance, better low-speed torque, worse high-speed torque |
| Bipolar parallel | 8 (wired in parallel) | Lower inductance, better high-speed torque, needs about double the current |
| Bipolar (4-lead) | 4 | Most common for modern chopper drives |

Modern chopper drives are almost always bipolar. An 8-lead motor offers wiring flexibility to trade low-speed against high-speed performance.

---

### Operating Principle and Step Modes

#### Step Sequences

A two-phase stepper has windings A and B, each driven in either polarity. Energizing phases in sequence rotates the magnetic field, and the rotor follows.

(svg_diagram) Full-step (two-phase-on) sequence:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="100%" role="img" font-family="sans-serif" font-size="13">
<title>Two-Phase-On Full-Step Sequence (svg_diagram)</title>
<text x="380" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Two-Phase-On Full-Step Sequence (svg_diagram)</text>

<text x="20" y="75" fill="currentColor">Phase A</text>

<polyline points="100,90 100,60 220,60 220,90 340,90 340,120 460,120 460,90 580,90 580,60 700,60" fill="none" stroke="currentColor" stroke-width="2" />

<line x1="100" y1="90" x2="700" y2="90" stroke="currentColor" stroke-width="0.5" stroke-dasharray="4 4" />

<text x="105" y="52" fill="currentColor">+</text>

<text x="345" y="140" fill="currentColor">−</text>

<text x="20" y="195" fill="currentColor">Phase B</text>

<polyline points="100,210 100,180 160,180 160,180 280,180 280,240 400,240 400,240 520,240 520,180 640,180 640,180 700,180" fill="none" stroke="currentColor" stroke-width="2" />

<line x1="100" y1="210" x2="700" y2="210" stroke="currentColor" stroke-width="0.5" stroke-dasharray="4 4" />

<line x1="100" y1="35" x2="100" y2="270" stroke="currentColor" stroke-width="0.5" stroke-dasharray="2 4" />
<line x1="220" y1="35" x2="220" y2="270" stroke="currentColor" stroke-width="0.5" stroke-dasharray="2 4" />
<line x1="340" y1="35" x2="340" y2="270" stroke="currentColor" stroke-width="0.5" stroke-dasharray="2 4" />
<line x1="460" y1="35" x2="460" y2="270" stroke="currentColor" stroke-width="0.5" stroke-dasharray="2 4" />
<line x1="580" y1="35" x2="580" y2="270" stroke="currentColor" stroke-width="0.5" stroke-dasharray="2 4" />
<text x="140" y="290" fill="currentColor">Step 1</text>
<text x="260" y="290" fill="currentColor">Step 2</text>
<text x="380" y="290" fill="currentColor">Step 3</text>
<text x="500" y="290" fill="currentColor">Step 4</text>
<text x="620" y="290" fill="currentColor">Step 1</text>
</svg>

| Mode | Description | Steps per Rev (1.8° motor) | Notes |
| --- | --- | --- | --- |
| Wave drive (one-phase-on) | One winding energized at a time | 200 | Lowest torque, rarely used |
| Full step (two-phase-on) | Both windings energized | 200 | About 41% more torque than one-phase-on (current vector magnitude $\sqrt{2}$ times larger) |
| Half step | Alternates one-phase and two-phase states | 400 | Doubles resolution; torque varies between steps unless current is compensated |
| Microstep | Sine/cosine-shaped phase currents | 800 to 51,200 or more | Smooth motion, reduced resonance |

#### Microstepping

In microstepping the driver sets the two phase currents to approximate a rotating vector:

$$i_A = I_{peak}\cos\theta_e, \qquad i_B = I_{peak}\sin\theta_e$$

where $\theta_e$ is the electrical angle, advanced by $90°/n$ per microstep for $n$ microsteps per full step.

The resulting resolution is:

$$N_{\mu} = N_{steps} \times n$$

**Example**

A 200-step motor with 16x microstepping gives $200 \times 16 = 3200$ microsteps per revolution, or $0.1125°$ per microstep.

**Important caveats**

- Microstepping increases resolution and smoothness, but the incremental torque available to move the rotor from one microstep position to the next is small. Because friction and load create a position error, absolute accuracy at high microstep counts is not better than roughly the motor's inherent accuracy.
- Torque is approximately proportional to the sine of the angular displacement of the rotor from the field vector. The incremental torque for one microstep is about $T_{hold}\sin(\pi/(2n))$ per ideal model, so large $n$ values leave very little torque per microstep.
- Most drivers offer selectable microstep resolutions (for example 1, 2, 4, 8, 16, 32, 64, 128, 256). Beyond about 16 to 64, further subdivision mostly benefits smoothness rather than accuracy. [Inference] This guidance is typical and varies by motor, load, and driver.

#### Torque Production

Torque for a two-phase hybrid stepper is approximated by:

$$T = -K_h\,(i_A \sin(N_r\theta) - i_B \cos(N_r\theta))$$

where $K_h$ is the motor torque constant, $N_r$ is the number of rotor teeth (50 for a 200-step motor), and $\theta$ is the mechanical angle. The static torque as a function of rotor displacement is approximately sinusoidal, with the stable equilibrium at the field vector angle and the maximum restoring torque at one full-step electrical quarter-cycle displacement (equal to the holding torque).

---

### Torque-Speed Characteristics

The torque a stepper delivers decreases with speed because winding inductance limits how fast the current can rise to its target within each step period, and because back-EMF increases with speed.

Time constant of the winding:

$$\tau_e = \frac{L}{R}$$

Back-EMF grows linearly with speed:

$$V_{emf} = K_e\,\omega$$

The available drive voltage must overcome $R\,i + L\,\frac{di}{dt} + V_{emf}$, so higher bus voltage extends the usable speed range.

**Practical rule of thumb for supply voltage** (a commonly cited guideline, not a limit):

$$V_{supply} \approx 20\sqrt{L_{mH}} \quad \text{(volts, with } L \text{ in mH, as a starting guide)}$$

Always remain within the driver's maximum rated bus voltage.

(svg_diagram) Representative torque-speed curve:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="100%" role="img" font-family="sans-serif" font-size="13">
<title>Stepper Torque-Speed Curve (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Stepper Torque-Speed Curve (svg_diagram)</text>
<line x1="80" y1="40" x2="80" y2="300" stroke="currentColor" stroke-width="2" />
<line x1="80" y1="300" x2="700" y2="300" stroke="currentColor" stroke-width="2" />
<text x="25" y="170" fill="currentColor" transform="rotate(-90 25,170)">Torque</text>
<text x="390" y="335" text-anchor="middle" fill="currentColor">Speed (steps/s or rpm)</text>
<path d="M80,70 L230,75 Q380,110 500,190 Q580,250 650,295" fill="none" stroke="currentColor" stroke-width="2.5" />
<text x="400" y="132" fill="currentColor">Pull-out torque</text>
<path d="M80,70 L125,90 Q170,150 230,260 L260,295" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" />
<text x="190" y="205" fill="currentColor">Pull-in</text>
<line x1="80" y1="70" x2="200" y2="70" stroke="currentColor" stroke-width="0.5" stroke-dasharray="3 3" />
<text x="85" y="62" fill="currentColor">Holding torque</text>

<text x="270" y="270" fill="currentColor">Start-stop region</text>

<text x="440" y="270" fill="currentColor">Slew region (requires ramp)</text>

</svg>

**Two operating regions**

- **Pull-in (start-stop) region**: Speeds and loads at which the motor can start, stop, or reverse instantly without ramping. Limited to low speeds, and it shrinks as load inertia increases.
- **Pull-out (slew) region**: Speeds and loads at which the motor can run once it is already moving. It requires acceleration and deceleration ramps to get in and out.

**Design guidance**

- Size the motor so the required torque at the highest operating speed is at most about 50 to 70% of the published pull-out torque at that speed, leaving a safety margin. [Inference] The exact margin depends on load uncertainty and the consequences of lost steps.
- Required torque includes acceleration torque, friction, gravity, process forces, and a margin for torque ripple and resonance.

---

### Sizing and Load Calculations

#### Required Torque

$$T_{req} = T_{acc} + T_{fric} + T_{grav} + T_{proc}$$

where acceleration torque is:

$$T_{acc} = (J_m + J_L)\,\alpha$$

with $J_m$ rotor inertia, $J_L$ reflected load inertia, and $\alpha$ the angular acceleration in rad/s².

Angular acceleration for a trapezoidal ramp from rest to $\omega_{max}$ in time $t_a$:

$$\alpha = \frac{\omega_{max}}{t_a}$$

#### Leadscrew Axis

For a leadscrew of lead $p$ (mm per revolution), the linear travel per full step is:

$$\Delta x_{step} = \frac{p}{N_{steps}}$$

Reflected load inertia of a leadscrew and linear mass:

$$J_L = J_{screw} + m\left(\frac{p}{2\pi}\right)^2$$

(with $p$ in meters per revolution and $m$ in kg for consistent SI units)

Torque to move a load against force $F$ with screw efficiency $\eta$:

$$T = \frac{F\,p}{2\pi\,\eta}$$

**Example**

Given: 200-step motor, 16x microstepping, 5 mm lead leadscrew, linear speed of 100 mm/s, and mass 5 kg.

Steps per revolution: $200 \times 16 = 3200$.

Resolution: $\Delta x = 5\ \text{mm} / 3200 = 0.0015625\ \text{mm}$ (1.5625 µm) per microstep.

Revolutions per second at 100 mm/s: $100 / 5 = 20\ \text{rev/s}$ (1200 rpm).

Required pulse frequency:

$$f = 20 \times 3200 = 64{,}000\ \text{pulses/s} = 64\ \text{kHz}$$

Reflected inertia of the 5 kg mass with $p = 0.005$ m:

$$J_L = 5\left(\frac{0.005}{2\pi}\right)^2 = 5 \times (7.96\times10^{-4})^2 \approx 3.17\times10^{-6}\ \text{kg·m}^2$$

If the motor accelerates from rest to 20 rev/s ($\omega = 125.7$ rad/s) in 50 ms and the rotor inertia is $5.7\times10^{-5}$ kg·m² (a typical NEMA 23 value), then:

$$\alpha = \frac{125.7}{0.05} = 2513\ \text{rad/s}^2$$



$$T_{acc} = (5.7\times10^{-5} + 3.2\times10^{-6}) \times 2513 \approx 0.152\ \text{N·m}$$

At 1200 rpm, a typical NEMA 23 motor on a 24 to 48 V supply may have substantially reduced pull-out torque, so the published curve for the specific motor and voltage must be checked against $T_{req}$ plus margin.

#### Inertia Ratio

A common guideline is to keep the load-to-rotor inertia ratio at or below about 10:1 for open-loop steppers, and lower (3:1 to 5:1) for fast, high-accuracy moves. [Inference] Exact limits depend on the motor, driver, and acceleration profile. Gear reduction with ratio $N$ reduces reflected load inertia by $1/N^2$.

---

### Stepper Drivers

#### Current Control (Chopper Drive)

Stepper drivers regulate phase current by chopping the supply voltage (PWM). The driver switches the H-bridge to hold the winding current near its setpoint, so the supply can be much higher than the motor's rated voltage.

| Decay Mode | Behavior | Effect |
| --- | --- | --- |
| Slow decay | Current decays through freewheeling path | Low ripple, but poor current tracking when current must fall |
| Fast decay | Current decays against the supply | Good tracking at descending currents, higher ripple and audible noise |
| Mixed decay | Combines fast and slow decay within each chopping cycle | Balanced; common default |
| Adaptive / automatic decay | Driver tunes decay dynamically | Better performance across speed range |

#### Driver Types

| Type | Features | Typical Interface |
| --- | --- | --- |
| Basic step/dir driver | Chopper, microstep select by DIP switch or input | Step, Direction, Enable |
| Smart/integrated driver | Built-in indexer, stored motion profiles, stall detection | Digital I/O, serial, fieldbus |
| Closed-loop stepper drive | Encoder input, position error correction | Step/Dir or fieldbus |
| Integrated motor-drive | Motor, driver, and controller in one package | Modbus, CANopen, EtherCAT, Ethernet/IP, PROFINET (varies by vendor) |

#### Typical Driver Settings

- **Peak or RMS current**: Set to the motor's rated phase current, or lower to reduce heating. Some drivers specify peak current, in which case the RMS is approximately $I_{peak}/\sqrt{2}$.
- **Idle current reduction**: Reduces current (commonly to 30 to 50%) after a standstill timeout to limit heating. Holding torque falls accordingly.
- **Microstep resolution**: Selected from available steps per revolution.
- **Current boost**: Temporary current increase during acceleration on some drives.
- **Anti-resonance / damping**: Electronic damping algorithm to suppress mid-band resonance.
- **Step pulse filter**: Input filtering to reject noise (affects minimum pulse width and maximum frequency).

#### Driver Interface Timing

A typical step/direction interface has requirements such as:

- **Minimum step pulse width**: Often 1 to 2.5 µs (driver-dependent).
- **Direction setup time**: Direction signal must be stable for some time before the step edge, and held for some time after (typically on the order of a few microseconds).
- **Maximum step frequency**: Often 200 kHz to 1 MHz for modern drivers.
- **Optocoupler limits**: Opto-isolated inputs can limit maximum frequency, especially at 24 V signal levels with high-value resistors. [Inference] Check the drive's data sheet for the actual limit.

If the PLC's pulse output is slower than the required step rate or has pulse-width limits that violate driver minimums, steps will be missed.

---

### Motion Profiles

Because the pull-in region is small, a stepper must accelerate and decelerate along a ramp.

#### Trapezoidal Profile

(svg_diagram) Trapezoidal velocity profile:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="100%" role="img" font-family="sans-serif" font-size="13">
<title>Trapezoidal Velocity Profile (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Trapezoidal Velocity Profile (svg_diagram)</text>
<line x1="80" y1="40" x2="80" y2="250" stroke="currentColor" stroke-width="2" />
<line x1="80" y1="250" x2="700" y2="250" stroke="currentColor" stroke-width="2" />
<text x="25" y="150" fill="currentColor" transform="rotate(-90 25,150)">Speed</text>
<text x="390" y="285" text-anchor="middle" fill="currentColor">Time</text>
<polyline points="80,230 160,230 300,80 500,80 640,230 700,230" fill="none" stroke="currentColor" stroke-width="2.5" />
<line x1="80" y1="80" x2="300" y2="80" stroke="currentColor" stroke-width="0.5" stroke-dasharray="4 4" />
<text x="90" y="72" fill="currentColor">V_max</text>
<text x="85" y="222" fill="currentColor">V_start</text>
<text x="195" y="165" fill="currentColor">Accel</text>
<text x="385" y="70" fill="currentColor">Constant speed</text>
<text x="545" y="165" fill="currentColor">Decel</text>
</svg>

For a trapezoidal move of total distance $D$ (in steps), with start frequency $f_0$, maximum frequency $f_{max}$, and acceleration $a$ (steps/s²):

Time to accelerate:

$$t_a = \frac{f_{max} - f_0}{a}$$

Distance during acceleration:

$$D_a = \frac{f_{max}^2 - f_0^2}{2a}$$

The move reaches $f_{max}$ only if $D \ge 2D_a$. Otherwise the profile is triangular with a lower peak frequency:

$$f_{peak} = \sqrt{f_0^2 + a D}$$

**Example**

For $f_0 = 500$ Hz, $f_{max} = 20{,}000$ Hz, $a = 200{,}000$ steps/s², and $D = 40{,}000$ steps:

$$t_a = \frac{20000 - 500}{200000} = 97.5\ \text{ms}$$



$$D_a = \frac{20000^2 - 500^2}{2 \times 200000} = \frac{4\times10^8 - 2.5\times10^5}{4\times10^5} \approx 999.4\ \text{steps}$$

Since $D = 40{,}000 > 2D_a \approx 1999$, the profile is trapezoidal, with constant speed for about $38{,}001$ steps ($\approx 1.9$ s).

#### S-Curve (Jerk-Limited) Profile

S-curve profiles limit jerk (rate of change of acceleration), which reduces mechanical shock, excitation of resonances, and the risk of losing steps at the start of acceleration. They add computation and are supported by many PLC motion modules and smart drives.

| Profile | Pros | Cons |
| --- | --- | --- |
| Trapezoidal | Simple, widely supported | Abrupt acceleration changes excite resonance |
| S-curve | Smoother, lower vibration, better for fragile loads | Longer move time for same peak accel; not always available |
| Exponential/RC | Matches the torque-speed curve | Harder to compute; often implemented via lookup tables |

#### Matching Acceleration to the Torque-Speed Curve

Because available torque falls with speed, the best acceleration is not constant. Using a ramp that accelerates quickly at low speed and more slowly at high speed (a curve-matched or table-based ramp) lets the motor deliver the fastest moves within its torque limit.

---

### Resonance and Vibration

Stepper motors have a natural resonance (often between about 50 and 200 Hz of step rate for full-step operation, but dependent on rotor inertia and torque constant) and may show additional mid-band instability at higher speeds.

Approximate natural frequency of the rotor about its equilibrium:

$$f_n = \frac{1}{2\pi}\sqrt{\frac{K_{ts}}{J_{tot}}}$$

where $K_{ts}$ is the motor's torque stiffness (N·m/rad) near equilibrium and $J_{tot}$ is the total inertia.

**Symptoms**

- Audible noise or growl at certain speeds
- Loss of torque or stalling in particular speed bands
- Increased vibration on the machine frame

**Mitigation methods**

1. Use microstepping. Smaller steps excite the resonance less.
2. Pass through the resonance band quickly (do not dwell within it).
3. Use the driver's anti-resonance or damping function if available.
4. Add mechanical damping (inertial damper, elastomeric coupling, rubber mounts).
5. Adjust current. Lower current can reduce resonance amplitude in some cases, though this reduces available torque.
6. Increase or decrease load inertia, which shifts the natural frequency.
7. Use S-curve ramps, which reduce excitation.
8. Move to a closed-loop stepper or a servo for stronger damping.

---

### Open-Loop vs. Closed-Loop Operation

| Feature | Open-Loop Stepper | Closed-Loop Stepper | Servo |
| --- | --- | --- | --- |
| Position feedback | None | Encoder | Encoder/resolver |
| Lost-step detection | None | Yes | Yes |
| Torque at speed | Reduced, constant current | Current modulated with load, often improved | High |
| Heating at standstill | High (constant current) | Lower (current scaled to load) | Low |
| Noise/vibration | Often more | Reduced | Low |
| Cost | Lowest | Moderate | Highest |
| Typical use | Predictable loads, low speeds | Variable loads, higher reliability | High dynamics |

#### Closed-Loop Approaches

- **Encoder-based position error monitoring**: The controller or drive compares commanded and actual position. If the error exceeds a threshold, it alarms, corrects, or re-homes.
- **Closed-loop current control (field-oriented-style control)**: The drive adjusts phase current amplitude and angle based on rotor position, increasing efficiency and torque at speed, and decreasing noise.
- **Stall detection (sensorless)**: Some drivers estimate load from back-EMF or current waveform to infer stalls without an encoder. Reliability depends on speed and the driver; it often works best at moderate speeds. [Inference] Behavior varies by driver and tuning.

---

### PLC Interface Methods

#### Pulse-Train Output (PTO) with Step/Direction

The most common PLC-to-stepper interface. The PLC's high-speed output generates a pulse for each step and a separate direction output.

(svg_diagram) PLC to stepper wiring concept:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 280" width="100%" role="img" font-family="sans-serif" font-size="13">
<title>PLC PTO to Stepper Driver (svg_diagram)</title>
<text x="430" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">PLC PTO to Stepper Driver (svg_diagram)</text>
<rect x="40" y="60" width="180" height="150" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="130" y="82" text-anchor="middle" fill="currentColor">PLC / Motion Module</text>
<text x="60" y="115" fill="currentColor">PTO (Pulse)</text>
<text x="60" y="145" fill="currentColor">DIR output</text>
<text x="60" y="175" fill="currentColor">ENABLE output</text>
<text x="60" y="200" fill="currentColor">Alarm input</text>
<rect x="340" y="60" width="180" height="150" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="430" y="82" text-anchor="middle" fill="currentColor">Stepper Driver</text>
<text x="360" y="115" fill="currentColor">PUL+ / PUL−</text>
<text x="360" y="145" fill="currentColor">DIR+ / DIR−</text>
<text x="360" y="175" fill="currentColor">ENA+ / ENA−</text>
<text x="360" y="200" fill="currentColor">ALM output</text>
<line x1="220" y1="110" x2="340" y2="110" stroke="currentColor" stroke-width="1.5" marker-end="url(#a2)" />
<line x1="220" y1="140" x2="340" y2="140" stroke="currentColor" stroke-width="1.5" marker-end="url(#a2)" />
<line x1="220" y1="170" x2="340" y2="170" stroke="currentColor" stroke-width="1.5" marker-end="url(#a2)" />
<line x1="340" y1="196" x2="220" y2="196" stroke="currentColor" stroke-width="1.5" marker-end="url(#a2)" />
<rect x="660" y="85" width="140" height="80" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="730" y="120" text-anchor="middle" fill="currentColor">Stepper</text>
<text x="730" y="140" text-anchor="middle" fill="currentColor">Motor</text>
<line x1="520" y1="110" x2="660" y2="110" stroke="currentColor" stroke-width="1.5" />
<line x1="520" y1="125" x2="660" y2="125" stroke="currentColor" stroke-width="1.5" />
<line x1="520" y1="140" x2="660" y2="140" stroke="currentColor" stroke-width="1.5" />
<line x1="520" y1="155" x2="660" y2="155" stroke="currentColor" stroke-width="1.5" />
<text x="560" y="102" fill="currentColor">A+ A− B+ B−</text>
</svg>

**Wiring considerations**

- Many PLC outputs are 24 V sourcing or sinking, while driver inputs may be 5 V. A series resistor (commonly about 2 kΩ for 24 V into a 5 V opto input, sized per the driver's current requirement) is often required; follow the driver manual to avoid damaging the opto-isolator.
- Ordinary relay outputs cannot generate pulses at stepper frequencies. Use transistor (solid-state) outputs rated for high-speed switching, or a dedicated pulse output.
- Use shielded twisted-pair cable for pulse and direction signals, and keep it separate from motor power wiring.
- Open-collector (NPN) and PNP output types must match the driver input wiring (common-anode vs. common-cathode).
- Line-driver (differential, RS-422 style) outputs have better noise immunity and are preferred for long cables and high frequencies.

#### Pulse/Direction vs. CW/CCW (Dual Pulse)

| Format | Signals | Meaning |
| --- | --- | --- |
| Pulse + Direction | Step pulse; direction level | Direction level sets rotation direction |
| CW / CCW | Pulse on CW line or on CCW line | Pulses on CW line move forward; pulses on CCW line move reverse |
| A/B quadrature | 90° phase-shifted signals | Direction determined by phase relation (less common for commanding steppers) |

Configure the PLC output format to match the driver's input format.

#### Other Control Interfaces

| Interface | Description | Notes |
| --- | --- | --- |
| PLC PTO / motion module | Dedicated high-speed pulse hardware with profile generation | Most common; supports PLCopen motion blocks on many platforms |
| Fieldbus-connected stepper drive | Commands sent over EtherCAT, PROFINET, EtherNet/IP, Modbus, or CANopen | Drive generates the pulses internally; fewer wiring issues |
| Built-in indexer drive | Motion profiles stored in the drive, triggered by digital I/O | Reduces PLC load; good for simple indexing |
| Analog/velocity command | Rare for steppers | Used in some specialty drives |
| Software (bit-banged) pulses | PLC program toggles outputs | Not recommended; scan time makes this too slow and jittery |

#### PLC Scan Time vs. Pulse Generation

Normal PLC logic scans (typically 1 to 20 ms or longer) are far too slow to produce step pulses directly. Reliable pulse generation requires hardware-timed outputs (PTO) or a dedicated motion controller. The PLC program should only issue commands (start, target position, speed, acceleration) and monitor status.

---

### Homing and Position Reference

An open-loop stepper has no absolute position knowledge at power-up. Homing establishes a reference.

**Common homing methods**

| Method | Description |
| --- | --- |
| Home switch + index | Axis moves to a home sensor, then finds a precise reference (for example a limit switch edge or an encoder index) |
| Limit switch homing | Axis moves to a hard limit switch and uses it as the reference |
| Hard-stop (stall) homing | Axis drives against a mechanical stop, and stall detection or current feedback recognizes contact. Use reduced current and speed to avoid damage. |
| Absolute feedback | Encoder or position sensor provides absolute position at power-up |
| Manual/preset | Operator jogs and sets zero; not recommended for repeatability |

**Typical sequence (home switch method)**

1. Move at a fast search speed toward the home switch.
2. On detecting the switch, stop and reverse at a slow speed.
3. Move off the switch, then re-approach at a slow speed to detect the edge precisely.
4. Set the position counter to the home offset value.

Slow final approach reduces the dependence on mechanical and switch response delays and improves repeatability.

---

### PLCopen Motion Control with Steppers

Many PLC platforms expose stepper axes through PLCopen Motion Control function blocks. These are the same function blocks used for servo axes, so program structure is portable across axis types. Behavior and parameter names vary by platform.

| Function Block | Purpose |
| --- | --- |
| `MC_Power` | Enable or disable the axis |
| `MC_Home` | Perform homing |
| `MC_MoveAbsolute` | Move to an absolute position |
| `MC_MoveRelative` | Move by a relative distance |
| `MC_MoveVelocity` | Run continuously at a velocity |
| `MC_Halt` | Controlled stop |
| `MC_Stop` | Stop with priority; blocks other moves until reset |
| `MC_Reset` | Clear axis errors |
| `MC_ReadActualPosition` | Read the position |
| `MC_ReadStatus` / `MC_ReadAxisError` | Read axis state and error codes |

**Example (Structured Text)**

The following program runs a stepper axis through enable, homing, and a repeating index move. Names, `AXIS_REF` handling, and units depend on the PLC platform.

```st
PROGRAM Stepper_Indexer
VAR
    Axis1       : AXIS_REF;
    fbPower     : MC_Power;
    fbHome      : MC_Home;
    fbMove      : MC_MoveRelative;
    fbReset     : MC_Reset;
    fbStop      : MC_Stop;

    bEnable     : BOOL;
    bStart      : BOOL;
    bAckError   : BOOL;
    bEStop      : BOOL;     // TRUE = emergency stop healthy
    bAtIndex    : BOOL;

    rtStart     : R_TRIG;
    rtHomeDone  : R_TRIG;
    nState      : INT := 0;
    bHomed      : BOOL;
    bExecHome   : BOOL;
    bExecMove   : BOOL;

    rIndexDist  : LREAL := 90.0;    // user units (degrees)
    rVelocity   : LREAL := 180.0;   // user units/s
    rAccel      : LREAL := 720.0;   // user units/s^2
    rJerk       : LREAL := 7200.0;  // user units/s^3
END_VAR

rtStart(CLK := bStart);

// Axis power: enabled when operator enable and E-stop healthy
fbPower(Axis := Axis1,
        Enable := bEnable AND bEStop,
        Enable_Positive := TRUE,
        Enable_Negative := TRUE);

// Fault reset
fbReset(Axis := Axis1, Execute := bAckError);

// Priority stop on E-stop loss
fbStop(Axis := Axis1, Execute := NOT bEStop, Deceleration := rAccel * 2.0, Jerk := rJerk);

CASE nState OF
    0: // Idle
        bAtIndex := FALSE;
        IF fbPower.Status AND NOT bHomed THEN
            nState := 10;
        ELSIF fbPower.Status AND bHomed AND rtStart.Q THEN
            nState := 20;
        END_IF

    10: // Homing
        bExecHome := TRUE;
        IF fbHome.Done THEN
            bExecHome := FALSE;
            bHomed := TRUE;
            nState := 0;
        ELSIF fbHome.Error THEN
            bExecHome := FALSE;
            nState := 90;
        END_IF

    20: // Index move
        bExecMove := TRUE;
        IF fbMove.Done THEN
            bExecMove := FALSE;
            bAtIndex := TRUE;
            nState := 0;
        ELSIF fbMove.Error THEN
            bExecMove := FALSE;
            nState := 90;
        END_IF

    90: // Fault
        IF bAckError THEN
            nState := 0;
        END_IF
END_CASE

fbHome(Axis := Axis1, Execute := bExecHome, Position := 0.0);
fbMove(Axis := Axis1, Execute := bExecMove, Distance := rIndexDist,
       Velocity := rVelocity, Acceleration := rAccel,
       Deceleration := rAccel, Jerk := rJerk);
```

**Output**

| Event | Result |
| --- | --- |
| `bEnable` and E-stop healthy | `fbPower.Status` becomes TRUE; the driver energizes the motor |
| First cycle after power | State 10 runs the homing sequence; `bHomed` is set on completion |
| Rising edge on `bStart` | One 90-unit move is executed; `bAtIndex` goes TRUE when `fbMove.Done` |
| E-stop lost | `MC_Stop` commands a priority stop; the motor decelerates and the axis must be reset |

> **Note:** `MC_Stop` typically holds the axis in a stopped state until `Execute` goes FALSE, and on many platforms the axis then needs `MC_Reset`. Behavior varies by platform; consult the vendor documentation. A software stop is not a substitute for a safety-rated emergency stop. Use a safety-rated STO or equivalent for personnel protection.

#### Scaling to User Units

Convert between PLC user units and pulses with a scaling factor:

$$\text{pulses per unit} = \frac{N_{steps} \times n_{\mu} \times G}{\text{travel per motor revolution}}$$

where $G$ is the gearbox ratio (motor revolutions per output revolution) and the denominator is expressed in the same user unit as the move (for example degrees per revolution = 360 at the output, or mm per revolution for a screw).

**Example**

200 steps/rev, 16x microstepping, a 10:1 gearbox, and a rotary table in degrees:

$$\text{pulses per degree} = \frac{200 \times 16 \times 10}{360} = \frac{32{,}000}{360} \approx 88.89\ \text{pulses/degree}$$

Because this is not an integer, accumulated rounding can cause drift in open-loop use unless the PLC platform supports a rational (numerator/denominator) scaling factor. Choose microstep and gear values that give integer or exactly representable ratios where possible. For example, 18x microstepping is unusual, but a 360-based design often works well with microstep settings that give pulses per revolution divisible by 360 (for example 3600 or 36,000 pulses per output revolution).

---

### Closed-Loop Stepper Control Detail

A closed-loop stepper system adds an encoder (commonly 1000 to 4000 lines/rev incremental, or an absolute encoder) to the motor shaft.

**Control strategies**

1. **Position-error supervision (passive)**: The step/direction interface is unchanged. The drive compares pulse count to encoder count. If the error exceeds the following-error window, the drive raises a fault or lost-step signal.
2. **Position correction**: The drive adds corrective steps to bring the encoder position in line with the commanded position.
3. **Field-oriented closed-loop (servo-like)**: The drive controls the current vector based on rotor position, so torque is produced only as needed. Current consumption, heat, and noise drop. Torque at speed typically improves.

**Key signals**

- **In-position / position-reached**: Output indicating the motor is within a tolerance.
- **Following-error / alarm output**: Output indicating the error window was exceeded.
- **Servo-ready / enable**: Handshake signals with the PLC.

**Tuning parameters** vary by drive, but generally include:

- Position error window (alarm threshold)
- Closed-loop gains (proportional, integral, derivative or equivalent)
- Maximum correction current
- Filter settings for the encoder signal

---

### Power, Wiring, and EMC

**Power supply**

- Use a regulated or unregulated DC supply within the driver's voltage range. Higher supply voltage extends high-speed torque, but never exceed the driver's rating, including voltage spikes from regeneration.
- Size the supply for the motor's current and the driver's input power rather than adding phase currents. Because of the chopper, DC supply current is typically less than the motor phase current. A common estimate is a supply current of 0.5 to 0.7 times the motor's rated phase current per axis, though [Inference] the true value depends on speed, voltage, and load.
- Use a supply with adequate holdup and add bus capacitance as recommended by the driver manufacturer.

**Regeneration**

- Decelerating loads return energy to the DC bus and can raise bus voltage. A supply that cannot absorb this energy may trip an overvoltage fault or damage the driver. Use a supply and capacitance rated for regeneration, or add a clamp/brake resistor where the driver supports it.

**Cabling**

- Use shielded motor cable with the shield grounded at the driver end (and, per the manufacturer guidance, optionally at the motor).
- Route motor power wires away from encoder, step, and direction signals.
- Do not connect or disconnect motor leads while the driver is powered. The inductive kickback can destroy the driver.
- Keep cables as short as practical, since cable capacitance degrades chopper operation at high bus voltages.

**Grounding and noise**

- Use a single-point ground scheme and keep signal grounds distinct from power returns where recommended.
- Add ferrite cores, RC filtering, or differential signaling for pulse inputs on noisy installations.
- Verify that the PLC and driver share a common reference when using non-isolated interfaces.

---

### Thermal Management

Steppers draw high current even at standstill in open loop, so they run hot.

- Motor case temperatures of 60 to 80 °C are common in continuous operation, and many motors are rated for winding temperature rises up to insulation class limits. [Inference] Always verify the motor's thermal rating.
- Use idle-current reduction when the motor is stationary.
- Mount the motor to a metal heat-sinking surface.
- Derate drive current for high ambient temperatures.
- Closed-loop drives reduce heating by scaling current to the load.

---

### Application Examples

| Application | Considerations |
| --- | --- |
| Rotary indexing table | Choose a gear ratio for inertia matching; S-curve profile; homing with a proximity sensor |
| Labeling or pick-and-place axis | Smooth microstepping, S-curves, encoder for lost-step detection |
| Dosing pump | Low-speed smoothness, high microstep counts, precise volumetric scaling |
| Linear stage with leadscrew | Mind the leadscrew resonance, backlash, and vertical-axis brake or holding current |
| Valve positioner | Low speed, high holding torque, limit switch homing |
| Camera/optical positioning | Microstepping and damping, low vibration, closed-loop to verify position |

---

### Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Motor vibrates but does not rotate | Wrong coil pairing or phase wiring, insufficient current, excessive start frequency | Verify A+/A−/B+/B− pairing with a continuity check; reduce start speed; increase current |
| Motor stalls during acceleration | Ramp too aggressive, supply voltage too low, torque insufficient | Lengthen the ramp, increase voltage, reduce load, use a larger motor |
| Lost steps at higher speeds | Torque falls with speed, resonance, ramp too fast | Check the torque-speed curve, raise supply voltage, use a profile matched to the curve |
| Loud noise at certain speeds | Mid-band resonance | Enable anti-resonance, increase microstepping, avoid dwell in the speed band, add damping |
| Motor runs in the wrong direction | Direction polarity or wiring | Invert direction in software or swap one winding's leads |
| Motor overheats | Current set too high, no idle reduction, poor heatsinking | Lower the current, enable idle reduction, improve cooling |
| Position drifts over time | Lost steps, rounding in scaling, mechanical slip | Add encoder/stall detection, use exact scaling ratios, check couplings |
| Erratic motion, random extra steps | Electrical noise on step/dir lines | Use shielded cable, line drivers, filter inputs, separate from power cables |
| Driver faults (overcurrent) | Short in motor cable, loose connector, regeneration overvoltage | Inspect wiring, check bus voltage and supply |
| PLC cannot generate required frequency | Output module limit, filtering, wrong pulse mode | Use a high-speed output, check the module's maximum frequency, reduce microstepping or use a faster interface |
| Repeatability varies at the home position | Switch hysteresis, fast final approach | Use a slower final approach speed, add an index or a second-edge reference |

---

### Best Practices

**Key Points**

- Size from the torque-speed curve at the actual supply voltage, not from holding torque alone.
- Keep a torque margin of at least 30 to 50% over the calculated requirement in open loop.
- Always use acceleration and deceleration ramps. Prefer S-curve profiles where fragile loads or resonance are present.
- Choose a microstep setting that balances smoothness against maximum step frequency from the PLC output.
- Verify that the maximum required step frequency is within the PLC output and driver input limits.
- Use idle-current reduction to control heating, and verify that holding torque at reduced current remains adequate (especially on vertical axes).
- Use closed-loop steppers, or add encoder monitoring, where a lost step is costly or unsafe.
- Provide a homing routine and limit switches, and test them before running the axis at speed.
- Use shielded cables and proper grounding, and separate power wiring from signal wiring.
- Do not rely on software stops for personnel safety. Use safety-rated STO or emergency-stop circuits.
- Back up the driver configuration (DIP switch settings or parameter files) along with the PLC program.

---

### Conclusion

Stepper motor control converts digital pulse commands into precise incremental motion, making steppers a cost-effective choice for many positioning tasks in PLC-based systems. Reliable performance depends on correct motor sizing against the torque-speed curve, appropriate microstepping and current settings, well-shaped acceleration profiles, and clean signal and power wiring. Open-loop operation is simple but offers no protection against lost steps. Closed-loop steppers, encoder supervision, or a servo system should be selected when the application demands verified position, higher dynamics, or reduced heating. On the PLC side, using hardware pulse outputs or fieldbus drives, PLCopen motion blocks, and a well-defined homing strategy provides a maintainable, portable, and robust implementation.

---

### Related Topics

**Related Topics**

- Stepper motor sizing and torque-speed curve analysis
- Microstepping theory and current waveform generation
- Pulse-train output (PTO) configuration and high-speed I/O
- PLCopen Motion Control function blocks for single-axis motion
- Homing methods and absolute position referencing
- Closed-loop stepper drives and encoder feedback
- Mechanical resonance, damping, and vibration suppression
- Leadscrew, belt, and gearbox selection for linear and rotary axes
- Servo vs. stepper selection criteria
- Fieldbus-connected stepper drives (EtherCAT, PROFINET, EtherNet/IP, Modbus)
- Motion profile generation (trapezoidal, S-curve, table-based)
- Safety functions for motor drives (STO, SS1, SBC)