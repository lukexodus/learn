## Stepper Motors


### Introduction and Scope

A stepper motor is a brushless, synchronous electric motor that converts a train of electrical pulses into discrete angular increments. Each pulse (or each change in winding energization) moves the shaft by a fixed step angle, so position can be commanded without a position sensor as long as the rotor keeps up with the commanded motion (open-loop operation).

Stepper motors are widely used in electric end effectors for several reasons:

- **Direct position control:** jaw stroke, wrist angle, or slide position follows the step count.
- **Full torque at standstill:** the motor can stall against a part and hold force indefinitely at rated current without damage, which suits grippers and clamps.
- **Simple, low-cost drive and control:** step and direction signals from a microcontroller or PLC are enough.
- **No brushes:** there is no brush wear or brush dust, which helps cleanroom and long-life applications. For context, a brushless DC (BLDC) motor is a permanent-magnet machine commutated electronically from rotor position feedback, whereas a stepper is normally driven without feedback and relies on its own multi-pole, high-detent design to hold position.
- **Compact form:** NEMA 8, 11, 14, 17, and metric 20 to 42 mm sizes fit compact grippers, rotary wrists, and small slides.

The main limitations are heat at rest (current flows even when the shaft is stationary), torque that falls quickly with speed, mechanical resonance, lost steps when overloaded in open loop, and audible noise. These shape most design decisions.

Numeric values below are typical or illustrative. Real motors vary by manufacturer, winding, temperature, and drive, so verify against datasheets and measure the installed system.

### Operating Principle and Motor Types

#### Types

| Type | Construction | Typical step angle | Characteristics | Use today |
| --- | --- | --- | --- | --- |
| Variable reluctance (VR) | Toothed soft-iron rotor, no magnet | 15° and similar | No detent torque, low torque, low cost | Rare, mostly legacy |
| Permanent magnet (PM, can-stack) | Claw-pole stator, magnetized rotor | 7.5° to 18° | Low cost, low resolution, modest torque | Low-cost indexing and small actuators |
| Hybrid (HB) | Permanent magnet plus toothed rotor and toothed stator poles | 1.8° (200 steps/rev) or 0.9° (400 steps/rev), 0.72° for 5-phase | High torque, fine resolution, most common | Nearly all precision end-effector use |

The rest of this reference focuses on the two-phase hybrid stepper, which accounts for most industrial and robotic applications.

#### Hybrid Stepper Construction and Step Angle

A hybrid stepper has:

- a **rotor** made of two toothed iron cups with an axially magnetized permanent magnet between them, with the two sets of teeth offset by half a tooth pitch (so one cup is north-polarized and the other south);
- a **stator** with typically eight main poles, each with small teeth matching the rotor tooth pitch, wound into two phases (A and B).

With $N_r$ rotor teeth and a two-phase winding, the full-step angle is:

$$\theta_{step} = \frac{360^\circ}{4\,N_r}$$

For $N_r = 50$ this gives $1.8^\circ$, or 200 full steps per revolution. The factor of four comes from one electrical cycle of the two-phase current pattern containing four full steps, and one electrical cycle corresponding to one rotor tooth pitch ($360^\circ/N_r = 7.2^\circ$).

Useful relationships:

$$\theta_e = N_r\,\theta_m, \qquad f_e = N_r\,n_{rps} = \frac{f_{step}}{4}$$

where $\theta_e$ is the electrical angle, $\theta_m$ the mechanical angle, $n_{rps}$ the speed in revolutions per second, and $f_{step}$ the full-step rate in steps/s. A five-phase hybrid motor, with $10$ full steps per tooth pitch, gives $0.72^\circ$ per full step (500 steps/rev), with smoother motion and lower resonance at the cost of a more complex drive.

#### Torque Generation and the Torque-Angle Characteristic

With the winding energized and the rotor displaced from equilibrium by a mechanical angle $\theta$, the restoring torque is approximately sinusoidal in electrical angle:

$$T(\theta) = -T_h \sin\!\left(N_r\,\theta\right)$$

Here $T_h$ is the holding torque (datasheet value, usually specified with both phases energized at rated current). Consequences:

- **Stable equilibrium:** the rotor settles at $\theta = 0$ when no load is applied.
- **Maximum restoring torque** occurs at $90^\circ$ electrical, which is one full step ($1.8^\circ$ mechanical for a 200-step motor). If the load or disturbance pushes the rotor farther than this, torque falls and the rotor can slip to another equilibrium (lost steps).
- **Static angular error** under a load torque $T_L$ (below $T_h$):

$$\theta_{err} = \frac{1}{N_r}\arcsin\!\left(\frac{T_L}{T_h}\right)$$

- **Stiffness near equilibrium:**

$$k = N_r\,T_h \quad (\text{N·m/rad})$$

- **Detent torque** is the residual torque of the permanent magnet with the winding unpowered. It is typically a few percent of $T_h$ [Unverified, motor dependent]. It gives a small holding effect when power is off, but it is far too small to rely on for holding a load.
- **Step accuracy:** datasheets commonly quote a full-step angle accuracy such as ±5% of a step, non-cumulative. This is the motor-only error. Errors from the transmission (lead error, backlash) usually dominate in a real mechanism.

#### Torque-Speed Behavior

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" role="img" aria-labelledby="ts-title">
<title id="ts-title">Stepper Motor Torque-Speed Curves (svg_diagram)</title>
<rect x="0" y="0" width="720" height="340" fill="#ffffff" />
<text x="360" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Stepper Motor Torque-Speed Curves (svg_diagram)</text>
<line x1="70" y1="50" x2="70" y2="270" stroke="#111111" stroke-width="2" />
<line x1="70" y1="270" x2="680" y2="270" stroke="#111111" stroke-width="2" />
<text x="20" y="160" font-family="Arial, sans-serif" font-size="12" fill="#111111" transform="rotate(-90 20 160)">Torque</text>
<text x="380" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Speed (steps/s or rpm)</text>
<path d="M70 90 L130 91 L142 134 L156 98 C 230 105 290 130 360 165 S 560 240 640 258" stroke="#166534" stroke-width="3" fill="none" />
<path d="M70 135 C 150 138 200 162 250 200 S 330 250 380 264" stroke="#9a3412" stroke-width="3" fill="none" />
<path d="M156 98 C 230 105 290 130 360 165 S 560 240 640 258 L640 270 L70 270 L70 135 C 150 138 200 162 250 200 S 330 250 380 264 L380 270 Z" fill="#bbf7d0" fill-opacity="0.35" stroke="none" />
<text x="76" y="82" font-family="Arial, sans-serif" font-size="12" fill="#111111">Holding / low-speed torque</text>
<text x="150" y="152" font-family="Arial, sans-serif" font-size="11" fill="#111111">resonance dip</text>
<text x="400" y="150" font-family="Arial, sans-serif" font-size="12" fill="#166534">Pull-out torque (running)</text>
<text x="235" y="236" font-family="Arial, sans-serif" font-size="12" fill="#9a3412">Pull-in torque (start-stop)</text>
<text x="440" y="236" font-family="Arial, sans-serif" font-size="12" fill="#111111">Slew region (ramp required)</text>
<line x1="230" y1="106" x2="230" y2="270" stroke="#111111" stroke-width="1" stroke-dasharray="4 4" />
<text x="232" y="62" font-family="Arial, sans-serif" font-size="11" fill="#111111">corner speed:</text>
<text x="232" y="76" font-family="Arial, sans-serif" font-size="11" fill="#111111">bus voltage limit</text>
<text x="70" y="322" font-family="Arial, sans-serif" font-size="11" fill="#111111">Higher bus voltage shifts the falling part of the curve to the right.</text>
</svg>

Two curves characterize a stepper:

- **Pull-in curve:** the maximum torque at which the motor can start, stop, and reverse instantly at a given constant step rate without losing steps. It falls quickly with speed and is limited by rotor inertia and load inertia.
- **Pull-out curve:** the maximum torque at which a running motor can stay in synchronism after it has been accelerated gradually to that speed. It is always above the pull-in curve. Between the two curves is the **slew region**, where the motor runs reliably only if it is accelerated and decelerated by a ramp.

Why torque falls with speed: the winding inductance $L$ limits how fast current can build up and reverse in each phase, and back-EMF ($e = K_e\,\omega$) opposes the supply as speed rises. At high step rates the current never reaches the set value, so torque falls roughly as $1/f$ above a corner speed [Inference, since the exact shape depends on drive and motor]. The practical consequence is that **bus voltage, not just current rating, determines high-speed torque**.

### Electrical Model and Winding Configurations

#### Electrical Model

Per phase:

$$V = R\,i + L\frac{di}{dt} + e, \qquad e = K_e\,\omega_m$$

For a two-phase hybrid stepper with sinusoidal characteristics, the torque constant per phase (peak) and the back-EMF constant are numerically equal in SI units ($K_t = K_e$ in N·m/A and V·s/rad). Because the datasheet holding torque assumes both phases energized in a full-step pattern with each at rated current $I$, the phase torque constant can be estimated as:

$$K_t \approx \frac{T_h}{\sqrt{2}\,I}$$

since two orthogonal phase torque vectors add up to $\sqrt{2}$ times the single-phase amplitude [Inference, since real motors depart from ideal sinusoidal behavior].

The two relevant time constants are the electrical time constant $\tau_e = L/R$ and the mechanical dynamics set by rotor and load inertia $J$ and the stiffness $k = N_r T_h$.

#### Lead Configurations and Connection Options

| Lead count | Description | Drive compatibility |
| --- | --- | --- |
| 4-wire | One winding per phase, no center tap | Bipolar drive only |
| 6-wire | Each phase has a center tap | Unipolar (half winding) or bipolar (full winding in series, center tap unused) |
| 8-wire | Each phase has two independent coils | Bipolar series, bipolar parallel, or unipolar |

For an 8-wire motor with per-coil resistance $R_c$, inductance $L_c$, and rated current $I_c$:

| Connection | Phase resistance | Phase inductance | Rated phase current | Best for |
| --- | --- | --- | --- | --- |
| Series | $2R_c$ | about $4L_c$ | $I_c$ | Higher torque at low speed, lower current |
| Parallel | $R_c/2$ | about $L_c$ | $2I_c$ | Better torque at high speed, needs a driver with higher current capability |

Both connections give the same holding torque at their own rated currents (the ampere-turns are the same). Parallel connection has about one quarter of the inductance, which lets current rise faster and shifts the torque-speed curve to higher speeds, at the cost of twice the phase current. [Inference: the factor of four assumes tightly coupled coils, so check measured values.]

**Unipolar vs. bipolar drive.** A unipolar drive energizes half of a center-tapped winding at a time and needs only simple switches. A bipolar drive reverses current in the full winding with an H-bridge, which uses the copper better and typically yields roughly 30 to 40% more torque from the same motor [Unverified, depends on the motor]. Almost all modern drivers are bipolar chopper drives.

### Step Modes

| Mode | Phase pattern | Steps per full-step | Relative torque (same peak phase current) | Characteristics |
| --- | --- | --- | --- | --- |
| Wave (one-phase-on) | One phase at a time | 1 | about 71% of two-phase-on | Lower torque, rarely used |
| Full-step (two-phase-on) | Both phases at $\pm I$ | 1 | 100% (datasheet rated torque) | Highest torque per step, strongest resonance |
| Half-step | Alternates between one-phase and two-phase states | 2 | Alternates, unless the current is boosted on single-phase steps | Halves step size, reduces resonance |
| Microstepping | Sine and cosine phase currents | 4 to 256 per full step | about 71% of two-phase-on at the same peak current | Smooth motion, low noise, low resonance |

Full-step (two-phase-on) bipolar sequence, with sign conventions that depend on wiring:

| Step | Phase A | Phase B |
| --- | --- | --- |
| 1 | $+I$ | $+I$ |
| 2 | $-I$ | $+I$ |
| 3 | $-I$ | $-I$ |
| 4 | $+I$ | $-I$ |

Microstepping drives the phases with:

$$i_A = I_{pk}\cos\theta_e, \qquad i_B = I_{pk}\sin\theta_e$$

The electrical angle advances by $90^\circ/N_{ms}$ per microstep, where $N_{ms}$ is the number of microsteps per full step. Properties of this scheme:

- The magnitude of the torque vector stays constant at about $K_t I_{pk}$, so torque does not alternate between steps.
- Two phases at peak $I_{pk}$ give a vector magnitude $I_{pk}$, whereas full-step two-phase-on gives $\sqrt{2}I$. Setting $I_{pk}$ equal to the rated phase current therefore yields about $0.707\,T_h$. To reach the full datasheet torque, $I_{pk}$ must be raised toward $\sqrt{2}$ times the rated current, subject to the motor's thermal limit, so check how the driver defines its current setting (peak or RMS) [Inference, as conventions vary by manufacturer].
- The incremental torque that moves the rotor by one microstep is small:

$$\Delta T \approx T_{pk}\sin\!\left(\frac{90^\circ}{N_{ms}}\right)$$

so friction and load torque can prevent small microsteps from producing motion. Microstepping improves smoothness and resolution but does not by itself guarantee positioning accuracy to that resolution.

- Motor-to-motor tooth and magnetic variation causes the microstep positions to depart from ideal evenly spaced angles, and error repeats every full step.

### Drive Electronics

```mermaid
flowchart LR
    CTRL["Controller: PLC, MCU, or motion controller"] -->|"Step, direction, enable"| IND["Indexer and microstep sequencer"]
    IND --> DAC["Current reference: sine and cosine, per phase"]
    DAC --> CHOP["Chopper current regulation, PWM at 20 to 40 kHz typical"]
    CHOP --> BR["Dual H-bridge MOSFET output stage"]
    BR --> MOT["Stepper motor: phases A and B"]
    SENSE["Current sense resistors"] --> CHOP
    BR --> SENSE
    BUS["DC bus: 12 to 48 V typical"] --> BR
    PROT["Protection: overcurrent, overtemperature, undervoltage, open load"] -.-> BR
    ENC["Optional encoder or stall detection"] -.-> CTRL
```

#### Constant-Current Chopper Drive

Modern stepper drivers use a chopper that regulates phase current rather than voltage:

- The bus voltage is applied across the winding until the sensed current reaches the target, then the bridge switches off (or recirculates) for a set time, and the cycle repeats. Bus voltage can therefore be many times the motor's nominal $I R$ voltage, which makes current rise rapidly and extends the torque-speed curve.
- **Decay modes** control how current falls: slow decay (recirculating through the low-side or high-side switches) gives low ripple but responds slowly to falling current targets. Fast decay gives quick current drop but higher ripple. Mixed or adaptive decay is common in microstepping drivers.
- **Chopping frequency** is commonly in the 20 to 40 kHz range to keep the switching tone above the audible range, although some drivers use lower frequencies or spread-spectrum chopping to reduce EMI. [Unverified, driver dependent]
- **Rule of thumb for bus voltage:** the supply is often chosen at roughly 8 to 25 times the motor's rated voltage ($I R$), within driver and motor limits. A commonly quoted approximation for the maximum useful supply voltage (in volts) is about $32\sqrt{L}$ for $L$ in mH. [Unverified rule of thumb, so treat as a starting point and follow the driver datasheet.]

#### Advanced Drive Features

- **Idle (standstill) current reduction:** drops the current to a fraction (for example 30 to 50%) after the motor has been stationary for a set time, which cuts heating. Holding torque falls in proportion.
- **Current-based stall detection and sensorless load measurement:** some driver families measure back-EMF or phase current waveform to estimate load or detect a stall without an encoder. These work best above a minimum speed and are sensitive to supply, temperature, and tuning, so [Unverified] reliability at low speed and at standstill is limited.
- **Silent and smooth modes:** interpolation to fine microsteps (for example, 256 per full step internally) from coarse step inputs, and spreadCycle or similar techniques to balance noise and torque.
- **Integrated motion controllers and fieldbus interfaces:** step motors with built-in controller and CANopen, Modbus, EtherCAT, or IO-Link interfaces are common in electric grippers and reduce wiring at the tool flange.
- **Protection:** over-current, short-to-ground, over-temperature, under-voltage, and open-load detection.
- **Regenerative energy:** a stepper acts as a generator when decelerating a load, and this can push the bus voltage up. Provide bulk capacitance, a clamp or braking resistor if needed, and a supply that tolerates reverse energy.

### Motion Control

#### Command Interface and Profiles

- **Step/direction:** each rising edge of the step input advances the motor by one (micro)step in the commanded direction. Observe the driver's minimum pulse width, setup, and hold times, and maximum step frequency.
- **Pulse rate:** with $N_{steps}$ steps per revolution (including microstepping), the required step frequency for speed $n$ in rpm is:

$$f_{pulse} = \frac{n\,N_{steps}}{60}$$

- **Trapezoidal velocity profile:** accelerate at a constant rate, cruise, then decelerate. The acceleration must keep the required torque below the pull-out curve with margin.
- **S-curve (jerk-limited) profile:** smooths the acceleration transitions, reducing vibration and excitation of resonance and mechanical compliance.
- **Acceleration limit:** the angular acceleration available for a given torque $T_{acc}$ is:

$$\alpha = \frac{T_{acc}}{J_{rotor} + J_{load,ref}}$$

with load inertia reflected through the transmission (for a lead screw of lead $L$ moving a linear mass $m$, $J_{ref} = m\,(L/2\pi)^2$). Reserve a substantial part of the available torque (commonly half or more) for friction, process force, and margin [Inference].

- **Inertia ratio:** a load-to-rotor inertia ratio of about 10:1 or lower is commonly recommended for open-loop stepper operation, and fast or precise moves benefit from a much lower ratio. [Unverified, vendor guidance varies.]
- **Start-stop without ramp:** small moves at low speed can use the pull-in curve, but speeds above the pull-in limit need a ramp.

#### Resonance and Damping

A stepper rotor is a spring-mass system with natural frequency (small-signal):

$$f_n = \frac{1}{2\pi}\sqrt{\frac{N_r\,T_h}{J}}$$

where $J$ is the total inertia. Stepping at rates near $f_n$, and near some fractions and multiples of it, excites oscillation, which causes torque dips, noise, and lost steps. In full-step operation, strong resonance often appears at low-to-mid speeds, and a second, mid-band instability can appear at higher speeds. Mitigation measures:

- Use microstepping or half-stepping to reduce excitation.
- Accelerate quickly through the resonant band rather than dwell in it.
- Add damping (a viscous or friction damper on the shaft, or a compliant coupling) or increase load inertia modestly.
- Reduce current slightly if the system is lightly loaded.
- Use closed-loop or damping algorithms in the driver.
- Change motor size or winding to move the resonance away from the operating speed.

### Open-Loop vs. Closed-Loop Stepper Systems

| Aspect | Open-loop | Open-loop with encoder monitoring | Closed-loop stepper (hybrid servo, FOC) |
| --- | --- | --- | --- |
| Feedback | None | Encoder detects step loss | Encoder used in control loop |
| Lost steps | Undetected unless sensed elsewhere | Detected, then corrected or stopped | Prevented by adjusting phase angle and current |
| Current | Fixed (set by driver) | Fixed | Adapts to load, lower heat and noise |
| Torque at speed | Limited by pull-out curve | Same | Often higher usable torque, lower resonance |
| Cost and complexity | Lowest | Moderate | Higher |
| Typical end-effector fit | Light, well-characterized loads | Where step loss must be detected | Variable loads, high duty, precision force control |

Closed-loop operation often uses field-oriented control applied to the stepper: the phase currents are transformed into a rotating frame aligned with the rotor, so the torque-producing current component is controlled directly and the flux-producing component is set to a minimum. Current then follows load demand, so heating at light load drops, and the motor behaves like a small brushless servo with high pole count. [Inference] The trade-off is cost and drive complexity compared with plain open-loop steppers.

### Selection and Sizing for End Effectors

```mermaid
flowchart TD
    A["Define required force or torque, speed, stroke, resolution, duty cycle"] --> B["Choose transmission: lead screw, rack and pinion, cam, belt, gearhead"]
    B --> C["Compute load torque and inertia reflected to the motor shaft"]
    C --> D["Choose bus voltage and estimate corner speed"]
    D --> E["Select motor size and winding from torque-speed curve at that voltage"]
    E --> F{"Required torque below pull-out curve with margin at max speed?"}
    F -->|"No"| G["Increase voltage, change winding, add gear ratio, reduce speed, or upsize motor"]
    G --> D
    F -->|"Yes"| H{"Load variable, step loss unacceptable, or holding time long?"}
    H -->|"Yes"| I["Add encoder or choose closed-loop stepper, add self-locking or brake"]
    H -->|"No"| J["Open-loop stepper with idle current reduction"]
    I --> K["Check thermal: holding current, ambient, mounting heat sink"]
    J --> K
    K --> L["Verify by measurement: speed, force, temperature, step loss, noise"]
```

#### Transmission Options

- **Lead screw or leadnut:** converts rotation to linear jaw or slide motion. Axial force from torque is:

$$F = \frac{2\pi\,\eta\,T}{L}$$

where $L$ is the lead (m/rev) and $\eta$ the screw efficiency. A lead screw with low efficiency tends to be self-locking, and a common approximation for the back-driving efficiency is $\eta_{rev} \approx 2 - 1/\eta$, so efficiencies below about 0.5 tend toward self-locking. [Inference: vibration and shock can still cause creep, so verify.] Self-locking gives holding force without motor current and a defined behavior on power loss.

- **Integrated linear stepper actuators:** captive, non-captive, and external linear actuators incorporate a hollow-shaft rotor and nut. They save space but their axial load capacity depends on the integrated bearing and nut.
- **Rack and pinion or cam-driven parallel jaws:** compact, higher stiffness, efficiency and force curves depend on geometry.
- **Gearheads:** planetary and harmonic gearheads multiply torque and reduce reflected inertia and resolution step size, but add backlash, friction, and mass. Reflected load inertia falls with the square of the ratio $N$:

$$J_{ref} = \frac{J_{load}}{N^2}$$

- **Direct drive:** common for wrist rotation, indexing, and small turntables, where no mechanical ratio is needed.
- **Bearing load:** motor bearings have limited axial and radial load ratings, so thrust from lead screws should be carried by dedicated bearings where the load is significant.

#### Force Control and Grip Behavior

- **Torque and current:** below saturation, torque is nearly proportional to phase current, so adjusting the current setting adjusts the grip force. Lead-screw friction, efficiency differences between directions, temperature, and magnet changes introduce error, so an open-loop force estimate is approximate and a load cell or strain gauge in the finger gives better accuracy.
- **Position-offset force control:** when the rotor is held at an electrical angle offset from the commanded position, the torque is $T = T_{pk}\sin(\Delta\theta_e)$. Commanding a target slightly beyond the contact point therefore produces a predictable fraction of the available torque, up to $90^\circ$ electrical offset. Beyond that, the rotor can slip a pole. Compliance in the jaws, part, and screw, and friction hysteresis, reduce the accuracy of this method.
- **Avoid pulsing into a hard stop:** commanding a continuous step train against an obstruction makes the rotor repeatedly slip poles, which produces pulsating torque, noise, and wear. Detect contact (stall detection, encoder, current-independent sensor, or force sensor) and stop issuing steps, or limit the commanded offset.
- **Position knowledge after contact:** in open loop, the step count no longer represents jaw position after contact or slip. Rehome or use an absolute sensor when position accuracy after contact matters.
- **Homing:** use a limit switch or Hall sensor at the end of stroke. Hard-stop homing with stall detection is common but should be done at reduced current and speed to avoid mechanical damage.

### Thermal Behavior and Power Budget

- A stepper's copper loss in a sine-driven bipolar drive with phase currents $i_A$ and $i_B$ is $(i_A^2 + i_B^2)R$. In microstepping, $i_A^2 + i_B^2 = I_{pk}^2$ is constant, so loss does not vary with rotor angle:

$$P_{cu} = I_{pk}^2\,R$$

In full-step two-phase-on operation with both phases at $I$, $P_{cu} = 2 I^2 R$.

- Steppers are commonly designed to run hot. Many catalogues allow case temperatures around 80 to 100 °C and winding temperatures up to the insulation class limit (for example, class B, 130 °C, per IEC 60085), but the datasheet limit governs. [Unverified, motor dependent.] Hot surfaces are also a touch-safety and nearby-plastic concern.
- **Copper resistance rises with temperature** ($\alpha_{Cu} \approx 0.0039$ K⁻¹), which lowers current in a voltage-driven setup and raises voltage demand in a current-regulated one.
- **Iron losses** increase with speed and chopping frequency, so heat at speed is not only $I^2R$.
- **Holding heat** is the main thermal issue in grippers that hold force for long periods. Use idle-current reduction, a self-locking screw, or a brake, so the motor does not carry the holding force continuously.
- **Mounting** the motor against a metal plate or the gripper housing conducts heat away and improves continuous torque.
- **Bus current** with a chopper drive is much lower than motor phase current when bus voltage is much higher than $I R$, because the motor draws power, not current, from the bus, and $P_{in} \approx P_{cu} + P_{mech} + P_{driver}$. This matters for the limited tool-flange supply on a robot arm.

### Worked Calculations

For the examples below, assume a hypothetical hybrid stepper: 200 steps/rev ($N_r = 50$), holding torque $T_h = 0.50$ N·m at rated phase current $I = 2.0$ A, phase resistance $R = 1.2\ \Omega$, phase inductance $L = 3.0$ mH, total rotor and screw inertia $J = 1.0\times10^{-5}$ kg·m².

**Example**

*Resolution of a lead-screw axis with microstepping.*

Given: lead $L = 4$ mm/rev, 200 full steps/rev, 16 microsteps per full step.

1. Steps per revolution: $200 \times 16 = 3200$.
2. Angle per microstep: $360^\circ/3200 = 0.1125^\circ$.
3. Linear travel per microstep: $4\ \text{mm}/3200 = 1.25\ \mu\text{m}$.
4. Linear travel per full step: $4\ \text{mm}/200 = 20\ \mu\text{m}$.
5. Motor-only full-step error of ±5%: $\pm 0.05 \times 20\ \mu\text{m} = \pm 1\ \mu\text{m}$ (non-cumulative).

**Output**

| Quantity | Value |
| --- | --- |
| Steps per revolution (16× microstepping) | 3 200 |
| Angle per microstep | $0.1125^\circ$ |
| Travel per microstep | 1.25 µm |
| Travel per full step | 20 µm |
| Motor full-step error (typical datasheet) | about ±1 µm (before lead error and backlash) |

The commanded resolution of 1.25 µm is far finer than the actual accuracy, which is limited by lead error, backlash, friction, and torque-angle error. Treat microstepping as a smoothness feature unless the application has been verified by measurement.

**Example**

*Static positioning error and incremental microstep torque.*

Given: $T_h = 0.50$ N·m, $N_r = 50$, load torque $T_L = 0.10$ N·m (friction), microstepping with $N_{ms} = 16$.

1. Electrical angle error: $\arcsin(0.10/0.50) = \arcsin(0.2) \approx 11.54^\circ$.
2. Mechanical error: $11.54^\circ/50 \approx 0.231^\circ$. At a 4 mm lead, the linear error is $4\ \text{mm} \times 0.231/360 \approx 2.6\ \mu\text{m}$.
3. Stiffness near equilibrium: $k = N_r T_h = 25$ N·m/rad, which is about $0.44$ N·m per mechanical degree.
4. Incremental torque for a single microstep ($90^\circ/16 = 5.625^\circ$ electrical): $\Delta T = 0.50 \times \sin(5.625^\circ) \approx 0.50 \times 0.098 = 0.049$ N·m.

**Output**

| Quantity | Value |
| --- | --- |
| Position error under 0.10 N·m load | about $0.23^\circ$ mechanical (about 2.6 µm at 4 mm lead) |
| Stiffness | about 25 N·m/rad (0.44 N·m/degree) |
| Torque to move one microstep | about 0.049 N·m |

Friction above about 0.05 N·m exceeds the single-microstep torque, so the shaft may not respond to individual microsteps until several accumulate. Real positioning resolution under friction is therefore coarser than the microstep size.

**Example**

*Resonance frequency.*

Using $k = N_r T_h = 25$ N·m/rad and $J = 1.0\times10^{-5}$ kg·m²:

$$\omega_n = \sqrt{\frac{k}{J}} = \sqrt{\frac{25}{1.0\times10^{-5}}} \approx 1581\ \text{rad/s}, \qquad f_n = \frac{\omega_n}{2\pi} \approx 252\ \text{Hz}$$

A full-step rate of 252 steps/s equals $252/200 = 1.26$ rev/s, or about 76 rpm.

**Output**

| Quantity | Value |
| --- | --- |
| Small-signal natural frequency | about 252 Hz |
| Corresponding full-step rate and speed | about 252 steps/s, about 76 rpm |

[Inference] Real systems show resonance bands that depend on damping, current, load, and saturation, and often lie lower than this small-signal estimate. The practical lesson is that low-to-mid speed ranges can be problematic in full-step mode, so measure the actual response and use microstepping or a fast ramp through the band.

**Example**

*Corner speed versus bus voltage (phasor estimate).*

Given: sine-driven current amplitude $I_{pk} = 2.0$ A, $R = 1.2\ \Omega$, $L = 3.0$ mH, $K_e \approx K_t = T_h/(\sqrt{2}\,I) = 0.50/(1.414 \times 2.0) \approx 0.177$ V·s/rad. The voltage amplitude needed at speed $n$ is approximately:

$$V_{req} \approx \sqrt{\left(K_e\,\omega_m + I_{pk} R\right)^2 + \left(2\pi f_e L\, I_{pk}\right)^2}, \qquad f_e = N_r\,n_{rps}$$

For $n = 600$ rpm ($\omega_m = 62.8$ rad/s, $n_{rps} = 10$, $f_e = 500$ Hz):

1. Back-EMF: $0.177 \times 62.8 \approx 11.1$ V. Resistive drop: $2.0 \times 1.2 = 2.4$ V. Sum: 13.5 V.
2. Reactance: $2\pi \times 500 \times 0.003 \approx 9.42\ \Omega$, so the inductive drop is $18.8$ V.
3. $V_{req} \approx \sqrt{13.5^2 + 18.8^2} \approx 23.2$ V.

Repeating the calculation at other speeds and finding where $V_{req}$ reaches the available bus voltage gives:

**Output**

| Bus voltage | Approximate speed where full current can no longer be sustained |
| --- | --- |
| 12 V | about 300 rpm (about 1 000 full steps/s) |
| 24 V | about 630 rpm (about 2 100 full steps/s) |
| 48 V | about 1 300 rpm (about 4 300 full steps/s) |

Above these corner speeds, current and torque fall off. [Inference] This estimate neglects chopper behavior, iron loss, saturation, and driver headroom, so real corner speeds are lower. It does show that corner speed scales roughly in proportion to bus voltage, which is why raising the supply (within driver and motor limits) is the most direct way to improve high-speed torque.

A complementary full-step check: the time for current to reverse from $-I$ to $+I$ from a bus of $V_s = 24$ V, with $\tau = L/R = 2.5$ ms, is:

$$t_{rev} = \tau\,\ln\!\frac{V_s/R + I}{V_s/R - I} = 2.5\ \text{ms}\times\ln\frac{20+2}{20-2} \approx 0.50\ \text{ms}$$

If this reversal must fit within about one step period, the full-step rate is limited to about 2 000 steps/s, consistent with the 24 V corner above.

**Example**

*Heating, holding power, and bus current.*

Given: $I_{pk} = 2.0$ A, $R = 1.2\ \Omega$, bus 24 V, assumed winding-to-ambient thermal resistance of 8 K/W (illustrative), ambient 40 °C.

1. Sine-driven copper loss: $P_{cu} = I_{pk}^2 R = 4.0 \times 1.2 = 4.8$ W. (For comparison, full-step with both phases at 2 A: $2 \times 4 \times 1.2 = 9.6$ W.)
2. Temperature rise: $8 \times 4.8 \approx 38$ K, so winding about 78 °C.
3. Bus current at hold (neglecting driver losses): $4.8\ \text{W}/24\ \text{V} \approx 0.20$ A.
4. With idle current reduction to 40%: $I = 0.8$ A, $P_{cu} = 0.8^2 \times 1.2 \approx 0.77$ W, a rise of about 6 K. Holding torque falls to $K_t \times 0.8 \approx 0.14$ N·m.

**Output**

| Condition | Copper loss | Estimated winding temperature rise | Holding torque |
| --- | --- | --- | --- |
| 2.0 A peak, sine drive | 4.8 W | about 38 K | about 0.35 N·m |
| 0.8 A idle reduction | 0.77 W | about 6 K | about 0.14 N·m |

The bus supply sees only about 0.2 A at hold for the full-current case because the chopper converts the high-voltage, low-current bus power into the low-voltage, high-current winding power. [Inference] Driver quiescent and switching losses add to this. Idle reduction fits grippers only if the lower torque still holds the part, so a self-locking screw or brake is a better solution when holding force must be retained for long periods.

**Example**

*Lead-screw gripper force and position-offset force control.*

Given: usable torque $T = 0.30$ N·m (derated from the 0.354 N·m available at 2 A peak microstepped), lead $L = 4$ mm, screw efficiency $\eta = 0.35$.

1. Axial force: $F = \dfrac{2\pi \times 0.35 \times 0.30}{0.004} \approx 165$ N.
2. Self-locking check: $\eta_{rev} \approx 2 - 1/0.35 \approx -0.86 < 0$, so the screw is expected to hold the force without current [Inference].
3. Closing speed at 600 rpm (10 rev/s): $10 \times 4\ \text{mm} = 40$ mm/s. The required pulse rate with 16× microstepping is $2000 \times 16 = 32\ \text{kHz}$.
4. Position-offset force control: commanding a target 4 microsteps beyond the contact point gives an electrical offset of $4 \times 5.625^\circ = 22.5^\circ$. The torque is $0.354 \times \sin(22.5^\circ) \approx 0.354 \times 0.383 \approx 0.135$ N·m, so $F \approx \dfrac{2\pi \times 0.35 \times 0.135}{0.004} \approx 74$ N.

**Output**

| Quantity | Value |
| --- | --- |
| Force at 0.30 N·m | about 165 N |
| Jaw speed at 600 rpm | 40 mm/s |
| Step pulse rate at 16× microstepping | about 32 kHz |
| Force with a 4-microstep offset | about 74 N |

The offset-based force is an estimate, since jaw and part compliance, friction hysteresis, and temperature shift the real value. Verify with a force sensor or load cell, and avoid commanding an offset beyond $90^\circ$ electrical, where the rotor can slip.

### Integration Considerations

#### Electrical Noise and Wiring

- Use shielded twisted-pair motor cables, terminate the shield at the drive end as the manual specifies, and keep motor cables short and separated from sensor and fieldbus cables.
- Do not connect or disconnect the motor while the drive is energized. The inductive energy can produce voltage spikes that damage the driver. [Unverified, but widely stated in driver datasheets.]
- Choose cable with a bend radius and flex rating suited to robot motion, since cable fatigue is a common failure.
- Add bulk capacitance and transient protection near the driver, and plan for regenerative energy.

#### Noise and Vibration

- Audible noise comes from resonance, chopper-frequency tones, and the step-by-step motion of full-step operation. Microstepping, silent-mode drivers, and a smooth acceleration profile reduce it.
- Mount the motor on a rigid, damped structure, and isolate thin panels that act as sounding boards.

#### Environment and Reliability

- Check the ingress protection rating (IEC 60529) and sealing of the shaft for coolant, dust, and washdown.
- Bearings limit service life, especially under axial lead-screw load. Check the thrust rating and preload.
- Magnet strength falls with temperature, and excess current at high temperature can cause demagnetization, so respect the datasheet limits.
- For cleanroom and vacuum use, check lubricant outgassing and particle generation.

#### Safety Considerations

- **Loss of power:** a stepper without a brake or self-locking transmission offers only small detent torque, so a gripper can release or drift. Choose a self-locking screw, spring element, or brake so that the behavior on power loss is defined by design.
- **Lost steps and collisions:** open-loop systems cannot detect an unexpected collision or step loss by themselves. Use sensing where a lost position could cause a hazard.
- **Collaborative operation:** the force a gripper can apply to a person must be evaluated against current guidance (see ISO 10218-1 and ISO 10218-2 for robot-system requirements, and ISO/TS 15066 for collaborative contact limits). Setting the driver current limits force, but a current setting alone is not a safety-rated function unless implemented and validated accordingly (ISO 13849-1 governs safety-related control parts).
- **Safe torque off (STO):** some drives offer an STO input per IEC 61800-5-2. Check the declared performance level if it is part of a safety function.
- **Hot surfaces:** warn operators and shield nearby components.

### Comparison with Other Electric Actuators

| Attribute | Stepper motor | Brushless DC (servo) | Brushed DC |
| --- | --- | --- | --- |
| Position control | Open-loop possible | Needs feedback | Needs feedback |
| Torque at standstill | Full rated torque, but constant current and heat | Full torque with current control | Full torque with current control |
| High-speed torque | Falls off quickly | Flat to high speed | Moderate |
| Resonance | Present, must be managed | Not inherent | Not inherent |
| Efficiency | Lower, especially at light load | High | Moderate |
| Drive complexity | Low to moderate | Higher | Low |
| Cost for light-duty positioning | Low | Higher | Low |
| Lost-step risk | Yes, in open loop | No (feedback) | No (feedback) |
| Typical end-effector role | Electric grippers, slides, indexing wrists, light-duty rotary axes | High-duty, fast, precision force control | Low-cost simple grippers |

### Troubleshooting

| Symptom | Likely causes | Corrective action |
| --- | --- | --- |
| Motor stalls or skips steps at speed | Bus voltage too low, current set too low, acceleration too high, load too high | Raise bus voltage (within limits), increase current within motor rating, soften the ramp, reduce load or add gear ratio |
| Motor stalls at low speed in a certain band | Mechanical resonance | Use microstepping, change speed, add damping, accelerate through the band |
| Motor vibrates or hums at standstill | Chopper tone, current too high, loose mounting | Use silent mode, reduce idle current, secure the mount |
| Motor overheats | Holding at full current, hot ambient, poor heat path, high chopping losses | Enable idle current reduction, add self-locking or brake, improve heat sinking, reduce current |
| Lost position after grip | Open-loop slip on contact, collision | Detect contact, limit position offset, add encoder, rehome |
| Grip force inconsistent | Friction and efficiency variation, temperature, voltage sag | Add force sensing, calibrate by direction, check supply |
| Motor runs wrong direction or jerks | Phase wiring error (A and B reversed or a coil polarity swap) | Check coil pairs with a multimeter, swap one coil's leads to reverse direction |
| Driver shuts off or resets | Overcurrent, overtemperature, under-voltage, regeneration spikes | Check wiring for shorts, improve cooling, add bulk capacitance or a clamp |
| Intermittent errors on fieldbus or sensors | EMI from motor cable and chopper | Shield and route cables correctly, add ferrites, check grounding |
| Position drifts after power-off | Back-driving of non-locking transmission | Add brake or self-locking element, use an absolute encoder |
| Noisy at low speed under load | Full-step operation, resonance, poor current regulation | Increase microstepping, retune the driver, use a smoother profile |

### Common Pitfalls

- Selecting a motor from holding torque alone and ignoring the steep torque loss at the required speed.
- Supplying the driver at the motor's rated voltage ($I R$), which wastes most of the available high-speed torque.
- Assuming microstep resolution equals positioning accuracy.
- Setting the driver's current assuming it equals the datasheet holding-torque condition, without checking whether the setting is peak or RMS.
- Leaving full current flowing at standstill in a gripper that holds for long periods.
- Relying on detent torque to hold a load with the power off.
- Commanding continuous steps against a hard stop, which causes pole slipping, noise, and loss of position.
- Ignoring resonance, which often shows up at the speeds most used in practice.
- Passing lead-screw thrust through the motor bearings.
- Connecting or disconnecting the motor with the driver powered.
- Using the driver's stall detection as a safety function.
- Forgetting that the motor is designed to run hot and placing it next to heat-sensitive parts.

**Key Points**

- A two-phase hybrid stepper moves in fixed steps of $360^\circ/(4N_r)$, typically $1.8^\circ$, and holds position by the permanent magnet and energized winding with a stiffness of $N_r T_h$.
- Torque follows $T = T_h \sin(N_r\theta)$ in the static case, so load torque creates a static angle error and exceeding $90^\circ$ electrical causes lost steps.
- Torque falls with speed because of winding inductance and back-EMF. Bus voltage sets the corner speed, so a high supply voltage with a current-regulating chopper drive is standard practice.
- Microstepping with sine-cosine currents gives smooth, quiet motion and reduces resonance, but the incremental torque per microstep is small and accuracy is not the same as resolution.
- Resonance is intrinsic to a stepper and is managed with microstepping, acceleration profiles, damping, and sizing.
- Steppers can stall against a part indefinitely at rated current, and force follows current, but heat accumulates at standstill, so use idle current reduction, self-locking screws, or brakes for long holds.
- Open-loop operation cannot detect lost steps, so add encoders, stall detection, or a closed-loop stepper where reliability, force accuracy, or efficiency requires.
- Select motors with a torque-speed curve at the actual bus voltage, with margin for friction, process force, and temperature, and verify by measurement.
- Behavior varies with manufacturer, winding, drive, and installation.

**Conclusion**

Stepper motors give electric end effectors a simple, low-cost way to achieve positioning and clamping without brushes or mandatory feedback, and their ability to hold torque at standstill suits grippers and clamping fixtures. The strengths come with clear design costs: torque that falls steeply with speed, heating while holding, resonance, and the risk of lost steps in open loop. Good designs start from the load, convert force and speed through a suitable transmission, size the motor on its torque-speed curve at the real bus voltage, choose microstepping and motion profiles that avoid resonance, and decide deliberately how the tool behaves on power loss, collision, and long holds. When loads vary, steps must not be lost, or efficiency and noise matter, closed-loop stepper drives or brushless servo motors extend the range. In all cases, measured speed, force, temperature, and step-loss tests on the real mechanism are the final check on any calculation.

**Related Topics**

- Brushless DC servo motors and field-oriented control for small actuators
- Closed-loop and hybrid servo stepper drives
- Microstepping drivers: decay modes, chopper tuning, and current setting conventions
- Lead screws, ball screws, and anti-backlash nuts for electric grippers
- Gearheads and transmissions: planetary, harmonic, and worm gear
- Motion profiles: trapezoidal, S-curve, and resonance avoidance
- Encoders and position feedback for compact actuators
- Force and torque estimation from motor current and force sensing in fingers
- Motor thermal modeling, idle current reduction, and derating
- Brakes and self-locking mechanisms for fail-safe holding
- EMC and cable design for motor drives on robot arms
- Fieldbus and IO-Link interfaces for electric grippers
- Functional safety of electric end effectors: safe torque off and force limiting
- Tool-flange power budgeting and supply protection